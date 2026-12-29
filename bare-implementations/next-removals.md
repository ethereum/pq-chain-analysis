# Implementation cards that can go once their proxies' entries are on main

Prepared 2026-12-29 for ethereum/pq-chain-analysis#6053. No pull request is open. The entries on the proxies are in #6393, #6401 and #6406;
the lead has still to say whether the covered ones stay as entries or become lines on the task.

"Own use" counts the transactions that changed the implementation's own storage. Each card gives the value held as $0.

| Folder | Card on the implementation | Address | Own use | Entry on the proxy that runs it now | Other proxies that ran it |
|---|---|---|--:|---|---|
| findings | `apemax-production-7b0131b5-fixed-signer` | `0x7b0131b516c9694983ba5ef9793ce65c6579d291` | 0 | `apemax-production-853b7ea6-fixed-signer` | none found |
| findings | `contract-b8de3e7b-signature-rechecked` | `0xb8de3e7b6db09b1534dd20e77d237209ebf1c31f` | 0 | `contract-0b8ee438-signature-rechecked` | none found |
| fixed | `agftokenv1-315a31b9-signed-shortcut-lost` | `0x315a31b911396603cb80d71d43ee844a02f7ed9c` | 2 | `agftokenv1-b3ed706b-signed-shortcut-lost` | none found |
| fixed | `bendtoken-02863c14-signed-shortcut-lost` | `0x02863c14603c3b157379999f567ddece151e9153` | 4 | `bendtoken-0d02755a-signed-shortcut-lost` | none found |
| fixed | `contract-4624a5a7-rotate-signer-before-migrating` | `0x4624a5a7b175e475920a39a8ffd5d38798bfe120` | 1 | `contract-f920e894-rotate-signer-before-migrating` | none found |
| fixed | `contract-71804dfb-signed-shortcut-lost` | `0x71804dfbd346e9c743350bb3585cd90293be2acb` | 0 | `contract-01372be9-signed-shortcut-lost` | none found |
| fixed | `contract-cd82b509-rotate-signer-before-migrating` | `0xcd82b509a099b69e612ebc8c20bbe9f900b17402` | 1 | `basicaccount-c2f7e2ac-rotate-signer-before-migrating` | none found |
| fixed | `contract-e8d3160d-rotate-signer-before-migrating` | `0xe8d3160d0254c9c7cb39780d8dae17aed4f49814` | 1 | `propammethereumfront-000000000035-rotate-signer-before-migrating` | none found |
| fixed | `dealmanager-605e9291-signed-shortcut-lost` | `0x605e9291fa32bae6bf8255d91d59d635a4f4bed9` | 1 | `dealmanager-7f976429-signed-shortcut-lost` | none found |
| fixed | `escrow-727bf4ba-entry-by-own-signature-only` | `0x727bf4baed69265bbafd39f0ab6e508f6fa118a7` | 3 | `escrow-d5bac31a-signed-shortcut-lost` | none found |
| fixed | `fiattokenv1-28878305-signed-shortcut-lost` | `0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93` | 4 | `fiattokenv1-6d2b9459-signed-shortcut-lost` | none found |
| fixed | `floattokenv1-4bc57f8e-signed-shortcut-lost` | `0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e` | 7 | `floattokenv1-b0509784-signed-shortcut-lost` | none found |
| fixed | `flockrewardpool-22754dad-rotate-signer-before-migrating` | `0x22754dad1b54ce707997afce9a78a3413045f784` | 1 | `flockrewardpool-81e741f9-rotate-signer-before-migrating` | none found |
| fixed | `gmgamedemov-1-0-0-74943c67-rotate-signer-before-migrating` | `0x74943c67f571c43a6b1b85080ed67c4a729e1e34` | 2 | `gmgamedemov-1-0-0-d090767c-rotate-signer-before-migrating` | none found |
| fixed | `gmgamedmv-1-0-0-8fee279f-rotate-signer-before-migrating` | `0x8fee279faf1fbd4f65232ba1029a0ca2c11632a0` | 2 | `gmgamedmv-1-0-0-97aa8637-rotate-signer-before-migrating` | none found |
| fixed | `gmgamewdv-1-0-0-dcaf094f-rotate-signer-before-migrating` | `0xdcaf094f114a713a46e8c1b3c9846bb13d646464` | 2 | `gmgamewdv-1-0-0-e53be465-rotate-signer-before-migrating` | none found |
| fixed | `gmgamewdver1-7a1bb70a-rotate-signer-before-migrating` | `0x7a1bb70a5b3a52b6e48383d9f72cc4be4ae60c67` | 2 | `gmgamewdver1-84a11367-rotate-signer-before-migrating` | none found |
| fixed | `itoken-1a5de76e-signed-shortcut-lost` | `0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25` | 1 | `itoken-ab9c8c81-signed-shortcut-lost` | 0x2f956b2f before: itokenv2blp-2f956b2f-signed-shortcut-lost; 0x164315ea before: covered, a line on #6053; 0x5f02fb5f before: covered, a line on #6053; 0x33b5edc1 before: covered, a line on #6053; 0x6d9ce334 before: covered, a line on #6053; 0x041d2c92 before: covered, a line on #6053 |
| fixed | `kunstifyport-11d03067-rotate-signer-before-migrating` | `0x11d030674d6c0c81ae7568aa476172a6a507fae0` | 1 | `kunstifyport-2e3d2b96-rotate-signer-before-migrating` | 0x0a11a26e before: a row |
| fixed | `main-8b5f6ff7-rotate-signer-before-migrating` | `0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa` | 1 | `main-bf7b2085-rotate-signer-before-migrating` | none found |
| fixed | `noteerc20-95df7e34-signed-shortcut-lost` | `0x95df7e34403becd532f2be160cacda56f0bd6ba3` | 1 | `noteerc20-cfeaead4-signed-shortcut-lost` | none found |
| fixed | `packagemanager-01b5362e-rotate-signer-before-migrating` | `0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f` | 1 | `packagemanager-cc84b557-rotate-signer-before-migrating` | 0x0a5ea873 before: a row |
| fixed | `pindex-6fa7683e-rotate-signer-before-migrating` | `0x6fa7683ef658c6d1cfadad127670afb734e2d274` | 3 | `pindex-f5904a28-rotate-signer-before-migrating` | none found |
| fixed | `ptoken-70b2c1b8-rotate-signer-before-migrating` | `0x70b2c1b8f364da3e721554be34b8988a0584d0c1` | 1 | `ptoken-917847de-rotate-signer-before-migrating`, `ptoken-a4b85d23-rotate-signer-before-migrating`, `ptoken-a5937825-rotate-signer-before-migrating`, `ptoken-d5515d89-rotate-signer-before-migrating` | 0x6db338e6 before: covered, a line on #6053; 0xe1590a6f before: covered, a line on #6053; 0x9b917d94 before: covered, a line on #6053 |
| fixed | `spacestation-21404f88-rotate-signer-before-migrating` | `0x21404f88ad906610bd4548439eca429b41bff59a` | 2 | `spacestation-239a883d-rotate-signer-before-migrating`, `spacestation-85543da0-rotate-signer-before-migrating` | none found |
| fixed | `stablecoin-0a66bb08-signed-shortcut-lost` | `0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef` | 1 | `stablecoin-c1c0d428-signed-shortcut-lost` | none found |
| fixed | `testdeployv-1-0-0-57d7cb78-rotate-signer-before-migrating` | `0x57d7cb7887e4dd3cafd254fa1ffe593f64353f0f` | 2 | `contract-fe49643a-rotate-signer-before-migrating` | none found |
| fixed | `ufragments-d0e3f82a-signed-shortcut-lost` | `0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1` | 9 | `ufragments-d46ba6d9-signed-shortcut-lost` | none found |
| fixed | `uniswapv2veloxswapv4-a90004f5-signed-shortcut-lost` | `0xa90004f54ac2dd76d6b357101628a9b2731a1632` | 1 | `veloxproxy-58b4f284-signed-shortcut-lost` | none found |
| fixed | `vault-659c6747-signed-shortcut-lost` | `0x659c674774e47cf042b608f4b0594be48afdcfa2` | 1 | `vault-86beb74b-signed-shortcut-lost` | none found |
| fixed | `womtoken-3643ed1e-signed-shortcut-lost` | `0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35` | 1 | `womtoken-bd356a39-signed-shortcut-lost` | none found |
| fixed | `ynd-6770f0c1-signed-shortcut-lost` | `0x6770f0c1757ec7bb940b0e417ce16536fafe7c74` | 1 | `ynd-7159cc27-signed-shortcut-lost` | none found |
| fixed | `zoracles-2dcdc6b5-signed-shortcut-lost` | `0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77` | 5 | `zoracles-d8e3fb3b-signed-shortcut-lost` | none found |

33 cards.

## Read these first

- `contract-b8de3e7b-signature-rechecked` (MEDIUM) and `apemax-production-7b0131b5-fixed-signer` are in `findings/`, and the amended EIP-8151 doesn't cover their proxies' entries. They wait for those entries to be confirmed, whatever the lead decides on the rest.
- `escrow-727bf4ba-entry-by-own-signature-only` is PQ-21 and its proxy's entry is PQ-19: the user store refuses the implementation and accepts the proxy. The proxy's entry isn't about the same issue, so the removal has to rest on the implementation never having held a trade.
- `contract-71804dfb-signed-shortcut-lost` and `contract-e8d3160d-rotate-signer-before-migrating` say what the bare code can do; the proxies' entries differ on one point each (the key can change the code; a desk is open).
- `samurise-5ab4a300-rotate-signer-before-migrating` isn't in the table: its proxy `0x89a8fe07…` is sold out and has no entry.
- `contract-de889f52` and `contract-2769ba68` aren't either: beea's proxies run other addresses with code like theirs.

## Before each removal

Check that no transaction or storage write reached the implementation since block 26,732,540, and that no further proxy points to it.
