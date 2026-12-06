#!/bin/bash

echo "=== GitHub Release Creator ==="
echo

read -r -p "タグ名: " TAG
read -r -p "タイトル: " TITLE

echo
echo "ノートの内容を入力してください。"
echo "入力終了は Ctrl+D です。"
echo

NOTES=$(cat)

echo
echo "=== Release Preview ==="
echo "Tag: $TAG"
echo "Title: $TITLE"
echo
echo "$NOTES"
echo

read -r -p "この内容でReleaseを作成しますか？ (y/N): " CONFIRM

if [[ "$CONFIRM" != "y" && "$CONFIRM" != "Y" ]]; then
    echo "キャンセルしました。"
    exit 0
fi

gh release create "$TAG" \
    Web/Offline.html \
    --title "$TITLE" \
    --notes "$NOTES"

if [ $? -eq 0 ]; then
    echo
    echo "Release successfully created!"
else
    echo
    echo "Release creation failed."
    exit 1
fi
gh release view --json assets --jq '.assets[] | select(.name == "Offline.html") | .url'
