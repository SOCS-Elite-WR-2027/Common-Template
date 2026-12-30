import React from 'react';
import {
  ResponsiveContainer,
  AreaChart,
  Area,
  XAxis,
  YAxis,
  Tooltip,
  CartesianGrid,
  PieChart,
  Pie,
  Cell,
  BarChart,
  Bar,
} from 'recharts';
import {
  AlertTriangle,
  ArrowUpRight,
  CheckCircle2,
  ClipboardCheck,
  FileKey2,
  ShieldCheck,
  TrendingDown,
  Clock,
  Plus,
} from 'lucide-react';
import {
  ModuleId,
  SaforaState,
  SiteId,
} from '../types/safety';
import { SITES, TREND_DATA } from '../data/seedData';
import { KpiCard, SeverityBadge, StatusBadge } from '../components/ui/Badges';
import { getSiteShort } from '../utils/helpers';

interface DashboardViewProps {
  state: SaforaState;
  siteFilter: SiteId;
  onNavigate: (module: ModuleId) => void;
  onOpenReportModal: () => void;
  darkMode: boolean;
}

const PIE_COLORS = ['#147d64', '#0ea5e9', '#f59e0b', '#f43f5e', '#8b5cf6', '#64748b'];

export const DashboardView: React.FC<DashboardViewProps> = ({
  state,
  siteFilter,
  onNavigate,
  onOpenReportModal,
  darkMode,
}) => {
  const incidents = state.incidents.filter((i) => siteFilter === 'all' || i.siteId === siteFilter);
  const permits = state.permits.filter((p) => siteFilter === 'all' || p.siteId === siteFilter);
  const capa = state.capa.filter((c) => siteFilter === 'all' || c.siteId === siteFilter);
  const inspections = state.inspections.filter((i) => siteFilter === 'all' || i.siteId === siteFilter);

  const openIncidents = incidents.filter((i) => i.status !== 'Closed').length;
  const activePermits = permits.filter((p) => p.status === 'Active').length;
  const pendingPermits = permits.filter((p) => p.status === 'Pending').length;
  const avgScore = inspections.length
    ? (inspections.reduce((acc, i) => acc + i.score, 0) / inspections.length).toFixed(1)
    : '96.0';
  const daysSafe =
    siteFilter === 'all'
      ? Math.max(...SITES.map((s) => s.daysSafe))
      : SITES.find((s) => s.id === siteFilter)?.daysSafe ?? 0;

  // Incident categories for Donut chart
  const typeCounts: Record<string, number> = {};
  incidents.forEach((i) => {
    typeCounts[i.type] = (typeCounts[i.type] || 0) + 1;
  });
  const pieData = Object.entries(typeCounts).map(([name, value]) => ({ name, value }));

  const siteComplianceData = SITES.map((s) => ({
    name: s.location.split(',')[0],
    compliance: s.compliance,
    target: 95,
  }));

  const gridStroke = darkMode ? '#1e293b' : '#e2e8f0';
  const axisTick = { fill: darkMode ? '#94a3b8' : '#64748b', fontSize: 12 };

  return (
    <div className="space-y-6">
      {/* Hero Banner */}
      <div className="relative overflow-hidden rounded-2xl border border-brand-500/20 bg-gradient-to-br from-slate-900 via-slate-900 to-brand-950 p-6 text-white shadow-soft sm:p-7">
        <div className="pointer-events-none absolute -right-24 -top-24 h-64 w-64 rounded-full bg-brand-500/20 blur-3xl" />
        <div className="pointer-events-none absolute -bottom-20 left-1/3 h-48 w-48 rounded-full bg-teal-400/10 blur-3xl" />

        <div className="relative flex flex-col justify-between gap-5 lg:flex-row lg:items-center">
          <div>
            <div className="inline-flex items-center gap-2 rounded-full border border-brand-400/30 bg-brand-500/15 px-3 py-1 text-xs font-semibold text-brand-300">
              <span className="h-2 w-2 rounded-full bg-emerald-400" />
              All Safety Systems Nominal
            </div>
            <h1 className="mt-3 text-2xl font-extrabold tracking-tight sm:text-3xl">
              Safora Command Center
            </h1>
            <p className="mt-1.5 max-w-2xl text-sm text-slate-300">
              Real-time EHS overview across{' '}
              <span className="font-semibold text-white">
                {siteFilter === 'all' ? '4 industrial sites (1,133 workers)' : SITES.find((s) => s.id === siteFilter)?.name}
              </span>
              . Monitor incidents, active permits, compliance audits, and preventive actions.
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-3">
            <div className="rounded-xl border border-white/10 bg-white/5 px-4 py-3 backdrop-blur-sm">
              <p className="text-[11px] font-semibold uppercase tracking-wider text-brand-300">
                Best Safety Streak
              </p>
              <p className="mt-0.5 text-2xl font-extrabold tabular-nums">
                {daysSafe} <span className="text-sm font-medium text-slate-300">days LTI-free</span>
              </p>
            </div>
            <div className="flex gap-2">
              <button
                onClick={onOpenReportModal}
                className="inline-flex items-center gap-2 rounded-xl bg-brand-500 px-4 py-2.5 text-sm font-semibold text-slate-950 transition hover:bg-brand-400"
              >
                <Plus className="h-4 w-4" /> Log Event
              </button>
              <button
                onClick={() => onNavigate('inspections')}
                className="inline-flex items-center gap-2 rounded-xl border border-white/15 bg-white/10 px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-white/20"
              >
                <ClipboardCheck className="h-4 w-4" /> Start Audit
              </button>
            </div>
          </div>
        </div>
      </div>

      {/* KPI Row */}
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <KpiCard
          title="TRIR Rate"
          value="0.42"
          trend="-18%"
          trendPositive={true}
          subtitle="vs. 0.51 last quarter"
          icon={<TrendingDown className="h-5 w-5" />}
          accent="brand"
        />
        <KpiCard
          title="Open Incidents"
          value={openIncidents}
          trend={`${incidents.filter((i) => i.severity === 'Critical' && i.status !== 'Closed').length} critical`}
          trendPositive={openIncidents === 0}
          subtitle="awaiting closure"
          icon={<AlertTriangle className="h-5 w-5" />}
          accent="rose"
        />
        <KpiCard
          title="Audit Score Avg"
          value={`${avgScore}%`}
          trend="+2.4%"
          trendPositive={true}
          subtitle="across recent walks"
          icon={<ShieldCheck className="h-5 w-5" />}
          accent="sky"
        />
        <KpiCard
          title="Active Permits"
          value={activePermits}
          trend={`${pendingPermits} pending`}
          trendPositive={true}
          subtitle="live PTW today"
          icon={<FileKey2 className="h-5 w-5" />}
          accent="amber"
        />
      </div>

      {/* Charts Row */}
      <div className="grid grid-cols-1 gap-5 xl:grid-cols-3">
        {/* Trend Area Chart */}
        <div className="safora-card p-5 xl:col-span-2">
          <div className="mb-4 flex flex-wrap items-center justify-between gap-2">
            <div>
              <h2 className="text-base font-bold text-slate-900 dark:text-white">
                Safety Performance Trend
              </h2>
              <p className="text-xs text-slate-500 dark:text-slate-400">
                Monthly recordable incidents vs. proactive near-miss reporting (2026)
              </p>
            </div>
            <div className="flex items-center gap-4 text-xs font-medium text-slate-500 dark:text-slate-400">
              <span className="flex items-center gap-1.5">
                <span className="h-2.5 w-2.5 rounded-full bg-brand-500" /> Near-Misses
              </span>
              <span className="flex items-center gap-1.5">
                <span className="h-2.5 w-2.5 rounded-full bg-rose-500" /> Incidents
              </span>
            </div>
          </div>
          <div className="h-72 w-full">
            <ResponsiveContainer width="100%" height="100%">
              <AreaChart data={TREND_DATA} margin={{ top: 10, right: 10, left: -20, bottom: 0 }}>
                <defs>
                  <linearGradient id="nearMissGrad" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="#219b7b" stopOpacity={0.3} />
                    <stop offset="95%" stopColor="#219b7b" stopOpacity={0} />
                  </linearGradient>
                  <linearGradient id="incidentGrad" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="#f43f5e" stopOpacity={0.28} />
                    <stop offset="95%" stopColor="#f43f5e" stopOpacity={0} />
                  </linearGradient>
                </defs>
                <CartesianGrid strokeDasharray="3 3" stroke={gridStroke} vertical={false} />
                <XAxis dataKey="month" tick={axisTick} axisLine={false} tickLine={false} />
                <YAxis tick={axisTick} axisLine={false} tickLine={false} />
                <Tooltip
                  contentStyle={{
                    borderRadius: '12px',
                    border: `1px solid ${darkMode ? '#334155' : '#e2e8f0'}`,
                    backgroundColor: darkMode ? '#0f172a' : '#ffffff',
                    color: darkMode ? '#f8fafc' : '#0f172a',
                    fontSize: '12px',
                  }}
                />
                <Area
                  type="monotone"
                  dataKey="nearMiss"
                  name="Near-Misses"
                  stroke="#219b7b"
                  strokeWidth={2.5}
                  fill="url(#nearMissGrad)"
                />
                <Area
                  type="monotone"
                  dataKey="incidents"
                  name="Incidents"
                  stroke="#f43f5e"
                  strokeWidth={2.5}
                  fill="url(#incidentGrad)"
                />
              </AreaChart>
            </ResponsiveContainer>
          </div>
        </div>

        {/* Category Donut */}
        <div className="safora-card flex flex-col p-5">
          <div>
            <h2 className="text-base font-bold text-slate-900 dark:text-white">
              Incidents by Type
            </h2>
            <p className="text-xs text-slate-500 dark:text-slate-400">
              Classification distribution for selected scope
            </p>
          </div>
          <div className="mt-2 h-52 w-full">
            <ResponsiveContainer width="100%" height="100%">
              <PieChart>
                <Pie
                  data={pieData}
                  cx="50%"
                  cy="50%"
                  innerRadius={56}
                  outerRadius={82}
                  paddingAngle={4}
                  dataKey="value"
                >
                  {pieData.map((_, idx) => (
                    <Cell key={idx} fill={PIE_COLORS[idx % PIE_COLORS.length]} />
                  ))}
                </Pie>
                <Tooltip
                  contentStyle={{
                    borderRadius: '10px',
                    border: `1px solid ${darkMode ? '#334155' : '#e2e8f0'}`,
                    backgroundColor: darkMode ? '#0f172a' : '#ffffff',
                    fontSize: '12px',
                  }}
                />
              </PieChart>
            </ResponsiveContainer>
          </div>
          <div className="mt-auto grid grid-cols-2 gap-2 pt-2">
            {pieData.map((entry, idx) => (
              <div
                key={entry.name}
                className="flex items-center justify-between rounded-lg bg-slate-50 px-2.5 py-1.5 text-xs dark:bg-slate-800/60"
              >
                <span className="flex items-center gap-1.5 truncate text-slate-600 dark:text-slate-300">
                  <span
                    className="h-2 w-2 shrink-0 rounded-full"
                    style={{ backgroundColor: PIE_COLORS[idx % PIE_COLORS.length] }}
                  />
                  <span className="truncate">{entry.name}</span>
                </span>
                <span className="font-bold text-slate-900 dark:text-white">{entry.value}</span>
              </div>
            ))}
          </div>
        </div>
      </div>

      {/* Bottom Row: Site Compliance + Recent Incidents + Open CAPA */}
      <div className="grid grid-cols-1 gap-5 xl:grid-cols-3">
        {/* Site Compliance Bar */}
        <div className="safora-card p-5">
          <h2 className="text-base font-bold text-slate-900 dark:text-white">
            Site Compliance Index
          </h2>
          <p className="mb-4 text-xs text-slate-500 dark:text-slate-400">
            Audit, training & permit adherence vs. 95% target
          </p>
          <div className="h-56 w-full">
            <ResponsiveContainer width="100%" height="100%">
              <BarChart data={siteComplianceData} margin={{ top: 5, right: 5, left: -24, bottom: 0 }}>
                <CartesianGrid strokeDasharray="3 3" stroke={gridStroke} vertical={false} />
                <XAxis dataKey="name" tick={axisTick} axisLine={false} tickLine={false} />
                <YAxis domain={[85, 100]} tick={axisTick} axisLine={false} tickLine={false} />
                <Tooltip
                  contentStyle={{
                    borderRadius: '10px',
                    border: `1px solid ${darkMode ? '#334155' : '#e2e8f0'}`,
                    backgroundColor: darkMode ? '#0f172a' : '#ffffff',
                    fontSize: '12px',
                  }}
                />
                <Bar dataKey="compliance" name="Compliance %" fill="#219b7b" radius={[8, 8, 0, 0]} barSize={32} />
              </BarChart>
            </ResponsiveContainer>
          </div>
        </div>

        {/* Recent Incidents */}
        <div className="safora-card flex flex-col p-5">
          <div className="mb-3 flex items-center justify-between">
            <h2 className="text-base font-bold text-slate-900 dark:text-white">
              Recent Events
            </h2>
            <button
              onClick={() => onNavigate('incidents')}
              className="inline-flex items-center gap-1 text-xs font-semibold text-brand-600 hover:underline dark:text-brand-400"
            >
              View all <ArrowUpRight className="h-3.5 w-3.5" />
            </button>
          </div>
          <div className="divide-y divide-slate-100 dark:divide-slate-800">
            {incidents.slice(0, 4).map((inc) => (
              <div
                key={inc.id}
                onClick={() => onNavigate('incidents')}
                className="flex cursor-pointer items-start justify-between gap-3 py-3 transition hover:opacity-80"
              >
                <div className="min-w-0">
                  <div className="flex items-center gap-2">
                    <span className="font-mono text-[11px] font-bold text-slate-400">{inc.id}</span>
                    <SeverityBadge severity={inc.severity} />
                  </div>
                  <p className="mt-1 truncate text-sm font-semibold text-slate-900 dark:text-white">
                    {inc.title}
                  </p>
                  <p className="text-xs text-slate-500 dark:text-slate-400">
                    {getSiteShort(inc.siteId)} · {inc.area}
                  </p>
                </div>
                <StatusBadge status={inc.status} />
              </div>
            ))}
          </div>
        </div>

        {/* Priority CAPA Actions */}
        <div className="safora-card flex flex-col p-5">
          <div className="mb-3 flex items-center justify-between">
            <h2 className="text-base font-bold text-slate-900 dark:text-white">
              Priority CAPA Queue
            </h2>
            <button
              onClick={() => onNavigate('capa')}
              className="inline-flex items-center gap-1 text-xs font-semibold text-brand-600 hover:underline dark:text-brand-400"
            >
              Open board <ArrowUpRight className="h-3.5 w-3.5" />
            </button>
          </div>
          <div className="space-y-2.5">
            {capa
              .filter((c) => c.status !== 'Closed')
              .slice(0, 4)
              .map((item) => (
                <div
                  key={item.id}
                  onClick={() => onNavigate('capa')}
                  className="cursor-pointer rounded-xl border border-slate-100 bg-slate-50/70 p-3 transition hover:border-brand-300 dark:border-slate-800 dark:bg-slate-800/40 dark:hover:border-brand-600/50"
                >
                  <div className="flex items-center justify-between gap-2">
                    <span className="font-mono text-[11px] font-bold text-slate-400">
                      {item.id} · {item.sourceRef}
                    </span>
                    <SeverityBadge severity={item.priority} />
                  </div>
                  <p className="mt-1 text-sm font-semibold text-slate-900 dark:text-white">
                    {item.title}
                  </p>
                  <div className="mt-2 flex items-center justify-between text-xs text-slate-500 dark:text-slate-400">
                    <span>Owner: {item.owner}</span>
                    <span className="inline-flex items-center gap-1 font-medium text-amber-600 dark:text-amber-400">
                      <Clock className="h-3 w-3" /> Due {item.dueDate}
                    </span>
                  </div>
                </div>
              ))}
            {capa.filter((c) => c.status !== 'Closed').length === 0 && (
              <div className="flex flex-col items-center justify-center py-8 text-center">
                <CheckCircle2 className="h-8 w-8 text-emerald-500" />
                <p className="mt-2 text-sm font-semibold text-slate-700 dark:text-slate-200">
                  All corrective actions closed!
                </p>
              </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
};
