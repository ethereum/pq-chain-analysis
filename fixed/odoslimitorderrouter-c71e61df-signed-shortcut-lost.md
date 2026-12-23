---
id: odoslimitorderrouter-c71e61df-signed-shortcut-lost
format: 2
title: Odos limit orders signed with ECDSA stop working for owners with real code
status: confirmed
severity: INFORMATIONAL
justification: Only owners who move to real code lose the ECDSA order method; ERC-1271 and pre-signed orders still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc71e61df12f2682dde7ae043f99c2130adb98f55'
  name: OdosLimitOrderRouter
  code: verified
  code_url: https://etherscan.io/address/0xc71e61df12f2682dde7ae043f99c2130adb98f55#code
  copies: 1
  upgradeable: 'no'
  admin: '0x498292dc123f19bdbc109081f6cf1d0e849a9daf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell order owners to use the ERC-1271 or pre-sign method before moving their accounts to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc71e61df12f2682dde7ae043f99c2130adb98f55'
  file: OdosLimitOrderRouter.sol
  line: 2165
  has: account = ECDSA.recover(orderHash, encodedSignature);
  says: the EIP712 method takes the order owner from an ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xc71e61df12f2682dde7ae043f99c2130adb98f55'
  file: OdosLimitOrderRouter.sol
  lines:
  - 2053
  - 2054
  has: try IERC1271Wallet(_signer).isValidSignature(_hash, sigToValidate)
  says: the EIP1271 method asks a signer with code through ERC-1271 with the full signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presign
  source: '0xc71e61df12f2682dde7ae043f99c2130adb98f55'
  file: OdosLimitOrderRouter.sol
  line: 2187
  has: if (!preSignedOrders[account][orderHash]) {
  says: the PreSign method accepts an order hash the owner pre-signed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presign-set
  source: '0xc71e61df12f2682dde7ae043f99c2130adb98f55'
  file: OdosLimitOrderRouter.sol
  line: 2202
  has: preSignedOrders[msg.sender][orderHash] = preSigned;
  says: setPreSignature records a pre-signature for the caller itself, by a direct call
  for:
  - action
  - evidence-2
  - what
- id: pull
  source: '0xc71e61df12f2682dde7ae043f99c2130adb98f55'
  file: OdosLimitOrderRouter.sol
  line: 2658
  has: IERC20(order.input.tokenAddress).safeTransferFrom(orderOwner, context.inputReceiver, context.currentAmount);
  says: a fill pulls the input tokens from the order owner
  for:
  - what
- id: filler
  source: '0xc71e61df12f2682dde7ae043f99c2130adb98f55'
  file: OdosLimitOrderRouter.sol
  line: 3065
  has: if (!allowedFillers[msg.sender]) {
  says: only allowed fillers can fill orders
  for:
  - what
- id: owner
  call: '0xc71e61df12f2682dde7ae043f99c2130adb98f55'
  fn: owner()(address)
  args: []
  is: '0x498292DC123f19Bdbc109081f6CF1D0E849A9daF'
  says: the router's owner at the block
  for:
  - notes
- id: owner-code
  code: '0x498292dc123f19bdbc109081f6cf1d0e849a9daf'
  is: contract
  says: the owner is a contract at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c71e61df, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: the EIP712 order method is ECDSA-only while ERC-1271 and pre-sign methods
    remain, a migration notice, INFORMATIONAL (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "ffaf6438b9d3c29e1e1d040b5be7559878d50ac9db0f7388d0313189e073a35f"
related: []
---

## What happens

This router fills limit orders by allowed fillers and pulls the input tokens from the order owner. One signing method recovers the owner with ECDSA; an owner whose account takes real code can no longer use it. The ERC-1271 and pre-sign methods keep working, and an EIP-7702 delegation still recovers.

## Evidence

- [_getOrderOwnerOrRevert](https://etherscan.io/address/0xc71e61df12f2682dde7ae043f99c2130adb98f55#code) takes the order owner from an ECDSA recovery, an ERC-1271 check or a pre-signature.
- [setPreSignature](https://etherscan.io/address/0xc71e61df12f2682dde7ae043f99c2130adb98f55#code) lets an owner approve an order hash by a direct call, with no signature.

## Reviewer notes

### Mechanism

fillLimitOrder and fillMultiLimitOrder (lines 2637-2753) first run the order checks: the caller must be in allowedFillers (lines 3065, 3219), the order must not be expired, and input and output tokens must differ. They then call _getOrderOwnerOrRevert (lines 2156-2192). Method EIP712 sets the owner to ECDSA.recover(orderHash, signature) (line 2165); under EIP-8151 an owner whose account has real code recovers nothing, ECDSA.recover reverts on the zero address (line 1153), and the fill fails. Method EIP1271 takes the owner from the first 20 bytes and calls isValidSig, which asks a signer with code through ERC-1271 with the full signature (lines 2053-2054) before any ECDSA. Method PreSign accepts an order hash the owner set with setPreSignature by a direct call (lines 2187, 2202). The fill then pulls the owner's tokens with safeTransferFrom (lines 2658, 2740). The owner (a contract at the block) adds and removes fillers; renounceOwnership is disabled (line 2947).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks-by-itself: the recovery is through Solidity ecrecover with all gas forwarded; nothing fails with nobody migrating.
- Ruled out: Permit2 fills (fillLimitOrderPermit2, fillMultiLimitOrderPermit2) leave the owner's signature to the Permit2 contract; this router recovers nothing there.
- Ruled out: path-closed: not established; which fillers are allowed at the block needs logs, and the owner can add fillers.
- Ruled out: erc1271: the ERC-1271 method is a second path beside the ECDSA method, which is exactly what keeps this a notice rather than a lock.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
