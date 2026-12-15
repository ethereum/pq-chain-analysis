---
id: presale-7829c419-rotate-signer-before-migrating
format: 2
title: Presale purchases stop if the signing minter's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a minter key moves to real code; any minter can grant a new key and revoke the old
  one first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7829c41974e799d2e04732583540234458cc75c1'
  name: Presale
  code: verified
  code_url: https://etherscan.io/address/0x7829c41974e799d2e04732583540234458cc75c1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant a new minter key with grantMinter and revoke the old one before moving the signing minter's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7829c41974e799d2e04732583540234458cc75c1'
  file: Presale.sol
  line: 1298
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the purchase signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  source: '0x7829c41974e799d2e04732583540234458cc75c1'
  file: Presale.sol
  lines:
  - 1229
  - 1231
  has: require(super.hasRole(MINTER_ROLE, signer), "Signature is not from minter");
  says: buy requires the recovered signer to hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: freebuy
  source: '0x7829c41974e799d2e04732583540234458cc75c1'
  file: Presale.sol
  lines:
  - 1250
  - 1251
  has: require(super.hasRole(MINTER_ROLE, signer), "Signature is not from minter");
  says: freeBuy requires the recovered signer to hold the minter role
  for:
  - evidence-1
  - what
- id: grant-src
  source: '0x7829c41974e799d2e04732583540234458cc75c1'
  file: Presale.sol
  lines:
  - 1114
  - 1128
  has: _revokeRole(MINTER_ROLE, account);
  says: grantMinter and revokeMinter, callable by any minter, add and remove minter keys
  for:
  - action
  - justification
- id: minters
  call: '0x7829c41974e799d2e04732583540234458cc75c1'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 2
  says: two accounts hold the minter role
  for:
  - evidence-2
- id: m0
  call: '0x7829c41974e799d2e04732583540234458cc75c1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xd903a09e4527e2522f6e5cf3506b9f5c08bab5d8'
  says: the first minter
  for:
  - evidence-2
- id: m1
  call: '0x7829c41974e799d2e04732583540234458cc75c1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 1
  is: '0x9416d64b759f4618908e0bf8642744ab04fac00b'
  says: the second minter
  for:
  - evidence-2
- id: m0-code
  code: '0xd903a09e4527e2522f6e5cf3506b9f5c08bab5d8'
  is: empty
  says: the first minter has no code
  for:
  - evidence-2
- id: m1-code
  code: '0x9416d64b759f4618908e0bf8642744ab04fac00b'
  is: empty
  says: the second minter has no code
  for:
  - evidence-2
