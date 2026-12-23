# RUN: %fish %s
_tide_parent_dirs

function _blood
    _tide_decolor (_tide_item_blood)
end

set -lx tide_blood_icon blood
set -lx tide_blood_bg_color red
set -lx tide_blood_color black

set -l bloodDir (mktemp -d)
cd $bloodDir

_blood # CHECK:

touch package.blood
_blood # CHECK: blood

mkdir nested
cd nested
_blood # CHECK: blood

cd $bloodDir
command rm package.blood
mkdir .blood
_blood # CHECK: blood

command rm -r .blood
touch workspace.blood
_blood # CHECK: blood

command rm -r $bloodDir
