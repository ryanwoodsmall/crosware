rver="25.38.201-ca-jdk25.0.5.1"
mver="${rver%%.*}"
rname="zulu${mver}musl"
rsha256="62e947b17d1191c1ab094f91e8487d1a12387f3dc8cedceff29c4c7989a66561"
if [[ ${karch} =~ aarch64 ]] ; then
  rdir="zulu${rver}-linux_musl_aarch64"
  rsha256="0d6134ff74396b7776972686e3e848e420ff2cdf06b08560b51b84b3ca26af07"
fi

. "${cwrecipe}/${rname%${mver}musl}/${rname//${mver}musl/musl}.sh.common"

unset mver

# vim: set ft=bash:
