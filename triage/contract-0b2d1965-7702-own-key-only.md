---
id: contract-0b2d1965-7702-own-key-only
format: 2
title: "Recovery tool accepts only its account's own key, not once it has real code"
status: candidate
severity: INFORMATIONAL
justification: "The recovery needs the account's own signature; with real code that no longer counts and nothing else can sign."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x0b2d1965fd4d2250d03a277bce935e0d7f0e282e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0b2d1965fd4d2250d03a277bce935e0d7f0e282e#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the delegation, or use logic with another key, before the account takes real code; send it nothing meanwhile.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0b2d1965fd4d2250d03a277bce935e0d7f0e282e'
  is: delegation
  target: '0x8ebf6f1287bc6dedfeb0dc4230c5a2a43f336880'
  says: the account's code is a delegation to the recovery logic
  for: [what, evidence-1, action]
- id: recover
  bytecode: '0x8ebf6f1287bc6dedfeb0dc4230c5a2a43f336880'
  has: '60a0016020604051602081039080840390855afa'
  says: the logic recovers a signature with the precompile, with all gas
  for: [what, evidence-2, notes]
- id: own-key
  bytecode: '0x8ebf6f1287bc6dedfeb0dc4230c5a2a43f336880'
  has: '6001600160a01b03811615806109b357507f0000000000000000000000000b2d1965fd4d2250d03a277bce935e0d7f0e282e6001600160a01b0316816001600160a01b03161415'
  says: the recovered address must be the account's own, which is written into the code
  for: [what, evidence-2, justification]
- id: no-1271
  bytecode: '0x8ebf6f1287bc6dedfeb0dc4230c5a2a43f336880'
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 selector
  for: [justification]
- id: foreign
  call: '0x0b2d1965fd4d2250d03a277bce935e0d7f0e282e'
  data: '0xe62f7a1500000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415f377a7c1881cd38e5819fae7650c086c144372be4ce8bc09e3d70a0ee3f679313b3aaeb265c15cc14c2aefd3e34caf316a9bf7461ed1b4a781bd7ca1f27fbd01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe9d655f981984c8e2dd96e84c4617bb48cfc8ebe'
  reverts_with: '0x8baa579f'
  says: a recovery signed by another key over the right message is refused (InvalidSignature)
  for: [what, evidence-2, justification]
- id: only-sender
  call: '0x0b2d1965fd4d2250d03a277bce935e0d7f0e282e'
  data: '0xe62f7a1500000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415f377a7c1881cd38e5819fae7650c086c144372be4ce8bc09e3d70a0ee3f679313b3aaeb265c15cc14c2aefd3e34caf316a9bf7461ed1b4a781bd7ca1f27fbd01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: only 0xe9d6...8ebe may send the recovery (Unauthorized)
  for: [notes]
- id: nonce
  call: '0x0b2d1965fd4d2250d03a277bce935e0d7f0e282e'
  fn: recoveryNonce()(uint256)
  is: 1
  says: the recovery has run once
  for: [what, evidence-1, notes]
- id: first-run
  tx: '0x446172f9981d3df639a07f2c4ef14769857b3f875146e668c886888fcc70f19f'
  ok: true
  says: the transaction that set the delegation and ran the first recovery
  for: [evidence-1, notes]
- id: empty
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x0b2d1965fd4d2250d03a277bce935e0d7f0e282e']
  is: 0
  says: the account holds no ETH
  for: [what, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account delegates to a recovery tool written for it alone. It moves tokens and ETH out only on a signature of the account's own key. If the account takes this logic as real code, that signature no longer counts and nothing else can sign. It has run once and the account holds nothing now.

## Evidence

- [The account](https://etherscan.io/address/0x0b2d1965fd4d2250d03a277bce935e0d7f0e282e#code) delegates to 0x8ebf...6880; [one transaction](https://etherscan.io/tx/0x446172f9981d3df639a07f2c4ef14769857b3f875146e668c886888fcc70f19f) set the delegation and ran the first recovery.
- [The logic](https://etherscan.io/address/0x8ebf6f1287bc6dedfeb0dc4230c5a2a43f336880#code) recovers a signature and refuses any address but the account's own, which is written into the code.

## Reviewer notes

### Mechanism

0x8ebf6f12 is unverified; read from its decompiled code. 0xe62f7a15((address,uint256)[],uint256,uint256,uint256,bytes) runs only at this account and only when sent by 0xe9d655f981984c8e2dd96e84c4617bb48cfc8ebe. It checks the deadline and recoveryNonce, recovers an EIP-712 signature with all gas and requires the address written into the code, which is this account. It then moves the listed tokens and all ETH to the sender. No key is stored, and there is no ERC-1271 path. As a delegation it keeps working under EIP-8151; as real code the recovery returns nothing for the account.

### Checks

- eth_getCode at block 26,690,000: 23 bytes (an EIP-7702 delegation to 0x8ebf6f1287bc6dedfeb0dc4230c5a2a43f336880)
- the delegate 0x8ebf6f1287bc6dedfeb0dc4230c5a2a43f336880 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Etherscan for 0x0b2d1965fd4d2250d03a277bce935e0d7f0e282e: not verified
- Sourcify and Etherscan for 0x8ebf6f1287bc6dedfeb0dc4230c5a2a43f336880: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Path: open again. With a test key and its address in place of the account's in the code, and recoveryNonce 1, a second recovery passes at the block; a signature of another key is refused (run outside this file).
- The first run's signature recovers to the account (computed from the transaction's input).
- Only this account ever delegated to 0x8ebf6f12, by XATU's code changes for blocks 26,475,000 to 26,690,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: the delegate's row was removed because it had no code at block 26,438,999 (#5096); it was deployed in block 26,475,901.
