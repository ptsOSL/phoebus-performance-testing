screens=()

Help()
{
    echo " ************************************************************************ "
    echo " Script to run phoebus for performance tests "

    echo " - Usage:"
    echo "       ./create_example_db.sh <options...>"
    echo "     options:"
    echo "      -h | --help:      display this help message"
    echo "      -n | --screens: [optional] number of screens to load. If not "
    echo "                         provided then default is 1."
    echo "     E.g."
    echo "      ./start_phoebus.sh"
    echo "      ./create_example_db.sh -n 2"
    echo " ************************************************************************ "
}

VALID_ARGS=$(getopt -o hn: --long help,nrepeats:, -- "$@")
if [[ $? -ne 0 ]]; then
    exit 1;
fi

eval set -- "$VALID_ARGS"
while [ : ]; do
    case "$1" in
        -h | --help)
            Help
            exit 1
            ;;
        -n | --screens)
            N_SCREENS=$(expr $2 - 1)
            shift 2
            ;;
        --) shift; 
            break 
            ;;
    esac
done

if [ -z $N_SCREENS ]; then
    N_SCREENS=0
fi

for i in $(seq 0 $N_SCREENS); do screens+=(-resource file:/home/$(whoami)/work/performance_test_scripts/public/performanceTestPage${i}.bob?target=window); done

phoebus.sh -layout /home/$(whoami)/work/performance_test_scripts/memento -settings /home/$(whoami)/work/performance_test_scripts/settings.ini ${screens[*]}
