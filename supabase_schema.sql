-- Tabla para las autovaloraciones de cuidadores (Clínica Haka)
-- Ejecuta este script en Supabase → SQL Editor → New query → Run.

create extension if not exists "pgcrypto";

create table if not exists public.valoraciones_cuidadores (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),

  -- Consentimiento y datos del cuidador
  acepta_terminos boolean not null default false,
  nombre_cuidador text not null,
  edad_cuidador int,
  parentesco text,
  telefono text,
  email text,
  ciudad text,

  -- Persona cuidada y contexto del cuidado
  iniciales_persona text,
  edad_persona int,
  etapa_enfermedad text,
  tiempo_cuidando text,
  horas_diarias text,
  convive boolean,
  apoyos text[] default '{}',

  -- Escala de Zarit abreviada (7 ítems, 1-5)
  zarit_respuestas int[] default '{}',
  zarit_total int,

  -- Señales y situaciones
  senales_alarma text[] default '{}',
  situaciones_frecuentes text[] default '{}',
  situacion_abc text,
  necesidad_principal text,
  desea_apoyo text,
  horario_contacto text,
  comentarios text,

  -- Resultado del análisis con IA (panel de psicología)
  ia_evaluado boolean default false,
  ia_puntaje int,
  ia_clasificacion text,
  ia_analisis_resumen text,
  ia_plan_intervencion text,
  ia_alertas text
);

alter table public.valoraciones_cuidadores enable row level security;

-- Políticas de DEMOSTRACIÓN (igual que el proyecto original: acceso con la clave pública).
-- Para uso real con pacientes, protege SELECT/UPDATE con autenticación del personal.
drop policy if exists "insert publico" on public.valoraciones_cuidadores;
drop policy if exists "lectura demo" on public.valoraciones_cuidadores;
drop policy if exists "actualizacion demo" on public.valoraciones_cuidadores;

create policy "insert publico" on public.valoraciones_cuidadores
  for insert to anon, authenticated with check (true);

create policy "lectura demo" on public.valoraciones_cuidadores
  for select to anon, authenticated using (true);

create policy "actualizacion demo" on public.valoraciones_cuidadores
  for update to anon, authenticated using (true) with check (true);
