---
id: xrunetoken-5529ee1b-signed-shortcut-lost
format: 2
title: xRune holders whose accounts take real code lose vote delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: delegate() still works by direct call, and nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68'
  name: xRuneToken
  code: verified
  code_url: https://etherscan.io/address/0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ff2df5307b6d589152c262ae41ab32b58d54ef4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call delegate() directly, or to delegate by signature before moving their accounts to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68'
  file: browser/xRuneToken.sol
  line: 116
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-delegate
  source: '0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68'
  file: browser/xRuneToken.sol
  lines:
  - 117
  - 120
  has: return _delegate(signatory, delegatee);
  says: after the nonzero, nonce and expiry checks, the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: direct
  source: '0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68'
  file: browser/xRuneToken.sol
  lines:
  - 67
  - 69
  has: return _delegate(msg.sender, delegatee);
  says: delegate() delegates the caller's votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68'
  fn: totalSupply()(uint256)
  is: '0'
  says: no xRune is in circulation at the block
  for:
  - evidence-2
  - what
- id: mint
  source: '0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68'
  file: browser/xRuneToken.sol
  line: 10
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: only the owner can mint
  for:
  - what
- id: owner
  call: '0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68'
  fn: owner()(address)
  is: '0x1ff2df5307b6d589152c262ae41ab32b58d54ef4'
  says: the owner, which can mint, is this address
  for:
  - what
- id: owner-code
  code: '0x1ff2df5307b6d589152c262ae41ab32b58d54ef4'
  is: contract
  says: the owner is a contract
  for:
  - what
- id: pools
  call: '0x1ff2df5307b6d589152c262ae41ab32b58d54ef4'
  fn: poolLength()(uint256)
  is: '0'
  says: the owner contract has no pools at the block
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
- who: r-5529ee1b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: xRuneToken delegateBySig ECDSA-only, delegate() open (lines 67-69); supply 0, owner
    contract can mint. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: xrunetoken-5529ee1b-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "850cb57ca28b0095a65580485031c910be4e0d51b80c5a4d4a3a779bfd932db9"
related: []
---

## What happens

xRuneToken lets a holder delegate its votes by a direct call or by an ECDSA signature anyone can submit. A holder whose account takes real code loses the signed path and keeps the direct call; an EIP-7702 delegation keeps working. The supply is zero at this block; only the owner can mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68#code) recovers the signer with ecrecover and delegates its votes; delegate() does the same for the caller.
- totalSupply() returns 0 on the [token](https://etherscan.io/address/0x5529ee1bc8032dcd5c90f2e4cfd1173bd220bc68#readContract).

## Reviewer notes

### Mechanism

delegateBySig (lines 80-121) builds an EIP-712 digest, recovers the signatory with ecrecover (line 116), requires it to be nonzero, its nonce to match and the expiry not to have passed, then calls _delegate(signatory, delegatee). delegate (lines 67-69) calls _delegate(msg.sender, delegatee), the same act without a signature. _delegate records the delegate and moves the delegator's balance as votes. The guards on the signed path are the zero-signer, nonce and expiry checks; there is no pause flag or role check. mint (line 10) is onlyOwner; owner() is a contract at 0x1ff2df53…4ef4 whose poolLength() is 0 at the block, and totalSupply() is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: delegateBySig has none (lines 80-121).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards the available gas.
- Ruled out: a signature another party relies on later: the signature acts at once and the signer can re-delegate directly at any time.
- Ruled out: a proxy or upgrade path: the tool found no proxy slots and no DELEGATECALL; the code is final.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