- id: grant-call
  call: '0x7829c41974e799d2e04732583540234458cc75c1'
  from: '0xd903a09e4527e2522f6e5cf3506b9f5c08bab5d8'
  is: []
  says: grantMinter of a new key, sent by the first minter, succeeds at the block
  fn: grantMinter(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  for:
  - action
  - evidence-2
  - justification
- id: grant-denied
  call: '0x7829c41974e799d2e04732583540234458cc75c1'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: grantMinter from an account without the minter role reverts
  fn: grantMinter(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  for:
  - notes
- id: revoke-call
  call: '0x7829c41974e799d2e04732583540234458cc75c1'
  from: '0xd903a09e4527e2522f6e5cf3506b9f5c08bab5d8'
  is: []
  says: revokeMinter of the second minter, sent by the first minter, succeeds at the block
  fn: revokeMinter(address)()
  args:
  - '0x9416d64b759f4618908e0bf8642744ab04fac00b'
  for:
  - action
  - evidence-2
  - justification
- id: open-state
  call: '0x7829c41974e799d2e04732583540234458cc75c1'
  fn: _open()(bool)
  is: false
  says: the sale is closed at the block
  for:
  - what
- id: cursor
  call: '0x7829c41974e799d2e04732583540234458cc75c1'
  fn: _cursor()(uint256)
  is: 840
  says: 840 of the 2,700 slots are sold
  for:
  - what
- id: reopen
  call: '0x7829c41974e799d2e04732583540234458cc75c1'
  from: '0xd903a09e4527e2522f6e5cf3506b9f5c08bab5d8'
  fn: open(bool)()
  args:
  - true
  is: []
  says: a minter can reopen the sale at the block
  for:
  - what
- id: buy-tx
  tx: '0xb579da842f9ca9f0d295f75d65092c8aa9826750d0affa8632743a5b61140b25'
  to: '0x7829c41974e799d2e04732583540234458cc75c1'
  ok: true
  says: a buy with a minter's signature succeeded
  for:
  - notes
- id: buy-signer
  call: '0x0000000000000000000000000000000000000001'
  data: '0xa93a1546a4e458212db3c6087bda4002f3e1afa4d046e7641835154e69cb2eda000000000000000000000000000000000000000000000000000000000000001cacda1bf7c632ae37b8739593f4a7c05aab5c5127853461eb61eedb90b39cc6ab35ee69e8b89778f67a1936aad25645c39b552edbd581e16c5f95e9fdad654442'
  is: '0x0000000000000000000000009416d64b759f4618908e0bf8642744ab04fac00b'
  says: that buy's signature, over the contract's signed-message hash of (buyer, nonce '2084', 0.005 ETH), recovers
    minter 0x9416...c00b
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7829c419, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): Presale buy/freeBuy recover the signer with plain ecrecover
    and require MINTER_ROLE; any minter can grantMinter a new key and revoke the old (simulated at the block), and
    can reopen the closed sale (840 of 2,700). Correction: the author''s open question (which minter signs) is answered
    by reading a past buy (tx 0xb579da84...): its signature recovers minter 0x9416...c00b; two checks added, the
    question removed, so the card is confirmed. The refuter agrees otherwise.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "86de8819099de6c78a1db96474b898800df68abfee54973afb0c91ea3a168112"
related: []
---

## What happens

This presale sells slots for ETH only to buyers holding an ECDSA signature from a minter account. If that minter's account takes real code, its signatures stop counting and purchases revert; an EIP-7702 delegation still works. The sale is closed, 840 of 2,700 slots sold; a minter can reopen it.

## Evidence

- [buy and freeBuy](https://etherscan.io/address/0x7829c41974e799d2e04732583540234458cc75c1#code) recover the signer with ecrecover and require it to hold the minter role.
- The [two minters](https://etherscan.io/address/0x7829c41974e799d2e04732583540234458cc75c1#readContract) have no code; either can call grantMinter and revokeMinter to replace a key.

## Reviewer notes

### Mechanism

buy and freeBuy hash (buyer, nonce, amount) with the Ethereum signed-message prefix, recover the signer with ecrecover (_recoverSigner, line 1298) and require hasRole(MINTER_ROLE, signer) (lines 1231, 1251). The minter role is a stored, enumerable role set. grantMinter and revokeMinter (lines 1114-1128) are onlyMinter, so any current minter can add a new key and remove an old one by a direct call, with no signature; that call keeps working even after the minter's account has code. At the block the role has two members, 0xd903...b5d8 (also the only DEFAULT_ADMIN_ROLE member) and 0x9416...c00b, both without code. Simulated at the block, grantMinter and revokeMinter from 0xd903...b5d8 succeed and grantMinter from a non-minter reverts. The sale is closed (_open false, status COMING SOON) with _cursor 840 of TOTAL_SUPPLY 2,700; open(true) from a minter succeeds, so the sale can be restarted. The purchase signatures come from minter 0x9416...c00b: the signature of buy-tx, over _getSignedMessageHash(buyer, '2084', 0.005 ETH), recovers it (buy-signer).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a minter with code: buy and freeBuy compare the ecrecover result with the role set only (lines 1229-1231, 1249-1251).
- Ruled out: a path closed for good: a minter can reopen the sale with open(true), simulated at the block.
- Ruled out: a signature another party already acted on (rechecked later): the minter's signature is checked in the same call that takes the buyer's payment, and a failed check reverts the payment.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that forwards the gas the compiler gives it, not a constant below 6,100 (line 1298).
- Ruled out: a direct path for buyers: buy and freeBuy are the only purchase functions and both need the minter signature; withdraw, open and the role setters are minter-only calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
