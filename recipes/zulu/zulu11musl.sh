rver="11.92.201-ca-jdk11.0.33.1"
mver="${rver%%.*}"
rname="zulu${mver}musl"
rsha256="07b8b55379f7f0f473696aa89d6faed4445569519e70986df895bc42c7c41847"
if [[ ${karch} =~ aarch64 ]] ; then
  rdir="zulu${rver}-linux_musl_aarch64"
  rsha256="da280ab91813852aede2cc6235ec3a334a73a7b6c2bfa293635b7dc7e30f6514"
fi

. "${cwrecipe}/${rname%${mver}musl}/${rname//${mver}musl/musl}.sh.common"

unset mver

# vim: set ft=bash:
