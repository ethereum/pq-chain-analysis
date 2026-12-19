---
id: swap-5fc1d621-signed-shortcut-lost
format: 2
title: Swap orders signed by an account with real code stop being accepted
status: confirmed
severity: INFORMATIONAL
justification: Only ECDSA-signed orders stop for such a signer; a delegate it authorizes still trades for it, and
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  name: Swap
  code: verified
  code_url: https://etherscan.io/address/0x5fc1d62123558feabad1b806fdefec1de61162de#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving your account to real code, authorize a separate signing key or a delegate with authorizeSigner.
evidence_level: source
checks:
- id: signed-path
  source: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  file: Swap.sol
  lines:
  - 569
  - 573
  has: require(isValid(order, _domainSeparator),
  says: a signed order needs an authorized signatory and a valid signature
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  file: Swap.sol
  line: 726
  has: return order.signature.signatory == ecrecover(
  says: the signature is checked only by comparing the signatory with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: signer-auth
  source: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  file: Swap.sol
  lines:
  - 712
  - 713
  has: signerAuthorizations[authorizer][delegate]
  says: the signer is the wallet itself or a key the wallet authorized
  for:
  - action
  - what
- id: no-sig-path
  source: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  file: Swap.sol
  line: 562
  has: require(isSignerAuthorized(order.signer.wallet, msg.sender),
  says: without a signature, the caller must be the wallet or a delegate it authorized
  for:
  - action
  - evidence-1
  - justification
  - what
- id: authorize
  source: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  file: Swap.sol
  lines:
  - 654
  - 661
  has: signerAuthorizations[msg.sender][authorizedSigner] = true;
  says: a wallet authorizes a signer or delegate by its own direct call
  for:
  - action
  - justification
  - what
- id: authorize-sel
  selector: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  fn: authorizeSigner(address)
  says: authorizeSigner is in the deployed code
  for:
  - notes
- id: direct-transfer
  source: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  file: Swap.sol
  line: 777
  has: INRERC20(token).transferFrom(from, to, param);
  says: trades move tokens straight between the parties
  for:
  - justification
- id: no-owner
  selector: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  fn: owner()
  absent: true
  says: no owner() function in the code
  for:
  - notes
- id: no-pause
  selector: '0x5fc1d62123558feabad1b806fdefec1de61162de'
  fn: pause()
  absent: true
  says: no pause() function in the code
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
- who: r-5fc1d621, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Swap signed orders ECDSA-only (no ERC-1271), an authorized delegate submits without
    a signature, signers cancel directly. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swap-5fc1d621-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "cc7d6ebd0150fb2438cdf71eac5dea8bf33da23c232a0586cc0fa2ec4488ad83"
related: []
---

## What happens

This Swap contract settles trades on an order that the signer wallet, or a key it authorized, signs with ECDSA. Orders signed by an account that takes real code stop verifying; an EIP-7702 delegation keeps working. A delegate the wallet authorizes can still submit its orders without a signature.

## Evidence

- [swap](https://etherscan.io/address/0x5fc1d62123558feabad1b806fdefec1de61162de#code) requires the order's signatory to equal the ecrecover result, or, without a signature, an authorized caller.

## Reviewer notes

### Mechanism

swap (lines 524-612) checks expiry, the nonce status and minimum nonce, and the sender side (the caller, or a sender that authorized it). For the signer side, with v = 0 it requires the caller to be the signer wallet or a delegate the wallet authorized (line 562); otherwise it requires the signatory to be the wallet or an authorized key (line 569) and isValid (lines 721-750) to return signatory == ecrecover(EIP-712 or EIP-191 hash). It then moves tokens straight from party to party with transferFrom (lines 762-780). authorizeSigner (lines 654-661) is a direct call by the wallet; cancel and cancelUpTo (lines 614-634) need no signature. There is no owner, pause or upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: isValid only compares the signatory with ecrecover (lines 721-750).
- Ruled out: a signature that another party relies on later: the taker holds a signed order, but the signer can already cancel it with cancel or cancelUpTo without migrating, so this is a notice, not a rated finding.
- Ruled out: a fixed gas amount: the contract calls ecrecover through Solidity 0.5.12, which forwards all remaining gas.
- Ruled out: an owner or pause guard on the signed path: the runtime code has no owner() or pause() selector, and the source has no modifier on swap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
