---
id: contract-1f553519-7702-own-key-only
format: 2
title: Signed-mint account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e#code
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e'
  is: delegation
  target: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  says: the account's code is an EIP-7702 delegation to the logic at 0x47fd8d28
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: entry
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: 80632df486cc1461005857
  says: the dispatch of the logic's signed entry 0x2df486cc
  for:
  - evidence-1
  - what
- id: addr
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: 5b5f3090505f6003549050
  says: ADDRESS kept as a local, then storage slot 3 (the nonce) read, at the start of the signed path
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: 5b90508473ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461032e57
  says: the recovery routine's result compared by EQ with a stack value (the ADDRESS local), then a branch on equal
  for:
  - action
  - evidence-1
  - justification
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

This account runs unverified mint-intent logic through an EIP-7702 delegation, which keeps working. A relayer runs a mint for it only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6#code) runs a signed mint intent only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6. Its signed entry 0x2df486cc requires CALLER to equal a relayer argument (pc 0x154-0x187) and CALLVALUE to equal an amount argument, keeps ADDRESS as its first local and reads the nonce (slot 3, pc 0x204-0x20e), builds an EIP-712 digest (MINT_INTENT_TYPEHASH), recovers the signer (routine 0x0591, ecrecover STATICCALL pc 0xab3) and requires it to equal that ADDRESS local (pc 0x2be-0x2f3), then bumps the nonce (SSTORE pc 0x340) and makes the mint call (CALL pc 0x394). The other entries are views (MINT_INTENT_TYPEHASH, eip712Domain, getNonce, domainSeparator and one more). There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6)
- the delegate 0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e: not verified
- Sourcify/Blockscout/Routescan for 0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): six dispatched selectors; the stack slot compared at pc 0x2c1 (DUP5) is the ADDRESS local pushed at pc 0x206. The CALLER and CALL bytes past pc 0x14ba are metadata. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the storage holds the nonce (slot 3) and a reentrancy flag (slot 2).
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The stack position read at pc 0x2c1 was followed by hand; the byte checks show the comparison, not which value it compares with.
