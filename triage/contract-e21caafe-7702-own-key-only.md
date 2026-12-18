---
id: contract-e21caafe-7702-own-key-only
format: 2
title: Account's signed calls stop if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe21caafe2e5bb0003b2478b45a794002a6ff3327"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe21caafe2e5bb0003b2478b45a794002a6ff3327#code
  proxy_of:
  copies: 14
  family: '0xf09717697fb05042de1c7177b665c156b75e5136c155194349e14a0a183434de'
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
  code: '0xe21caafe2e5bb0003b2478b45a794002a6ff3327'
  is: delegation
  target: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xe21caafe2e5bb0003b2478b45a794002a6ff3327'
  is: 54
  says: 'the account''s transaction nonce is 54: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe21caafe2e5bb0003b2478b45a794002a6ff3327'
  is: '301146132088'
  says: the account holds 0.00000030 ETH
  for:
  - evidence-3
- id: sel-call
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 6329b94888
  says: the code pushes selector 0x29b94888, a signed entry
  for:
  - what
- id: sel-asset
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 63e3060dda
  says: the code pushes selector 0xe3060dda, a signed entry
  for:
  - what
- id: own
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 5b16308103610be057
  says: ADDRESS is subtracted from the masked recovered signer; a non-zero result jumps away
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 52606082015282805260015afa156116e257
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: pool
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: d94e5264cb3af8b9255fff5af6cb89ade2f29e04
  says: the code holds the pool address 0xd94e5264cb3af8b9255fff5af6cb89ade2f29e04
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

This account runs unverified signed-call logic through an EIP-7702 delegation, which keeps working. A relayer runs a call or asset move only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b#code) runs a signed call or asset move only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b#code) accepts a flash-loan callback only from one fixed pool, started by the account itself.
- The [account](https://etherscan.io/address/0xe21caafe2e5bb0003b2478b45a794002a6ff3327) delegates to this logic, has nonce 54 and holds 0.00000030 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b (no verified source). The signed entries 0x29b94888 and 0xe3060dda (CALL_TYPEHASH, ASSET_TYPEHASH) recover the signer in helper 0x165a (ecrecover with all remaining gas at 0x16d5) and revert 0x145ba8f5(hash, ADDRESS) unless it equals ADDRESS (0x554-0x55c); then a nonce at an ERC-7201 slot is incremented. A flash-loan callback checks the immutable pool 0xd94e5264cb3af8b9255fff5af6cb89ade2f29e04 and that the initiator is ADDRESS (0xd36). No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 14 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b)
- the delegate 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe21caafe2e5bb0003b2478b45a794002a6ff3327: not verified
- Sourcify/Blockscout/Routescan for 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the recovery (0x16d5), the comparison with ADDRESS (0x554-0x55c); the flash-loan callback check (0xd36) is from the classification record.
- Copies: 14 accounts delegate to 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
