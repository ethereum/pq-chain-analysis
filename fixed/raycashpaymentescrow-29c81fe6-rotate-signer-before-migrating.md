---
id: raycashpaymentescrow-29c81fe6-rotate-signer-before-migrating
format: 2
title: Raycash payment links cannot be claimed once their link key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a link's own key takes real code; the sender can cancel the link by a direct call and
  open a new one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  name: RaycashPaymentEscrow
  project: raycash
  code: verified
  code_url: https://etherscan.io/address/0x29c81fe69afe74d0b6d68090d50d62864c043abc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Have senders cancel a link with cancelPayment and open a new one before its link key's account takes real
  code.
evidence_level: source
checks:
- id: team
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 42
  has: Raycash's treasury when Raycash sponsors it
  says: the verified source names Raycash as the team that sponsors claims and keeps a treasury
  for:
  - project
  - what
- id: link-key
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 16
  has: 'A link is a bearer capability: an ephemeral key'
  says: the source describes the link key as a one-off key carried in the link
  for:
  - notes
- id: link-key-app
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 31
  has: a sender's app derives its link keys from one secret seed
  says: the sender's app derives the link keys, so the sender holds them too
  for:
  - notes
- id: link-id
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 194
  has: return keccak256(abi.encode(sender, linkSigner));
  says: a link is stored under the hash of its sender and its link key's address
  for:
  - what
- id: deposit-token
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 228
  has: require(supportedTokens[msg.sender], Unauthorized());
  says: a link is opened only by a call from a supported token (a guard on the path)
  for:
  - notes
- id: signer-nonzero
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 232
  has: require(linkSigner != address(0), InvalidLinkSigner());
  says: the link key's address is any non-zero address the sender names
  for:
  - notes
- id: open-link
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  lines:
  - 235
  - 236
  has: require(paymentLinks[linkId].status == PaymentStatus.None, LinkSignerAlreadyUsed());
  says: a sender opens a link under any link key it has not used before
  for:
  - action
  - justification
- id: link-filed
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  lines:
  - 239
  - 246
  has: 'sender: from, validUntil: validUntil, status: PaymentStatus.Open'
  says: the link records its sender, amount, token, postage and expiry, and is Open
  for:
  - whose
- id: pull-postage
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 252
  has: postageToken.safeTransferFrom(from, address(this), linkPostage);
  says: the postage the escrow holds is pulled from the link's sender
  for:
  - whose
- id: claim-open
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 274
  has: require(link.status == PaymentStatus.Open, PaymentNotOpen());
  says: claim needs the link to be Open (a guard on the path)
  for:
  - notes
- id: claim-expiry
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 275
  has: require(block.timestamp <= link.validUntil, PaymentExpired());
  says: claim works up to the link's own expiry (a guard on the path)
  for:
  - notes
- id: recover
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 280
  has: (address signer, ECDSA.RecoverError recoverError, ) = ECDSA.tryRecover(digest, signature);
  says: claim recovers the signer of the EIP-712 Claim message with ECDSA
  for:
  - evidence-1
  - what
- id: claim-req
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  line: 281
  has: require(recoverError == ECDSA.RecoverError.NoError && signer == linkSigner, InvalidSignature());
  says: claim reverts unless the recovery succeeds and gives the link key's address
  for:
  - evidence-1
  - justification
  - what
- id: zero-fails
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: ECDSA.sol
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns no address is reported as InvalidSignature
  for:
  - what
- id: claim-pay
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  lines:
  - 286
  - 287
  has: IERC7984(link.confidentialToken).confidentialTransfer(recipient, link.amount);
  says: a claim sends the link's amount to the recipient the signed claim names
  for:
  - whose
- id: cancel-who
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  lines:
  - 300
  - 301
  has: require(msg.sender == sender || block.timestamp > link.validUntil, NotPaymentSender());
  says: the sender cancels an Open link at any time, anyone after expiry, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel-pay
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  lines:
  - 306
  - 307
  has: IERC7984(link.confidentialToken).confidentialTransfer(sender, link.amount);
  says: a cancel returns the link's amount to its sender
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: cancel-postage
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  lines:
  - 306
  - 307
  has: postageToken.safeTransfer(postageRecipient, link.postage);
  says: a cancel sends the link's postage to the address its caller names, so a sender can take its own back
  for:
  - whose
