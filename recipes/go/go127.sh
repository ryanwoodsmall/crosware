rname="go127"
rver="1.27.5"
rdate="20261216"
if [[ ${karch} =~ ^i.86$ ]] ; then
  rdir="go${rver}-386"
  rsha256="42d331d467ef92e19e6df1ef456c3985223947401ea17a8c7cbc891e66d3e348"
elif [[ ${karch} =~ ^x86_64$ ]] ; then
  rdir="go${rver}-amd64"
  rsha256="31e2d2aeb45619cac71964e15da3728de9a4bc6b7c0fc52a84fb64f7d029c84e"
elif [[ ${karch} =~ ^arm ]] ; then
  rdir="go${rver}-arm"
  rsha256="e9753f4793a17aca90f00fe68586e43bfd59ec805cd1f15e81b67aba74fc9b3a"
elif [[ ${karch} =~ ^aarch64 ]] ; then
  rdir="go${rver}-arm64"
  rsha256="7b5344ff5c76c394cc0d9818190ca323f4ac53ad235e98bd14fe6f87289dfd2c"
elif [[ ${karch} =~ ^riscv64 ]] ; then
  rdir="go${rver}-riscv64"
  rsha256="4f16099d419ab931c48b915077ee247d1de3b64cc26555fa5e58fcc9792d230f"
fi
rfile="${rdir}.tar.xz"
rurl="https://github.com/ryanwoodsmall/go-misc/releases/download/${rdate}-go${rver}/${rfile}"

. "${cwrecipe}/go/go.sh.common"

# vim: set ft=bash:
