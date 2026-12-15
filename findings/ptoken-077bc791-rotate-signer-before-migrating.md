---
id: ptoken-077bc791-rotate-signer-before-migrating
format: 2
title: Trusted signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from the stored key stop counting if its account takes real code; the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x077bc7913de05e0281bb5ba6bb33e897ec32318f'
  name: PToken
  code: verified
  code_url: https://etherscan.io/address/0x81c393d003cfbc7f143ec1bbfe2b52f3c5419c2f#code
  proxy_of: '0x81c393d003cfbc7f143ec1bbfe2b52f3c5419c2f'
  copies: 5
  family: db90706f8504955bc3c179928afd00ca
  upgradeable: 'yes'
  admin: '0x92a6402087c86c221f4adec2bc11e275e36fd78a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setTrustedSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x81c393d003cfbc7f143ec1bbfe2b52f3c5419c2f'
  file: PToken.sol
  line: 2958
  has: contract PToken is
  says: the contract is named PToken
  for:
  - name
- id: ecdsa
  source: '0x81c393d003cfbc7f143ec1bbfe2b52f3c5419c2f'
  file: PToken.sol
  line: 2877
  has: if (keccak256(blob).toEthSignedMessageHash().recover(signature) == gsnTrustedSigner) {
  says: the relayed-call signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x81c393d003cfbc7f143ec1bbfe2b52f3c5419c2f'
  file: PToken.sol
  line: 2830
  has: function setTrustedSigner(address _gsnTrustedSigner) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x077bc7913de05e0281bb5ba6bb33e897ec32318f'
  fn: gsnTrustedSigner()(address)
  is: '0xa8110626E050715e8fdD5D00BA2d09e0d216E3cc'
  says: the stored trusted signer
  for:
  - what
- id: owner
  call: '0x077bc7913de05e0281bb5ba6bb33e897ec32318f'
  fn: owner()(address)
  is: '0x789e39e46117DFaF50A1B53A98C7ab64750f9Ba3'
  says: the owner
  for:
  - action
  - what
- id: signercode
  code: '0xa8110626e050715e8fdd5d00ba2d09e0d216e3cc'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: signernonce
  nonce: '0xa8110626e050715e8fdd5d00ba2d09e0d216e3cc'
  is: 27
  says: the signer has sent 27 transactions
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
- who: r-0x077bc791, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored key stop counting if its account takes real code;
    the owner can replace the key first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptRelayedCall (PToken.sol:2877) approves only when recover(signature)==gsnTrustedSigner; onlyOwner setTrustedSigner (2830) replaces it; signer no code, nonce 27 read."
  claims: "7eeb7342b10323fc4ac9ac482151f7497f6d289368735c38ac40a915520a0e8e"
related: []
---

## What happens

A relayed call is approved only if its signature recovers with ECDSA to the stored trusted signer. That signer's account has no code and has sent 27 transactions; the owner can replace it.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0x81c393d003cfbc7f143ec1bbfe2b52f3c5419c2f#code) recovers the signature and compares it with the stored signer.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address compared with the stored signer; signer reads that signer; setter shows the owner-only function that replaces it; owner reads the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: signercode and signernonce read the signer's account: no code, 27 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
