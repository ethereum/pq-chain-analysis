---
id: contract-c59162bb-fixed-gas-recovery
format: 2
title: Upgrade by signature stops working for token holders once EIP-8151 is live
status: candidate
severity: LOW
justification: The signed upgrade dies for good, but a holder can still upgrade directly by calling upgrade().
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  code: bytecode
  code_url: https://etherscan.io/address/0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83#code
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call upgrade() from their own address; proxyUpgrade will reject every signature once EIP-8151
  is live.
evidence_level: bytecode
checks:
- id: lib-gas
  bytecode: '0xec0d003dbc24d7b71ea4f4b31051c469fe5cb4c8'
  has: 60006001610bb8f1
  says: the library calls the ecrecover precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lib-call
  bytecode: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  has: 73ec0d003dbc24d7b71ea4f4b31051c469fe5cb4c86339cdde32
  says: this contract calls ecverify on the library at a constant address
  for:
  - evidence-1
  - upgradeable
  - what
- id: lib-false
  bytecode: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  has: 6105fa576000925061067156
  says: when ecverify returns false, proxyUpgrade skips the upgrade and returns false
  for:
  - evidence-1
  - justification
  - what
- id: lib-works
  call: '0xec0d003dbc24d7b71ea4f4b31051c469fe5cb4c8'
  fn: ecverify(bytes32,bytes,address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: today the library accepts a valid signature of its signer
  for:
  - what
- id: proxy-sel
  selector: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  fn: proxyUpgrade(address,address,bytes)
  says: the contract has proxyUpgrade
  for:
  - what
- id: direct-upgrade
  bytecode: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  has: 6396286cc933
  says: upgrade() asks the token whether the caller itself is a holder, with no signature
  for:
  - action
  - justification
  - what
- id: source-token
  call: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  fn: devcon2Token()(address)
  is: '0x0a43edfe106d295e7c1e591a4b04b5598af9474c'
  says: the original token is at 0x0a43...474c
  for:
  - what
- id: count
  call: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  fn: upgradeCount()(uint256)
  is: 0
  says: no token has been upgraded through this contract
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
  - justification
  - upgradeable
- id: no-upgradeto
  selector: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - evidence-2
  - justification
  - upgradeable
- id: transfer-sel
  selector: '0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83'
  fn: transfer(address)
  says: the contract has a transfer(address) function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-14
reviews:
- who: r-c59162bb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified token-upgrade contract: proxyUpgrade checks the holder''s signature through a library
    (0xec0d...b4c8) that gives ecrecover a fixed 3,000 gas and returns false on failure, so after EIP-8151 every
    signed upgrade is refused; nothing can change the library. The holder can still call upgrade() directly with
    no signature, so the author rated it LOW under the table''s ''same act open by another path'' row rather than
    the PQ-14 ''no update path is CRITICAL'' rule; I kept LOW and flag it for the owners: which of the two applies
    here is a rubric question. Dormant: upgradeCount 0. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks: library calls ecrecover with 3,000 gas and returns false, proxyUpgrade relies on it, direct upgrade() needs no signature"
  claims: "156faadd6b202a0801c87f6d474c98db2cd41e191b11be7b6b9f88b4ace064e9"
- who: "CPerezz:lead-01a252b1"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran at the block: the library's fixed 3,000-gas recovery, proxyUpgrade's call and false branch, upgrade()'s direct path, upgradeCount 0."
  claims: "f2537f4610649b2e694f6afccd88b8bf79da4262c28825ec27751ee2a0c21c8c"
related: []
---

## What happens

Holders of the token at 0x0a43…474c upgrade it here by calling upgrade(), or by signing so anyone can submit it through proxyUpgrade. proxyUpgrade checks that signature with a fixed 3,000 gas, so under EIP-8151 it returns false for every signature. No token has been upgraded here yet.

## Evidence

- The [signature library](https://etherscan.io/address/0xec0d003dbc24d7b71ea4f4b31051c469fe5cb4c8#code) calls the recovery with a constant 3,000 gas, and this contract's proxyUpgrade calls that library.
- This [contract's code](https://etherscan.io/address/0xc59162bbe31b2eca8e3d7d3401dc05f64e293f83#code) has no proxy slot or upgrade function, and its upgradeCount() is 0.

## Reviewer notes

### Mechanism

Unverified code (old Solidity). proxyUpgrade(address,address,bytes) at 0x1c4 checks the owner with isTokenOwner on devcon2Token() (0x0a43...474c), then hashes (this, owner, newOwner) and DELEGATECALLs the library 0xec0d...b4c8, a constant in the code, with ecverify(bytes32,bytes,address) (bytecode 0x828). The library calls 0x01 with PUSH2 0x0bb8 (3,000 gas) and returns true only if the call succeeded and the recovered address equals the owner. Under EIP-8151 the recovery costs 3,200 warm or 6,100 cold, so the call fails and ecverify returns false; proxyUpgrade then sets its result to false and returns without state change (0x8ff: JUMPI 0x5fa else PUSH1 0 ... JUMP 0x671). upgrade() (0x30e) instead asks isTokenOwner(CALLER) and reaches the state writes at 0xf37 without the library, so a holder can still upgrade by sending the transaction itself. No proxy slot, no upgrade function and no SELFDESTRUCT; the library address is a PUSH20 constant and the library has no DELEGATECALL or SELFDESTRUCT, so nothing can change the 3,000 gas. Rated LOW, not CRITICAL: per the breaks-at-activation table the same act stays open to the affected party by another path (upgrade()); proxyUpgrade differs only in letting a third party pay the gas and name a new address, for which this contract also has transfer(address) (not traced).

### Checks

- Header facts: this address alone, at block 26,438,999. The study's family `bf52cbad…` (3 accounts) is the code of the library this contract delegate-calls (0xec0d…b4c8: 523 bytes, code hash 0x5427f4a4…), not this contract's own code (4,732 bytes, 0x3fb13ea2…); how many accounts run this contract's code is not established.
- Ruled out: a gas amount fixed in this contract itself: every CALL and DELEGATECALL here forwards GAS minus 50, except one to the identity precompile 0x04; the fixed 3,000 is in the library it delegate-calls.
- Ruled out: the library failing for another reason today: ecverify returns true for a valid signature and its signer, and false for another address, at the block.
- Ruled out: an update path: the EIP-1967 slot is empty, upgradeTo(address) is absent, there is no SELFDESTRUCT, owner() does not answer and the library address is a constant.
- Ruled out: use: upgradeCount() is 0 and the dossier lists no calls in 90 days; the contract is dormant but anyone holding the token can still use it, so it is filed and not removed.
- Ruled out: copies taken from the study: its 3 addresses run the library's code, not this contract's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: `copies: 3` and `family` removed: the study keyed this row by the library's code family; this contract runs other code.
