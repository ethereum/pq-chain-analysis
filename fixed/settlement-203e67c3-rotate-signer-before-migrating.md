---
id: settlement-203e67c3-rotate-signer-before-migrating
format: 2
title: 'Settlement: replace the quote signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Quotes stop settling if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  name: Settlement
  code: verified
  code_url: https://etherscan.io/address/0x203e67c384dbf42ad0556effeba30cb2bda488f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0fe751bb407680d6c86bbd01c45e53e9aa9d2ad'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setSigner with a new key before moving the current quote signer's account to real code.
evidence_level: source
checks:
- id: entry
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  lines:
  - 80
  - 84
  has: function settle(RFQLib.RFQQuote calldata rfqQuote, uint256 amountIn, address to) external nonReentrant whenNotPaused
  says: settle is open to any caller and runs only while the contract is not paused
  for:
  - what
- id: gate
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  line: 111
  has: _verifySignature(rfqQuote);
  says: settle verifies the quote's signature before it charges the fee or calls the vault
  for:
  - what
- id: digest
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  line: 167
  has: bytes32 digest = _hashTypedDataV4(RFQLib.hashRFQQuote(rfqQuote));
  says: the signed message is the quote and its fee under this contract's EIP-712 domain
  for:
  - notes
- id: recover
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  line: 168
  has: address recoveredSigner = ECDSA.recover(digest, rfqQuote.rfqSignature);
  says: _verifySignature recovers the quote's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  line: 169
  has: if (recoveredSigner != rfqSigner) revert InvalidSignature(recoveredSigner, rfqSigner);
  says: the recovered address must be the stored rfqSigner, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 193
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: OpenZeppelin 5.6 ECDSA calls the precompile and reports an invalid signature when no address comes back
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 124
  - 127
  has: (address recovered, RecoverError error, bytes32 errorArg) = tryRecover(hash, signature); _throwError(error,
    errorArg);
  says: ECDSA.recover reverts on that error, so settle reverts with it
  for:
  - notes
