const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../outputs/service-migration/telemetry');
fs.mkdirSync(root,{recursive:true});
fs.cpSync(path.resolve(__dirname,'../starlink-telemetry-service/backend/dist'),root,{recursive:true});
console.log('Public read-only telemetry assets prepared without a credential bridge. API restrictions are enforced by Caddy.');
