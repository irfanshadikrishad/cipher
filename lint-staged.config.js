export default {
  // TypeScript: fix lint issues first, then format
  '*.ts': ['eslint --fix --no-warn-ignored', 'prettier --write'],
  // Everything else Prettier understands
  '!(*.ts)': 'prettier --write --ignore-unknown',
}
