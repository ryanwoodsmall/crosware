rver="8.98.0.201-ca-jdk8.0.514"
mver="${rver%%.*}"
rname="zulu${mver}musl"
rsha256="ac0b64fdacaf23a95bcf0a370f9f7ec4be4b05f126327f4ae27bd4025ee376b9"
if [[ ${karch} =~ aarch64 ]] ; then
  rdir="zulu${rver}-linux_musl_aarch64"
  rsha256="333f5f675ad86f69608ff68928cce2eb3292f66a5ae05ff00d800494b9de00ba"
fi

. "${cwrecipe}/${rname%${mver}musl}/${rname//${mver}musl/musl}.sh.common"

unset mver

# vim: set ft=bash:
