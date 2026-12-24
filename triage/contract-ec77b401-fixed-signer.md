---
id: contract-ec77b401-fixed-signer
format: 2
title: "Deposits in this Arithmos vault are locked if two attestors take real code"
status: candidate
severity: INFORMATIONAL
justification: "Every release and refund needs two of three attestors, and only their own signatures can replace them."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xec77b401d07a95632becb2842dd7e82fe90bbdd1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Replace an attestor, or release every deposit, before two attestors' accounts take real code."
evidence_level: bytecode
checks:
- id: "threshold"
  call: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  fn: "threshold()(uint8)"
  is: 2
  says: "two signatures are needed"
  for:
  - what
  - evidence-1
  - justification
- id: "attestors"
  call: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  fn: "getAttestors()(address[])"
  is: ["0x840a89f90b24cbfaaaddf5e51477b8c4b942489f", "0x98d7d8f7bdbc029acbb0a2d25af4ec9ef229f616", "0xe0b26828eee4d228c8b43e908a0b6aa69ebe19f1"]
  says: "the three attestors at the block"
  for:
  - what
  - evidence-1
  - justification
- id: "real"
  call: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  data: "0x449639f2c655a1da73a6f3f57e5aa792d9ecf82a69bc4061ae0a356e56b8893642fc879c0f3bc42ec7abbf84fa801fe51000e93bf3502d09395ee090a2e57dad1da5867a000000000000000000000000000000000000000000000000000000000000000243a5f8285a80fb75f1485dae08ebe19891cedaf3452fbb32902f97d649918fcc000000000000000000000000000000000000000000000000000000006b1f94f700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004126cc674c78d287818d3285a385d81ebc4008de86cd0af66121590ac5a82b1323287ef5eba0a61c67f91e002e369a71a8c92aa566eeed70103ecd5e59c56668dd1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004166ee77533364a475b3e1f59435e5ab6e1ac7d9be77c4af516cfbcf608766bfff414dfbcde5d41ad35aeb9461675ac0c53680d666694a45875ab872da19ec52e21c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xc85b7ac8e7699ec03d9915f09381c593871c1d1f"
  at: 26626604
  is: "0x"
  says: "the attestors' real confirmation of a deposit passes just before its block"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  data: "0x449639f2c655a1da73a6f3f57e5aa792d9ecf82a69bc4061ae0a356e56b8893642fc879c0f3bc42ec7abbf84fa801fe51000e93bf3502d09395ee090a2e57dad1da5867a000000000000000000000000000000000000000000000000000000000000000243a5f8285a80fb75f1485dae08ebe19891cedaf3452fbb32902f97d649918fcc000000000000000000000000000000000000000000000000000000006b1f94f700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004126cc674c78d287818d3285a385d81ebc4008de86cd0af66121590ac5a82b1323287ef5eba0a61c67f91e002e369a71a8c92aa566eeed70103ecd5e59c56668dd1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004166ee77533364a475b3e1f59435e5ab0e1ac7d9be77c4af516cfbcf608766bfff414dfbcde5d41ad35aeb9461675ac0c53680d666694a45875ab872da19ec52e21c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xc85b7ac8e7699ec03d9915f09381c593871c1d1f"
  at: 26626604
  reverts_with: "0xbd8ba84d"
  says: "with one digit of one signature changed, it is refused with InvalidAttestation"
  for:
  - what
  - evidence-2
  - justification
- id: "release"
  selector: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  fn: "releaseReturn(bytes32,bytes32,address,address,uint256,uint256,uint8,bytes32,uint256,bytes32,uint256,bytes[])"
  says: "a release takes the attestors' signatures"
  for:
  - what
  - evidence-1
  - justification
- id: "refund"
  selector: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  fn: "refundDeposit(bytes32,bytes32,uint256,bytes32,uint256,bytes[])"
  says: "a refund takes the attestors' signatures too"
  for:
  - what
  - evidence-1
  - justification
- id: "no-owner"
  call: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  fn: "owner()(address)"
  reverts: true
  says: "the vault answers no owner call"
  for:
  - admin
  - upgradeable
  - what
