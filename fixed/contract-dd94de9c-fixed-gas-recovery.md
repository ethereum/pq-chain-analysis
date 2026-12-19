---
id: contract-dd94de9c-fixed-gas-recovery
format: 2
title: Token's signed proxy upgrade fails for every signature once EIP-8151 is live
status: candidate
severity: LOW
justification: Every signed upgrade fails and the code cannot change, but holders can still move by a direct call.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd94de9cfe063577051a5eb7465d08317d8808b6'
  code: bytecode
  code_url: https://etherscan.io/address/0xdd94de9cfe063577051a5eb7465d08317d8808b6#code
  copies: 2
  family: c045c1e1c369418b5e521882db9c1273
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders still on the original token to move with upgrade() or a transfer from their own address.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x9e475f8b49be49daf0571a53dda0fc9bfdbcf505'
  has: 60006001610bb8f1
  says: the library calls precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: lib-call
  bytecode: '0xdd94de9cfe063577051a5eb7465d08317d8808b6'
  has: 739e475f8b49be49daf0571a53dda0fc9bfdbcf5056339cdde32
  says: the token calls ecverify on the library at a fixed address
  for:
  - evidence-2
  - justification
  - upgradeable
  - what
- id: proxy-fn
  selector: '0xdd94de9cfe063577051a5eb7465d08317d8808b6'
  fn: proxyUpgrade(address,address,bytes)
  says: the token has proxyUpgrade
  for:
  - what
- id: upgrade-fn
  selector: '0xdd94de9cfe063577051a5eb7465d08317d8808b6'
  fn: upgrade()
  says: the token has a direct upgrade function
  for:
  - what
- id: direct-upgrade
  call: '0xdd94de9cfe063577051a5eb7465d08317d8808b6'
  fn: upgrade()(bool)
  from: '0x9337b29da904fd2f936591da5ad7970017a0bd1f'
  is: true
  says: a holder still on the original token can move its token by calling upgrade() itself
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgraded
  call: '0xdd94de9cfe063577051a5eb7465d08317d8808b6'
  fn: upgradeCount()(uint256)
  is: 22
  says: 22 tokens have moved over
  for:
  - action
  - evidence-2
- id: supply
  call: '0xdd94de9cfe063577051a5eb7465d08317d8808b6'
  fn: totalSupply()(uint256)
  is: 231
  says: the original token has 231 tokens
  for:
  - action
  - evidence-2
- id: no-proxy
  storage: '0xdd94de9cfe063577051a5eb7465d08317d8808b6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - upgradeable
- id: no-upgrade
  selector: '0xdd94de9cfe063577051a5eb7465d08317d8808b6'
  fn: upgradeTo(address)
  absent: true
  says: the token has no upgrade function
  for:
  - justification
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-dd94de9c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Token whose signed proxyUpgrade relies on a library that gives ecrecover a fixed 3,000 gas, so
    under EIP-8151 every signed upgrade fails; nothing can update it. PQ-14, LOW from MEDIUM: the holder is the
    affected party and keeps the same act by direct call (upgrade() and transfer(newOwner) succeed from an unmoved
    holder at the block). Refuter agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the library gives ecrecover a fixed 3,000 gas so proxyUpgrade fails; upgrade() and transfer() succeed from an unmoved holder"
  claims: "f3fa6667006c75ec81370f27be260b5e56dd49661d3d2776b13e48f57d1d9a75"
related: []
---

## What happens

proxyUpgrade moves a holder's token over from the original token contract on the holder's signature, checked by a library with a fixed 3,000 gas. Under EIP-8151 that check costs more, so every signed upgrade fails; holders can still call upgrade() themselves.

## Evidence

- The [library's code](https://etherscan.io/address/0x9e475f8b49be49daf0571a53dda0fc9bfdbcf505#code) calls the signature precompile with a constant 3,000 gas.
- The [token's code](https://etherscan.io/address/0xdd94de9cfe063577051a5eb7465d08317d8808b6#code) calls that library at a fixed address; 22 of 231 tokens have moved over.
- upgrade() called by [a holder who has not moved](https://etherscan.io/address/0x9337b29da904fd2f936591da5ad7970017a0bd1f) returns true at the block.

## Reviewer notes

### Mechanism

proxyUpgrade(_owner,_newOwner,signature) (0x216ef940) checks that _owner holds an unmoved token on the original token 0x0a43edfe...474c, hashes (this, _owner, _newOwner) and delegate-calls ecverify(bytes32,bytes,address) (0x39cdde32) on the library 0x9e475f8b...f505, a constant in the code. The library's safer_ecrecover does CALL(3000, 0x01, ...) (bytecode 60006001610bb8f1) and returns ret == true && addr == signer. Under EIP-8151 a successful recovery costs 3,200 (warm) or 6,100 (cold) gas, so the call runs out of gas, ret is false, and proxyUpgrade returns false without moving the token. upgrade() (0xd55ec697) moves the caller's own token without a signature, and transfer/approve upgrade the caller silently first, so a holder can still reach the same state from its own address. The four DELEGATECALLs in the token target constant library addresses (TokenEventLib 0xee4e09a7...75fe three times, ECVerifyLib once), no proxy slot is set and there is no upgrade function, so the gas amount cannot be changed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an update path: the EIP-1967 slot is empty, upgradeTo(address) is absent, and the library address is a constant in the code.
- Ruled out: a closed path: 22 of 231 tokens have moved (upgradeCount, totalSupply), so 209 holders can still use proxyUpgrade today.
- Ruled out: a revert under the change: the library returns false instead, so proxyUpgrade returns false; no funds are held (value $0).
- Ruled out: a missing direct route: upgrade() from 0x9337b29d...bd1f, a holder still on the original token, returns true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
