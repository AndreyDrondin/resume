# Резюме — Дрондин Андрей Юрьевич

**ФИО:** Дрондин Андрей Юрьевич
**Группа:** 251

Резюме на LaTeX, собираемое в PDF через Docker и проверяемое в CI (GitHub Actions).

## Сборка и запуск локально

```bash
docker build --tag resume-builder -f Dockerfile .
docker run --name resume-container resume-builder
docker cp resume-container:/resume/CV/main.pdf ./resume.pdf
```

После этого `resume.pdf` появится в текущей директории.