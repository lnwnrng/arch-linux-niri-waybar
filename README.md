# arch-linux-niri-waybar

## 一些有关niri下waybar的配置文件

### 1. 备份你现有的 waybar

mv ~/.config/waybar ~/.config/waybar.bak
mkdir -p ~/.config/waybar/scripts

### 2. 把上面三个文件分别保存到对应路径

(config.jsonc, style.css, scripts/media.sh)

### 3. 给脚本执行权限

chmod +x ~/.config/waybar/scripts/media.sh

### 4. 装依赖(基本你应该都有了,缺啥装啥)

sudo pacman -S --needed waybar playerctl pavucontrol noto-fonts noto-fonts-cjk wireplumber

### 5. 重启 waybar 看效果

pkill waybar; waybar &