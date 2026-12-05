typeset -U path PATH

export EDITOR='vim'
export LIBVA_DRIVER_NAME='i965'

export ANDROID_HOME="$HOME/android/Sdk"

export NNN_FIFO='/tmp/nnn.fifo'
export NNN_PREVIEWIMGPROG='ueberzug'
export NNN_TERMINAL='st'
export NNN_PLUG='p:preview-tui;m:nmount;i:imgview;'

# PATH, highest priority first
path=(
    "$HOME/.local/bin"
    /usr/lib/jvm/openjdk17/bin
    "$ANDROID_HOME/platform-tools"
    "$ANDROID_HOME/cmdline-tools/latest/bin"
    $path
)
export PATH
