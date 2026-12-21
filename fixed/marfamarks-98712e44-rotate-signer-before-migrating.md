---
id: marfamarks-98712e44-rotate-signer-before-migrating
format: 2
title: Marfa Marks mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Mint approval stops once the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98712e44c91d2948aaa00900734637c7ec2ff994'
  name: MarfaMarks
  code: verified
  code_url: https://etherscan.io/address/0x98712e44c91d2948aaa00900734637c7ec2ff994#code
  copies: 1
  upgradeable: 'no'
  admin: '0x192af4a188aa9edc8afd67fa759d1b6072811384'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setSignVerifier with a new key before the signer key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x98712e44c91d2948aaa00900734637c7ec2ff994'
  file: MarfaMarks.sol
  line: 2579
  has: ECDSA.recover(message, sig) == signVerifier,
  says: the signature is recovered with ECDSA and compared to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x98712e44c91d2948aaa00900734637c7ec2ff994'
  file: MarfaMarks.sol
  lines:
  - 2514
  - 2516
  has: function setSignVerifier(address verifier) external onlyOwner
  says: the owner can replace the stored signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x98712e44c91d2948aaa00900734637c7ec2ff994'
  fn: owner()(address)
  is: '0x192AF4a188AA9edC8afd67fA759d1b6072811384'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x98712e44c91d2948aaa00900734637c7ec2ff994'
  slot: '0xc'
  is: '0x000000000000000000000000b9793d25a3dcbde7d09e57b3830a169497217019'
  says: the stored signer is 0xb979...7019
  for:
  - what
- id: pm
  call: '0x98712e44c91d2948aaa00900734637c7ec2ff994'
  fn: publicMinting()(bool)
  is: 'false'
  says: public minting is off at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-98712e44, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Marfa Marks mint signer must rotate its key before moving to real code. Marfa Marks mints an NFT
    when the buyer shows a signature from one stored key, checked with ECDSA. If that key''s account takes real
    code, minting stops; an EIP-7702 delegation keeps working. Public minting is switched off now; the owner can
    switch it on and replace the key. Call setSignVerifier with a new key before the signer key''s account takes
    real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
related: []
---

## What happens

Marfa Marks mints an NFT when the buyer shows a signature from one stored key, checked with ECDSA. If that key's account takes real code, minting stops; an EIP-7702 delegation keeps working. Public minting is switched off now; the owner can switch it on and replace the key.

## Evidence

- [mint](https://etherscan.io/address/0x98712e44c91d2948aaa00900734637c7ec2ff994#code) requires the ECDSA-recovered address to equal the stored signer.

## Reviewer notes

### Mechanism

mint (lines 2557-2600) hashes msg.sender, recovers the signer of sig with ECDSA.recover and requires it to equal signVerifier, set in the constructor to 0xb979...7019 (storage slot 12). It has no ERC-1271 path. setSignVerifier (line 2514) replaces it and is onlyOwner. The signer is a plain account with nonce 0 at the block. publicMinting is false at the block, so mint reverts today. ownerMintTo needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: mint has none (lines 2557-2600).
- Ruled out: owner path without signature: ownerMintTo mints with no signature, so minting does not depend on the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
