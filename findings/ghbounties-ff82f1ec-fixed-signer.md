---
id: ghbounties-ff82f1ec-fixed-signer
format: 2
title: Bounty money is locked if the fixed authorizer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorizer's account takes real code; ETH in a bounty already paid from then has no way out.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  name: GHBounties
  code: verified
  code_url: https://etherscan.io/address/0xff82f1ecc733bd59379d180c062d5aba1ae7fa04#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 38
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the authorizer's account free of real code (an EIP-7702 delegation is safe), or deploy a new contract
  with a replaceable authorizer.
evidence_level: source
checks:
- id: payout-auth
  call: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: payoutAuthorizer()(address)
  is: '0x1f42242ae2a56b0bec176c4e0d1d4adc5f68fced'
  says: payoutAuthorizer() returns 0x1f42242ae2a56b0bec176c4e0d1d4adc5f68fced at the block
  for:
  - action
  - evidence-1
  - what
- id: dao-zero
  call: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: dao()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: dao() is the zero address at the block, so the DAO escalation paths revert
  for:
  - evidence-3
- id: immutable
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 73
  has: address public immutable payoutAuthorizer;
  says: payoutAuthorizer is declared immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 121
  has: payoutAuthorizer = _payoutAuthorizer;
  says: the constructor sets payoutAuthorizer
  for:
  - action
  - justification
- id: recover
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 464
  has: address signer = ecrecover(digest, v, r, s);
  says: the authorization signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 465
  has: if (signer == address(0)) revert InvalidSignature();
  says: a recovery that returns no address reverts the call
  for:
  - justification
  - what
- id: compare
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 428
  has: if (recovered != expectedSigner) revert InvalidSignature();
  says: the recovered address must equal expectedSigner or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: compare-claim
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 447
  has: if (recovered != expectedSigner) revert InvalidSignature();
  says: claim authorization requires the recovered address to equal expectedSigner
  for:
  - what
- id: payout-call
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 300
  has: _verifyAuth(PAYOUT_TYPEHASH, bountyId, token, recipient, amount, nonce, deadline, signature, payoutAuthorizer);
  says: payoutWithAuthorization checks the signature against payoutAuthorizer
  for:
  - evidence-2
  - justification
  - what
- id: refund-call
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 321
  has: _verifyAuth(REFUND_TYPEHASH, bountyId, token, funder, amount, nonce, deadline, signature, payoutAuthorizer);
  says: refundWithAuthorization checks the signature against payoutAuthorizer
  for:
  - justification
  - what
- id: claim-call
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 247
  has: _verifyClaimAuth(bountyId, msg.sender, claimHash, nonce, deadline, signature, payoutAuthorizer);
  says: submitClaimWithAuthorization checks the signature against payoutAuthorizer
  for:
  - justification
  - what
- id: claim-gate
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 226
  has: if (payoutAuthorizer != address(0)) revert ClaimAuthRequired();
  says: the unsigned submitClaim reverts while payoutAuthorizer is set
  for:
  - what
- id: payout-body
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  lines:
  - 294
  - 300
  has: _verifyAuth(PAYOUT_TYPEHASH
  says: payoutWithAuthorization reaches the signature check without a check on who calls it
  for:
  - evidence-2
  - justification
  - what
- id: payout-pay
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 306
  has: _payout(bountyId, token, recipient, amount);
  says: a valid payout authorization sends the escrowed funds to the recipient
  for:
  - evidence-2
  - whose
- id: payout-eth
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 374
  has: '(bool ok, ) = recipient.call{value: amount}("");'
  says: the payout sends ETH to the recipient
  for:
  - evidence-2
  - whose
- id: payout-token
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 377
  has: bool ok = IERC20(token).transfer(recipient, amount);
  says: the payout sends the token to the recipient
  for:
  - evidence-2
  - whose
- id: refund-pay
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 324
  has: _refund(bountyId, token, funder, amount);
  says: a valid refund authorization pays the funder
  for:
  - whose
- id: contrib
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 215
  has: contributions[bountyId][token][msg.sender] += amount;
  says: funding credits the sender's contribution, so the escrow is funders' money
  for:
  - what
  - whose
- id: fund-eth
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  line: 178
  has: _fund(bountyId, NATIVE_TOKEN, msg.value, lockDurationSeconds);
  says: ETH enters the escrow from the funder's msg.value
  for:
  - whose
- id: funder-payout
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  lines:
  - 346
  - 358
  has: if (anyPayoutOccurred[bountyId]) revert PayoutModeLocked();
  says: funderPayout moves a funder's own contribution and is disabled once a payout occurred for the bounty
  for:
  - what
- id: withdraw-timeout
  source: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  file: GHBounties.sol
  lines:
  - 473
  - 479
  has: if (anyPayoutOccurred[bountyId]) revert RefundNotAvailable();
  says: withdrawAfterTimeout returns a funder's own contribution after its lock and is disabled once a payout occurred
    for the bounty
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  is: 21000000000000000
  says: the contract holds 0.021 ETH at the block
  for:
  - evidence-3
  - whose
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  is: 10000
  says: the contract holds 0.01 USDC at the block
  for:
  - evidence-3
  - whose
- id: signer-code
  code: '0x1f42242ae2a56b0bec176c4e0d1d4adc5f68fced'
  is: empty
  says: the payoutAuthorizer account has no code at the block
  for:
  - action
  - evidence-3
- id: signer-nonce
  nonce: '0x1f42242ae2a56b0bec176c4e0d1d4adc5f68fced'
  is: 0
  says: the payoutAuthorizer account has never sent a transaction; it signs off chain
  for:
  - evidence-3
- id: code-contract
  code: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  is: contract
  bytes: 21414
  says: this address runs its own 21,414-byte code, not a proxy or delegation
  for:
  - action
- id: impl-slot
  storage: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero at the block
  for:
  - action
  - justification
- id: no-setter
  selector: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: setPayoutAuthorizer(address)
  absent: true
  says: the runtime has no setPayoutAuthorizer(address) selector
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) selector
  for:
  - action
  - justification
