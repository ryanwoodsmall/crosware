rname="iperf3"
rver="3.22.2"
rdir="iperf-${rver}"
#rfile="${rdir}.tar.gz"
#rurl="https://github.com/esnet/iperf/releases/download/${rver}/${rfile}"
rfile="${rver}.tar.gz"
rurl="https://github.com/esnet/iperf/archive/refs/tags/${rfile}"
rsha256="336c78cdccc3d46665b903e96b785ccda58d4856d8ce1404832711d10ef748fa"
rreqs="make openssl configgit zlib"

. "${cwrecipe}/common.sh"

eval "
function cwconfigure_${rname}() {
  pushd \"\$(cwbdir_${rname})\" &>/dev/null
  sed -i.ORIG 's/-pg//g' src/Makefile.in
  ./configure ${cwconfigureprefix} \
    --enable-static-bin \
      CPPFLAGS=\"\$(echo -I${cwsw}/{${rreqs// /,}}/current/include)\" \
      LDFLAGS=\"\$(echo -L${cwsw}/{${rreqs// /,}}/current/lib) -static -s\" \
      PKG_CONFIG_{LIBDIR,PATH}=\"\$(echo ${cwsw}/{${rreqs// /,}}/current/lib/pkgconfig | tr ' ' ':')\"
  popd &>/dev/null
}
"

eval "
function cwgenprofd_${rname}() {
  echo 'append_path \"${rtdir}/current/bin\"' > "${rprof}"
}
"
