---
id: l1resolver-8a968ab9-rotate-signer-before-migrating
format: 2
title: ENS resolver stops answering if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a968ab9eb8c084fbc44c531058fc9ef945c3d61'
  name: L1Resolver
  code: verified
  code_url: https://etherscan.io/address/0x8a968ab9eb8c084fbc44c531058fc9ef945c3d61#code
  copies: 2
  family: 9daf28d7dc4f51dd5179cbd5cd9d7527
  upgradeable: 'no'
  admin: '0xee9eeaab0bb7d9b969d701f6f8212609edea252e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8a968ab9eb8c084fbc44c531058fc9ef945c3d61'
  file: src/lib/SignatureVerifier.sol
  line: 47
  has: address signer = ECDSA.recover(
  says: the signer of the gateway's response is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x8a968ab9eb8c084fbc44c531058fc9ef945c3d61'
  file: src/L1Resolver.sol
  line: 191
  has: if (_signer != signer) {
  says: the recovered signer must equal the stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x8a968ab9eb8c084fbc44c531058fc9ef945c3d61'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: the library reverts when ecrecover returns the zero address
  for:
  - what
- id: setter
  source: '0x8a968ab9eb8c084fbc44c531058fc9ef945c3d61'
  file: src/L1Resolver.sol
  line: 215
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8a968ab9eb8c084fbc44c531058fc9ef945c3d61'
  fn: signer()(address)
  is: '0x1e0b906b2350aabe06e8051670b083cce03287fd'
  says: the stored signer key
  for:
  - what
- id: keycode
  code: '0x1e0b906b2350aabe06e8051670b083cce03287fd'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: owner
  call: '0x8a968ab9eb8c084fbc44c531058fc9ef945c3d61'
  fn: owner()(address)
  is: '0xee9eeaab0bb7d9b969d701f6f8212609edea252e'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0xee9eeaab0bb7d9b969d701f6f8212609edea252e'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe, version 1.4.1
  for:
  - evidence-2
  - what
- id: threshold
  call: '0xee9eeaab0bb7d9b969d701f6f8212609edea252e'
  fn: getThreshold()(uint256)
  is: 2
  says: two of the Safe's owners must approve
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8a968ab9, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: none that change the card; note: the old row counted 2 transactions (last 2026-09-30) while the
    card says 0 in 90 days, and I could not reconcile them (no logs from the address on 2026-09-30, views leave
    none)'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ENS resolver stops answering if its signing key''s account takes real code. This ENS resolver accepts
    a gateway''s answer only if one stored key signed it with ECDSA. If that key''s account takes real code, answers
    are rejected until the owner, a multisig, sets a new key; an EIP-7702 delegation keeps working. Replace the
    signer key with setSigner before that key''s account moves to real code. INFORMATIONAL PQ-17 (confirmed), kept
    from the old entry. Refuter agree.'
related: []
---

## What happens

This ENS resolver accepts a gateway's answer only if one stored key signed it with ECDSA. If that key's account takes real code, answers are rejected until the owner, a multisig, sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x8a968ab9eb8c084fbc44c531058fc9ef945c3d61#code) recovers the signature with ECDSA and rejects any signer but the stored key.
- The [owner](https://etherscan.io/address/0xee9eeaab0bb7d9b969d701f6f8212609edea252e) can replace the key with setSigner; it is a Safe 1.4.1 with threshold 2.

## Reviewer notes

### Mechanism

resolveWithProof (L1Resolver.sol 182-196) passes the gateway's response to SignatureVerifier.verify, which recovers the signer with OpenZeppelin ECDSA.recover (SignatureVerifier.sol line 47) and returns it. The resolver reverts with InvalidSignature unless it equals the stored signer (line 191). ECDSA.recover reverts when ecrecover returns the zero address (ECDSA.sol 148-149, 173), which is what EIP-8151 makes it return for an account with real code. setSigner (onlyOwner) replaces the key. At block 26,438,999 the signer is an account with no code and no sent transactions; the owner is a Safe 1.4.1 contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: SignatureVerifier.verify and resolveWithProof have none (SignatureVerifier.sol 39-56, L1Resolver.sol 182-196).
- Ruled out: a gas amount fixed in the code: the recovery is the ECDSA library's, no gas is passed.
- Ruled out: the owner unable to act: it is a live Safe contract, threshold 2.
- Ruled out: other copies: the family has 2 addresses with this code; this card is only this address, whose state is read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
