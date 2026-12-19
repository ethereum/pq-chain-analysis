---
id: fwbfest-d72eb6c0-rotate-signer-before-migrating
format: 2
title: FWB Fest mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: signer unset, signed sale closed. A signer set later stops counting once its account takes
  real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd72eb6c069904fae424388a87e08701c1d45d4a8'
  name: FWBFest
  code: verified
  code_url: https://etherscan.io/address/0xd72eb6c069904fae424388a87e08701c1d45d4a8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0bdd3a8676bab89cafce1708e7dce8566cd13c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the allowance signer with setAllowancesSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd72eb6c069904fae424388a87e08701c1d45d4a8'
  file: contracts/SignedAllowance.sol
  line: 86
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-signed
  source: '0xd72eb6c069904fae424388a87e08701c1d45d4a8'
  file: contracts/Fest.sol
  line: 132
  has: _useAllowance(msg.sender, nonce, signature);
  says: mintSigned mints only after the allowance check
  for:
  - what
- id: setter
  source: '0xd72eb6c069904fae424388a87e08701c1d45d4a8'
  file: contracts/Fest.sol
  lines:
  - 207
  - 209
  has: function setAllowancesSigner(address newSigner) external onlyOwner {
  says: the owner can replace the allowance signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-setter
  source: '0xd72eb6c069904fae424388a87e08701c1d45d4a8'
  file: contracts/Fest.sol
  lines:
  - 200
  - 205
  has: isSignedSaleActive = _isSignedSaleActive;
  says: the owner can open or close the signed sale
  for:
  - what
- id: signer-unset
  call: '0xd72eb6c069904fae424388a87e08701c1d45d4a8'
  fn: allowancesSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the allowance signer is unset at the block
  for:
  - justification
  - what
- id: sale-closed
  call: '0xd72eb6c069904fae424388a87e08701c1d45d4a8'
  fn: isSignedSaleActive()(bool)
  is: false
  says: the signed sale is closed at the block
  for:
  - justification
  - what
- id: owner-is
  call: '0xd72eb6c069904fae424388a87e08701c1d45d4a8'
  fn: owner()(address)
  is: '0xd0bdd3a8676bab89cafce1708e7dce8566cd13c7'
  says: the owner is this address
  for:
  - action
  - what
- id: owner-plain
  code: '0xd0bdd3a8676bab89cafce1708e7dce8566cd13c7'
  is: empty
  says: the owner is an account without code, so it can send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d72eb6c0, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FWB Fest mint signer must be replaced before its account takes real code. FWBFest mints a token when
    the buyer shows an allowance signed with ECDSA by one stored signer key. That key is unset and the signed sale
    is closed; the owner can set both. A signer account that takes real code stops counting; an EIP-7702 delegation
    keeps working. Replace the allowance signer with setAllowancesSigner before that signer''s account takes real
    code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

FWBFest mints a token when the buyer shows an allowance signed with ECDSA by one stored signer key. That key is unset and the signed sale is closed; the owner can set both. A signer account that takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xd72eb6c069904fae424388a87e08701c1d45d4a8#code) recovers the signer with ECDSA and requires it to equal the stored key.
- [setAllowancesSigner](https://etherscan.io/address/0xd72eb6c069904fae424388a87e08701c1d45d4a8#code) lets the owner replace the key.

## Reviewer notes

### Mechanism

mintSigned (Fest.sol 124-133) requires isSignedSaleActive and calls _useAllowance, which calls validateSignature and then _validateSignature (SignedAllowance.sol 60-92). That recovers the signature of (caller, nonce, this contract) with OpenZeppelin ECDSA.recover and requires equality with _allowancesSigner. recover reverts on a zero result, so an unset key accepts nothing. The owner, a plain EOA with 173+ transactions, can call setAllowancesSigner and setIsSignedSaleActive. The flow has no ERC-1271 branch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _validateSignature has none (SignedAllowance.sol 86).
- Ruled out: a direct call that does the same act: mint() needs the public sale open (closed at the block) and 75 FWB (threshold read 0), so it is a different path; mintOwner is owner-only.
- Ruled out: key unset closing the path for good: the owner, a live EOA, can set the signer and open the signed sale.
- Ruled out: the last call in 90 days (selector 0xa22cb465, setApprovalForAll) does no recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
