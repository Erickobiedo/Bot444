# Usa a imagem oficial do Node.js
FROM node:20

# Instala dependências do sistema para o SQLite3
RUN apt-get update && apt-get install -y python3 build-essential

# Cria a pasta do app
WORKDIR /app

# Copia os arquivos do projeto
COPY package*.json ./
RUN npm install

# Copia o restante do código
COPY . .

# Comando para rodar o bot
CMD ["node", "index.js"]
