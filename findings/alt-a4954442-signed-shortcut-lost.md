---
id: alt-a4954442-signed-shortcut-lost
format: 2
title: Signed delegation path and the direct delegate call of one token
status: confirmed
severity: INFORMATIONAL
justification: The same delegation is open by a direct delegate call; the signed path recovers with ecrecover.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  name: ALT
  code: verified
  code_url: https://etherscan.io/address/0xa49544428aa25ffead6c218258dd5b18f1f9b9e2#code
  copies: 2
  family: 65d993aaed6d9e27d10a3bacb9d6e374
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  file: ALT.sol
  line: 9
  has: contract ALT {
  says: the contract declaration line
  for:
  - name
- id: sig-hdr
  source: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  file: ALT.sol
  line: 166
  has: function delegateBySig(
  says: the signed function header
  for:
  - evidence-1
  - justification
  - what
- id: sig-body
  source: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  file: ALT.sol
  lines:
  - 166
  - 175
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole signed function recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  file: ALT.sol
  line: 174
  has: return _delegate(signatory, delegatee);
  says: the signed function delegates for the recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: twin-hdr
  source: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  file: ALT.sol
  line: 153
  has: function delegate(address delegatee) public {
  says: the direct function header
  for:
  - evidence-2
  - justification
  - what
- id: twin-act
  source: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  file: ALT.sol
  line: 154
  has: return _delegate(msg.sender, delegatee);
  says: the direct function delegates for msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: dele-hdr
  source: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  file: ALT.sol
  line: 228
  has: function _delegate(address delegator, address delegatee) internal {
  says: the internal delegate header
  for:
  - evidence-1
  - evidence-2
- id: no1271
  bytecode: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  says: the runtime code does not contain the selector 1626ba7e
  has: 1626ba7e
  absent: true
  for:
  - what
- id: supply
  call: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  fn: totalSupply()(uint256)
  is: '21000000000000000000000000'
  says: totalSupply reads this value
  for:
  - what
- id: diff-ok
  call: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000d10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c41823d7f7280d465c0bbdc1c072dd4e9ba9055238cf807f93e057f10a25bdbde2f9a4cfb4869ef9aaaced9bf47251b2cbf1f80fd1005b68e687264d3e3ea9fbb'
  is: 0x
  says: delegateBySig with a test key's signature, nonce 0, returns
  for:
  - what
- id: diff-bad
  call: '0xa49544428aa25ffead6c218258dd5b18f1f9b9e2'
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000d10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c41823d7f7280d465c0bbdc1c072dd4e9ba9055238cf807f93e057f10a25bdbde2f9a4cfb4869ef9aaaced9bf47251b2cbf1f80fd1005b68e687264d3e3ea9fbb'
  reverts_with: 'Comp::delegateBySig: invalid nonce'
  says: the same call with nonce 1 reverts with the invalid-nonce message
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
- who: r-0xa4954442, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The same delegation is open by a direct delegate call; the signed path recovers
    with ecrecover.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: sig-body/sig-act (ecrecover, delegate for signer), twin-hdr/twin-act (msg.sender), no1271, supply, diff-ok/diff-bad (only the nonce differs; the signed path is live and unguarded beyond nonce/expiry)."
  claims: "01e71291d5ddb52aaaeb8efa63a02418634958725a735a756e51503d615eb30a"
related: []
---

## What happens

delegateBySig recovers its signer with ecrecover and delegates for that signer. delegate delegates for msg.sender. The bytecode has no selector 1626ba7e. A test key's signature passes; nonce 1 reverts as invalid nonce. totalSupply reads 21000000000000000000000000.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xa49544428aa25ffead6c218258dd5b18f1f9b9e2#code) recovers the signer with ecrecover and calls _delegate for it.
- [delegate](https://etherscan.io/address/0xa49544428aa25ffead6c218258dd5b18f1f9b9e2#code) calls _delegate for msg.sender.

## Reviewer notes

### Mechanism

sig-hdr, sig-body and sig-act show delegateBySig recovers a signer and delegates for it; twin-hdr and twin-act show the direct delegate call; no1271 shows the bytecode read; diff-ok and diff-bad show a call with a test key's signature returns and the same call with nonce 1 reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 branch: no1271 reads the bytecode for the selector 1626ba7e and finds it absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
