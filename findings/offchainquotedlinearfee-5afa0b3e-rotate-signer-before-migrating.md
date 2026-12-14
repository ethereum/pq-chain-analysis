---
id: offchainquotedlinearfee-5afa0b3e-rotate-signer-before-migrating
format: 2
title: Signed fee quotes stop if the quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer moves its account to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  name: OffchainQuotedLinearFee
  code: verified
  code_url: https://etherscan.io/address/0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3#code
  copies: 4
  family: 60e83d8e963d023f79aae5516f136948
  upgradeable: 'no'
  admin: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Add a new quote signer with addQuoteSigner and remove the old one before its account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 177
  has: address signer = ECDSA.recover(digest, signature);
  says: the quote signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: inset
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 178
  has: if (!isQuoteSigner(signer)) revert InvalidSigner();
  says: a recovered address outside the signer set is refused
  for:
  - evidence-1
  - justification
  - what
- id: submit
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 84
  - 103
  has: _verifyQuoteSigner(sq, signature);
  says: submitQuote verifies the signer before storing any quote
  for:
  - what
- id: verify
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 161
  - 179
  has: bytes32 digest = ECDSA.toTypedDataHash(_domainSeparator(), structHash);
  says: the signer check builds an EIP-712 digest and recovers it, with no other branch
  for:
  - evidence-1
- id: ecrecover
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover ends in the ecrecover builtin
  for:
  - evidence-1
- id: store
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 109
  - 112
  has: bool updated = _storeStanding(sq);
  says: a quote is stored in the same call after the signer check
  for:
  - what
- id: stored
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 255
  has: if (sq.expiry > 0 && uint48(block.timestamp) <= sq.expiry) {
  says: a stored quote is used only until it expires
  for:
  - what
- id: add
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 144
  has: function addQuoteSigner(address _signer) external onlyOwner {
  says: the owner adds a quote signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 148
  has: function removeQuoteSigner(address _signer) external onlyOwner {
  says: the owner removes a quote signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fallback
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 196
  has: return _singleQuote(_computeLinearFee(maxFee, halfAmount, _amount));
  says: without a matching signed quote the fee falls back to the immutable linear fee
  for:
  - what
- id: claim
  source: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  file: contracts/token/fees/BaseFee.sol
  line: 58
  has: function claim(address beneficiary) external onlyOwner {
  says: collected fees belong to the owner, who claims them
  for:
  - whose
- id: signers
  call: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  fn: quoteSigners()(address[])
  is:
  - '0xed1829805de615eefc7303766d395ea0a1b2b04d'
  says: one quote signer is set at the block
  for:
  - what
- id: signercode
  code: '0xed1829805de615eefc7303766d395ea0a1b2b04d'
  is: empty
  says: the quote signer's account has no code, so it can sign today
  for:
  - what
- id: owner
  call: '0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3'
  fn: owner()(address)
  is: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
  says: the owner that can replace the quote signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
  min: 31
  says: the owner's key has sent 31 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5afa0b3e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Offchain-quoted linear fee contract: submitQuote accepts ECDSA-signed quotes only from a stored signer
    set the owner changes with addQuoteSigner and removeQuoteSigner; no ERC-1271 path. Live at block 26438999: one
    signer with no code, owner a key with 31 transactions. PQ-17 INFORMATIONAL. Corrections: transaction bullet,
    library version and team banner dropped. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitQuote recovers with ECDSA.recover and requires isQuoteSigner (AbstractOffchainQuoter.sol:177-178); one EOA signer set, owner (live EOA) rotates it via addQuoteSigner/removeQuoteSigner"
  claims: "0aca9e84e8315c3d6dcb349c69ce077e8080ca58ac51d63d2b5dc8af10601731"
related: []
---

## What happens

This fee contract takes fee quotes signed with ECDSA by a signer set the owner can change; its one signer has no code, so the path is live. A signer whose account takes real code is refused; fees then come from unexpired stored quotes, then the linear fee. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x5afa0b3e7ede17ca050f714ccf0d6135b83e5ce3#code) recovers each quote signature with ECDSA and refuses a signer outside the set.
- The [owner](https://etherscan.io/address/0xe95c605096a1ad38bac3e5210e145952cbdc6998) adds and removes quote signers.

## Reviewer notes

### Mechanism

submitQuote (AbstractOffchainQuoter.sol lines 84-103) tests the quote's own fields (expiry, issuedAt, submitter), then _verifyQuoteSigner (lines 161-179) builds an EIP-712 digest, recovers it with ECDSA.recover, which calls ecrecover, and requires the address to be in the stored signer set (line 178). An unknown signer reverts. A quote with expiry equal to issuedAt is kept for this transaction; another is stored per destination and recipient when its issuedAt is newer (OffchainQuotedLinearFee.sol lines 276-280). quoteTransferRemote uses the transient quote, then unexpired stored quotes (line 255), then the immutable linear fee (line 196). The owner adds and removes signers (lines 144, 148).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyQuoteSigner (lines 161-179) recovers with ECDSA.recover, which calls ecrecover, and has no other branch.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin (ECDSA.sol line 139), not a call with a gas constant.
- Ruled out: signature-rechecked: a quote is checked in the same call that stores it (lines 103-112).
- Ruled out: funds locked: the owner sweeps collected fees with claim (BaseFee.sol line 58), and transfers keep a fee from the linear fallback (line 196).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
