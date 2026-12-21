---
id: optimismmintableerc20-3ef677a9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit compares the recovered address with owner (line 65); the holder's direct approve call is declared
  (line 136).
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  name: OptimismMintableERC20
  code: verified
  code_url: https://etherscan.io/address/0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2#code
  copies: 3
  family: 6ad7f38b88ea361e484993b6677dcbe7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: src/universal/OptimismMintableERC20.sol
  says: the contract's declaration line
  has: contract OptimismMintableERC20 is ERC20Permit, ISemver
  line: 23
  for:
  - name
- id: permit-head
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: draft-ERC20Permit.sol
  says: the header of permit
  has: function permit(
  line: 49
  for:
  - notes
- id: permit-body
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: draft-ERC20Permit.sol
  says: permit recovers the signer with ECDSA.recover
  has: address signer = ECDSA.recover(hash, v, r, s);
  lines:
  - 49
  - 68
  for:
  - what
- id: permit-cmp
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: draft-ERC20Permit.sol
  says: permit requires the recovered address to equal owner
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  line: 65
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: draft-ERC20Permit.sol
  says: permit then calls _approve
  has: _approve(owner, spender, value);
  line: 67
  for:
  - evidence-1
  - what
- id: permit-deadline
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: draft-ERC20Permit.sol
  says: permit's deadline guard
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  line: 58
  for:
  - notes
- id: permit-nonce
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: draft-ERC20Permit.sol
  says: permit's nonce is taken for owner
  has: _useNonce(owner)
  line: 60
  for:
  - notes
- id: recover-vrs
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: ECDSA.sol
  says: ECDSA.recover(hash, v, r, s) calls tryRecover
  has: tryRecover(hash, v, r, s)
  lines:
  - 169
  - 177
  for:
  - what
- id: ecrecover
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: ECDSA.sol
  says: tryRecover calls ecrecover
  has: address signer = ecrecover(hash, v, r, s);
  line: 157
  for:
  - what
- id: approve-head
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: ERC20.sol
  says: the header of approve
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  line: 136
  for:
  - justification
  - what
- id: approve-act
  source: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  file: ERC20.sol
  says: approve calls _approve with the caller as owner
  has: _approve(owner, spender, amount);
  line: 138
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  has: 1626ba7e
  absent: true
  says: the selector of ERC-1271 isValidSignature is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() reads 0
  for:
  - what
- id: valid
  call: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ba6efba8291d93280ae3815178723050c67ede0cdf336cedad2954bb581eb30c15f8e3ee7f377035cf9889fc848b58d2e0729a811c5c8e22d70edb63566a13254'
  is: ''
  says: permit with a valid signature of a throwaway owner does not revert
  for:
  - notes
- id: changed
  call: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ba6efba8291d93280ae3815178723050c67ede0cdf336cedad2954bb581eb30c15f8e3ee7f377035cf9889fc848b58d2e0729a811c5c8e22d70edb63566a13254'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with the value changed reverts with the invalid-signature reason
  for:
  - what
- id: changed-stub
  call: '0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ba6efba8291d93280ae3815178723050c67ede0cdf336cedad2954bb581eb30c15f8e3ee7f377035cf9889fc848b58d2e0729a811c5c8e22d70edb63566a13254'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same changed call, with code at the owner that returns the ERC-1271 magic value, still reverts with
    the invalid-signature reason
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x3ef677a9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit compares the recovered address with owner (line 65); the holder''s
    direct approve call is declared (line 136).; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit recovers with ECDSA.recover (lines 49-68, recover-vrs lines 169-177 reach tryRecover, ecrecover line 157), requires signer == owner (line 65), calls _approve (line 67); no-1271 shows isValidSignature selector absent; changed vs changed-stub differ only in code at the owner and both revert with the invalid-signature reason; approve header (line 136) and _approve line (138) back the direct twin; totalSupply() reads 0. No live/dormant/closed claim is made, only reads."
  claims: "2dc9621ff75a618e8a3208f6bae0424e45e848265b51b0d6ac4cb9fa177696db"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal owner, then calls _approve. An owner address given code that returns the ERC-1271 magic value is still refused with a bad signature. The holder's direct approve call is declared (line 136). totalSupply() reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x3ef677a9a6678c382c55c17d5d38a5bdcc632de2#code) requires the recovered address to equal owner, then approves.

## Reviewer notes

### Mechanism

permit-body: permit recovers with ECDSA.recover; recover-vrs and ecrecover: that library path reaches ecrecover; permit-cmp: the recovered address must equal owner; permit-act: permit calls _approve; permit-deadline and permit-nonce: its deadline and nonce lines; no-1271: the isValidSignature selector is absent; valid, changed, changed-stub: a valid signature runs, a changed value reverts, and code at the owner changes nothing; approve-head and approve-act: the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 branch: no-1271 and changed-stub show none was reached.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
