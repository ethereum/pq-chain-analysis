---
id: contract-ec77b401-fixed-signer
format: 2
title: "Vault deposits lock if two of its three attestors take real code"
status: confirmed
severity: CRITICAL
justification: "If two attestors take real code, deposits are never released or refunded; only the attestors can replace one before."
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
  - action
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
- id: "open-confirm"
  call: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  data: "0x449639f2c655a1da73a6f3f57e5aa792d9ecf82a69bc4061ae0a356e56b8893642fc879c0f3bc42ec7abbf84fa801fe51000e93bf3502d09395ee090a2e57dad1da5867a000000000000000000000000000000000000000000000000000000000000000243a5f8285a80fb75f1485dae08ebe19891cedaf3452fbb32902f97d649918fcc000000000000000000000000000000000000000000000000000000006b1f94f700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004126cc674c78d287818d3285a385d81ebc4008de86cd0af66121590ac5a82b1323287ef5eba0a61c67f91e002e369a71a8c92aa566eeed70103ecd5e59c56668dd1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004166ee77533364a475b3e1f59435e5ab6e1ac7d9be77c4af516cfbcf608766bfff414dfbcde5d41ad35aeb9461675ac0c53680d666694a45875ab872da19ec52e21c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  at: 26626604
  is: "0x"
  says: "the attestors' real confirmation passes when an unrelated account sends it, so the vault does not limit who sends their messages"
  for:
  - justification
  - notes
- id: "rotate-signed"
  call: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  data: "0x130aca370000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000bee20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222221c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x840a89f90b24cbfaaaddf5e51477b8c4b942489f"
  reverts_with: "0xbd8ba84d"
  says: "a new attestor list sent by an attestor itself, with signatures by other keys, is refused with InvalidAttestation"
  for:
  - what
  - justification
  - action
- id: "sweep"
  call: "0xf8cfa890a8478d36e4f692bced6a3c74e41a4caa"
  data: "0x00000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xf8cfa890a8478d36e4f692bced6a3c74e41a4caa": {"code": "0x63309411c460e01b60005273eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee6004526000600060246000600073ec77b401d07a95632becb2842dd7e82fe90bbdd15af1504760005260206000f3"}}
  is: "0x00000000000000000000000000000000000000000000000000038d7ea4c68000"
  says: "with code at 0xf8cfa890 that calls emergencySweep(ETH) and returns its own balance, it ends with the vault's 0.001 ETH"
  for:
  - what
  - justification
  - notes
- id: "sweep-gate"
  call: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  fn: "emergencySweep(address)"
  args: ["0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee"]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x398984bc"
  says: "an unrelated account is refused"
  for:
  - what
  - notes
- id: "sweeper-in-code"
  bytecode: "0xec77b401d07a95632becb2842dd7e82fe90bbdd1"
  has: "f8cfa890a8478d36e4f692bced6a3c74e41a4caa"
  says: "the sweeping account is fixed in the vault's code"
  for:
  - what
  - notes
- id: "sweeper-code"
  code: "0xf8cfa890a8478d36e4f692bced6a3c74e41a4caa"
  is: "empty"
  says: "the sweeping account has no code at the block"
  for:
  - notes
- id: "sweeper-nonce"
  nonce: "0xf8cfa890a8478d36e4f692bced6a3c74e41a4caa"
  is: 0
  says: "the sweeping account has sent no transaction by the block"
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
related: []
reviews:
- who: "skylenet:T-01a2a6f0-05e7-71fa-81ca-a0f92f2499c8, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 attestors gate release, refund and rotation (rotate-signed refuses junk even from an attestor); confirm also passes from an unrelated account; emergencySweep moves the 0.001 ETH to 0xf8cfa890."
  claims: "caab9353da820823e67b9682b1dc2e1ebc435b534823f651092786e069ddd17f"
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Threshold 2 of 3 attestors, confirm signatures checked (altered reverts), release/refund selectors, no owner/upgrade, 0.001 ETH locked, fixed sweep."
  claims: "b6056d9896abc0b083b68a0e49624309a3bcf0338c425be026c45a46670cb2b5"
---

## What happens

Users deposit ETH or tokens here, and get them released or refunded only when two of three attestors sign. Only their own signatures replace one. Once two of their accounts take real code, deposits lock for users, who can't make them vouch. One fixed account can sweep the vault, but only to itself.

## Evidence

- [The vault](https://etherscan.io/address/0xec77b401d07a95632becb2842dd7e82fe90bbdd1) names three attestors and a threshold of two; its release and its refund both take a list of their signatures.
- [A real confirmation](https://etherscan.io/tx/0xbac144e4b4106cad803a5049162f175755a04481f4cf65ec92f933309190cedb) by the attestors runs again just before its block; with one digit of one signature changed, the vault refuses it.
- [The vault](https://etherscan.io/address/0xec77b401d07a95632becb2842dd7e82fe90bbdd1) held 0.001 ETH of user deposits at the block.

## Reviewer notes

### Mechanism

The code is unverified; its functions match the verified newer vault 0x8888da0d17469ed2e4498cc4415224e669bc8888, which names the same three attestors and the same relayer: releaseReturn, refundDeposit and confirmDeposit take bytes[] signatures and check them against the attestor list with ecrecover. 130aca37(address[],uint8,bytes[]) proposes a new attestor list and 5c8b32b4(bytes[]) writes it; both take the attestors' signatures. The release and refund bodies never read the sender, and the confirmation passes from an unrelated account, so neither the sender nor the depositor can make an attestor vouch. emergencySweep(address), for the fixed account 0xf8cfa890a8478d36e4f692bced6a3c74e41a4caa alone (no code, no transaction sent), sends the vault's whole balance of a token to that account. deposit also needs a fee quote by the fixed relayer 0xc85b7ac8e7699ec03d9915f09381c593871c1d1f.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): the sweep pays only its own fixed account and is that account's choice, no way out for depositors. Nothing can be updated without the attestors.

### Checks

- eth_getCode at block 26,690,000: 14,346 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Etherscan for 0xec77b401d07a95632becb2842dd7e82fe90bbdd1: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $2
- Ruled out: an owner, a proxy or a setter that skips the attestors. The one other way out is the sweep, so impact is liveness: the deposits leave the vault, to the sweeping account and not to their depositors.
- Not run: a signed release or refund. The vault's one deposit is confirmed, so a refund is refused before its signature check.
- Ruled out: an idle vault: it was deployed at block 26,623,465, took one deposit, and still holds it.
- The team stays not established: this vault answers none of the newer vault's ARITHMOS_ getters, and its deployer 0x6969f2de differs from the newer vault's. The newer vault is a lead for outreach; the finding does not rest on it.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed (#5054). Impact funds-locked to liveness: emergencySweep still moves the balance out. The team question closed; the vault's name dropped from the card.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