- id: setter
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  lines:
  - 63
  - 66
  has: function setSigner(address newSigner) external onlyOwner { if (newSigner == address(0)) revert ZeroRfqSigner();
    address oldSigner = rfqSigner; rfqSigner = newSigner;
  says: setSigner, an owner-only function, stores a new non-zero rfqSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: node_modules/@openzeppelin/contracts/access/Ownable.sol
  lines:
  - 63
  - 67
  has: if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender());
  says: an onlyOwner function reverts for every caller but the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-fn
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  line: 71
  has: function pause() external onlyOwner {
  says: only the owner can pause settlement
  for:
  - notes
- id: unpause-fn
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  line: 76
  has: function unpause() external onlyOwner {
  says: only the owner can unpause settlement
  for:
  - notes
- id: callback
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  lines:
  - 150
  - 151
  has: if (callbackValidationAmount == 0) revert CallbackAmountZero(); if (msg.sender != callbackValidationVault)
    revert CallbackSenderNotVault(msg.sender, callbackValidationVault);
  says: the callback works only inside a settle call and only for the vault of that quote
  for:
  - notes
- id: pull
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  line: 159
  has: IERC20(inputToken_).safeTransferFrom(payer, vault_, amount);
  says: the input token goes from the caller of settle straight to the vault
  for:
  - notes
- id: vault
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/Settlement.sol
  line: 125
  has: IMMVault(mm.vault).swap(mm, actualAmountIn, amountOutMin, to);
  says: the swap is done by the vault named in the signed quote, another contract
  for:
  - notes
- id: platform
  source: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  file: src/libraries/RFQLib.sol
  line: 46
  has: /// @notice Platform-signed quote, Settlement layer payload
  says: the source calls the quote that rfqSigner signs the platform-signed quote
  for:
  - action
- id: signer
  call: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  fn: rfqSigner()(address)
  is: '0xa55706e0839fd888cb0edd746a1f037772c12e2a'
  says: the signer it keeps in storage at the block is 0xa55706e0839fd888cb0edd746a1f037772c12e2a
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xa55706e0839fd888cb0edd746a1f037772c12e2a'
  is: empty
  says: the signer's account has no code at the block, so an ECDSA key controls it
  for:
  - evidence-3
  - what
- id: owner
  call: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  fn: owner()(address)
  is: '0xb0fe751bb407680d6c86bbd01c45e53e9aa9d2ad'
  says: the owner that can call setSigner, pause and unpause at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb0fe751bb407680d6c86bbd01c45e53e9aa9d2ad'
  is: empty
  says: the owner is an account without code at the block, not a contract
  for:
  - evidence-2
  - justification
- id: paused
  call: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  fn: paused()(bool)
  is: false
  says: settlement is not paused at the block
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of that selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x203e67c384dbf42ad0556effeba30cb2bda488f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-203e67c3-rot, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Settlement copy: settle accepts only a quote signed with ECDSA (OpenZeppelin recover) by the
    stored rfqSigner, with no ERC-1271 path and no direct-call bypass; the owner, an account without code, replaces
    the key with setSigner. Live at the block: not paused, signer set and without code. PQ-17 INFORMATIONAL: the
    owner sets a new signer before the key''s account takes real code. The vaults named in quotes are other contracts
    and were not read. This address has no gas-limit card: its sender-gas-limits row was not affected here. No correction
    by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle reverts unless ECDSA recovers the stored rfqSigner (Settlement.sol 111, 166-170); owner-only setSigner replaces it; no ERC-1271; stated live: not paused, signer and owner without code"
  claims: "d3701ed1233964982adfe0e5d6c7725ec9d0df16e5192a15331910265db60c23"
related: []
---

## What happens

Settlement settles a swap only on a quote that its stored signer signed with ECDSA. If that account takes real code, settle refuses its quotes until the owner sets a new signer; an EIP-7702 delegation keeps working. At the block settle is not paused and the signer's account has no code.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x203e67c384dbf42ad0556effeba30cb2bda488f9#code) recovers the quote's signer with ECDSA and reverts unless it is the stored signer; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x203e67c384dbf42ad0556effeba30cb2bda488f9#code) stores a new signer; only the [owner](https://etherscan.io/address/0xb0fe751bb407680d6c86bbd01c45e53e9aa9d2ad) can call it.
- The signer at the block is [0xa557…2e2a](https://etherscan.io/address/0xa55706e0839fd888cb0edd746a1f037772c12e2a), an account without code; settle is not paused.

## Reviewer notes

### Mechanism

settle (src/Settlement.sol, lines 80-147) is open to any caller, with nonReentrant and whenNotPaused. It tests the quote's own fields (fill size, lines 87-97; vault, executor, deadline, fee rate, decay bound, lines 100-109) and then calls _verifySignature (line 111). That function (lines 166-170) hashes the quote and its fee under this contract's EIP-712 domain, recovers with OpenZeppelin 5.6 ECDSA.recover and reverts unless the result is the stored rfqSigner. ECDSA (lines 190-193) reverts when the precompile gives no address, which is what EIP-8151 gives for an account with real code; a delegated account still recovers. After the check settle moves the fee from the caller to feeTo (line 179), marks the maker's nonce used (lines 189-195) and calls the vault named in the quote (line 125), which pulls the input from the caller through rfqSettleCallback (lines 149-160). Stored guards: the pause flag (owner: pause and unpause, lines 71-78) and rfqSigner (owner: setSigner, lines 63-68); the code stores no cap, window or phase. At the block the path is live: paused() is false, rfqSigner is 0xa557…2e2a and the owner is 0xb0fe…d2ad, both accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the verified source never calls isValidSignature, and the final selector, its shifted form and the legacy selector are not in the code.
- Ruled out: the same act without the signature: settle makes the check for every caller (line 111), no function compares the caller with rfqSigner, and rfqSettleCallback works only inside a settle call (lines 150-151).
- Ruled out: a signature others already rely on: the quote is checked in the call that uses it (lines 111-125), so an unsettled quote has moved nothing.
- Ruled out: the maker's signature (mmSignature): Settlement never recovers it; it is left out of the hash (RFQLib.sol, lines 73-96) and passed to the vault (line 125), another contract, not read here.
- Ruled out: a gas-limit issue of this address: its sender-gas-limits row was settled as not affected here (its transaction is sent to a router), so no gas-limit card exists for this address.
- Ruled out: a closed path or a dead setter: settle is not paused, and the owner, an account without code, can call setSigner, pause and unpause.
- Ruled out: not read here: who calls settle and whose money passes; the card says neither that, nor that the address holds nothing.
- Ruled out: the other address with this source, 0xbbb1e655f7d21f9261dcd7e5175a6c3f54463c98: it has its own card, with its own signer and owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
