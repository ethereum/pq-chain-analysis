---
id: boraborapayments-c1d387ef-rotate-signer-before-migrating
format: 2
title: Payments stop if the owner's account takes real code before a key change
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account moves to real code; the owner can hand ownership to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  name: BoraBoraPayments
  code: verified
  code_url: https://etherscan.io/address/0xc1d387effd3ec49d2ca19187d67ab6be56676319#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0cce99885e766b746e8b3c781ce6c6b31f2e8efc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Call transferOwnership to a key whose account has no real code before moving the owner's account to real
  code.
evidence_level: source
checks:
- id: sig-eth
  source: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  file: contracts/BoraBoraPaymentsV3_flattened.sol
  line: 1087
  has: if (_recoverSigner(ethSignedHash, signature) != owner()) revert InvalidSignature();
  says: the ETH payment reverts unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: sig-token
  source: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  file: contracts/BoraBoraPaymentsV3_flattened.sol
  line: 1161
  has: if (_recoverSigner(ethSignedHash, signature) != owner()) revert InvalidSignature();
  says: the token payment reverts unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  file: contracts/BoraBoraPaymentsV3_flattened.sol
  line: 1373
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile only
  for:
  - evidence-1
  - what
- id: pay-eth
  source: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  file: contracts/BoraBoraPaymentsV3_flattened.sol
  line: 1093
  has: _processPayment(communityWallet, platformWallet, feePercentage, memo, msg.value);
  says: the ETH split is the payer's msg.value
  for:
  - what
- id: pay-token
  source: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  file: contracts/BoraBoraPaymentsV3_flattened.sol
  line: 1314
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: the token split is pulled from the payer
  for:
  - what
- id: rotate
  source: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  file: contracts/BoraBoraPaymentsV3_flattened.sol
  lines:
  - 321
  - 325
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing role, to any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-renounce
  source: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  file: contracts/BoraBoraPaymentsV3_flattened.sol
  lines:
  - 1220
  - 1221
  has: revert("Ownership cannot be renounced");
  says: renounceOwnership always reverts
  for:
  - evidence-2
- id: owner
  call: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  fn: owner()(address)
  is: '0x0cce99885e766b746e8b3c781ce6c6b31f2e8efc'
  says: the owner, whose key signs every payment and who can transfer ownership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x0cce99885e766b746e8b3c781ce6c6b31f2e8efc'
  is: empty
  says: the owner's account has no real code at the block, so its signatures recover today
  for:
  - evidence-3
  - justification
- id: paused
  call: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  fn: paused()(bool)
  is: false
  says: the payment functions are not paused at the block
  for:
  - evidence-3
- id: recent-tx
  tx: '0x7bb8d2e63c43bf78b03d03f231bead6ced4b6aad9bd70861835a2fd7dcb5d8fb'
  to: '0xc1d387effd3ec49d2ca19187d67ab6be56676319'
  ok: true
  says: a transaction to the contract, a token payment (selector 0xe24ebf20) in the dossier's trace, succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1d387ef, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A payments contract whose two payment functions accept a payment only when the ECDSA signature
    recovers to the owner, who can hand the role to a new key with transferOwnership; live at the block. Re-rated
    from LOW to INFORMATIONAL (PQ-17), a migration notice. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both payment functions compare the ECDSA result with owner (sig-eth, sig-token, recover); transferOwnership rotates it (rotate); live, not paused"
  claims: "cb75a654bbe6f1f837b0b2f1f3bf8da0d2bb563da9927c45313b7ff466fd1c9d"
related: []
---

## What happens

This contract splits a payer's ETH or tokens between two wallets only when the owner's key signed the payment with ECDSA. If the owner's account takes real code, every payment is refused; an EIP-7702 delegation keeps working. The owner can first hand ownership to a new key.

## Evidence

- [Both payment functions](https://etherscan.io/address/0xc1d387effd3ec49d2ca19187d67ab6be56676319#code) recover the signature with ECDSA and revert unless it comes back as the owner.
- [transferOwnership](https://etherscan.io/address/0xc1d387effd3ec49d2ca19187d67ab6be56676319#code) lets the owner pass the signing role to a new key; renouncing ownership always reverts.
- Live at the block: not paused, and [a token payment at block 25,882,401](https://etherscan.io/tx/0x7bb8d2e63c43bf78b03d03f231bead6ced4b6aad9bd70861835a2fd7dcb5d8fb) to it succeeded.

## Reviewer notes

### Mechanism

payWithSplitSecure (ETH) and payWithSplitTokenSecure (ERC-20) are nonReentrant and whenNotPaused. Each checks the wallets, fee and memo, requires the signed timestamp to be within 600 seconds before or 60 after the block, builds an EIP-191 hash of the payment, the caller and the contract, refuses a hash already used and not yet expired, then requires _recoverSigner(hash, signature) == owner(). _recoverSigner returns address(0) for a signature that is not 65 bytes or has a bad v, folds a high s, and calls ecrecover. The payment is then split: ETH from msg.value, tokens pulled from the caller by transferFrom, and both shares sent on in the same call. owner() is the OpenZeppelin Ownable owner; transferOwnership (onlyOwner, refuses address(0)) replaces it, and renounceOwnership is overridden to revert, so owner() can never be zero and a failed recovery (address(0)) never matches. The owner alone can pause, unpause and withdraw ETH (emergencyWithdraw); there is no separate signer variable: the signing key is the owner. At block 26,438,999 the owner is 0x0cce99885e766b746e8b3c781ce6c6b31f2e8efc, an account with no code, and the contract is not paused, so the signed path is live; only that owner can pause it or transfer ownership.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second payment path without the owner's signature: receive() reverts, and no other function moves a payer's funds (source lines 1037-1177, 1379-1381).
- Ruled out: an ERC-1271 path for an owner with real code: _recoverSigner only calls ecrecover (lines 1344-1374).
- Ruled out: a recovery of address(0) matching an unset owner: the owner cannot be renounced or set to zero (lines 321-325, 1220-1222).
- Ruled out: a fixed gas amount for the recovery: ecrecover is a plain Solidity call that forwards all gas (line 1373).
- Ruled out: a signature others relied on and that is checked later: the signature is checked in the same call that pays, so it is not a re-checked signature.
- Ruled out: a real transaction failing under the change on its sender's gas limit: the dossier lists no replay of this contract, so none is shown; each payment makes one recovery with all gas forwarded.
- Ruled out: whose money the contract holds: it holds no priced value at the block (a USDC remainder below a cent), and the card says nothing about its holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