- id: no-owner
  selector: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: owner()
  absent: true
  says: the runtime has no owner() selector
  for:
  - notes
- id: no-1271
  selector: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime has no legacy ERC-1271 isValidSignature(bytes,bytes) selector
  for:
  - what
- id: paid-bounty
  call: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: anyPayoutOccurred(bytes32)(bool)
  args:
  - '0x1a1409a612306ed3df6e23788bfbb6391f5fdb9779e4d131d3ba5842bf2dc80a'
  is: true
  says: bounty 0x1a1409a6 has had an authorized payout, which shuts its funders' own exits
  for: [what, justification, evidence-3, notes]
- id: paid-bounty-escrow
  call: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: escrowed(bytes32,address)(uint256)
  args:
  - '0x1a1409a612306ed3df6e23788bfbb6391f5fdb9779e4d131d3ba5842bf2dc80a'
  - '0x0000000000000000000000000000000000000000'
  is: 10000000000000000
  says: that bounty still holds 0.01 ETH
  for: [what, justification, evidence-3, notes]
- id: paid-bounty-funder
  call: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: contributions(bytes32,address,address)(uint256)
  args:
  - '0x1a1409a612306ed3df6e23788bfbb6391f5fdb9779e4d131d3ba5842bf2dc80a'
  - '0x0000000000000000000000000000000000000000'
  - '0xb7de690a60a968fc844148d75bfff9716382b145'
  is: 20000000000000000
  says: 0xb7de690a funded it
  for: [notes]
- id: funder-withdraw-refused
  call: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: withdrawAfterTimeout(bytes32,address)()
  args:
  - '0x1a1409a612306ed3df6e23788bfbb6391f5fdb9779e4d131d3ba5842bf2dc80a'
  - '0x0000000000000000000000000000000000000000'
  from: '0xb7de690a60a968fc844148d75bfff9716382b145'
  reverts_with: '0x0b4d6981'
  says: its funder can't withdraw (RefundNotAvailable)
  for: [what, justification, evidence-3, notes]
- id: funder-payout-refused
  call: '0xff82f1ecc733bd59379d180c062d5aba1ae7fa04'
  fn: funderPayout(bytes32,address,address,uint256)()
  args:
  - '0x1a1409a612306ed3df6e23788bfbb6391f5fdb9779e4d131d3ba5842bf2dc80a'
  - '0x0000000000000000000000000000000000000000'
  - '0xb7de690a60a968fc844148d75bfff9716382b145'
  - 10000000000000000
  from: '0xb7de690a60a968fc844148d75bfff9716382b145'
  reverts_with: '0x08a2b45a'
  says: nor pay it out (PayoutModeLocked)
  for: [what, justification, evidence-3, notes]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ff82f1ec, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: GHBounties 0xff82f1ec (verified, not a proxy): payoutWithAuthorization, refundWithAuthorization
    and submitClaimWithAuthorization call _verifyAuth/_verifyClaimAuth, which recover with ecrecover and require
    the immutable payoutAuthorizer (GHBounties.sol 73, 121, 464); no ERC-1271 path, no setter, no upgrade, dao is
    zero. PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed: third-party: users who submit the authorizer''s
    signatures cannot make its account vouch and the signer loses no funds. funderPayout and withdrawAfterTimeout
    move a funder''s own contribution without a signature while no payout has occurred. The contract holds 0.021
    ETH and 0.01 USDC; the authorizer has no code and nonce 0. Refuter agreed with no objection; reader reworded
    two reviewer-note phrases before the refuter answered.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable payoutAuthorizer recovered by ECDSA with no ERC-1271 path; unsigned funder exits stay; no other card."
  claims: "6dd5e63d7f7cef36f27ee7c9825a291535e6ae5ac3a3783fb987e5b23719b876"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable payoutAuthorizer recovered by ECDSA with no ERC-1271 path; unsigned funder exits stay; no other card."
  claims: "6dd5e63d7f7cef36f27ee7c9825a291535e6ae5ac3a3783fb987e5b23719b876"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: After any payout, funderPayout and withdrawAfterTimeout revert, and the DAO is immutable zero, so a paid bounty leaves only on the fixed authorizer's ECDSA signature."
  claims: "91e8a9bbd5ea18b1f543b091715c4e53ae7070f10dabfcfe5e05e3b546f0a6eb"
