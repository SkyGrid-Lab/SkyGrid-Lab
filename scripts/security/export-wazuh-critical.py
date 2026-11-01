#!/usr/bin/env python3
"""Read-only Wazuh critical finding export. Run locally on SEC01 with sudo.
Uses existing local indexer mTLS credentials; never exports credentials.
Prints sanitized JSON to stdout; redirect to a protected report directory.
"""
import collections
import datetime
import http.client
import json
import ssl

def main():
    context = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    context.load_verify_locations("/etc/wazuh-indexer/certs/root-ca.pem")
    context.load_cert_chain("/etc/wazuh-indexer/certs/admin.pem",
                            "/etc/wazuh-indexer/certs/admin-key.pem")
    query = {
        "size": 10000,
        "track_total_hits": True,
        "_source": ["agent.id", "agent.name", "package.name", "package.version",
                    "vulnerability.id", "vulnerability.severity",
                    "vulnerability.detected_at", "vulnerability.scanner.condition"],
        "query": {"term": {"vulnerability.severity": "Critical"}}
    }
    connection = http.client.HTTPSConnection("127.0.0.1", 9200,
                                             context=context, timeout=60)
    try:
        connection.request("POST", "/wazuh-states-vulnerabilities-*/_search",
                           body=json.dumps(query),
                           headers={"Content-Type": "application/json"})
        response = connection.getresponse()
        if response.status != 200:
            raise RuntimeError("Indexer HTTP status: " + str(response.status))
        data = json.load(response)
    finally:
        connection.close()
    if data.get("timed_out") or data["_shards"]["failed"]:
        raise RuntimeError("Incomplete indexer query; baseline rejected")
    hits = data["hits"]["hits"]
    total = data["hits"]["total"]
    if total["relation"] != "eq" or total["value"] != len(hits):
        raise RuntimeError("Export exceeds limit; paginate before using baseline")
    findings = []
    for hit in hits:
        source = hit["_source"]
        agent, package, vuln = (source["agent"], source["package"],
                                source["vulnerability"])
        findings.append({
            "agent_id": agent["id"], "host": agent["name"],
            "cve": vuln["id"], "package": package["name"],
            "installed_version": package.get("version"),
            "scanner_condition": vuln.get("scanner", {}).get("condition"),
            "detected_at": vuln.get("detected_at"),
            "index": hit["_index"], "document_id": hit["_id"]
        })
    findings.sort(key=lambda x: (x["host"], x["cve"], x["package"],
                                x["installed_version"] or ""))
    summary = {}
    for host in sorted({x["host"] for x in findings}):
        subset = [x for x in findings if x["host"] == host]
        summary[host] = {
            "package_findings": len(subset),
            "distinct_cves": len({x["cve"] for x in subset}),
            "packages": dict(collections.Counter(x["package"] for x in subset))
        }
    print(json.dumps({
        "captured_at_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "scope": "Current indexed Critical package findings; coverage and freshness must be checked separately",
        "critical_package_findings": len(findings),
        "distinct_cves": len({x["cve"] for x in findings}),
        "by_host": summary,
        "findings": findings
    }, indent=2))

if __name__ == "__main__":
    main()
