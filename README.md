# caferia_app

Actúa como un arquitecto de software y desarrollador senior especializado en aplicaciones móviles para negocios, cafeterías y restaurantes.

Necesito diseñar y desarrollar una aplicación móvil en Flutter para una cafetería, cuyo objetivo principal es llevar el control de ventas, gastos e insumos de forma rápida, confiable y sin depender del internet para operar.

La app debe seguir un enfoque OFFLINE-FIRST, usando SQLite como base de datos local para registrar toda la información de forma inmediata, y Supabase como backend en la nube únicamente para autenticación, sincronización entre dispositivos y respaldo de datos.

La aplicación será usada en varios teléfonos al mismo tiempo, todos iniciando sesión con el MISMO usuario (una cuenta representa una cafetería). Todos los dispositivos deben ver exactamente la misma información una vez sincronizados.

El registro de ventas debe ser extremadamente rápido (tipo calculadora o POS), sin formularios largos ni dependencia de conexión.

Tecnologías obligatorias:

- Frontend: Flutter
- Base de datos local: SQLite (sqflite)
- Backend: Supabase
- Autenticación: Supabase Auth (email + contraseña)
- Sincronización: Manual + automática cuando haya conexión
- Arquitectura recomendada: Clean Architecture o MVVM
- Manejo de estado: Riverpod o Provider

Dependencias Flutter sugeridas:

- sqflite
- path
- supabase_flutter
- connectivity_plus

Regla fundamental del sistema:

1. TODA acción (ventas, gastos, insumos) se guarda primero en SQLite.
2. La app NUNCA espera respuesta de internet para registrar una venta.
3. Cada registro debe tener un campo sync_status (PENDIENTE | SINCRONIZADO).
4. Cuando hay conexión:
   - Se suben los registros pendientes a Supabase.
   - Se descargan registros nuevos desde Supabase.
5. Al confirmarse la sincronización, el registro local se marca como SINCRONIZADO.

La sincronización debe ser transparente para el usuario.

La app debe usar Supabase Auth con las siguientes reglas:

- Un usuario representa una cafetería.
- El mismo usuario puede iniciar sesión en múltiples dispositivos.
- La sesión debe mantenerse activa (login solo una vez por dispositivo).
- El token de sesión debe guardarse localmente de forma segura.

Seguridad en Supabase:

- Activar Row Level Security (RLS) en todas las tablas.
- Cada tabla debe tener el campo user_id.
- Las políticas RLS deben permitir acceso SOLO a filas donde:
  user_id = auth.uid()

Esto garantiza que:

- Un mismo usuario vea los mismos datos en todos sus dispositivos.
- Otros usuarios (otras cafeterías) NO puedan ver esos datos.

Al instalar la app por primera vez, se debe crear la base de datos SQLite y cargar automáticamente los productos por defecto.

Categoría: COMIDAS

- Bolón – 1.25
- Bolón mixto – 1.50
- Empanada de viento – 0.50
- Huma – 0.80
- Tamal – 1.00
- Empapizza – 1.50
- Tigrillo – 3.50
- Motepillo – 2.40
- Empanada de verde – 0.75
- Quimbolito – 0.75
- Empanada pizza – 1.50
- Huevo frito – 0.35

Categoría: BEBIDAS

- Café – 0.70
- Morocho – 1.00
- Chocolate – 1.25
- Café con leche – 1.25
- Jugo – 1.00
- Batido – 1.50
- Agua aromática – 0.60

El sistema debe permitir CRUD completo de productos:

- Crear
- Editar
- Desactivar
- Eliminar

Requerimientos funcionales:

1. Autenticación

- Registro e inicio de sesión con Supabase Auth
- Sesión persistente

2. Ventas

- Selección rápida de productos
- Cálculo automático del total
- Registro de fecha, hora y usuario
- Guardado inmediato en SQLite
- Sincronización posterior

3. Gastos

- Registro de gastos fijos y variables
- Categorías de gasto
- CRUD completo

4. Insumos

- Registro de compras de insumos
- Cantidad, unidad y costo
- Contabilizados como gasto

5. Reportes

- Balance diario
- Balance mensual
- Total ingresos
- Total gastos
- Ganancia neta
- Filtros por fecha y categoría

Requerimientos no funcionales:

- La app debe funcionar completamente sin internet.
- El registro de una venta no debe tardar más de 2 segundos.
- La interfaz debe ser simple y usable con una mano.
- Los datos deben persistir aunque la app se cierre.
- El sistema debe permitir futuras ampliaciones sin pérdida de datos.

Resultado esperado:

- Aplicación Flutter funcional y optimizada
- Base de datos local SQLite bien estructurada
- Sincronización confiable con Supabase
- Uso en múltiples dispositivos con un solo usuario
- Control financiero completo de la cafetería
- Código limpio, escalable y documentado
