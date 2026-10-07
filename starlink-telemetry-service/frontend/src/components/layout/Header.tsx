import { useAdminAccess } from '@/store/adminAccess'
import { Bell, ChevronRight, LogOut, Menu, RadioTower } from 'lucide-react'
import { Link, useLocation, useNavigate } from 'react-router-dom'

import { causeTone, formatDuration, formatWhen } from '@/components/stats/outageFormat'
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from '@/components/ui/dropdown-menu'
import { NAV_ITEMS, type NavItem } from '@/constants/navigation'
import { useRouterAvailability } from '@/hooks/useRouterAvailability'
import { useDeviceState } from '@/hooks/useDeviceState'
import { useLiveTelemetry } from '@/hooks/useLiveTelemetry'
import { useStats } from '@/hooks/useStats'
import { cn } from '@/lib/utils'
import { useAppStore } from '@/store/appStore'

function useActiveNav() {
  const { pathname } = useLocation()
  return (
    NAV_ITEMS.find((n) => (n.path === '/' ? pathname === '/' : pathname.startsWith(n.path))) ??
    NAV_ITEMS[0]
  )
}

function MobileNav({ active }: { active: NavItem }) {
  const admin = useAdminAccess(s => Boolean(s.token))
  const navigate = useNavigate()
  const disconnect = useAppStore((s) => s.disconnect)
  const { routerAvailable } = useRouterAvailability()
  return (
    <DropdownMenu>
      <DropdownMenuTrigger asChild>
        <button
          title="Menu"
          className="flex h-9 w-9 shrink-0 items-center justify-center rounded-md border border-border-strong bg-card2 text-muted-foreground transition-colors hover:text-foreground data-[state=open]:text-foreground md:hidden"
        >
          <Menu className="h-[18px] w-[18px]" strokeWidth={1.8} />
        </button>
      </DropdownMenuTrigger>
      <DropdownMenuContent align="end" className="w-[210px]">
        {NAV_ITEMS.filter(item => !['settings','speedtest'].includes(item.id) || admin).map(({ id, label, path, icon: Icon, requiresRouter }) => (
          <DropdownMenuItem
            key={id}
            onSelect={() => navigate(path)}
            className={cn(
              active.id === id && 'bg-[var(--nav-active)] text-foreground',
              requiresRouter && !routerAvailable && 'opacity-45'
            )}
          >
            <Icon className="h-[17px] w-[17px] shrink-0" strokeWidth={1.8} />
            {label}
          </DropdownMenuItem>
        ))}
        <DropdownMenuSeparator />
        <DropdownMenuItem onSelect={() => disconnect()}>
          <LogOut className="h-[17px] w-[17px] shrink-0" strokeWidth={1.8} />
          Exit
        </DropdownMenuItem>
      </DropdownMenuContent>
    </DropdownMenu>
  )
}

