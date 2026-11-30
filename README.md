# Cuidar sin olvidarte de ti · Clínica Haka

Guía digital de autocuidado para personas que cuidan a un familiar con **enfermedad de Alzheimer**.
Es el antiguo portal HAKA (selección de personal), rediseñado como guía clínica. Se mantienen la asistente **Valeria** (Live2D + voz + Gemini), Supabase y el panel con análisis por IA.

## Estructura según la rúbrica

| Apartado | Sección en la web (`id`) | Contenido |
|---|---|---|
| 1. Portada e introducción | `#inicio` | Título, enfermedad elegida, a quién va dirigida, mensaje sobre el impacto del cuidado |
| 2. Autocuidado del cuidador | `#autocuidado` | **Señales de alarma** (semáforo interactivo), **regulación emocional** (respiración guiada 4·4·6, relajación, organización del tiempo, actividades agradables, aislamiento), **límites y red de apoyo** (decir no, autonomía, ficha “¿quién hace qué?”, círculos de apoyo) |
| 3. Cuidado cotidiano | `#cuidado-diario` | Movilización y posturas, higiene y vestido, alimentación y deglución, entorno seguro |
| 4. Situaciones difíciles | `#situaciones` | Modelo ABC (antes-conducta-después), ficha ABC interactiva analizable por Valeria, comunicación calmada, anticipación, redirección y 6 episodios frecuentes |
| 5. Roles | `#roles` | Rol del cuidador y rol del psicólogo, ruta de atención y criterios para pedir ayuda |
| Extra | `#autovaloracion` | Formulario de 6 pasos con la escala de Zarit abreviada (7 ítems) |
| Extra | Panel Psicología | Lista de cuidadores, puntaje Zarit, prioridad y plan de intervención generados por IA |

## IA (Gemini) — solo cambiaron los prompts
- **Valeria (chat):** asistente de acompañamiento al cuidador. Conoce los 5 apartados, valida emociones, analiza fichas ABC, no diagnostica ni da dosis e incluye un protocolo de seguridad para crisis.
- **Panel de psicología:** actúa como psicólogo clínico. Prioriza a los cuidadores (Prioridad Alta / Seguimiento / Estable) y propone un plan según el rol del psicólogo. No se envían teléfono ni correo a la IA.

## Puesta en marcha
1. Abre `index.html` en el navegador o súbelo a cualquier hosting estático (Netlify, Vercel, GitHub Pages).
2. **Base de datos:** en Supabase → SQL Editor, ejecuta `supabase_schema.sql` (crea la tabla `valoraciones_cuidadores`).
   Si la tabla todavía no existe, la web funciona en **modo demostración** y guarda las autovaloraciones en el navegador.
3. Nombre de la clínica, claves y modelo: edita `config.js`.
4. Para PDF/impresión: botón “Descargar en PDF” (muestra todas las pestañas desplegadas).

## Aviso
La guía es orientativa y no sustituye la atención profesional. El panel de psicología no tiene inicio de sesión (igual que el proyecto original). Para datos reales de pacientes, agrega autenticación y restringe las políticas de Supabase.
