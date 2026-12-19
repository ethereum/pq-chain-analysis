---
id: token-64a1123f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit works for any signer that recovers by ECDSA; a holder whose account takes real code can still
  approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64a1123fa91678b54ab0941ad0db5b6e77ee15af'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x64a1123fa91678b54ab0941ad0db5b6e77ee15af#code
  copies: 2
  family: 29e835fb76c06806e3f8802b4690d654
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve themselves, not sign a permit, before moving their account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x64a1123fa91678b54ab0941ad0db5b6e77ee15af'
  fn: totalSupply()(uint256)
  is: 1000000000000000
  says: total supply is 1,000,000,000,000,000 base units, so the token is in circulation
  for:
  - what
- id: name
  source: '0x64a1123fa91678b54ab0941ad0db5b6e77ee15af'
  file: contracts/Token.sol
  line: 13
  has: contract Token is TokenBase, ERC20Capped, AccessControl {
  says: the contract is declared Token
  for:
  - notes
- id: recover
  source: '0x64a1123fa91678b54ab0941ad0db5b6e77ee15af'
  file: contracts/common/TokenBase.sol
  lines:
  - 61
  - 63
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner argument
  for:
  - evidence-1
  - what
- id: ok
  call: '0x64a1123fa91678b54ab0941ad0db5b6e77ee15af'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x64cF84B179537d353E63A287A4aEF8E2aEBB566E'
  - '0x0000000000000000000000000000000000001234'
  - '100'
  - 4102444800
  - 28
  - '0xb6edb8f181bb042bebf3114496728bd8ad867daa6ca400f41394276e0aa171b1'
  - '0x5e3f5f40f34f2e621d7e2b6a3fe43c2df58a0cf4f91431ac2e89513cac30a8be'
  is: ''
  says: permit with a throwaway key's valid signature runs without reverting
  for:
  - justification
  - what
- id: okcode
  call: '0x64a1123fa91678b54ab0941ad0db5b6e77ee15af'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x64cF84B179537d353E63A287A4aEF8E2aEBB566E'
  - '0x0000000000000000000000000000000000001234'
  - '100'
  - 4102444800
  - 28
  - '0xb6edb8f181bb042bebf3114496728bd8ad867daa6ca400f41394276e0aa171b1'
  - '0x5e3f5f40f34f2e621d7e2b6a3fe43c2df58a0cf4f91431ac2e89513cac30a8be'
  is: ''
  says: 'the same call, with ERC-1271-answering code placed at the owner, also runs without reverting: the owner''s
    code is not asked'
  override:
    '0x64cf84b179537d353e63a287a4aef8e2aebb566e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: bad
  call: '0x64a1123fa91678b54ab0941ad0db5b6e77ee15af'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x64cF84B179537d353E63A287A4aEF8E2aEBB566E'
  - '0x0000000000000000000000000000000000001234'
  - '101'
  - 4102444800
  - 28
  - '0xb6edb8f181bb042bebf3114496728bd8ad867daa6ca400f41394276e0aa171b1'
  - '0x5e3f5f40f34f2e621d7e2b6a3fe43c2df58a0cf4f91431ac2e89513cac30a8be'
  is: ''
  says: the same signature on a different value reverts
  reverts: true
  for:
  - notes
- id: approve
  call: '0x64a1123fa91678b54ab0941ad0db5b6e77ee15af'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 100
  from: '0x64cF84B179537d353E63A287A4aEF8E2aEBB566E'
  is: true
  says: the holder's own approve call succeeds
  for:
  - action
  - justification
  - what
- id: approvesrc
  source: '0x64a1123fa91678b54ab0941ad0db5b6e77ee15af'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 131
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the allowance for the caller with no signature
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x64a1123f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (contracts/common/TokenBase.sol:61-63) only ECDSA-recovers and compares with owner; okcode passes with 1271 code at owner; approve (ERC20.sol:127-131) needs no signature; supply read."
  claims: "8e8b226922df7f03e7193498b16281f1232f56c512abf58732bb12220d3c6688"
related: []
---

## What happens

The token has a supply in circulation and its permit accepts a valid ECDSA signature from the owner. The owner's own code is never asked, so a holder whose account takes real code can no longer permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x64a1123fa91678b54ab0941ad0db5b6e77ee15af#code) recovers the signer with ECDSA and reverts unless it is the owner.

## Reviewer notes

### Mechanism

recover shows the permit path ends in an ECDSA recovery compared with the owner; ok and okcode show the same valid signature passes with and without code at the owner; bad shows a wrong value reverts; approve and approvesrc show the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch in permit: okcode shows code answering the magic value at the owner changes nothing, and recover shows only the ECDSA compare.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
