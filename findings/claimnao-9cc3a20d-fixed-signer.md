---
id: claimnao-9cc3a20d-fixed-signer
format: 2
title: NAO claims lock for good if the fixed ticket signer takes real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the signer key's account takes real code; claimers then cannot make that key vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  name: ClaimNAO
  code: verified
  code_url: https://etherscan.io/address/0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the claim signer's account free of real code while NAO remains here; nothing can replace the key or
  withdraw the tokens.
evidence_level: source
checks:
- id: recover
  source: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  file: contracts/ClaimNAO.sol
  line: 38
  has: address recoverAddress = ECDSA.recover(digest, signature);
  says: claim recovers the ticket's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  file: contracts/ClaimNAO.sol
  line: 41
  has: 'require(recoverAddress == signer, "ERROR: Invalid Signature");'
  says: claim requires the recovered address to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  file: contracts/ClaimNAO.sol
  line: 9
  has: address public immutable signer;
  says: the signer is immutable, fixed in the deployed code
  for:
  - action
  - evidence-1
  - what
- id: ctor
  source: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  file: contracts/ClaimNAO.sol
  lines:
  - 17
  - 20
  has: signer = _signer;
  says: the signer is set only in the constructor
  for:
  - action
  - evidence-1
  - what
- id: ticket
  source: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  file: contracts/ClaimNAO.sol
  line: 35
  has: TICKET_HASH_TYPE, msg.sender, amount, nonce, deadline
  says: the ticket names the claimer, who sends the claim with the signer's signature
  for:
  - justification
  - what
- id: pay
  source: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  file: contracts/ClaimNAO.sol
  line: 46
  has: 'require(IERC20(token).transfer(msg.sender, amount), "ERROR: Transfer Failed.");'
  says: a passing claim transfers the signed amount of the token to the caller
  for:
  - evidence-1
  - what
- id: body
  source: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  file: contracts/ClaimNAO.sol
  lines:
  - 22
  - 31
  has: function isClaimed(address account) public view returns (bool) { return isClaimedList[account]; } function
    claim(
  says: besides public getters the contract has only the view isClaimed and claim, its only function that moves
    tokens
  for:
  - action
  - evidence-2
  - what
- id: ozrecover
  source: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: the library calls ecrecover only, and an empty answer is an invalid signature
  for:
  - what
- id: ozzero
  source: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the claim
  for:
  - what
- id: signer
  call: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  fn: signer()(address)
  is: '0x000b5e295bbbff60ae691f1ba016f20ce38b8f4f'
  says: the ticket signer
  for:
  - evidence-2
- id: signercode
  code: '0x000b5e295bbbff60ae691f1ba016f20ce38b8f4f'
  is: empty
  says: the signer's account has no code at the block, so it can sign tickets today
  for:
  - evidence-2
- id: token
  call: '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  fn: token()(address)
  is: '0xd049206fb408a611e543791f2d8f102a8bc253dc'
  says: the token claim pays out
  for:
  - evidence-2
  - what
- id: symbol
  call: '0xd049206fb408a611e543791f2d8f102a8bc253dc'
  fn: symbol()(string)
  is: NAO
  says: the token's symbol is NAO
  for:
  - evidence-2
  - what
- id: decimals
  call: '0xd049206fb408a611e543791f2d8f102a8bc253dc'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - evidence-2
- id: balance
  call: '0xd049206fb408a611e543791f2d8f102a8bc253dc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41'
  is: '48167872689154710000000000000000'
  says: the contract holds 48,167,872,689,154.71 NAO
  for:
  - action
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9cc3a20d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ClaimNAO pays NAO only on a ticket whose EIP-712 signature recovers to a signer fixed in the constructor;
    it has no owner, sweep or upgrade, so if that key''s account takes real code the NAO it holds is locked. Kept
    as PQ-17 fixed-signer, INFORMATIONAL, impact funds-locked, unfixed third-party: claimers send the claims and
    cannot make the key vouch (owner''s PQ-17 rulings of 2026-12-19). The refuter agreed; no corrections by the
    reader.'
- who: "reader-197"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (ClaimNAO.sol:38-46) pays only on ecrecover == immutable signer set in ctor; no other mover; signer has no code, nonce 0; 48.17T NAO held"
  claims: "c0f3ff7ecc046119fff0dcb9944c5a0f0d4bfc0427590617f354aabaa4bda262"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "4c52b89eb0371d99f111959e40ab926840f1015b5310600a5948dab5a34535f2"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and header facts re-ran ok, no other card covers this issue; the signer is fixed in the constructor and claim is the only function that moves tokens: CRITICAL by R3/R4."
  claims: "4c52b89eb0371d99f111959e40ab926840f1015b5310600a5948dab5a34535f2"
related: []
---

## What happens

It pays NAO tokens to whoever shows a ticket signed by one ECDSA key fixed at deployment, and holds 48 trillion NAO. If that key's account takes real code, tickets fail and the tokens lock: nothing replaces the key or moves them out, and claimers cannot make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41#code) recovers the ticket's signer with ECDSA and pays only if it is the signer fixed in the constructor.
- No other [function](https://etherscan.io/address/0x9cc3a20d9e7789e5ad5f0b86edf2a65f55d26b41#code) moves tokens. The contract holds 48,167,872,689,154.71 NAO; the signer's account has no code.

## Reviewer notes

### Mechanism

claim (ClaimNAO.sol, lines 26-47) builds an EIP-712 digest of a Ticket(recipient = msg.sender, amount, nonce, deadline), wrapped in the eth_sign prefix, and recovers it with OpenZeppelin 4.4.0 ECDSA.recover, which calls ecrecover and reverts with 'ECDSA: invalid signature' when it returns zero. It then requires that the caller has not claimed, that the recovered address equals the immutable signer (set only in the constructor, line 18), and that the deadline has not passed, marks the caller claimed and transfers `amount` of the immutable token to the caller. The contract has no owner, no other state-changing function and no proxy, so the signer cannot be replaced and the NAO it holds leaves only through claim. Under EIP-8151, once the signer's account has real code ecrecover returns nothing for its tickets (an EIP-7702 delegation still recovers), so every claim reverts and the NAO stays in the contract for good. Under the amended text the signer's code could vouch for each ticket, but only in a transaction that runs its code first; the claimers send claim and cannot make it vouch, so the amended text does not cover them. At the block the signer 0x000b5e29…8f4f has no code and has never sent a transaction (presumed live), and the contract holds 48,167,872,689,154.71 NAO (18 decimals), so the path is open: each ticket carries its own deadline chosen by the signer, and no global switch closes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: ECDSA.recover in OpenZeppelin 4.4.0 only calls ecrecover and reverts on a zero result (ECDSA.sol lines 23-27, 173-176); claim has no other branch (lines 38-42).
- Ruled out: a direct path for the signer: the contract's only state-changing function is claim, and it pays only msg.sender against a signed ticket (lines 22-47); no owner or sweep function exists.
- Ruled out: a closed path: the signer has no code and nonce 0 at the block, the contract holds NAO, and the deadline is per ticket, set by the signer, so new tickets can still be signed.
- Ruled out: a claimer that moves to real code: claim pays msg.sender with an ERC-20 transfer and checks no signature or code of the claimer, so it keeps working for them.
- Ruled out: a break with nobody migrating: ecrecover is called through a plain call with all remaining gas (no fixed gas amount); the dossier lists no replay of this address.
- Ruled out: a signature checked after others relied on it: a claimer holding a ticket has given nothing on chain for it, so this is a notice, not a rated finding.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
