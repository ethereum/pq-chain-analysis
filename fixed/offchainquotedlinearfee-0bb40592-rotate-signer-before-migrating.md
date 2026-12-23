---
id: offchainquotedlinearfee-0bb40592-rotate-signer-before-migrating
format: 2
title: Fee quotes are refused if a quote signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: A quote signer that moves its account to real code is refused; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  name: OffchainQuotedLinearFee
  code: verified
  code_url: https://etherscan.io/address/0x0bb40592a119b09141ae783f63215c5d6012f461#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Add a new quote signer with addQuoteSigner and remove the old one before that signer's account takes real
  code.
evidence_level: source
checks:
- id: submit
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 103
  has: _verifyQuoteSigner(sq, signature);
  says: submitQuote verifies the quote's signature before it stores the quote
  for:
  - evidence-1
  - what
- id: open
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 84
  - 103
  has: if (sq.submitter != address(0) && msg.sender != sq.submitter) {
  says: before the signature, submitQuote checks only the quote's own times and submitter, with no pause or owner
    gate
  for:
  - what
- id: recover
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 177
  has: address signer = ECDSA.recover(digest, signature);
  says: the quote's signer is recovered with ECDSA, and the signer's account is never asked
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 178
  has: if (!isQuoteSigner(signer)) revert InvalidSigner();
  says: the recovered address must be in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 126
  has: return _getQuoterStorage().signers.contains(_signer);
  says: isQuoteSigner looks the address up in the signer set kept in storage
  for:
  - evidence-1
  - what
- id: fresh
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 95
  has: if (sq.expiry != sq.issuedAt && sq.issuedAt > uint48(block.timestamp)) {
  says: a standing quote cannot be dated in the future
  for:
  - notes
- id: ecdsa-zero
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: OpenZeppelin ECDSA calls ecrecover and flags a zero result as an invalid signature, with no ERC-1271 call
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: oz
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.9.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin 4.9.0
  for:
  - notes
- id: write
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  lines:
  - 261
  - 287
  has: quotes[dest][recipient] = StoredQuote(
  says: _storeStanding, which submitQuote calls after the signature check, writes the stored quote
  for:
  - notes
- id: stale
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 276
  has: if (sq.issuedAt < existing.issuedAt) revert StaleQuote();
  says: a standing quote issued before the stored one for the same destination and recipient is refused
  for:
  - notes
- id: stored
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 255
  has: if (sq.expiry > 0 && uint48(block.timestamp) <= sq.expiry) {
  says: a standing quote already stored applies until it expires
  for:
  - what
- id: fallback
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 196
  has: return _singleQuote(_computeLinearFee(maxFee, halfAmount, _amount));
  says: with no matching quote, the fee is the immutable linear fee
  for:
  - what
- id: add
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  lines:
  - 144
  - 146
  has: function addQuoteSigner(address _signer) external onlyOwner {
  says: the owner can add a quote signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  lines:
  - 148
  - 150
  has: function removeQuoteSigner(address _signer) external onlyOwner {
  says: the owner can remove a quote signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner lets the stored owner through and nobody else
  for:
  - action
  - evidence-2
- id: claim
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/BaseFee.sol
  line: 58
  has: function claim(address beneficiary) external onlyOwner {
  says: collected fees leave by the owner's claim, to a beneficiary the owner names
  for:
  - whose
- id: signers
  call: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  fn: quoteSigners()(address[])
  is:
  - '0x6bb7818bbe8d88094cf3620e58bc6bbed542b867'
  - '0xed1829805de615eefc7303766d395ea0a1b2b04d'
  says: two quote signers are stored at the block
  for:
  - what
- id: signer1-code
  code: '0x6bb7818bbe8d88094cf3620e58bc6bbed542b867'
  is: empty
  says: the first quote signer is an account with no code at the block
  for:
  - what
- id: signer2-code
  code: '0xed1829805de615eefc7303766d395ea0a1b2b04d'
  is: empty
  says: the second quote signer is an account with no code at the block
  for:
  - what
- id: owner
  call: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  fn: owner()(address)
  is: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
  says: the owner is 0xe95c...6998
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: owner-code
  code: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
  min: 31
  says: the owner has sent 31 transactions, so its key is in use
  for:
  - justification
- id: token
  call: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the fee token is USDC
  for:
  - what
- id: quote
  call: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  fn: quotes(uint32,bytes32)(uint256,uint256,uint48,uint48)
  args:
  - 4663
  - '0x00000000000000000000000093240ad82ca750da33de564f8dce8ebeb5885822'
  is:
  - 0
  - 1
  - 1794619163
  - 281474976710655
  says: a standing quote submitted in block 26,409,890 is stored at the block, with the largest expiry
  for:
  - what
- id: tx
  tx: '0x7812b50a53be6ffd4177867b42ed7a02f1d5231182cec6e6cbb882a5b8e58d14'
  to: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  ok: true
  says: a real submitQuote sent to this contract in block 26,409,890 succeeded
  for:
  - what
- id: no-erc1271
  bytecode: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-erc1271-shifted
  bytecode: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  has: 0b135d3f
  absent: true
  says: the runtime code holds no shifted ERC-1271 selector either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0bb40592, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDC fee contract with signed quotes: submitQuote stores a fee quote only when OpenZeppelin 4.9.0
    ECDSA recovers one of two stored quote signers, both without code at the block (no ERC-1271 path, no other way
    to set a quote); the owner, a key in use, adds and removes signers; not a proxy. Open at the block. PQ-17 INFORMATIONAL:
    the owner replaces a signer before its account takes real code. The tight gas limit of a real submission is
    this address''s separate sender-gas-limits card. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitQuote stores a quote only when ECDSA.recover returns a stored quote signer; the owner adds and removes signers; no ERC-1271; stated open; a different issue from the address's gas-limit card"
  claims: "af3f705568bb394134fb22a4cf4bb1a7b4faa6b144f091c70b6a4f72424ba950"
related: [offchainquotedlinearfee-0bb40592-sender-gas-limits]
---

## What happens

This USDC fee contract takes fee quotes signed with ECDSA by either of two stored plain keys; the path is open and in use. If a signer's account takes real code, its quotes revert; an EIP-7702 delegation keeps working. Without a new quote, fees follow unexpired stored quotes, else the fixed rate.

## Evidence

- [submitQuote](https://etherscan.io/address/0x0bb40592a119b09141ae783f63215c5d6012f461#code) recovers the quote's signer with ECDSA and reverts unless it is one of the stored quote signers.
- The [owner](https://etherscan.io/address/0xe95c605096a1ad38bac3e5210e145952cbdc6998), a plain account, can add and remove quote signers.

## Reviewer notes

### Mechanism

submitQuote (AbstractOffchainQuoter.sol lines 84-117) checks the quote's times and optional submitter, with no pause or owner gate, then _verifyQuoteSigner (lines 161-179) recovers the signer of the EIP-712 digest with OpenZeppelin 4.9.0 ECDSA.recover and reverts InvalidSigner unless isQuoteSigner finds it in the stored set (line 126). ECDSA.recover calls ecrecover and reverts 'ECDSA: invalid signature' on a zero result (ECDSA.sol lines 139-141, 27); it never asks the signer's code. So a quote of a signer whose account has real code reverts, while the other signer's quotes still pass. A valid quote goes to transient storage or, as a standing quote, to the quotes mapping (OffchainQuotedLinearFee.sol lines 233-287); quoteTransferRemote uses the transient quote, then an unexpired stored one, else the immutable linear fee (lines 164-196). At block 26,438,999 the set holds 0x6bb7...b867 and 0xed18...b04d, both accounts with no code, and a standing quote for destination 4663, submitted in block 26,409,890, is stored with the largest expiry. addQuoteSigner and removeQuoteSigner (lines 144-150) are onlyOwner (Ownable.sol line 51); the owner 0xe95c...6998 is an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first path for a signer with real code: the source has no isValidSignature, _verifyQuoteSigner uses only ECDSA.recover, and the runtime code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a direct path for the same act: only submitQuote reaches _storeTransient and _storeStanding, the one write to the quotes mapping (OffchainQuotedLinearFee.sol line 280); the owner has no function that sets a quote.
- Ruled out: a signature another party holds and the contract checks later: a quote is verified in the call that stores it.
- Ruled out: a closed or dormant path: submitQuote has no pause and no owner gate, both signers have no code, and a quote submitted in block 26,409,890 is stored at the block. A standing quote cannot be dated in the future (line 95), so a newer one replaces it (line 276).
- Ruled out: a key nobody can replace: the signers are in storage, and the owner, an account with no code that has sent transactions, adds and removes them.
- Ruled out: a failure with nobody migrating: the quote submission 0x7812b50a...8d14 to this address has a tight gas limit. That is this address's separate sender-gas-limits finding and is not folded in here; the code itself names no gas amount for the recovery (ECDSA.sol line 139).
- Ruled out: who relies on the fee, and who holds the two signer keys: neither is identified (only logs or a search would show them), so the card names none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
