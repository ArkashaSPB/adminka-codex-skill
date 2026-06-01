#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat << 'USAGE'
Usage:
  scaffold_from_prices.sh --repo-root <path> --module <pluralLowerCamel> --entity <SingularPascal> [--entity-plural <PluralPascal>]

Example:
  scaffold_from_prices.sh --repo-root /path/to/adminka --module products --entity Product --entity-plural Products
USAGE
}

repo_root=""
module=""
entity=""
entity_plural=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --repo-root)
      repo_root="${2:-}"
      shift 2
      ;;
    --module)
      module="${2:-}"
      shift 2
      ;;
    --entity)
      entity="${2:-}"
      shift 2
      ;;
    --entity-plural)
      entity_plural="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ -z "$repo_root" || -z "$module" || -z "$entity" ]]; then
  usage
  exit 1
fi

if [[ -z "$entity_plural" ]]; then
  entity_plural="$(tr '[:lower:]' '[:upper:]' <<< "${module:0:1}")${module:1}"
fi

if ! [[ "$module" =~ ^[a-z][a-zA-Z0-9]*$ ]]; then
  echo "--module must be lowerCamelCase/plural without dashes. Example: prices or priceGroups" >&2
  exit 1
fi

if ! [[ "$entity" =~ ^[A-Z][a-zA-Z0-9]*$ ]]; then
  echo "--entity must be PascalCase. Example: PriceGroup" >&2
  exit 1
fi

if ! [[ "$entity_plural" =~ ^[A-Z][a-zA-Z0-9]*$ ]]; then
  echo "--entity-plural must be PascalCase. Example: PriceGroups" >&2
  exit 1
fi

src_dir="$repo_root/admin/resources/js/modules/prices"
dst_dir="$repo_root/admin/resources/js/modules/$module"

if [[ ! -d "$src_dir" ]]; then
  echo "Source module not found: $src_dir" >&2
  exit 1
fi

if [[ -e "$dst_dir" ]]; then
  echo "Target module already exists: $dst_dir" >&2
  exit 1
fi

cp -R "$src_dir" "$dst_dir"

# Rename files matching the Price/Prices naming pattern.
if [[ -f "$dst_dir/pages/PriceEditPage.tsx" ]]; then
  mv "$dst_dir/pages/PriceEditPage.tsx" "$dst_dir/pages/${entity}EditPage.tsx"
fi
if [[ -f "$dst_dir/pages/PriceEditPage.module.css" ]]; then
  mv "$dst_dir/pages/PriceEditPage.module.css" "$dst_dir/pages/${entity}EditPage.module.css"
fi
if [[ -f "$dst_dir/pages/PricesListPage.tsx" ]]; then
  mv "$dst_dir/pages/PricesListPage.tsx" "$dst_dir/pages/${entity_plural}ListPage.tsx"
fi
if [[ -f "$dst_dir/pages/PricesListPage.module.css" ]]; then
  mv "$dst_dir/pages/PricesListPage.module.css" "$dst_dir/pages/${entity_plural}ListPage.module.css"
fi

entity_lc="$(tr '[:upper:]' '[:lower:]' <<< "${entity:0:1}")${entity:1}"

# Replace tokens in file names and content.
while IFS= read -r -d '' file; do
  perl -0pi -e "s/Prices/${entity_plural}/g; s/Price/${entity}/g; s/prices/${module}/g; s/price/${entity_lc}/g" "$file"
done < <(find "$dst_dir" -type f -print0)

echo "Scaffold complete: $dst_dir"
echo "Next: follow references/wiring-checklist.md"
