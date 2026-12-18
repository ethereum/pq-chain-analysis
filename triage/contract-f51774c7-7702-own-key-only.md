---
id: contract-f51774c7-7702-own-key-only
format: 2
title: Sweep-signing account can no longer act if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf51774c73191c6b0cb814ce1852faf3a26b4fb0a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf51774c73191c6b0cb814ce1852faf3a26b4fb0a#code
  proxy_of:
  copies: 261
  family: '0x5f71d5fd38eb0ee82546d72c266dfdc2aa97d88db987fb014ba0de814f5bf07c'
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xf51774c73191c6b0cb814ce1852faf3a26b4fb0a'
  is: delegation
  target: '0x532ba46934e877585b293d582ab6a6b62f0cee44'
  says: the account's code is an EIP-7702 delegation to an unverified signed sweeper
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xf51774c73191c6b0cb814ce1852faf3a26b4fb0a'
  is: 555
  says: 'the account''s transaction nonce is 555: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf51774c73191c6b0cb814ce1852faf3a26b4fb0a'
  is: '28673400000000'
  says: the account holds 0.0000287 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x532ba46934e877585b293d582ab6a6b62f0cee44'
  has: '163081036109b457'
  says: 'the code subtracts an address from ADDRESS (the account) and jumps to a revert when they differ'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x532ba46934e877585b293d582ab6a6b62f0cee44'
  has: '82805260015afa'
  says: 'the code makes a STATICCALL to the ecrecover precompile 0x01'
  for:
  - evidence-2
- id: entry
  bytecode: '0x532ba46934e877585b293d582ab6a6b62f0cee44'
  has: '6329b94888'
  says: 'the code pushes the selector 0x29b94888, the signed sweep entry'
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs an unverified claim-and-sweep helper through an EIP-7702 delegation, which keeps working. A relayer may submit a sweep, but it runs only on a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x532ba46934e877585b293d582ab6a6b62f0cee44#code) reverts a signed sweep unless the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0x532ba46934e877585b293d582ab6a6b62f0cee44#code) recovers that signer with the ecrecover precompile.
- The [account](https://etherscan.io/address/0xf51774c73191c6b0cb814ce1852faf3a26b4fb0a) delegates to this logic, has nonce 555 and holds 0.0000287 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x532ba46934e877585b293d582ab6a6b62f0cee44 (bytecode only, 5,456 bytes; its NAME constant reads UniversalClaimSweeper). Read from a disassembly: the signed sweep 0x29b94888 recovers a signer through a helper (STATICCALL to 0x01 at pc 0x142f), masks it and subtracts it from ADDRESS (pc 0x54f-0x553), reverting at 0x9b4 when they differ; only then it bumps the sweep nonce (SSTORE at pc 0x571). The code has no CALLER opcode, and its calls are limited to allowed targets (including the immutable pool 0xd94e5264cb3af8b9255fff5af6cb89ade2f29e04). No stored key or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 261 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x532ba46934e877585b293d582ab6a6b62f0cee44)
- the delegate 0x532ba46934e877585b293d582ab6a6b62f0cee44 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xf51774c73191c6b0cb814ce1852faf3a26b4fb0a: not verified
- Sourcify/Blockscout/Routescan for 0x532ba46934e877585b293d582ab6a6b62f0cee44: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only storage written is the sweep nonce, and the code has no CALLER check.
- Copies: 261 accounts delegate to 0x532ba46934e877585b293d582ab6a6b62f0cee44 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
