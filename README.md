# restart-touchbar

A Touch Bar do seu MacBook travou e os botões de brilho, volume e apps sumiram? Este atalho traz eles de volta sem reiniciar o computador.

**Atalho: `⌃ Control` + `⌥ Option` + `⌘ Command` + `T`**

**Antes**

![Touch Bar travada, só com o botão de emoji e o de sugestões](assets/antes.png)

**Depois**

![Touch Bar de volta, com brilho, volume e apps](assets/depois.png)

## Instalação

```bash
curl -fsSL https://raw.githubusercontent.com/0kira-vgl/restart-touchbar/main/install.sh | sh
```

Se quiser ler antes de rodar, veja o [install.sh](install.sh). Não usa `sudo`.

## O que é instalado

| Arquivo | Para quê |
| --- | --- |
| `~/.local/bin/restart-touchbar` | Reinicia a `ControlStrip` |
| `~/Library/Services/Reiniciar Touch Bar.workflow` | Quick Action ligada ao atalho |

Se o app Claude Buddy estiver aberto, o script também o reabre.

## Problemas comuns

- **O atalho não faz nada:** feche e abra o app que está em foco. Depois confira em *System Settings → Keyboard → Keyboard Shortcuts → Services* se "Reiniciar Touch Bar" está marcado. Também é lá que você troca as teclas.
- **Testar sem o atalho:** rode `~/.local/bin/restart-touchbar`.
- **A Touch Bar continua travada:** reinicie o processo principal dela (pede a sua senha):

  ```bash
  sudo pkill TouchBarServer
  ```

## Desinstalar

```bash
curl -fsSL https://raw.githubusercontent.com/0kira-vgl/restart-touchbar/main/uninstall.sh | sh
```

## Onde foi testado

macOS 26.5.2, em um MacBook com Touch Bar. Em outras versões não foi testado.
