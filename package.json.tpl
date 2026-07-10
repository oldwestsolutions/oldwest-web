{
  "name": "@oldwest/{{REPO_NAME}}",
  "version": "0.1.0",
  "description": "{{REPO_DESCRIPTION}}",
  "license": "Apache-2.0",
  "repository": {
    "type": "git",
    "url": "https://github.com/{{ORG_SLUG}}/{{REPO_NAME}}.git"
  },
  "homepage": "https://github.com/{{ORG_SLUG}}/{{REPO_NAME}}#readme",
  "bugs": {
    "url": "https://github.com/{{ORG_SLUG}}/{{REPO_NAME}}/issues"
  },
  "engines": {
    "node": ">=22.0.0"
  },
  "scripts": {
    "build": "tsc -p tsconfig.json",
    "dev": "tsx watch src/index.ts",
    "lint": "eslint .",
    "format": "prettier --write .",
    "format:check": "prettier --check .",
    "test": "vitest run",
    "test:watch": "vitest",
    "typecheck": "tsc --noEmit"
  },
  "keywords": ["oldwest", "open-source", "community"]
}
