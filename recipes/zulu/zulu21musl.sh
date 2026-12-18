rver="21.54.201-ca-jdk21.0.13.1"
mver="${rver%%.*}"
rname="zulu${mver}musl"
rsha256="c87d3cb9ea2a809ccf68d2ec9a34318d2549a25447536585f728986a3c42f86f"
if [[ ${karch} =~ aarch64 ]] ; then
  rdir="zulu${rver}-linux_musl_aarch64"
  rsha256="1dc6380e4b150853d5188af750b3e11d9c855faac9f48a2bdfc49b25e6238c97"
fi

. "${cwrecipe}/${rname%${mver}musl}/${rname//${mver}musl/musl}.sh.common"

unset mver

# vim: set ft=bash:
