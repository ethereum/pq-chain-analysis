---
id: gpv2settlement-99b14b6c-signed-shortcut-lost
format: 2
title: CoW order owners lose ECDSA orders once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An ECDSA order fails for an owner with real code; pre-signing or ERC-1271 still places the order.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9'
  name: GPv2Settlement
  code: verified
  code_url: https://etherscan.io/address/0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9#code
  copies: 3
  family: 81a30496dc1fc4d2fb38f1121100cfb2
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Sign orders by pre-signing or ERC-1271 instead of ECDSA once your account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9'
  file: src/contracts/mixins/GPv2Signing.sol
  line: 207
  has: signer = ecrecover(message, v, r, s);
  says: ECDSA orders recover the owner with ecrecover
  for:
  - justification
  - what
- id: scheme
  source: '0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9'
  file: src/contracts/mixins/GPv2Signing.sol
  lines:
  - 157
  - 166
  has: signingScheme == Scheme.Eip1271
  says: the order's own scheme field picks ECDSA, ERC-1271 or pre-sign
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presign
  source: '0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9'
  file: src/contracts/mixins/GPv2Signing.sol
  lines:
  - 88
  - 90
  has: 'require(owner == msg.sender, "GPv2: cannot presign order");'
  says: the order owner pre-signs by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip1271
  source: '0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9'
  file: src/contracts/mixins/GPv2Signing.sol
  lines:
  - 298
  - 302
  has: isValidSignature(orderDigest, signature)
  says: ERC-1271 orders ask the owner contract
  for:
  - action
  - justification
  - what
- id: solver
  source: '0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9'
  file: src/contracts/GPv2Settlement.sol
  lines:
  - 121
  - 126
  has: onlySolver
  says: settle is callable by approved solvers
  for:
  - what
  - whose
- id: solver-live
  call: '0x79bfed30344291b33c3b2637b6f8c50c9ba35259'
  fn: isSolver(address)(bool)
  args:
  - '0x01246d541e732d7f15d164331711edff217e4665'
  is: true
  says: the authenticator still approves the solver that sent this contract's last known settlement
  for:
  - what
- id: auth
  call: '0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9'
  fn: authenticator()(address)
  is: '0x79bfed30344291b33c3b2637b6f8c50c9ba35259'
  says: this settlement asks authenticator 0x79bfed30 who is a solver
  for:
  - what
- id: c-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9'
  is: 1514634
  says: the settlement holds 1.51 USDC of its own
  for:
  - whose
- id: c-interactions
  source: '0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9'
  file: src/contracts/GPv2Settlement.sol
  lines:
  - 454
  - 458
  has: interaction.target != address(vaultRelayer)
  says: solver interactions may call any target except the vault relayer
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99b14b6c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $1.51 USDC held here is the settlement contract''s own buffer, which approved solvers
    can move through interactions, so the card should say operator, not users (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A separate GPv2Settlement deployment (CoW-style) whose order signatures pick ECDSA (EIP-712 or eth_sign),
    ERC-1271 or pre-sign by the order''s own scheme field; an owner whose account takes real code loses only the
    ECDSA schemes and keeps setPreSignature and ERC-1271. Kept as an INFORMATIONAL PQ-19 migration notice. Correction
    by the reader on the refuter''s objection: whose was users; the 1.51 USDC is the settlement''s own buffer, which
    approved solvers can move through interactions (any target but the vault relayer), so whose is operator, backed
    by the refuter''s balance and source checks.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: Checks confirm the claim: ecdsaRecover uses plain ecrecover (GPv2Signing:207), scheme is per-order, and setPreSignature (owner==msg.sender) plus ERC-1271 keep the act open, as PQ-19 says"
  claims: "84c5482844a29c70091675f79d7080d5461f9f8f13c6abd009ade95ba25cebf9"
related: []
---

## What happens

This CoW-style settlement contract trades users' orders that approved solvers submit. The owner picks how an order is signed: ECDSA, ERC-1271, or a pre-signature set by a direct call. An owner whose account takes real code loses the ECDSA scheme; an EIP-7702 delegation keeps working.

## Evidence

- [recoverOrderSigner](https://etherscan.io/address/0x99b14b6c733a8e2196d5c561e6b5f6f083f4a7f9#code) lets the order choose ECDSA, ERC-1271 or pre-sign; setPreSignature lets the owner approve an order by a direct call.

## Reviewer notes

### Mechanism

settle (onlySolver, GPv2Settlement lines 121-126; the authenticator's isSolver decides) recovers each order's owner through recoverOrderSigner (GPv2Signing lines 151-167). The scheme is chosen per order by the trade flags: Eip712 and EthSign go through ecdsaRecover (plain ecrecover, all gas, line 207), Eip1271 calls isValidSignature on the owner (lines 298-302), PreSign reads preSignature set by setPreSignature, where msg.sender must be the order owner (lines 88-97). An owner with real code loses only the ECDSA schemes; the order can still be placed by pre-signing or ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call forwarding all gas (GPv2Signing line 207).
- Ruled out: a lost act: the owner can still place the order by pre-signing with a direct call or through ERC-1271.
- Ruled out: a rated issue from the one known settlement (tx 0xd4e8ba87…, block 24,176,072): its order is EIP-712 signed by 0xe227398f…, which holds an EIP-7702 delegation at the block and so still recovers; no replay is listed for this code.
- Ruled out: not in use: this is its own deployment, not an implementation; the authenticator 0x79bfed30… still lists that settlement's sender 0x01246d54… as a solver at the block.
- Ruled out: other copies of this code (the family has 3 addresses) are separate rows; this card speaks of this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
