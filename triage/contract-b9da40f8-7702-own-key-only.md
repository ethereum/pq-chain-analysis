---
id: contract-b9da40f8-7702-own-key-only
format: 2
title: Sponsored-executor account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xb9da40f830f015bf8d83fa3f6f31129548b4d718"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb9da40f830f015bf8d83fa3f6f31129548b4d718#code
  proxy_of:
  copies: 3
  family: '0xa643fdb3db932b3b006fc3b7e08c45d535bee2c1edec83a208740693eb2d6b2b'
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
  code: '0xb9da40f830f015bf8d83fa3f6f31129548b4d718'
  is: delegation
  target: '0xb096cfe487914e0da194700732a304339dc66e8a'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xb9da40f830f015bf8d83fa3f6f31129548b4d718'
  is: 11
  says: 'the account''s transaction nonce is 11: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb9da40f830f015bf8d83fa3f6f31129548b4d718'
  is: '44316279328734'
  says: 'the account holds 0.0000443 ETH'
  for:
  - evidence-3
- id: entry
  bytecode: '0xb096cfe487914e0da194700732a304339dc66e8a'
  has: '63c2738063'
  says: 'the code dispatches selector 0xc2738063'
  for:
  - what
- id: own
  bytecode: '0xb096cfe487914e0da194700732a304339dc66e8a'
  has: '8716301461120356'
  says: 'a masked value is compared with ADDRESS and the result goes to the check at 0x1203'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0xb096cfe487914e0da194700732a304339dc66e8a'
  has: '5b1561120a57565b'
  says: 'the check at 0x1203 jumps to a revert when the comparison is false'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  bytecode: '0xb096cfe487914e0da194700732a304339dc66e8a'
  has: '730e1730aab680245971603f9edeaa0c85ebeaaaaa3314610f6c56'
  says: 'the constant 0x0e1730aa is compared with CALLER'
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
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

This account runs unverified sponsored-call logic through an EIP-7702 delegation, which keeps working. A fixed relayer submits a call only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0xb096cfe487914e0da194700732a304339dc66e8a#code) compares the recovered signer with the account's own address and reverts otherwise.
- Its [signed entries](https://etherscan.io/address/0xb096cfe487914e0da194700732a304339dc66e8a#code) answer only one fixed relayer address, which submits but cannot sign.
- The [account](https://etherscan.io/address/0xb9da40f830f015bf8d83fa3f6f31129548b4d718) delegates to this logic, has nonce 11 and holds 0.0000443 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xb096cfe487914e0da194700732a304339dc66e8a (unverified). The signed entries 0xc2738063 and 0x9b05ccaf require CALLER to be the constant relayer 0x0e1730aab680245971603f9edeaa0c85ebeaaaaa (pc 0x285, 0x6f0), then compare the recovered signer with ADDRESS (pc 0x383, 0x804) and revert at 0x1203 unless equal; ecrecover is at 0x12d3. Nonces are a mapping. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xb096cfe487914e0da194700732a304339dc66e8a)
- the delegate 0xb096cfe487914e0da194700732a304339dc66e8a is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xb9da40f830f015bf8d83fa3f6f31129548b4d718: not verified
- Sourcify/Blockscout/Routescan for 0xb096cfe487914e0da194700732a304339dc66e8a: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: relayer gate at pc 0x270-0x28a and 0x6f0; signer comparisons at 0x383 and 0x804.
- Ruled out: another key: the relayer can only submit the account's signature.
- Copies: 3 accounts delegate to 0xb096cfe487914e0da194700732a304339dc66e8a at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The delegate's code is unverified; the reading rests on its bytecode, not on source.
- If the fixed relayer stops, the account's signed entries cannot be submitted at all; the account can still send its own transactions while it is an EOA.