export function Header() {
  const active = useActiveNav()
  const navigate = useNavigate()
  const { meta } = useDeviceState()
  const { events } = useStats()
  const disconnect = useAppStore((s) => s.disconnect)
  const recent = events.slice(0, 5)
  const { status, error, lastUpdated } = useLiveTelemetry()
  const alertLabels: Record<string,string> = {thermalShutdown:'Dish overheating: shutdown',thermalThrottle:'Dish overheating: reduced performance',motorsStuck:'Dish motors are stuck',unexpectedLocation:'Unexpected dish location',mastNotNearVertical:'Mount is not near vertical',slowEthernetSpeeds:'Slow Ethernet link',slowEthernetSpeeds100:'Ethernet limited to 100 Mbps',installPending:'Installation pending',powerSupplyThermalThrottle:'Power supply overheating',dbfTelemStale:'Dish telemetry is stale',lowerSignalThanPredicted:'Signal lower than expected',dishWaterDetected:'Water detected in dish',routerWaterDetected:'Water detected in router',noEthernetLink:'Ethernet link disconnected'}
  const warnings = Object.entries(status?.alerts ?? {}).filter(([key,value]) => value === true && alertLabels[key]).map(([key]) => alertLabels[key])
  if(status?.obstructionStats?.currentlyObstructed) warnings.push('Dish is currently obstructed')
  if(error) warnings.unshift('Telemetry unavailable: last reading could not refresh')


  return (
    <header className="relative flex min-h-[68px] items-center justify-between gap-3 border-b border-border bg-surface px-5 py-2 md:px-8 md:py-3">
      <div className="flex min-w-0 items-center gap-2.5">
        <Link to="/" aria-label="Home" className="flex h-8 w-8 shrink-0 items-center justify-center rounded-md border border-border-strong bg-card2 text-primary md:hidden">
          <RadioTower className="h-4 w-4" strokeWidth={1.8} />
        </Link>
        <div className="hidden min-w-0 md:block">
          <div className="truncate text-[16px] font-semibold tracking-[-0.01em]">{active.title}</div>
          <div className="mt-0.5 truncate text-[12px] text-faint">{active.subtitle}</div>
        </div>
      </div>

      <span className="pointer-events-none absolute left-1/2 max-w-[52%] -translate-x-1/2 truncate text-sm font-semibold md:hidden">
        {active.title}
      </span>

      <div className="flex shrink-0 items-center gap-3">
        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <button
              title="Alerts"
              className="relative flex h-9 w-9 items-center justify-center rounded-md border border-border bg-card text-muted-foreground transition-colors hover:border-border-strong hover:text-foreground data-[state=open]:text-foreground md:flex"
            >
              <Bell className="h-[17px] w-[17px]" strokeWidth={1.8} />
              {warnings.length > 0 && (
                <span className="absolute right-2 top-2 h-1.5 w-1.5 rounded-full bg-status-warn" />
              )}
            </button>
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end" className="w-[290px] max-w-[calc(100vw-24px)] p-0">
            <DropdownMenuLabel className="px-3.5 pt-3">Current dish notifications</DropdownMenuLabel>
            <div className="px-3.5 pb-2 text-[13px]" aria-live="polite">{warnings.length ? warnings.map(message => <p key={message}>{message}</p>) : status ? 'No active dish warnings.' : 'Waiting for telemetry…'}<p className="text-faint">{lastUpdated ? `Last reading: ${new Date(lastUpdated).toLocaleTimeString()}` : 'No live reading yet'}</p></div>
            <DropdownMenuSeparator />
            <DropdownMenuLabel className="px-3.5 pt-2">Recent outages</DropdownMenuLabel>
            {recent.length === 0 ? (
              <div className="px-3.5 pb-3.5 pt-1 text-[13px] text-faint">
                No outages recorded recently.
              </div>
            ) : (
              <>
                <ul className="px-1.5 pb-1.5">
                  {recent.map((e, i) => (
                    <li
                      key={`${e.startMs ?? 'na'}-${i}`}
                      className="flex items-center gap-2.5 rounded-[9px] px-2 py-2"
                    >
                      <span className={cn('h-2 w-2 shrink-0 rounded-full', causeTone(e.cause))} />
                      <span className="text-[13px] font-medium">{e.cause}</span>
                      <span className="ml-auto font-mono-nums text-[12px] font-medium text-foreground">
                        {formatDuration(e.durationS)}
                      </span>
                      <span className="font-mono-nums text-[11.5px] text-faint">
                        {formatWhen(e.startMs)}
                      </span>
                    </li>
                  ))}
                </ul>
                <button
                  onClick={() => navigate('/events')}
                  className="flex w-full items-center justify-center gap-1 border-t border-border px-3.5 py-2.5 text-[12.5px] font-medium text-muted-foreground transition-colors hover:text-foreground"
                >
                  Show all events
                  <ChevronRight className="h-3.5 w-3.5" strokeWidth={2} />
                </button>
              </>
            )}
          </DropdownMenuContent>
        </DropdownMenu>

        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <button
              title="Live device state"
              className="flex h-9 w-9 items-center justify-center rounded-md border border-border-strong bg-card text-foreground transition-colors hover:text-foreground md:hidden"
            >
              <span
                className="h-2 w-2 rounded-full"
                style={{ background: meta.color }}
              />
            </button>
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end" className="flex min-w-0 items-center gap-2 px-3 py-2">
            <span
              className="h-2 w-2 rounded-full"
              style={{ background: meta.color }}
            />
            <span className="text-[13px] font-medium">{meta.label}</span>
          </DropdownMenuContent>
        </DropdownMenu>

        <div
          title="Live device state"
          className="hidden items-center gap-2 rounded-md border border-border bg-card px-3 py-[8px] text-foreground md:flex"
        >
          <span
            className="h-2 w-2 rounded-full"
            style={{ background: meta.color }}
          />
          <span className="text-[12.5px] font-medium">{meta.label}</span>
        </div>

        <button
          onClick={() => disconnect()}
          title="Exit"
          className="hidden h-9 w-9 items-center justify-center rounded-md border border-border bg-card text-muted-foreground transition-colors hover:border-border-strong hover:text-foreground md:flex"
        >
          <LogOut className="h-[18px] w-[18px]" strokeWidth={1.8} />
        </button>

        <MobileNav active={active} />
      </div>
    </header>
  )
}


