cm_menu() {
    clear

    echo "===================================="
    echo "         NEXUS CM TOOLBOX"
    echo "===================================="
    echo
    echo "1) Administrators Workbench"
    echo "2) Certificate Controller"
    echo "3) Registration Authority"
    echo
    echo "q) Quit"
    echo

    read -rp "Select: " choice

    case "$choice" in
        1)
            /opt/cm/clients/bin/administrators_workbench.sh
            ;;
        2)
            /opt/cm/clients/bin/certificate_controller.sh
            ;;
        3)
            /opt/cm/clients/bin/registration_authority.sh
            ;;
        q|Q)
            return
            ;;
        *)
            echo "Invalid selection"
            ;;
    esac
}
