# Add this to bottom of shell rc file
function govim {
    # If first argument is supplied, use it as volume path, otherwise use current directory
    if [[ -n "$1" ]]; then
        docker run -it --rm -v "$1:/workspace" govim nvim
    else
        docker run -it --rm -v "$PWD:/workspace" govim nvim
    fi

}
