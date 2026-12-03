-- =====================================================================
--  Horarios de las ofertas y disponibilidad de los empleados de prueba.
--
--  Las seeds de 01/04 dejaban horario_descripcion en NULL y solo 2 de los
--  empleados con disponibilidad, asi que el buscador no pintaba la franja
--  de la semana ni el filtro por dias encontraba nada.
--
--  Idempotente y no pisa lo editado: solo llena horarios vacios y solo da
--  disponibilidad a perfiles de prueba que no tienen ninguna.
--  Formato del horario: el que valida el MID, "Lun, Mie · 08:00 a 12:00".
-- =====================================================================

UPDATE empleo.ofertas o
SET horario_descripcion = h.horario, actualizado_en = now()
FROM (VALUES
    ('Aseo apartamento Laureles',                'Mie · 08:00 a 13:00'),
    ('Limpieza profunda casa Envigado',          'Sab · 08:00 a 17:00'),
    ('Asistente de hogar tiempo completo',       'Lun, Mar, Mie, Jue, Vie · 07:00 a 16:00'),
    ('Aseo semanal apartamento Centro',          'Vie · 08:00 a 12:00'),
    ('Empleada interna finca La Palmera',        'Lun, Mar, Mie, Jue, Vie, Sab · 06:00 a 18:00'),
    ('Ninera medio tiempo dos ninos',            'Lun, Mar, Mie, Jue, Vie · 13:00 a 18:00'),
    ('Jardinero quincenal casa con piscina',     'Sab · 07:00 a 15:00'),
    ('Aseo profundo oficina contable',           'Sab, Dom · 08:00 a 14:00'),
    ('Cocinera almuerzos lunes a viernes',       'Lun, Mar, Mie, Jue, Vie · 09:00 a 14:00'),
    ('Cuidado adulto mayor fin de semana',       'Sab, Dom · 07:00 a 19:00'),
    ('Todero para mantenimiento mensual',        'Sab · 08:00 a 16:00'),
    ('Empleada por dias tres veces a la semana', 'Lun, Mie, Vie · 08:00 a 16:00'),
    ('Planchado y organizacion de ropa',         'Mar, Jue · 14:00 a 18:00'),
    ('Limpieza post-obra apartamento nuevo',     'Lun, Mar · 07:00 a 17:00'),
    ('Fumigacion y control de plagas jardin',    'Jue · 07:00 a 12:00')
) AS h(titulo, horario)
WHERE o.titulo = h.titulo AND coalesce(trim(o.horario_descripcion), '') = '';

-- id_usuarios de los empleados de prueba (5-12); dia 1=lun..7=dom; turno 1=manana 2=tarde 4=completo.
INSERT INTO empleo.disponibilidad_empleado
    (id_perfiles_empleado, id_dia_semana, id_turno, hora_inicio, hora_fin)
SELECT p.id_perfiles_empleado, d.dia, d.turno, d.ini, d.fin
FROM (VALUES
    (5,  1, 1, '07:00', '12:00'), (5,  3, 1, '07:00', '12:00'), (5,  5, 1, '07:00', '12:00'),
    (6,  2, 4, '08:00', '17:00'), (6,  4, 4, '08:00', '17:00'),
    (7,  1, 2, '13:00', '18:00'), (7,  2, 2, '13:00', '18:00'), (7,  3, 2, '13:00', '18:00'),
    (8,  6, 4, '07:00', '15:00'), (8,  7, 1, '07:00', '12:00'),
    (9,  1, 4, '08:00', '16:00'), (9,  2, 4, '08:00', '16:00'), (9,  3, 4, '08:00', '16:00'),
    (9,  4, 4, '08:00', '16:00'), (9,  5, 4, '08:00', '16:00'),
    (10, 6, 4, '08:00', '17:00'), (10, 7, 4, '08:00', '17:00'),
    (11, 2, 1, '06:00', '12:00'), (11, 4, 1, '06:00', '12:00'), (11, 6, 1, '06:00', '12:00'),
    (12, 1, 2, '14:00', '18:00'), (12, 5, 2, '14:00', '18:00')
) AS d(id_usuarios, dia, turno, ini, fin)
JOIN empleo.perfiles_empleado p ON p.id_usuarios = d.id_usuarios
WHERE NOT EXISTS (
    SELECT 1 FROM empleo.disponibilidad_empleado x
    WHERE x.id_perfiles_empleado = p.id_perfiles_empleado
)
ON CONFLICT DO NOTHING;
