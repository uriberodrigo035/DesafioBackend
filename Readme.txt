Ejecución de Pruebas:
Este proyecto utiliza Karate para la ejecución de pruebas automatizadas. A continuación, se detallan los pasos y comandos necesarios para ejecutar los diferentes escenarios de prueba.

Pasos para la ejecución
Abrir el proyecto en IntelliJ IDEA.
Desde la terminal, ejecutar el comando correspondiente al endpoint que se desea probar:

Ejecución por funcionalidad
Actualizar:
mvn test "-Dkarate.options=--tags @featureActualizar"

Buscar:
mvn test "-Dkarate.options=--tags @featureBuscar"

Eliminar:
mvn test "-Dkarate.options=--tags @featureEliminar"

Listar:
mvn test "-Dkarate.options=--tags @featureListar"

Registrar:
mvn test "-Dkarate.options=--tags @featureRegistrar"

Prueba integral del ciclo de vida
Se ha implementado una prueba integral que cubre el ciclo de vida completo del objeto (creación, actualización, búsqueda, eliminación y verificación).
Puede ejecutarse con el siguiente comando:
mvn test "-Dkarate.options=--tags @featureTest1"

Ejecución del limpiador
Para facilitar el testing rápido, se ha agregado un limpiador que permite restablecer el entorno de pruebas.
Este se ejecuta mediante:
mvn test "-Dkarate.options=--tags @Limpiador"