
# Sistema de Gestión y Seguimiento de Hacienda Bovina

## 1. Presentación del proyecto

Proyecto desarrollado en el marco de la Práctica Profesionalizante de la Tecnicatura Superior en Programación, bajo la modalidad de Voluntariado Autogestionado.

El sistema está destinado al registro, control y seguimiento de la hacienda bovina de un establecimiento agropecuario dedicado a la producción lechera, la cría y el engorde de animales.

## 2. Problemática identificada

Actualmente, gran parte de la información del establecimiento se registra de manera manual y en diferentes soportes, lo que dificulta su organización, actualización y consulta.

A partir de esta necesidad, se propone desarrollar un sistema que permita centralizar la información y facilitar el seguimiento de los animales mediante su número de caravana.

## 3. Objetivo general

Desarrollar un sistema informático de uso interno que facilite el registro, la organización y la consulta de información relacionada con la hacienda bovina del establecimiento.

## 4. Objetivos específicos

- Centralizar la información de los animales.
- Facilitar su identificación mediante el número de caravana.
- Organizar los registros reproductivos y de nacimientos.
- Registrar las intervenciones sanitarias.
- Facilitar el seguimiento de los animales destinados al engorde.
- Agilizar la consulta de información.
- Diseñar una interfaz sencilla, intuitiva y adaptable a diferentes dispositivos.

## 5. Módulos del sistema

| Módulo | Descripción |
| --- | --- |
| Inicio | Presentación y acceso a los módulos del sistema. |
| Animales | Registro e identificación de los animales. |
| Reproducción | Registro de servicios, tactos y resultados reproductivos. |
| Nacimientos | Registro de nacimientos e identificación de las crías. |
| Sanidad | Registro de vacunaciones, tratamientos y controles sanitarios. |
| Engorde | Seguimiento de los animales destinados al feedlot. |
| Consultas | Consulta de información mediante el número de caravana. |

## 6. Tecnologías y herramientas utilizadas

- HTML5: estructura y contenido de las páginas.
- CSS3: diseño y presentación visual.
- Flexbox: organización y alineación de elementos.
- CSS Grid: distribución de tarjetas y campos de formularios.
- Media Queries: adaptación a diferentes tamaños de pantalla.
- PostgreSQL: diseño y creación de la base de datos.
- pgAdmin 4: administración de la base de datos.
- Visual Studio Code: editor de código.
- Live Server: visualización local del sitio web.
- Git: control de versiones.
- GitHub: almacenamiento del repositorio remoto.


## 7. Estructura actual del proyecto

    registro-control-hacienda/
    ├── base-de-datos/
    │   └── estructura_hacienda.sql
    ├── documentacion/
    │   └── DER.pdf
    ├── index.html
    ├── animales.html
    ├── reproduccion.html
    ├── nacimientos.html
    ├── sanidad.html
    ├── engorde.html
    ├── consultas.html
    ├── styles.css
    ├── logo1.png
    └── README.md


## 8. Instrucciones de ejecución

1. Descargar o clonar el repositorio.
2. Abrir la carpeta del proyecto en Visual Studio Code.
3. Instalar la extensión Live Server, en caso de no tenerla.
4. Abrir el archivo index.html.
5. Seleccionar la opción Open with Live Server.
6. Navegar por los diferentes módulos del sistema.

## 9. Estado actual del proyecto

El proyecto se encuentra en etapa de desarrollo.

Hasta el momento se ha trabajado en:

- Relevamiento de necesidades del establecimiento.
- Definición de requisitos.
- Diseño de la base de datos.
- Elaboración de la interfaz web.
- Desarrollo de formularios y tablas.
- Navegación entre los diferentes módulos.
- Diseño adaptable a diferentes dispositivos.
- Implementación del control de versiones.

La interfaz corresponde a una versión piloto desarrollada en HTML y CSS. Los registros que se visualizan son datos de ejemplo.

Actualmente, la interfaz no se encuentra conectada a la base de datos, por lo que las operaciones de registro, modificación, eliminación y consulta de información todavía no realizan un almacenamiento efectivo de los datos.

## 10. Próximas etapas

- Desarrollo de la lógica del sistema.
- Conexión de la interfaz con PostgreSQL.
- Implementación de las operaciones de registro, modificación, eliminación y consulta.
- Validación de datos.
- Pruebas de funcionamiento.

## 11. Finalidad del proyecto

El sistema está destinado al uso interno del establecimiento agropecuario, con el propósito de mejorar la organización de la información y facilitar las tareas de gestión y seguimiento de la hacienda bovina.
