FROM node:22-alpine
# Usa como base la imagen oficial de Node.js, versión 22, en su variante alpine .

ENV PORT=4000
# Define la variable de entorno PORT con el valor 4000.
# Esto permite que la aplicación sepa en qué puerto ver.

WORKDIR /usr/src/app
# Establece el directorio de trabajo dentro del contenedor.
# todos los comandos se ejecutan en /usr/src/app

# Install dependencies
COPY package.json /usr/src/app/
# Copia el archivo package.json (con las dependencias del proyecto) al directorio de trabajo.
RUN npm install
# Ejecuta "npm install" para instalar las dependencias listadas en package.json.

# Copy source
COPY server.js /usr/src/app

# Copia el archivo package.json (con las dependencias del proyecto) al directorio de trabajo..

EXPOSE $PORT
CMD [ "npm", "start" ]


