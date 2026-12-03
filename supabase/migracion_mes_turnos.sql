-- Impulse Sport — migración para que Horarios y Trabajo de campo sean por mes
-- Ejecutar UNA SOLA VEZ en el SQL Editor de tu proyecto Supabase ACTUAL
-- (Project → SQL Editor → New query) ANTES de abrir la versión de la página
-- que agrega el selector de mes y "Copiar mes anterior" en Horarios.
-- Los turnos ya cargados quedan asignados al mes en que se corre este script,
-- así no desaparecen de la vista.

alter table horarios add column if not exists mes text;
update horarios set mes = to_char(now(), 'YYYY-MM') where mes is null;
alter table horarios alter column mes set not null;

alter table campo_horarios add column if not exists mes text;
update campo_horarios set mes = to_char(now(), 'YYYY-MM') where mes is null;
alter table campo_horarios alter column mes set not null;
