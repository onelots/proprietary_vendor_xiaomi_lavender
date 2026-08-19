FILE="proprietary/vendor/lib/hw/camera.sdm660.so"

xxd -p -c 0 "$FILE" | \
    sed \
        -e 's/c168d0e90d20cde90320/c168d0e91220cde90320/' \
        -e 's/dbf80010089a496bc6e90421/dbf80010089a896cc6e90421/' | \
    xxd -r -p > "${FILE}.tmp"

mv "${FILE}.tmp" "$FILE"
