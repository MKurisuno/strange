# Lubuntu
   ./autogen.sh
   ./configure --prefix $HOME/.local \
           --with-tree-sitter \
           --with-xwidgets \
           --with-native-compilation=aot \
           --with-imagemagick \
           --with-x --with-x-toolkit=gtk3 --with-rsvg


sudo apt update

sudo apt install build-essential autoconf automake texinfo \
  libgtk-3-dev libwebkit2gtk-4.1-dev \
  libx11-dev libxpm-dev libxft-dev \
  libjpeg-dev libpng-dev libtiff-dev libgif-dev \
  libgnutls28-dev libtree-sitter-dev \
  libgccjit-*-dev \
  libmagickwand-dev librsvg2-dev


libgccjit-*-dev はそのままでは apt の指定に使えないので、利用可能な版を確認して、たとえば libgccjit-13-dev のように実在するパッケージ名に置き換えてください。

apt search '^libgccjit-[0-9]+-dev$'

その他の対応は

--with-tree-sitter：libtree-sitter-dev
--with-xwidgets：GTK 3 と WebKitGTK の開発パッケージ。Ubuntu/Lubuntuの版によって WebKitGTK のパッケージ名が libwebkit2gtk-4.0-dev または libwebkit2gtk-4.1-dev など異なります。上の指定が見つからなければ apt search libwebkit2gtk で確認してください。
--with-native-compilation=aot：GCC と対応する libgccjit 開発パッケージ。GCCと版を合わせるのが重要です。
--with-imagemagick：ImageMagickの開発ライブラリ。パッケージ構成はLubuntuのリリースによって異なることがあります。
--with-rsvg：librsvg2-dev
--with-x --with-x-toolkit=gtk3：X11とGTK 3の開発パッケージ
