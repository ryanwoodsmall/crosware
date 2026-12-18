rver="17.70.201-ca-jdk17.0.21.1"
mver="${rver%%.*}"
rname="zulu${mver}musl"
rsha256="5bea32a0b3725263dd2096abca435314df9106071960a242da8042375722684b"
if [[ ${karch} =~ aarch64 ]] ; then
  rdir="zulu${rver}-linux_musl_aarch64"
  rsha256="b7267f3c80b50f7b8de1c07014a9b5f3116e467dc0269440c3bb6eb44178504d"
fi

. "${cwrecipe}/${rname%${mver}musl}/${rname//${mver}musl/musl}.sh.common"

unset mver

# vim: set ft=bash:
