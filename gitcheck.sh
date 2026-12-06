for tag in $(gh release list --limit 100 --json tagName --jq '.[].tagName'); do
  echo "========================================"
  gh release view "$tag"
  echo ""
done