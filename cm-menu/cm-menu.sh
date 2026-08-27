# ============================================================
# Nexus CM Toolbox
# ============================================================

cm_header() {
    local title="$1"

    echo
    echo " 🔐 $title ─────────────────────────────────"
    echo
}

# ============================================================
# Environments
# ============================================================

cm_environment_menu() {
    while true; do
        cm_header "ENVIRONMENTS"

        if [ -n "$CM_ENV" ]; then
            echo "  🟢 Active: $CM_ENV"
            echo "     Host:   $CM_HOST"
        else
            echo "  ⚪ Active: NONE"
        fi

        echo
        echo "  [1] 🧪 CM-LAB"
        echo
        echo "  [b] ← Back"
        echo

        read -rp "  ❯ " choice

        case "$choice" in
            1)
                export CM_ENV="CM-LAB"
                export CM_HOST="192.168.218.129"
                export CM_HOME="/opt/cm"

                echo
                echo "  ✅ Environment loaded: $CM_ENV"
                echo "     Host: $CM_HOST"
                echo "     Home: $CM_HOME"
                ;;
            b|B)
                return
                ;;
            *)
                echo
                echo "  ❌ Invalid selection"
                ;;
        esac
    done
}

# ============================================================
# CM Clients
# ============================================================

cm_clients_menu() {
    while true; do
        cm_header "CM CLIENTS"

        echo "  [1] 🔧 Administrators Workbench"
        echo "  [2] 📜 Certificate Controller"
        echo "  [3] 🪪 Registration Authority"
        echo
        echo "  [b] ← Back"
        echo

        read -rp "  ❯ " choice

        case "$choice" in
            1)
                /opt/cm/clients/bin/administrators_workbench.sh \
                    >/dev/null 2>&1 &

                echo
                echo "  ✅ Administrators Workbench started"
                ;;

            2)
                /opt/cm/clients/bin/certificate_controller.sh \
                    >/dev/null 2>&1 &

                echo
                echo "  ✅ Certificate Controller started"
                ;;

            3)
                /opt/cm/clients/bin/registration_authority.sh \
                    >/dev/null 2>&1 &

                echo
                echo "  ✅ Registration Authority started"
                ;;

            b|B)
                return
                ;;

            *)
                echo
                echo "  ❌ Invalid selection"
                ;;
        esac
    done
}

# ============================================================
# SSH
# ============================================================

cm_ssh_menu() {
    while true; do
        cm_header "SSH"

        if [ -n "$CM_HOST" ]; then
            echo "  🟢 Current host: $CM_HOST"
        else
            echo "  ⚪ No environment selected"
        fi

        echo
        echo "  [1] 🔑 SSH to CM host"
        echo
        echo "  [b] ← Back"
        echo

        read -rp "  ❯ " choice

        case "$choice" in
            1)
                if [ -z "$CM_HOST" ]; then
                    echo
                    echo "  ⚠ Select an environment first."
                else
                    echo
                    echo "  ssh alex@$CM_HOST"
                fi
                ;;

            b|B)
                return
                ;;

            *)
                echo
                echo "  ❌ Invalid selection"
                ;;
        esac
    done
}

# ============================================================
# Git
# ============================================================

cm_git_menu() {
    while true; do
        cm_header "GIT"

        echo "  [1] 📊 Status"
        echo "  [2] ⬇️  Pull"
        echo "  [3] 📜 Recent commits"
        echo "  [4] ⬆️  Push"
        echo
        echo "  [b] ← Back"
        echo

        read -rp "  ❯ " choice

        case "$choice" in
            1)
                git -C ~/dev status
                ;;

            2)
                git -C ~/dev pull
                ;;

            3)
                git -C ~/dev log --oneline --graph --decorate -10
                ;;

            4)
                git -C ~/dev push
                ;;

            b|B)
                return
                ;;

            *)
                echo
                echo "  ❌ Invalid selection"
                ;;
        esac
    done
}

# ============================================================
# Main Menu
# ============================================================

cm_menu() {
    while true; do
        cm_header "NEXUS CM"

        if [ -n "$CM_ENV" ]; then
            echo "  🟢 Environment: $CM_ENV"
            echo "     Host:        $CM_HOST"
        else
            echo "  ⚪ Environment: NONE"
        fi

        echo
        echo "  [1] 🖥  CM Clients"
        echo "  [2] 🌐 Environments"
        echo "  [3] 🔑 SSH"
        echo "  [4] 🌿 Git"
        echo
        echo "  [q] Exit"
        echo

        read -rp "  ❯ " choice

        case "$choice" in
            1)
                cm_clients_menu
                ;;

            2)
                cm_environment_menu
                ;;

            3)
                cm_ssh_menu
                ;;

            4)
                cm_git_menu
                ;;

            q|Q)
                echo
                return
                ;;

            *)
                echo
                echo "  ❌ Invalid selection"
                ;;
        esac
    done
}
