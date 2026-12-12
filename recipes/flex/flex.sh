rname="flex"
rver="2.6.17"
rdir="${rname}-${rver}"
rfile="${rdir}.tar.gz"
rurl="https://github.com/westes/flex/releases/download/v${rver}/${rfile}"
rsha256="03380904da4c3e8125b0f745ad2f18091a8674ea9b28b2425f397515f4649a35"
rreqs="make m4 configgit"

. "${cwrecipe}/common.sh"


eval "
function cwmakeinstall_${rname}() {
  pushd \"${rbdir}\" &>/dev/null
  make install
  ln -sf \"${rname}\" \"${ridir}/bin/lex\"
  ln -sf \"${rname}++\" \"${ridir}/bin/lex++\"
  popd &>/dev/null
}
"

eval "
function cwgenprofd_${rname}() {
  echo 'append_path \"${rtdir}/current/bin\"' > \"${rprof}\"
  echo 'append_ldflags \"-L${rtdir}/current/lib\"' >> \"${rprof}\"
  echo 'append_cppflags \"-I${rtdir}/current/include\"' >> \"${rprof}\"
}
"
