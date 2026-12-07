#!/bin/bash
# Compila scripts de Unity con el compilador y las DLL de UnityEngine que trae el editor de la imagen unityci/editor,
# sin abrir Unity, así que no hace falta licencia.
# Uso: compile.sh <salida.dll|salida.exe> <archivo.cs o carpeta>...
set -euo pipefail
data=${UNITY_DATA:-/opt/unity/Editor/Data}
out=$1
shift

if [ -x "$data/NetCoreRuntime/dotnet" ] && [ -f "$data/DotNetSdkRoslyn/csc.dll" ]; then
    csc=("$data/NetCoreRuntime/dotnet" exec "$data/DotNetSdkRoslyn/csc.dll")
else
    csc=("$data/MonoBleedingEdge/bin/mono" "$(find "$data" -name csc.exe | head -1)")
fi
api=$(dirname "$(find "$data/MonoBleedingEdge/lib/mono" -path '*/4.7.1-api/mscorlib.dll' | head -1)")

sources=()
for path in "$@"; do
    if [ -d "$path" ]; then
        while IFS= read -r f; do sources+=("$f"); done < <(find "$path" -name '*.cs' | sort)
    else
        sources+=("$path")
    fi
done
refs=(-r:"$api/mscorlib.dll" -r:"$api/System.dll" -r:"$api/System.Core.dll" -r:"$api/Facades/netstandard.dll")
for dll in "$data"/Managed/UnityEngine/*.dll; do
    refs+=(-r:"$dll")
done
target=library
if [[ $out == *.exe ]]; then
    target=exe
fi

echo "${#sources[@]} archivos, compilador: ${csc[*]}"
"${csc[@]}" -nologo -nostdlib -noconfig -target:$target -out:"$out" "${refs[@]}" "${sources[@]}"