related: []
---

## What happens

This escrow pays and refunds bounties on the signature of one fixed account, the authorizer. If that account takes real code, those calls fail and submitters cannot make it vouch. Funders can take back their own money only until a bounty's first payout. One bounty is past that, with 0.01 ETH in it.

## Evidence

- [The verified source](https://etherscan.io/address/0xff82f1ecc733bd59379d180c062d5aba1ae7fa04#code) recovers each authorization with ecrecover and requires the immutable payoutAuthorizer.
- [payoutWithAuthorization](https://etherscan.io/address/0xff82f1ecc733bd59379d180c062d5aba1ae7fa04#code) pays escrowed funds to the recipient it names; anyone may submit the signed authorization.
- [At the block](https://etherscan.io/address/0xff82f1ecc733bd59379d180c062d5aba1ae7fa04) it holds 0.021 ETH. One bounty has had a payout and still holds 0.01 ETH; its funder's withdrawal and payout calls both revert, and there is no DAO.

## Reviewer notes

### Mechanism

payoutWithAuthorization (GHBounties.sol 286-307), refundWithAuthorization (309-325) and submitClaimWithAuthorization (236-254) call _verifyAuth (403-429) or _verifyClaimAuth (431-448), which build the digest and call _recoverSigner (450-467). _recoverSigner calls ecrecover (line 464) and reverts when it returns address(0) (line 465); the recovered address must equal expectedSigner (lines 428, 447), passed as payoutAuthorizer. payoutAuthorizer is immutable (line 73), set only in the constructor (line 121); the contract is not a proxy and no selector writes it. A valid payout authorization calls _payout (369-382) to send ETH or tokens to recipient and sets anyPayoutOccurred[bountyId]; a refund authorization calls _refund (384-401) to pay funder; a claim authorization records a claim. submitClaim (225-234) reverts ClaimAuthRequired while payoutAuthorizer is nonzero. dao is zero, so daoPayout and daoRefund always revert; payout, refund and setStatus always revert. funderPayout (346-358) and withdrawAfterTimeout (473-497) move a funder's own contribution without a signature, but both revert once anyPayoutOccurred[bountyId] is true. At the block payoutAuthorizer is 0x1f42242ae2a56b0bec176c4e0d1d4adc5f68fced.

### Checks

- Ruled out: ERC-1271: the runtime has no isValidSignature selector, and _recoverSigner calls ecrecover directly (line 464).
- Ruled out: A setter or upgrade for payoutAuthorizer: it is immutable (line 73), set only in the constructor (line 121); no setter, owner or upgrade selector exists and the EIP-1967 implementation slot is zero.
- Ruled out: A DAO path: dao() returns the zero address, so daoPayout and daoRefund always revert (line 363).
- Ruled out: An unsigned payout for recipients: funderPayout (346-358) and withdrawAfterTimeout (473-497) pay only a funder's own contribution, and both revert once anyPayoutOccurred[bountyId] is true.
- Ruled out: Breaks with nobody migrating: ecrecover forwards all remaining gas and there is no fixed gas amount; the dossier lists no replay.
- Read at block 26,438,999. payoutAuthorizer has no code and nonce 0: presumed live.
- Ruled out: An EIP-7702 delegation at the authorizer: it still recovers under EIP-8151; only real code stops it.
- Ruled out: Covered by the amended vouch: users who submit the authorizer's signatures cannot make its account vouch, and the key is fixed with no upgrade path, so it stays unfixed: third-party (#3442, #3437).
- Bounty 0x1a1409a6 has had a payout and holds 0.01 ETH that only payoutWithAuthorization or refundWithAuthorization can move. The other funded bounties had none, and their funders can withdraw (second reading, #4665).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: impact liveness to funds-locked, with one bounty's state as checks, as the second reading of #4665 says (#4672).
