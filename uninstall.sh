#!/bin/sh
# Remove o script e a Quick Action.
rm -f "$HOME/.local/bin/restart-touchbar"
rm -rf "$HOME/Library/Services/Reiniciar Touch Bar.workflow"
/System/Library/CoreServices/pbs -update
echo "Removido."
