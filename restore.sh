#!/usr/bin/env bash
#
# restore.sh — 将 parts/ 下的分卷还原为完整的 resbench-v1.0.0.rar 并校验完整性
# 用法：在仓库根目录执行  bash restore.sh
#
set -euo pipefail

OUT="resbench-v1.0.0.rar"
PARTS_GLOB="parts/${OUT}.part"

cd "$(dirname "$0")"

if ! ls ${PARTS_GLOB}* >/dev/null 2>&1; then
  echo "❌ 未在 parts/ 目录下找到分卷文件，请确认已完整克隆/下载仓库。" >&2
  exit 1
fi

echo "==> 合并分卷为 ${OUT} ..."
# 分卷后缀 aa,ab,ac... 按字典序即为正确顺序
cat ${PARTS_GLOB}* > "${OUT}"

echo "==> 校验 SHA-256 ..."
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c "${OUT}.sha256"
elif command -v shasum >/dev/null 2>&1; then
  shasum -a 256 -c "${OUT}.sha256"
else
  echo "⚠️  未找到 sha256sum / shasum，跳过校验（文件已合并，但无法验证完整性）。"
fi

echo "✅ 完成：已生成 ${OUT}"
echo "   解压：unrar x ${OUT}   （或用 The Unarchiver / 7-Zip / WinRAR）"
