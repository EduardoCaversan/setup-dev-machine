# ⚙️ Script de Setup Automático para Ambiente de Desenvolvimento Windows

Este script em **Batch (.bat)** automatiza a instalação e configuração das principais ferramentas de desenvolvimento para Windows, incluindo Git, NVM, Node.js, Angular CLI, VS Code, .NET SDK, JDK, Dart SDK, Flutter via FVM, Android SDK, SQL Server e SSMS.

---

## 🚀 Funcionalidades

- Verifica se cada ferramenta já está instalada.
- Faz download silencioso e instalação automática das ferramentas faltantes.
- Configura variáveis de ambiente temporárias e persistentes (PATH).
- Gerencia versões específicas (exemplo: Node.js 18.20.2, Flutter 3.24.0 via FVM).
- Configura Android SDK com ferramentas essenciais.
- Automatiza instalação de SQL Server e SSMS (interação mínima para JDK e SQL Server).

---

## 🔧 Ferramentas Instaladas

| Ferramenta                 | Versão / Observação          |
|---------------------------|-----------------------------|
| Git                       | Última versão oficial        |
| NVM (Node Version Manager)| Última versão oficial        |
| Node.js                   | 18.20.2                     |
| Angular CLI               | Última versão global         |
| Visual Studio Code (VSCode)| Última versão stable         |
| .NET SDK                  | 8.0                         |
| JDK                       | 17 (requer interação)       |
| Dart SDK                  | Última versão estável        |
| FVM (Flutter Version Manager) | Última versão estável    |
| Flutter                   | 3.24.0 (via FVM)             |
| Android SDK               | Platform tools + Android 35 |
| SQL Server                | Última versão (requer interação) |
| SQL Server Management Studio (SSMS) | Última versão        |

---

## ⚙️ Como usar

1. Clone ou baixe este repositório contendo o script.

2. Execute o arquivo `setup.bat` com permissões de administrador.

3. Aguarde a instalação automática das ferramentas.

4. Reinicie seu computador para garantir que as variáveis de ambiente sejam aplicadas.

---

## ⚠️ Observações Importantes

- Para **JDK 17** e **SQL Server**, a instalação requer interação manual (janela de instalação será exibida).
- O script utiliza `curl` para downloads; certifique-se que `curl` está disponível no seu sistema.
- A pasta `downloads` será criada automaticamente ao lado do script para armazenar instaladores temporários.
- Algumas instalações são silenciosas (`/VERYSILENT` ou `/quiet`), outras mostrarão interfaces mínimas.
- Após a conclusão, reinicie seu PC para que todas as configurações de ambiente tenham efeito.
- Este script foi criado para Windows 10/11 64-bit.

---

## 📄 Licença

Distribuído sob a licença [MIT](LICENSE).

---

## 👤 Autor

Desenvolvido por **Eduardo Caversan**  
GitHub: [@EduardoCaversan](https://github.com/EduardoCaversan)  
Email: educaversan.dev@gmail.com

---

## 🤝 Contribuições

Contribuições, sugestões e correções são bem-vindas!  
Abra issues ou envie pull requests para melhorar o script.

---

## Contato

Em caso de dúvidas ou ajuda, entre em contato pelo email acima.