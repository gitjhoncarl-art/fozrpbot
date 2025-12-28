# 🛡️ Tabela de Cargos e Permissões — FOZ RP

Esta tabela mostra quais cargos podem atender cada categoria de ticket no sistema de suporte FOZ RP.

| Cargo         | SUPORTE GERAL | DENÚNCIA | BUG/REPORT | REVISÃO DE BAN | PARCERIA | FINANCEIRO |
| ------------- | :-----------: | :------: | :--------: | :------------: | :------: | :--------: |
| **FUNDADOR**  |               |          |            |                |    ✔️    |     ✔️     |
| **COORD**     |      ✔️       |    ✔️    |     ✔️     |       ✔️       |          |            |
| **ADMIN**     |      ✔️       |    ✔️    |     ✔️     |       ✔️       |          |            |
| **MODERADOR** |      ✔️       |          |     ✔️     |                |          |            |

✔️ = Pode atender tickets desta categoria

## IDs dos Cargos

-   **FUNDADOR:** `702555347864387684`
-   **COORD:** `1336356851490488371`
-   **ADMIN:** `1336356586943283291`
-   **MODERADOR:** `1336355741598224404`

## Como funciona

-   O bot verifica os cargos do usuário ao abrir ou assumir tickets.
-   Apenas quem tem o cargo listado em `staffRoles` da categoria pode atender aquele tipo de ticket.
-   Para adicionar/remover permissões, edite o campo `staffRoles` de cada categoria no `config.yml`.

---

Se precisar de mais cargos ou ajustes, basta editar esta tabela e o `config.yml`!