- id: "no-upgrade"
  selector: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the vault has no upgrade function"
  for:
  - upgradeable
- id: "locked"
  call: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  data: "0x7564912bf2008015a5a4fac35997916c05c9007ad14e951f546c2a137e7f4b1d72415e3c"
  is: "0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000006969f2deb392bf2670f12cb5f63e62a41f2aa44d00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000038d7ea4c68000d65261d882b0c6391f2f8b773a191a834c2adf67d6c68367b6a61e0b59d3d034"
  says: "the market for ETH holds 0.001 ETH at the block"
  for:
  - evidence-3
  - whose
- id: "real-tx"
  tx: "0xbac144e4b4106cad803a5049162f175755a04481f4cf65ec92f933309190cedb"
  to: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  ok: true
  says: "the confirmation succeeded on chain"
  for:
  - evidence-2
- id: "no-1271"
  selector: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the vault never asks an attestor through ERC-1271"
  for:
  - what
  - notes
- id: "attestor-1"
  code: "0x840a89f90b24cbfaaaddf5e51477b8c4b942489f"
  is: "empty"
  says: "attestor 1 has no code at the block"
  for:
  - notes
- id: "attestor-2"
  code: "0x98d7d8f7bdbc029acbb0a2d25af4ec9ef229f616"
  is: "empty"
  says: "attestor 2 has no code at the block"
  for:
  - notes
- id: "attestor-3"
  code: "0xe0b26828eee4d228c8b43e908a0b6aa69ebe19f1"
  is: "empty"
  says: "attestor 3 has no code at the block"
  for:
  - notes
- id: "successor"
  call: "0x8888da0d17469ed2e4498cc4415224e669bc8888"
  fn: "getAttestors()(address[])"
  is: ["0x840a89f90b24cbfaaaddf5e51477b8c4b942489f", "0x98d7d8f7bdbc029acbb0a2d25af4ec9ef229f616", "0xe0b26828eee4d228c8b43e908a0b6aa69ebe19f1"]
  says: "the verified newer vault names the same three attestors"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Users deposit ETH or tokens here and use them on the Arithmos network. The vault pays them back only when two of its three attestors sign. Only the attestors' own signatures can replace one. Once two of their accounts take real code, nothing passes, and every deposit in the vault is locked.

## Evidence

- [The vault](https://etherscan.io/address/0xec77b401d07a95632becb2842dd7e82fe90bbdd1) names three attestors and a threshold of two; its release and its refund both take a list of their signatures.
- [A real confirmation](https://etherscan.io/tx/0xbac144e4b4106cad803a5049162f175755a04481f4cf65ec92f933309190cedb) by the attestors runs again just before its block; with one digit of one signature changed, the vault refuses it.
- [The vault](https://etherscan.io/address/0xec77b401d07a95632becb2842dd7e82fe90bbdd1) held 0.001 ETH of user deposits at the block.

## Reviewer notes

### Mechanism

The code is unverified; its functions match the verified newer vault 0x8888da0d17469ed2e4498cc4415224e669bc8888 of the same team: releaseReturn, refundDeposit and confirmDeposit take bytes[] signatures and check them against the attestor list with ecrecover. Any account may send these calls, so neither the sender nor the depositor can make an attestor vouch. This version also has 130aca37(address[],uint8,bytes[]), which proposes a new attestor list, and 5c8b32b4(bytes[]), the only function that writes the list; both take the attestors' signatures. deposit also needs a fee quote by the fixed relayer 0xc85b7ac8e7699ec03d9915f09381c593871c1d1f.

### Checks

- eth_getCode at block 26,690,000: 14,346 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Etherscan for 0xec77b401d07a95632becb2842dd7e82fe90bbdd1: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $2
- Ruled out: an owner, a proxy or another setter: none in the function list.
- Ruled out: an idle vault: it was deployed at block 26,623,465, took one deposit, and still holds it.

### Questions

- Who runs this older vault? Its code names no team; it shares its attestors and its relayer with the verified vault of arithmos-labs.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
