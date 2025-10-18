# Laboratorio 5 - Structurizr DSL

Este repositorio contiene una serie de ejercicios modelados con Structurizr DSL, organizados por carpeta dentro del directorio `workspace/`.

## 📁 Estructura del repositorio

```
.
├── README.md
├── structurizr-lite.war  # No versionado, se descarga por separado
└── workspace/
    ├── ejercicio1/
    ├── ejercicio2/
    ├── ejercicio3/
    ├── ejercicio4/
    └── workspace.json
```

Cada carpeta de ejercicio contiene:

- `workspace.dsl`: archivo fuente con el modelo estructural.
- `workspace.json`: archivo generado automáticamente (no versionado).
- `.structurizr/`: carpeta oculta con artefactos temporales.

---

## ▶️ Cómo visualizar los modelos

Para visualizar un modelo en Structurizr Lite, ejecuta el siguiente comando desde la raíz del repositorio:

```bash
java -jar structurizr-lite.war workspace/ejercicioX/
```

Reemplaza `ejercicioX` por el número del ejercicio que deseas abrir.

Ejemplo:

```bash
java -jar structurizr-lite.war workspace/ejercicio4/
```

Esto abrirá Structurizr Lite en tu navegador, mostrando el modelo definido en `workspace.dsl`.

---

## 📦 Cómo obtener Structurizr Lite

El archivo `structurizr-lite.war` **no está incluido en este repositorio**. Puedes descargarlo fácilmente desde el sitio oficial:

1. Visita: [https://github.com/structurizr/structurizr-lite](https://github.com/structurizr/structurizr-lite)
2. Ve a la sección **Releases**.
3. Descarga el archivo `structurizr-lite.war` más reciente.
4. Colócalo en la raíz del repositorio.

---

## 🧼 Archivos ignorados

Este repositorio incluye un `.gitignore` que excluye:

- Archivos generados (`workspace.json`)
- Carpetas ocultas `.structurizr`
- El archivo `structurizr-lite.war`

---

## 📚 Requisitos

- Java 8 o superior
- Navegador web moderno

---

## ✍️ Fabricio Balarezo

Este laboratorio fue diseñado para practicar modelado arquitectónico con Structurizr DSL en un entorno reproducible.
