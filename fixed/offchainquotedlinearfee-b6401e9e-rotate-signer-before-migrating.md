---
id: offchainquotedlinearfee-b6401e9e-rotate-signer-before-migrating
format: 2
title: Hyperlane fee quotes stop if the quote signer moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer moves to real code; the owner Safe can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  name: OffchainQuotedLinearFee
  project: hyperlane
  code: verified
  code_url: https://etherscan.io/address/0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d#code
  copies: 183
  family: f788eae479187b2b0a36448c993a65dd
  upgradeable: 'no'
  admin: '0x8ff4c563f26db00e65bd93d9f662a51c304c09b0'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new quote signer with addQuoteSigner and remove the old one before that signer's account takes real
  code.
evidence_level: source
checks:
- id: submit
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 103
  has: _verifyQuoteSigner(sq, signature);
  says: submitQuote verifies the quote's signature before storing it
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 177
  has: address signer = ECDSA.recover(digest, signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 178
  has: if (!isQuoteSigner(signer)) revert InvalidSigner();
  says: the recovered address must be in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: ns
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 48
  has: erc7201:hyperlane.storage.AbstractOffchainQuoter
  says: the verified source is Hyperlane's
  for:
  - project
- id: ecdsa-zero
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: OpenZeppelin 4.9.0 calls ecrecover and flags a zero result as an invalid signature, with no ERC-1271 call
  for:
  - what
- id: ecdsa-revert
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: fallback
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 196
  has: return _singleQuote(_computeLinearFee(maxFee, halfAmount, _amount));
  says: with no valid quote, the fee is the immutable linear fee
  for:
  - what
- id: stored
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 255
  has: if (sq.expiry > 0 && uint48(block.timestamp) <= sq.expiry) {
  says: a standing quote already stored applies until it expires
  for:
  - what
- id: signer-nonce
  nonce: '0xed1829805de615eefc7303766d395ea0a1b2b04d'
  is: 0
  says: the quote signer has a nonce of 0
  for:
  - justification
- id: add
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 144
  has: function addQuoteSigner(address _signer) external onlyOwner {
  says: the owner can add a quote signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 148
  has: function removeQuoteSigner(address _signer) external onlyOwner {
  says: the owner can remove a quote signer
  for:
  - action
  - evidence-2
- id: claim
  source: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  file: contracts/token/fees/BaseFee.sol
  line: 58
  has: function claim(address beneficiary) external onlyOwner {
  says: collected fees leave only by the owner's claim
  for:
  - whose
- id: owner
  call: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  fn: owner()(address)
  is: '0x8ff4c563f26db00e65bd93d9f662a51c304c09b0'
  says: the owner is the Safe 0x8ff4...09b0
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: threshold
  call: '0x8ff4c563f26db00e65bd93d9f662a51c304c09b0'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs 2 signatures
  for:
  - evidence-2
  - justification
- id: signers
  call: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  fn: quoteSigners()(address[])
  is:
  - '0xed1829805de615eefc7303766d395ea0a1b2b04d'
  says: one quote signer is stored
  for:
  - what
- id: signer-code
  code: '0xed1829805de615eefc7303766d395ea0a1b2b04d'
  is: empty
  says: the quote signer has no code at the block
  for:
  - justification
- id: token
  call: '0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the fee token is USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6401e9e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OffchainQuotedLinearFee: quote signer by OZ 4.9 ECDSA, owner Safe can rotate signers; PQ-17 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitQuote checks the fee quote with OZ 4.9 ECDSA.recover against the stored quote signers, with no ERC-1271; the owner Safe (2 of 7) can add and remove signers, and no direct path sets quotes. PQ-17 INFORMATIONAL; whose operator, since fees leave only by the owner claim."
  claims: "ef7cfdb5badd9ad68ba7c0258a0a8eab826aed60f5b7921566000e4423e041cd"
related: []
---

## What happens

This USDT fee contract sets transfer fees from quotes that one stored signer signs with ECDSA. If that signer's account takes real code, new quotes revert; fees come from unexpired stored quotes, else from the fixed rate set at deployment. An EIP-7702 delegation keeps working.

## Evidence

- [submitQuote](https://etherscan.io/address/0xb6401e9e43f4fcab6a0ca7412cfe9de8d07e2e3d#code) recovers the signer with ECDSA and reverts unless it is a stored quote signer.
- The [owner](https://etherscan.io/address/0x8ff4c563f26db00e65bd93d9f662a51c304c09b0), a 2-of-7 Safe, can add and remove quote signers.

## Reviewer notes

### Mechanism

submitQuote (AbstractOffchainQuoter.sol, lines 84-117) checks expiry, issue time and the optional submitter, then _verifyQuoteSigner (lines 161-179) builds the EIP-712 digest, calls OpenZeppelin 4.9.0 ECDSA.recover and reverts InvalidSigner unless the recovered address is in the stored signer set. ECDSA.recover calls ecrecover and, when it returns zero, reverts with 'ECDSA: invalid signature' (ECDSA.sol lines 139-141, 27); it never asks the signer's code. A valid quote is stored in transient storage or as a standing quote that quoteTransferRemote uses; with none, the fee is the immutable linear fee (OffchainQuotedLinearFee.sol line 196). addQuoteSigner and removeQuoteSigner (lines 144-150) are onlyOwner. At block 26,438,999 the set holds one signer, 0xed18...b04d, an account with no code and a nonce of 0; the owner is a Safe 1.3.0 with a threshold of 2 of 7 owners.

### Checks

- Header facts: this address alone, at block 26,438,999; 183 addresses run this code.
- Ruled out: an ERC-1271 or code-first path for a signer with code: _verifyQuoteSigner uses only ECDSA.recover, and OpenZeppelin 4.9.0 ECDSA.recover calls ecrecover only and reverts on a zero result (ECDSA.sol lines 124-145, 88-92).
- Ruled out: a direct path for the same act (PQ-19): no function writes the quotes mapping or the transient quote except submitQuote, which always verifies a signature; the owner cannot set a quote directly, so the stored-key pattern applies.
- Ruled out: a signature another party holds and acts on later: a quote is checked in the same call that stores it, so it is not a rechecked signature.
- Ruled out: a dead path: the signer set is not empty (one signer with no code), and the owner Safe that can change it has 7 owners and a threshold of 2.
- Ruled out: a failure with nobody migrating: the family's replay 0x7812b50a...8d14 that runs out of gas under EIP-8151 is sent to 0x0bb40592a119b09141ae783f63215c5d6012f461, which runs other code, and never names this address in its calldata; it belongs to that contract.
- Ruled out: value: this address holds no ETH and no priced tokens at the block; collected fees leave only by the owner's claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
