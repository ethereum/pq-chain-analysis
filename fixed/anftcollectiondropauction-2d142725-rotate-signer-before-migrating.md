---
id: anftcollectiondropauction-2d142725-rotate-signer-before-migrating
format: 2
title: Drop collection's public mint stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Public mint stops if its signer takes real code; the factory owner can replace that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d14272592ef5ac65f3e0c1bcc886a4c3a69f666'
  name: aNFTCollectionDropAuction
  code: verified
  code_url: https://etherscan.io/address/0xf289715db5ba7fa3e1ea9b61e0e1be8f29d83445#code
  proxy_of: '0xf289715db5ba7fa3e1ea9b61e0e1be8f29d83445'
  copies: 2
  family: 0992883d56bf6f3bca2787a0f6357617
  admin: '0x38260420f63ae6ddf203dd5424ba0f8b393efb6c'
value:
  usd: 36
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the factory owner call changePublicMintSigner with a new key before the signer's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf289715db5ba7fa3e1ea9b61e0e1be8f29d83445'
  file: contracts/aNFTLogic.sol
  line: 192
  has: ECDSA.recover(signedHash, signature) == aNFTFactoryInterface(factory).getPublicMintSigner()
  says: the recovered address must equal the factory's public mint signer
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xf289715db5ba7fa3e1ea9b61e0e1be8f29d83445'
  file: contracts/aNFTLogic.sol
  line: 112
  has: _validateRequest(timestamp, signature);
  says: the public mint function validates the signature
  for:
  - what
- id: mintgate
  source: '0xf289715db5ba7fa3e1ea9b61e0e1be8f29d83445'
  file: contracts/aNFTLogic.sol
  line: 106
  has: require(mintState, 'public mint is not active');
  says: the public mint needs mintState
  for:
  - what
- id: zero
  source: '0xf289715db5ba7fa3e1ea9b61e0e1be8f29d83445'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: if (signer == address(0)) {
  says: a zero recovery is an InvalidSignature error, which recover turns into a revert
  for:
  - justification
  - what
- id: factory-slot
  storage: '0x2d14272592ef5ac65f3e0c1bcc886a4c3a69f666'
  slot: '0xd'
  is: '0x000000000000000000000000b3b6ab916bcb4ba52e464671091b0cf0f37bd892'
  says: the clone's factory is 0xb3b6ab91...
  for:
  - what
- id: signer-read
  call: '0xb3b6ab916bcb4ba52e464671091b0cf0f37bd892'
  fn: getPublicMintSigner()(address)
  is: '0x0774F485FF8CcF1DE079a3E9Eb4e97395b320E51'
  says: the factory's public mint signer
  for:
  - what
- id: setter
  source: '0xb3b6ab916bcb4ba52e464671091b0cf0f37bd892'
  file: contracts/aNFTFactory.sol
  line: 140
  has: function changePublicMintSigner(address _publicMintSigner) external onlyOwner {
  says: the factory owner can replace the public mint signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fowner
  call: '0xb3b6ab916bcb4ba52e464671091b0cf0f37bd892'
  fn: owner()(address)
  is: '0xC309853a763586aC6F08131dD79913761c696c93'
  says: the factory's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fowner-eoa
  code: '0xc309853a763586ac6f08131dd79913761c696c93'
  is: empty
  says: the factory owner is a plain account
  for:
  - action
- id: mintstate
  call: '0x2d14272592ef5ac65f3e0c1bcc886a4c3a69f666'
  fn: mintState()(bool)
  is: 'false'
  says: the public mint is off at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d142725, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: aNFT collection (drop auction): its public mint reverts if the factory''s public mint signer
    moves to real code; only the factory owner can replace it, through changePublicMintSigner. A migration notice
    (PQ-17), re-rated from the old LOW to INFORMATIONAL. The public mint is off at the block (mintState false),
    and the collection''s owner can switch it on. whose stays empty. The refuter agreed. The factory 0xb3b6ab91
    has its own queue row.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: aNFTLogic.sol:190-193 recovers with ECDSA.recover against getPublicMintSigner; changePublicMintSigner (aNFTFactory.sol:140) is onlyOwner; no ERC-1271 path or signature-free public mint."
  claims: "b46aea3d25c0fbea8698600e8b671ec9e0eecb5da2eb04f0635e42a6eefa5ce5"
related: []
---

## What happens

This collection sells its public mint only against a signature from its factory's public mint signer. If that signer's account takes real code, the mint reverts until the factory owner replaces the key. At the block the public mint is switched off.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0xf289715db5ba7fa3e1ea9b61e0e1be8f29d83445#code) compares the recovered address with the factory's public mint signer.
- [changePublicMintSigner](https://etherscan.io/address/0xb3b6ab916bcb4ba52e464671091b0cf0f37bd892#code) lets the factory owner replace that signer.

## Reviewer notes

### Mechanism

mint (aNFTLogic.sol 105-116) requires mintState, then _validateRequest (195-199) marks the hash used at the factory and calls _isValidSignature (190-193), which recovers the signature with OpenZeppelin ECDSA.recover and compares it with factory.getPublicMintSigner(). The clone stores the factory at slot 13. Under EIP-8151 a signer with real code recovers to zero and ECDSA.tryRecover returns InvalidSignature, so recover reverts. The factory's changePublicMintSigner (aNFTFactory.sol 140-142) replaces the key and is onlyOwner. Allowlist, claim-list and owner mints use no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: _isValidSignature (aNFTLogic.sol 190-193) has none.
- Ruled out: a direct path for the public mint: mint needs a signature; allowlist and claim-list mints (merkle proofs) and the owner's mintBatch do not, so those stay open.
- Ruled out: funds at risk: the signature gates only the public mint; withdraw, refunds and the allowlist paths do not use it.
- Ruled out: the factory's other signer (collection creation) is a separate key and does not touch this collection.
- Ruled out: other clones of the same implementation and the factory 0xb3b6ab916bcb4ba52e464671091b0cf0f37bd892 itself read the same signer; the factory is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
