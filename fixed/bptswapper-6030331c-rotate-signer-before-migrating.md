---
id: bptswapper-6030331c-rotate-signer-before-migrating
format: 2
title: Oracle signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Feeds signed by a listed signer stop counting once its account takes real code; setOracleSigner can
  replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6030331c9225ee5ae3f3d08fbd19e8bf053df498'
  name: BPTSwapper
  code: verified
  code_url: https://etherscan.io/address/0x6030331c9225ee5ae3f3d08fbd19e8bf053df498#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x6030331c9225ee5ae3f3d08fbd19e8bf053df498'
  file: BPTSwapper.sol
  line: 32
  has: contract BPTSwapper is BaseAction, OracledAction
  says: the contract declaration
  for:
  - name
  - what
- id: recover
  source: '0x6030331c9225ee5ae3f3d08fbd19e8bf053df498'
  file: OracledAction.sol
  lines:
  - 111
  - 118
  has: signer = ecrecover(message, v, r, s);
  says: the feed signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x6030331c9225ee5ae3f3d08fbd19e8bf053df498'
  file: OracledAction.sol
  line: 93
  has: if (signer != address(0) && isOracleSigner(signer)) {
  says: the recovered address is used only through the isOracleSigner test
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x6030331c9225ee5ae3f3d08fbd19e8bf053df498'
  file: OracledAction.sol
  line: 103
  has: return smartVault.getPrice(base, quote);
  says: without a listed signer the price comes from the smart vault
  for:
  - what
- id: setter
  source: '0x6030331c9225ee5ae3f3d08fbd19e8bf053df498'
  file: OracledAction.sol
  line: 56
  has: function setOracleSigner(address signer, bool allowed) external auth returns (bool success) {
  says: setOracleSigner adds or removes a listed signer
  for:
  - justification
- id: signers
  call: '0x6030331c9225ee5ae3f3d08fbd19e8bf053df498'
  fn: getOracleSigners()(address[])
  is:
  - '0xB3AfB6DB38a8E72905165c1fBB96772e63560790'
  says: the stored list reads one address
  for:
  - what
- id: nocode
  code: '0xb3afb6db38a8e72905165c1fbb96772e63560790'
  is: empty
  says: the listed signer has no code
  for:
  - what
- id: nonce
  nonce: '0xb3afb6db38a8e72905165c1fbb96772e63560790'
  min: 1
  says: the listed signer has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x6030331c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Feeds signed by a listed signer stop counting once its account takes real
    code; setOracleSigner can replace the signer.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: name, recover (ecrecover), compare (isOracleSigner gate), fallback (smartVault.getPrice), setter, signers (one address), nocode, nonce 180878 all re-ran ok; the signed path is stated live from the guards read."
  claims: "b8dd4fbde67ff310173b9d9a3199145a225f73d5980686c8063a1accf0adcdad"
related: []
---

## What happens

BPTSwapper uses a price signed in extra call data when ecrecover returns an address isOracleSigner lists. The stored list reads one address, an account with no code that has sent transactions. If it moves to real code, its feeds stop counting and the smart vault's price is used.

## Evidence

- [BPTSwapper](https://etherscan.io/address/0x6030331c9225ee5ae3f3d08fbd19e8bf053df498#code) recovers the feed signer with ecrecover and checks it with isOracleSigner.

## Reviewer notes

### Mechanism

recover: ecrecover of the signed feeds; compare: the recovered address must pass isOracleSigner, else fallback returns the smart vault's price; setter: setOracleSigner changes the list; signers, nocode, nonce: the one listed signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 and a direct twin are not stated here: see checks recover, compare and fallback.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setOracleSigner carries the same Mimic-fi `auth` gate as erc20claimer2-46adec41 (confirmed there directly against the node: AUTH_SENDER_NOT_ALLOWED for a stranger); same template, same gate. Holds.
