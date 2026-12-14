---
id: pannotiafactory-c78bbc1b-rotate-signer-before-migrating
format: 2
title: Pannotia launch signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Launches work until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc78bbc1b9ec0184555afdbd636a37a7ba53f7acd'
  name: PannotiaFactory
  code: verified
  code_url: https://etherscan.io/address/0xc78bbc1b9ec0184555afdbd636a37a7ba53f7acd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x04847090e72cae0654badd7fdb4c3b073f3f965e'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Call setSigner with a key that stays a plain key before moving account 0x04847090e72cae0654badd7fdb4c3b073f3f965e
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc78bbc1b9ec0184555afdbd636a37a7ba53f7acd'
  file: src/PannotiaFactory.sol
  line: 449
  has: if (ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer) revert BadSignature();
  says: the quote signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc78bbc1b9ec0184555afdbd636a37a7ba53f7acd'
  file: src/PannotiaFactory.sol
  lines:
  - 248
  - 252
  has: function setSigner(address s) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xc78bbc1b9ec0184555afdbd636a37a7ba53f7acd'
  fn: signer()(address)
  is: '0x04847090e72cae0654badd7fdb4c3b073f3f965e'
  says: the stored signer at the block
  for:
  - action
  - what
  - whose
- id: owner
  call: '0xc78bbc1b9ec0184555afdbd636a37a7ba53f7acd'
  fn: owner()(address)
  is: '0x04847090e72cae0654badd7fdb4c3b073f3f965e'
  says: the owner at the block is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: signercode
  code: '0x04847090e72cae0654badd7fdb4c3b073f3f965e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c78bbc1b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pannotia launch signer must rotate its key before its account takes real code. A stored signer
    checked with ECDSA only that an owner or role admin can replace: PQ-17 INFORMATIONAL (a migration notice), was
    LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: launch is onlyRelayer and _verify (line 449) recovers signerSig by plain ECDSA against stored signer; setSigner onlyOwner; signer has no code at block"
  claims: "69bd8eb9f04cb24780f28a6ea65905c16b0e025e84ce860b299bf1aa43b05af5"
related: []
---

## What happens

Pannotia's factory launches a token only with a price quote signed by a stored platform signer, checked with ECDSA. If the signer's account takes real code, its quotes stop counting and launches revert; an EIP-7702 delegation keeps working.

## Evidence

- [_verify](https://etherscan.io/address/0xc78bbc1b9ec0184555afdbd636a37a7ba53f7acd#code) recovers the quote signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xc78bbc1b9ec0184555afdbd636a37a7ba53f7acd#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

launch (relayer only) calls _verify, which asks the creator through SignatureChecker (ERC-1271 capable) and then recovers signerSig with ECDSA.recover and compares it with the stored signer. No other path launches. setSigner is onlyOwner and replaces the signer for future launches. At the block the signer, owner and relayer are one account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for the signer: the quote check is plain ECDSA.recover compared to the stored address (line 449); only the creator goes through SignatureChecker.
- Ruled out: A direct launch without a quote: launch always runs _verify.
- Ruled out: Pause: paused is false at the block.
- Ruled out: Escrowed launch fees: creators can cancel or, after the deadline, reclaim them without the signer (cancel, reclaim); not claimed here.
- Ruled out: Owner is the same account as the signer, so after it takes real code it would also need the new signer set beforehand; setSigner is called as a plain transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
