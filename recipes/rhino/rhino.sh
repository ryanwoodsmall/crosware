#
# XXX - do this with maven/gradle/ivy/..., good lord
# XXX - or xmllint/xmlstarlet like nashorn
#
rname="rhino"
rver="1.9.3"
rdir="${rname}-${rver}"
rfile="${rname}-all-${rver}.jar"
rburl="https://repo.maven.apache.org/maven2/org/mozilla"
rurl="${rburl}/rhino-all/${rver}/${rfile}"
rsha256="fake"
rreqs="rlwrap"
rdeplist="rhino-all rhino rhino-engine rhino-tools rhino-xml"

. "${cwrecipe}/common.sh"

cwstubfunc "cwextract_${rname}"
cwstubfunc "cwconfigure_${rname}"
cwstubfunc "cwmake_${rname}"

eval "
function cwfetch_${rname}() {
  local dep f dlf u us
  for dep in ${rdeplist} ; do
    f=\"\${dep}-\$(cwver_${rname}).jar\"
    dlf=\"${cwdl}/${rname}/\${f}\"
    u=\"${rburl}/\${dep}/\$(cwver_${rname})/\${f}\"
    us=\"\${u}.sha256\"
    cwfetchcheck \"\${u}\" \"\${dlf}\" \"\$(${cwcurl} ${cwcurlopts} \${us})\"
  done
  unset dep f dlf u us
}
"

eval "
function cwmakeinstall_${rname}() {
  cwmkdir \"\$(cwidir_${rname})/bin\"
  rm -f \$(cwidir_${rname})/bin/${rname}{,sh} || true
  find \"\$(cwidir_${rname})/\" -type f | grep jar$ | xargs rm -f || true
  local dep f dlf t
  for dep in ${rdeplist} ; do
    f=\"\${dep}-\$(cwver_${rname}).jar\"
    dlf=\"${cwdl}/${rname}/\${f}\"
    t=\"\$(cwidir_${rname})/\${dep}.jar\"
    install --mode 0644 \"\${dlf}\" \"\${t}\"
  done
  echo '#!/usr/bin/env bash' | tee \$(cwidir_${rname})/bin/${rname} &>/dev/null
  printf '${cwsw}/rlwrap/current/bin/rlwrap -C ${rname} java --class-path \"%s\"' \"\$(echo ${rtdir}/current/{${rdeplist// /,}}.jar | tr ' ' ':')\" \
    | tee -a \$(cwidir_${rname})/bin/${rname} &>/dev/null
  echo -n ' org.mozilla.javascript.tools.shell.Main' | tee -a \$(cwidir_${rname})/bin/${rname} &>/dev/null
  echo ' \"\${@}\"' | tee -a \$(cwidir_${rname})/bin/${rname} &>/dev/null
  chmod 0755 \$(cwidir_${rname})/bin/${rname}
  unset dep f dlf t
}
"

eval "
function cwgenprofd_${rname}() {
  echo 'append_path \"${rtdir}/current/bin\"' > \"${rprof}\"
}
"

unset rburl
unset rdeplist