- id: operator-fns
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: RaycashPaymentEscrow.sol
  lines:
  - 179
  - 188
  has: function setPostage(uint96 newPostage) external onlyRole(OPERATOR_ROLE) {
  says: the operator's own functions set the supported tokens and the postage, and move no funds
  for:
  - notes
- id: kms-recover
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: FHE.sol
  line: 8333
  has: address signerRecovered = FhevmECDSA.recover(digest, signatures[i]);
  says: the library's KMS signer recovery sits in a private function of its view variant
  for:
  - notes
- id: kms-external
  source: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  file: FHE.sol
  lines:
  - 8390
  - 8402
  has: IKMSVerifier($.KMSVerifierAddress).verifyDecryptionEIP712KMSSignatures(
  says: the library's checkSignatures asks the KMS verifier contract by an external call
  for:
  - notes
- id: token-update
  source: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  file: ConfidentialWrapper.sol
  lines:
  - 432
  - 441
  has: ) internal virtual override whenNotPaused returns (euint64) {
  says: the wrapper's transfers stop while it is paused or a party is on its deny list (a guard on the path)
  for:
  - notes
- id: token-supported
  call: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  fn: supportedTokens(address)(bool)
  args:
  - '0xe978f22157048e5db8e5d07971376e86671672b2'
  is: true
  says: the constructor's token is supported at the block, so new links can be opened (a guard on the path)
  for:
  - action
  - what
- id: postage-token
  call: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  fn: postageToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the postage is paid in USDC, the one priced token the escrow holds
  for:
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  is: 2000000
  says: the escrow holds 2 USDC (2,000,000 base units) at the block
  for:
  - notes
- id: token-impl
  storage: '0xe978f22157048e5db8e5d07971376e86671672b2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002abad2203eba104b52cf040cccfa100df15687f8'
  says: the supported token is a proxy that runs the ConfidentialWrapper code read here
  for:
  - notes
- id: token-paused
  call: '0xe978f22157048e5db8e5d07971376e86671672b2'
  fn: paused()(bool)
  is: false
  says: the supported token is not paused at the block, so claims and cancels can pay out (a guard on the path)
  for:
  - what
- id: escrow-blocked
  call: '0xe978f22157048e5db8e5d07971376e86671672b2'
  fn: isBlocked(address)(bool)
  args:
  - '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  is: false
  says: the escrow is not on the token's or its underlying's deny list at the block (a guard on the path)
  for:
  - what
- id: operator-role
  call: '0x29c81fe69afe74d0b6d68090d50d62864c043abc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x59ccbc433a564d385cc49386a5904f6762beff29'
  is: true
  says: the constructor's operator holds OPERATOR_ROLE at the block, so it can drop or add a token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29c81fe6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Raycash payment escrow: a link pays out only on an ECDSA signature from its link key, and the
    sender can cancel it by a direct call. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice; links
    are live at the block (USDC unpaused, escrow not blacklisted). Fix: senders cancel and reopen a link before
    its key''s account takes real code. The refuter agreed after one read; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs the link key's ECDSA signature (recover, claim-req), the sender cancels directly (cancel-who, cancel-pay); token live at the block"
  claims: "62b6fcc9511738bec289b7eb175c0e15ad7487eb1c903e28feaa6389c84e83fb"
related: []
---

## What happens

Raycash's escrow pays out a payment link when the link's own key signs the claim with ECDSA. If that key's account takes real code, the claim is refused; an EIP-7702 delegation keeps working. Links open and pay out today; a sender can cancel its open link by a direct call and take the amount back.

## Evidence

- [claim](https://etherscan.io/address/0x29c81fe69afe74d0b6d68090d50d62864c043abc#code) recovers the claim's signature with ECDSA and reverts unless the signer is the link's own key.
- [cancelPayment](https://etherscan.io/address/0x29c81fe69afe74d0b6d68090d50d62864c043abc#code) returns an open link's amount to its sender, unsigned; the sender calls it, or anyone after expiry.

## Reviewer notes

### Mechanism

A supported token calls onConfidentialTransferReceived (lines 222-256), which files an Open link under keccak256(sender, linkSigner) (194, 235-246) and pulls the postage from the sender (252). linkSigner is any non-zero address (232); an ephemeral key the sender's app derives (16-17, 31). claim (263-288) needs the link Open and unexpired (274-275), recovers the Claim signature with tryRecover and reverts unless it is linkSigner (280-281); an empty recovery is InvalidSignature (ECDSA.sol 190-192). It sends the amount to the recipient and the postage to the address the claim names (286-287). cancelPayment (295-308) takes no signature: the sender at any time, anyone after expiry; the amount returns to the sender. This contract has no pause and no owner withdrawal; the operator role sets only the postage and the supported tokens (179-188). Both payouts call the link's token. The supported token 0xe978...72b2 is a proxy whose transfers stop while it is paused or a party is on its deny list (its _update, lines 432-441). At the block the path is live: the token is supported, runs that code, is not paused, and the escrow is not on its deny list. The constructor's operator 0x59cc...ff29 holds OPERATOR_ROLE and could drop the token, which stops new links, not claims or cancels. The escrow holds 2 USDC of postage token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the Zama KMS signer threshold (the old note's first path): its recovery (FHE.sol 8333) runs only in isPublicDecryptionResultValid, which nothing here calls; checkSignatures calls the KMSVerifier (8390-8402).
- Ruled out: a rated recheck: the signature is checked in the call that uses it, and the sender can cancel an open link by a direct call.
- Ruled out: a direct path or ERC-1271: no function pays a recipient without the link key's ECDSA signature (280-281).
- Ruled out: a failure with nobody migrating (a separate issue): the recovery forwards all gas; the one replay (0xca81...2ee9, an ERC-4337 bundle) succeeds under EIP-8151 with 6,400 more gas. Not cited: its calls were not read.
- Ruled out: the confidential token held for open links: an encrypted balance, not read, not in the card's figure.

### Questions

- Which links are Open at block 26,438,999, and did transaction 0xca8142159a9c6934138d7e89a984f89f1358d599688f867639a9edcfce892ee9 claim one here? Only the escrow's logs show it (deployed at block 26,293,299 by Sourcify's record): PaymentLinkCreated (topic 0x2dba48ea64fa0e77ba59a78fe0495f1edb3027d4784d2d8ae39c6e7152f9f8d9) less PaymentLinkClaimed and PaymentLinkCancelled. One open link's sender and linkSigner let the card cite paymentLinks(linkId) and that key's code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for #6132. Holds.
