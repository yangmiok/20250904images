#!/bin/bash
# 将每个类型文件夹下的图片重命名为 1.jpg、2.jpg、3.jpg…

# 类型文件夹数组
types=("御姐型" "淑女型" "邻家型" "女王型" "萝莉型" "元气型" "冷艳型" "文艺型")

base_dir="images"

for type in "${types[@]}"; do
  folder="$base_dir/$type"

  if [ ! -d "$folder" ]; then
    echo "⚠️ 跳过：$folder 不存在"
    continue
  fi

  echo "🧩 正在重命名文件夹：$folder"

  # 临时存放重命名文件，避免命名冲突
  tmp_dir="$folder/tmp_rename"
  mkdir -p "$tmp_dir"

  index=1

  # 遍历支持的图片格式（jpg/png/jpeg/webp等）
  for img in "$folder"/*.{jpg,jpeg,png,webp,JPG,PNG,JPEG,WEBP}; do
    [ -e "$img" ] || continue  # 跳过不存在的匹配
    new_name="$tmp_dir/$index.jpg"
    cp "$img" "$new_name"
    ((index++))
  done

  # 删除旧文件，移动新文件回来
  rm -f "$folder"/*.{jpg,jpeg,png,webp,JPG,PNG,JPEG,WEBP}
  mv "$tmp_dir"/* "$folder"/
  rmdir "$tmp_dir"

  echo "✅ $folder 重命名完成，共 $((index-1)) 张图片"
done

echo "🎉 所有类型文件夹图片重命名完成！"
