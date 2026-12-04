FROM node:24-slim

ENV PORT=80
ENV NEXT_TELEMETRY_DISABLED=1

WORKDIR /usr/src/app

# Install dependencies from the lockfile
COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile

# Copy source files and build
COPY . .
RUN yarn build

EXPOSE 80

# Run the production server
CMD ["yarn", "start"]
