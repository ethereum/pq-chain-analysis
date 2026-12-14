---
id: applefitoken-1f8ecd4e-signed-shortcut-lost
format: 2
title: Delegation by signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the holder's own delegate call stays open, and no one holds a balance
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f'
  name: AppleFiToken
  code: verified
  code_url: https://etherscan.io/address/0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x239e71144d9a24241c64c3d237368c3a3508a0e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call delegate from the holder's own account before it takes real code, instead of delegating by signature.
evidence_level: source
checks:
- id: supply
  call: '0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - justification
  - what
- id: ecrec
  source: '0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f'
  file: browser/applefitoken.sol
  line: 897
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: apply
  source: '0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f'
  file: browser/applefitoken.sol
  line: 901
  has: return _delegate(signatory, delegatee);
  says: the delegation is made for the recovered address
  for:
  - what
- id: direct
  source: '0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f'
  file: browser/applefitoken.sol
  line: 849
  has: return _delegate(msg.sender, delegatee);
  says: delegate acts for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f'
  file: browser/applefitoken.sol
  line: 791
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: mint is owner-only
  for:
  - what
- id: owner
  call: '0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f'
  fn: owner()(address)
  args: []
  is: '0x239E71144d9A24241c64C3d237368c3a3508A0E8'
  says: the owner is this address
  for:
  - what
- id: declsig
  source: '0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f'
  file: browser/applefitoken.sol
  line: 861
  has: function delegateBySig(
  says: the function is named delegateBySig
  for:
  - evidence-1
  - what
- id: decldir
  source: '0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f'
  file: browser/applefitoken.sol
  line: 848
  has: function delegate(address delegatee) external {
  says: the function is named delegate
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1f8ecd4e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: delegateBySig recovers with ecrecover only, delegate from the holder works;
    supply 0; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover only (applefitoken.sol:897, no ERC-1271); delegate(msg.sender) at 849 stays; totalSupply 0; mint onlyOwner at 791; function names read at 848/861."
  claims: "26d6ad7b1d19a1e3d22a809ed80dba754f0a61991c9cdf1c74615622794e8cd7"
related: []
---

## What happens

Total supply is 0 and no one holds a balance at the block. delegateBySig recovers the signer with ecrecover and delegates that address's votes. A holder whose account takes real code can no longer delegate by signature; delegate from the holder still works. The owner can mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f#code) recovers the signer with ecrecover.
- [delegate](https://etherscan.io/address/0x1f8ecd4ea51903e52fbc2e81da59f2d59e81cf1f#code) delegates from msg.sender with no signature.

## Reviewer notes

### Mechanism

ecrec shows the signature is recovered with ecrecover; apply shows the recovered address is the one whose votes move. direct shows the holder's own path. supply shows the token is dormant; mint and owner show the owner can create balances. declsig and decldir show the two function names.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
