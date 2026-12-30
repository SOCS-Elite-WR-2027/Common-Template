import React, { useEffect, useState } from 'react';
import {
  Activity,
  AlertTriangle,
  BarChart3,
  CheckSquare,
  ClipboardCheck,
  FileKey2,
  FolderKanban,
  Gauge,
  Sparkles,
  ListTodo,
  GraduationCap,
  Plus,
  Radio,
  Scale,
  Search,
  ShieldAlert,
  Siren,
  BookOpen,
  Wrench,
} from 'lucide-react';
import { ModuleId } from '../../types/safety';

interface CommandPaletteProps {
  open: boolean;
  onClose: () => void;
  onNavigate: (id: ModuleId) => void;
  onQuickReport: () => void;
}

const COMMANDS = [
  { id: 'dashboard', label: 'Go to Command Center', category: 'Navigation', icon: Activity },
  { id: 'monitoring', label: 'Go to Live Safety Monitoring', category: 'Navigation', icon: Radio },
  { id: 'incidents', label: 'Go to Incidents & Near-Misses', category: 'Navigation', icon: AlertTriangle },
  { id: 'inspections', label: 'Go to Safety Inspections', category: 'Navigation', icon: ClipboardCheck },
  { id: 'permits', label: 'Go to Permit to Work (PTW)', category: 'Navigation', icon: FileKey2 },
  { id: 'hazards', label: 'Go to Hazard & Risk Register', category: 'Navigation', icon: ShieldAlert },
  { id: 'risk', label: 'Go to Risk Assessment & Priorities', category: 'Navigation', icon: Scale },
  { id: 'capa', label: 'Go to CAPA Actions Board', category: 'Navigation', icon: CheckSquare },
  { id: 'projects', label: 'Go to Project Progress Tracking', category: 'Navigation', icon: FolderKanban },
  { id: 'readiness', label: 'Go to Readiness Score Tracking', category: 'Navigation', icon: Gauge },
  { id: 'followup', label: 'Go to Personalized Follow-Up Checklist', category: 'Navigation', icon: Sparkles },
  { id: 'actions', label: 'Go to Action Plans & Deadlines', category: 'Navigation', icon: ListTodo },
  { id: 'training', label: 'Go to Training & Certifications', category: 'Navigation', icon: GraduationCap },
  { id: 'assets', label: 'Go to Safety Equipment & Assets', category: 'Navigation', icon: Wrench },
  { id: 'emergency', label: 'Go to Emergency Response', category: 'Navigation', icon: Siren },
  { id: 'resources', label: 'Go to Safety Resources (First Aid & Evac)', category: 'Navigation', icon: BookOpen },
  { id: 'reports', label: 'Go to Reports & CSV Export', category: 'Navigation', icon: BarChart3 },
] as const;

export const CommandPalette: React.FC<CommandPaletteProps> = ({
  open,
  onClose,
  onNavigate,
  onQuickReport,
}) => {
  const [query, setQuery] = useState('');

  useEffect(() => {
    if (open) setQuery('');
  }, [open]);

  if (!open) return null;

  const filtered = COMMANDS.filter((c) =>
    c.label.toLowerCase().includes(query.toLowerCase())
  );

  return (
    <div className="fixed inset-0 z-50 flex items-start justify-center p-4 pt-[14vh]">
      <div className="fixed inset-0 bg-slate-950/60 backdrop-blur-sm" onClick={onClose} />
      <div className="relative z-10 w-full max-w-xl overflow-hidden rounded-2xl border border-slate-200 bg-white shadow-2xl dark:border-slate-800 dark:bg-slate-900">
        <div className="flex items-center gap-3 border-b border-slate-100 px-4 py-3.5 dark:border-slate-800">
          <Search className="h-5 w-5 text-slate-400" />
          <input
            autoFocus
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Jump to module or trigger a safety action..."
            className="flex-1 bg-transparent text-sm text-slate-900 placeholder-slate-400 outline-none dark:text-white"
          />
          <button
            onClick={onClose}
            className="rounded-md border border-slate-200 px-1.5 py-0.5 text-[11px] font-semibold text-slate-400 dark:border-slate-700"
          >
            ESC
          </button>
        </div>

        <div className="max-h-80 overflow-y-auto p-2">
          <button
            onClick={() => {
              onClose();
              onQuickReport();
            }}
            className="mb-1 flex w-full items-center gap-3 rounded-xl bg-brand-50 px-3 py-2.5 text-sm font-semibold text-brand-700 transition hover:bg-brand-100 dark:bg-brand-500/15 dark:text-brand-300 dark:hover:bg-brand-500/25"
          >
            <Plus className="h-4 w-4" />
            Quick Action: Report New Incident or Near-Miss
          </button>

          <p className="px-3 pb-1.5 pt-2 text-[10px] font-bold uppercase tracking-wider text-slate-400">
            Modules
          </p>
          {filtered.map((cmd) => {
            const Icon = cmd.icon;
            return (
              <button
                key={cmd.id}
                onClick={() => {
                  onNavigate(cmd.id);
                  onClose();
                }}
                className="flex w-full items-center gap-3 rounded-xl px-3 py-2.5 text-sm font-medium text-slate-700 transition hover:bg-slate-100 dark:text-slate-200 dark:hover:bg-slate-800"
              >
                <Icon className="h-4 w-4 text-slate-400" />
                {cmd.label}
              </button>
            );
          })}
          {filtered.length === 0 && (
            <p className="px-3 py-6 text-center text-sm text-slate-400">
              No matching commands found.
            </p>
          )}
        </div>
      </div>
    </div>
  );
};
