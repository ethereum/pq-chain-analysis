---
id: contract-c841c4dd-7702-own-key-only
format: 2
title: Token-transfer account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xc841c4dddafb2a11a813adb365f2c391c975fc7c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc841c4dddafb2a11a813adb365f2c391c975fc7c#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc841c4dddafb2a11a813adb365f2c391c975fc7c'
  is: delegation
  target: '0x3a62ff6a8b5063c50b9873bd609bb35935f420ff'
  says: the account's code is an EIP-7702 delegation to an unverified signed token transfer helper
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xc841c4dddafb2a11a813adb365f2c391c975fc7c'
  is: 44
  says: 'the account''s transaction nonce is 44: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc841c4dddafb2a11a813adb365f2c391c975fc7c'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x3a62ff6a8b5063c50b9873bd609bb35935f420ff'
  has: '3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461060d576040517f08c379a0'
  says: 'the code compares ADDRESS (the account) with another address and otherwise prepares a revert with a reason'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x3a62ff6a8b5063c50b9873bd609bb35935f420ff'
  has: '3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461038c57'
  says: 'the code compares ADDRESS with CALLER and branches on it'
  for:
  - action
  - evidence-2
  - what
- id: entry
  bytecode: '0x3a62ff6a8b5063c50b9873bd609bb35935f420ff'
  has: '63f9c028ec'
  says: 'the code pushes the selector 0xf9c028ec, the relayed transfer entry'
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
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc841c4dddafb2a11a813adb365f2c391c975fc7c'
  is: '1857451'
  says: the account holds 1.857451 USDC
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bytecode requires the relayed transfer's recovery to equal ADDRESS (pc 0x59d-0x5cf) and the other entry CALLER == ADDRESS (pc 0x31f-0x34e); the USDC balance matches"
  claims: "66c03b5b7058a2c80e71ff479c412cb0c8d673d69fb80dfd9767b48419bf9ae1"
related: []
---

## What happens

This account runs an unverified token transfer helper through an EIP-7702 delegation, which keeps working. A relayed transfer runs only on a signature recovering the account itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x3a62ff6a8b5063c50b9873bd609bb35935f420ff#code) reverts a relayed token transfer unless the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0x3a62ff6a8b5063c50b9873bd609bb35935f420ff#code) lets its other transfer entry run only when the account calls itself.
- The [account](https://etherscan.io/address/0xc841c4dddafb2a11a813adb365f2c391c975fc7c) delegates to this logic, has nonce 44, holds no ETH and holds 1.857451 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x3a62ff6a8b5063c50b9873bd609bb35935f420ff (bytecode only, 4,066 bytes). Read from a disassembly: the relayed transfer 0xf9c028ec recovers a signer (STATICCALL at pc 0x29a) and requires it to EQ ADDRESS (pc 0x59d-0x5cf), else reverts with a reason, then calls token.transfer. 0xf5537ede requires CALLER == ADDRESS (pc 0x31f-0x34e). The other entries (verifySignature, getMessageHash, recoverSigner) are helpers. No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x3a62ff6a8b5063c50b9873bd609bb35935f420ff)
- the delegate 0x3a62ff6a8b5063c50b9873bd609bb35935f420ff is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xc841c4dddafb2a11a813adb365f2c391c975fc7c: not verified
- Sourcify/Blockscout/Routescan for 0x3a62ff6a8b5063c50b9873bd609bb35935f420ff: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $2
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only recovered address is compared with ADDRESS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; balance check now names the priced token it holds.
