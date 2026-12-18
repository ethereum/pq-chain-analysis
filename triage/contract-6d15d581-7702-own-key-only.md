---
id: contract-6d15d581-7702-own-key-only
format: 2
title: Account's funds lock if it takes DeBox logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-12-17
block: 26650000
contract:
  address: '0x6d15d581026927a859d33d83754b28339f5c6960'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x6d15d581026927a859d33d83754b28339f5c6960#code
  proxy_of: null
  copies: 1
  family: '0xec126d2ca91b348ef4ed00726c88756dd0ee29cb76a40cad737a40f74c9c1270'
  upgradeable: null
  admin: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
sources:
- study: eip-8151-impact
  who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4 (DeepSeek)
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: logiccode
  code: '0x5875d41c1261002786005199dab0cbfc396c680f'
  is: contract
  bytes: 5002
  says: the address holds 5,002 bytes of runtime code
  for:
  - notes
- id: sel
  selector: '0x5875d41c1261002786005199dab0cbfc396c680f'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature selector
  for:
  - what
  - justification
  - evidence-1
- id: own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000412bb53e516cc84ff133fcc4375ad466d8fff90c38b53bd841a1f15648f6e3bfd30060b9f1cc61e91b8b352d28f295ac5d463f1988d3b5551bdbe5f0501d9b5ce71b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: an account given a delegation to this code (one throwaway key) answers the ERC-1271 magic value to a signature
    made by its own key
  for:
  - evidence-1
  - justification
  - what
  - action
- id: other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004148cf35339ae19c2cb7c8dbe85ce3a48053a8697dc87eafa0f6c49179284277665dd958ece0f8fc60d2e37446ab4a5b9e38d6afc3f2b9321d4a6592283b612eab1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same account and hash, with a signature made by another key, gets 0xffffffff, not the magic value
  for:
  - evidence-1
  - what
- id: execsel
  bytecode: '0x5875d41c1261002786005199dab0cbfc396c680f'
  has: '633b9d435a'
  says: the dispatcher routes selector 0x3b9d435a, the logic's execute of a call batch
  for:
  - what
- id: execself
  bytecode: '0x5875d41c1261002786005199dab0cbfc396c680f'
  has: '303303610636'
  says: execute compares ADDRESS with CALLER and runs the batch directly only for the account's own call
  for:
  - what
  - action
- id: execsig
  bytecode: '0x5875d41c1261002786005199dab0cbfc396c680f'
  has: '9060018060a01b03163014'
  says: otherwise the masked recovered signer must equal ADDRESS, the account itself
  for:
  - what
  - justification
  - action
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
- id: deleg
  code: '0x6d15d581026927a859d33d83754b28339f5c6960'
  is: delegation
  target: '0x5875d41c1261002786005199dab0cbfc396c680f'
  says: the account's code is an EIP-7702 delegation to the logic at 0x5875…680f
  for:
  - what
  - justification
  - action
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6d15d581026927a859d33d83754b28339f5c6960'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: nonce
  nonce: '0x6d15d581026927a859d33d83754b28339f5c6960'
  is: 1
  says: the account has a nonce of 1
  for:
  - evidence-2
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d15d581026927a859d33d83754b28339f5c6960'
  is: '305089'
  says: the account holds 0.305089 USDT
  for:
  - evidence-2
---
## What happens

This account delegates to unverified DeBox logic at 0x5875d41c through EIP-7702, which keeps working. Its ERC-1271 answer accepts a signature only when it recovers to the account itself. As real code the account's own signature recovers nothing, and it cannot send transactions, so its funds lock.

## Evidence

- The [logic](https://etherscan.io/address/0x5875d41c1261002786005199dab0cbfc396c680f#code) answers the ERC-1271 success value to the account's own key and refuses another key's signature.
- The [account](https://etherscan.io/address/0x6d15d581026927a859d33d83754b28339f5c6960) delegates to this logic, has a nonce of 1 and holds 0.305089 USDT.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 delegation to 0x5875d41c1261002786005199dab0cbfc396c680f, unverified DeBox7702Account v0.4.0 (5,002 bytes). Its isValidSignature(bytes32,bytes) entry (selector 0x1626ba7e) returns the ERC-1271 magic value when the signature recovers address(this) and 0xffffffff for another key; the call checks own and other differ only in the signing key. As a delegation address(this) is the account and ecrecover still returns it under EIP-8151; as real code the account's own signature would recover nothing, and EIP-3607 stops it sending, so the account's 0.305089 USDT locks.

### Checks

Header facts read at block 26,650,000 by tools/new_finding.py: the account's code is a 23-byte delegation to this logic; value $0 (0 ETH and 0.305089 USDT; value.usd rounds to 0); nonce 1. The logic's call checks and selector check were re-run at the block. The study's delegate scan lists 1 account delegated to this logic at the block; this card is it and has no copies. Ruled out: another key path (own and other differ only in the signing key); a fixed gas amount (the logic's recovery is ECDSA.recover from Solidity).
- Reviewer (#3522): execute 0x3b9d435a runs a call batch for the account's own call, or for a caller submitting a signature that must recover ADDRESS (bytecode 0x4dc and 0xcde).

### Questions

- Do the logic's six other entry points (selectors 19dd1228, 309e2330, 541d5548, a2c575fb, ecd8dc3a, feb61724) move nothing from the account, whoever calls them, including the logic's fixed owner 0xc248edad808faa531e7fd0b64ea5f97d122f0ab5? Only execute and isValidSignature are backed by checks; "so its funds lock" waits on calls of each one, with the logic at the account, from the owner and from a stranger.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: re-filed on this delegating account from the delegate-logic card (task #3490); scaffolded at block 26,650,000.
