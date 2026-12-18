---
id: contract-7d367407-7702-own-key-only
format: 2
title: Account's own-key-only logic locks its funds if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x7d367407348a3fd0a8b2b6f10ff116c70768efc5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7d367407348a3fd0a8b2b6f10ff116c70768efc5#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4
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
  code: '0x7d367407348a3fd0a8b2b6f10ff116c70768efc5'
  is: delegation
  target: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  says: the account's code is an EIP-7702 delegation to unverified account logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x7d367407348a3fd0a8b2b6f10ff116c70768efc5'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7d367407348a3fd0a8b2b6f10ff116c70768efc5'
  is: '204646944429053'
  says: the account holds 0.000205 ETH
  for:
  - evidence-3
- id: sel-1271
  selector: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  fn: isValidSignature(bytes32,bytes)
  says: the logic has the ERC-1271 entry
  for:
  - what
- id: sel-registry
  selector: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  fn: RELAYER_REGISTRY()
  says: the logic names a relayer registry
  for:
  - evidence-2
- id: own
  bytecode: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  has: 5b6001600160a01b031630149050
  says: a recovered address, masked to 20 bytes, is compared (EQ) with ADDRESS and the result returned
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  has: 5b9130330361066857
  says: the code jumps to 0x0668 when CALLER differs from ADDRESS
  for:
  - what
- id: unauth
  bytecode: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  has: 5b6282b42960e81b5f5260045ffd
  says: the code at 0x0668 reverts with Unauthorized() (0x82b42900)
  for:
  - what
- id: relayer
  bytecode: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  has: 63babcc53960e01b8152336004820152
  says: calls to isAllowed(address) (0xbabcc539) are built with CALLER as the argument
  for:
  - evidence-2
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

This account delegates to account logic that accepts only signatures recovering the account itself, or the account's own call; relayers only submit. A delegation keeps working. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [logic](https://etherscan.io/address/0x6321804fdada4b6bd0f6413b1d3ea43d979e532e#code) (unverified) compares the recovered signer with the address the code runs at.
- Relayed calls also ask a [relayer registry](https://etherscan.io/address/0xf138116b2e2028c9c6ee9bc49d13791b168f8c8f) whether the sender may relay; it decides who submits, not who signs.
- The [account](https://etherscan.io/address/0x7d367407348a3fd0a8b2b6f10ff116c70768efc5) delegates to this logic, has nonce 2 and holds 0.000205 ETH and three priced tokens.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x6321804f (unverified, 6,260 bytes), an ERC-7821-style account with an EIP-712 domain, nonces(uint256) and RELAYER_REGISTRY() (immutable 0xf138116b2e2028c9c6ee9bc49d13791b168f8c8f). The signature routine runs OpenZeppelin-style tryRecover (ecrecover at pc 0x154e) and, when it reports no error, returns recovered == ADDRESS (EQ at pc 0x092a); isValidSignature uses it. Direct execute requires CALLER == ADDRESS (pc 0x05c7, 0x08af), else Unauthorized (0x82b42900). The relayed entries 0x4ab13716 and 0x1e6a0c1d first call isAllowed(msg.sender) on the registry (pc 0x0a3c-0x0a81). No stored key, owner or module. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x6321804fdada4b6bd0f6413b1d3ea43d979e532e)
- the delegate 0x6321804fdada4b6bd0f6413b1d3ea43d979e532e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x7d367407348a3fd0a8b2b6f10ff116c70768efc5: not verified
- Sourcify/Blockscout/Routescan for 0x6321804fdada4b6bd0f6413b1d3ea43d979e532e: not verified
- value at block 26,650,000: 0.00 ETH + 3 priced tokens = $4
- Read: the disassembly of the delegate's runtime code at block 26,650,000; selectors: nonces(uint256), isValidSignature, 0x1e6a0c1d, 0x4ab13716, eip712Domain(), RELAYER_REGISTRY(), supportsExecutionMode(bytes32).
- Ruled out: the relayer registry as a signer: it is asked only whether CALLER may relay (isAllowed(address)).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The relayed entries 0x4ab13716 and 0x1e6a0c1d were not traced end to end: that they reach the own-key comparison is the scan record's reading, not a check.
- The three priced tokens behind the value were read by the scaffold; no check here names them or their amounts.
