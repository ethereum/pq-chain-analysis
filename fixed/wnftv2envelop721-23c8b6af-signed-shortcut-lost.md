---
id: wnftv2envelop721-23c8b6af-signed-shortcut-lost
format: 2
title: Wallet owner loses signed calls after moving to real code
status: candidate
severity: INFORMATIONAL
justification: Signed calls stop once the owner's account takes real code; the owner still acts by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23c8b6af786a2f738fecc24663303af1ee2d295f'
  name: WNFTV2Envelop721
  code: verified
  code_url: https://etherscan.io/address/0xd1a8980a0d4881c1e6594ac08b244be3b2310540#code
  proxy_of: '0xd1a8980a0d4881c1e6594ac08b244be3b2310540'
  copies: 9
  family: 91dc1edf1bf4d1f00d5c1e503880eb39
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use executeEncodedTx directly instead of signed calls once the owner's account takes real code.
evidence_level: source
checks:
- id: created
  code: '0x23c8b6af786a2f738fecc24663303af1ee2d295f'
  at: 24476125
  is: empty
  says: the address had no code before block 24,476,126
  for:
  - notes
- id: set
  source: '0xd1a8980a0d4881c1e6594ac08b244be3b2310540'
  file: src/impl/WNFTV2Envelop721.sol
  line: 268
  has: function setSignerStatus(address _address, bool _status) external onlyWnftOwner {
  says: setSignerStatus adds or removes a trusted signer
  for:
  - notes
- id: emit
  source: '0xd1a8980a0d4881c1e6594ac08b244be3b2310540'
  file: src/impl/WNFTV2Envelop721.sol
  line: 272
  has: emit EnvelopChangeSignerStatus(_address, _status);
  says: every change of a trusted signer emits EnvelopChangeSignerStatus
  for:
  - notes
- id: nolog
  logs: '0x23c8b6af786a2f738fecc24663303af1ee2d295f'
  topic: '0x1dde5e2f951b7975f66b58f143484c94f7e38241e103aeab9c6abaa0261e1fb2'
  from: 24476126
  to: 24478125
  count: 0
  says: no trusted signer was set in the address's first 2,000 blocks
  for:
  - notes
- id: status
  source: '0xd1a8980a0d4881c1e6594ac08b244be3b2310540'
  file: src/impl/WNFTV2Envelop721.sol
  line: 404
  has: return $.trustedSigners[_signer] || _signer == ownerOf(TOKEN_ID);
  says: a recovered signer counts if trusted or if it owns the wallet NFT
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd1a8980a0d4881c1e6594ac08b244be3b2310540'
  file: src/impl/WNFTV2Envelop721.sol
  line: 412
  has: ECDSA.tryRecover(
  says: executeEncodedTxBySignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x23c8b6af786a2f738fecc24663303af1ee2d295f'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x13B9cBcB46aD79878af8c9faa835Bee19B977D3D'
  says: the wallet NFT's owner at the block
  for:
  - what
- id: ownercode
  code: '0x13b9cbcb46ad79878af8c9faa835bee19b977d3d'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: direct
  source: '0xd1a8980a0d4881c1e6594ac08b244be3b2310540'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 222
  - 225
  has: onlyWnftOwner
  says: executeEncodedTx lets the owner make the same call directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xd1a8980a0d4881c1e6594ac08b244be3b2310540'
  file: src/impl/Singleton721.sol
  lines:
  - 44
  - 46
  has: _wnftOwnerOrApproved(msg.sender);
  says: onlyWnftOwner admits the NFT owner or an approved caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerstatus
  call: '0x23c8b6af786a2f738fecc24663303af1ee2d295f'
  fn: getSignerStatus(address)(bool)
  args:
  - '0x13B9cBcB46aD79878af8c9faa835Bee19B977D3D'
  is: true
  says: the NFT owner counts as a signer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23c8b6af-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: executeEncodedTxBySignature calls _isValidSigner, which recovers the signer with ECDSA.tryRecover
    over a digest bound to msg.sender and its nonce, and accepts it if trustedSigners holds it or it is ownerOf(1).
    executeEncodedTx does the same call for the NFT owner or an approved caller (onlyWnftOwner). setSignerStatus,
    owner-only, adds or removes trusted signers and emits EnvelopChangeSignerStatus. INFORMATIONAL PQ-19 under signed-shortcut-lost
    (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check (ECDSA-only recovery that accepts a trusted signer or ownerOf(1), and an onlyWnftOwner direct executeEncodedTx), so PQ-19 migration-notice at INFORMATIONAL with liveness impact follows the rules; the trusted-signer question stays open under Questions, so the card stays a candidate."
  claims: "5feb82816c769cec33045624105b6ff1119c5ca72d212da0063b1fcc6a670ed0"
related: []
---

## What happens

This Envelop smart wallet runs a call for anyone who presents a signature of a trusted signer or of the wallet NFT's owner. If the owner moves its account to real code, its signatures stop counting; an EIP-7702 delegation keeps working, and the owner can still make the same call directly.

## Evidence

- [executeEncodedTxBySignature](https://etherscan.io/address/0xd1a8980a0d4881c1e6594ac08b244be3b2310540#code) recovers the signer with ECDSA and accepts a trusted signer or the NFT owner.
- [executeEncodedTx](https://etherscan.io/address/0xd1a8980a0d4881c1e6594ac08b244be3b2310540#code) lets the NFT owner or an approved caller make the same call directly.

## Reviewer notes

### Mechanism

executeEncodedTxBySignature calls _isValidSigner, which recovers the signer with ECDSA.tryRecover over a digest bound to msg.sender and its nonce, and accepts it if trustedSigners holds it or it is ownerOf(1). executeEncodedTx does the same call for the NFT owner or an approved caller (onlyWnftOwner). setSignerStatus, owner-only, adds or removes trusted signers and emits EnvelopChangeSignerStatus.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: _isValidSigner has none.
- Ruled out: extra trusted signers: no EnvelopChangeSignerStatus in the 2,000 blocks after creation; later blocks not checked by a cited check.
- Ruled out: a fixed gas recovery: OpenZeppelin ECDSA uses the precompile with all gas.

### Questions

- Was any trusted signer added after block 24,478,125? Needs EnvelopChangeSignerStatus logs over the full range.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
