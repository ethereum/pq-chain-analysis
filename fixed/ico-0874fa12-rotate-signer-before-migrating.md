---
id: ico-0874fa12-rotate-signer-before-migrating
format: 2
title: Token sale stops if its signer key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Purchases need the stored signer's ECDSA approval; the signer can replace itself before migrating.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e'
  name: ICO
  code: verified
  code_url: https://etherscan.io/address/0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f8d63c0641fc441fb26087d21632cdf7e103336'
value:
  usd: 101
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSignerAddress from the signer's account to install a new key before moving that account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e'
  file: contracts/ICO.sol
  lines:
  - 217
  - 230
  has: signer ==
  says: verifySign requires the stored signer to equal the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e'
  file: contracts/ICO.sol
  lines:
  - 133
  - 145
  has: verifySign(paymentType, recipient, msg.sender, msg.value, sign);
  says: buyToken checks the signer's signature before sending the sold token
  for:
  - what
- id: rotate
  source: '0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e'
  file: contracts/ICO.sol
  lines:
  - 103
  - 111
  has: onlyRole(SIGNER_ROLE)
  says: setSignerAddress, callable by SIGNER_ROLE, replaces the signer and moves the role to it
  for:
  - action
  - justification
- id: signer
  call: '0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e'
  fn: signer()(address)
  is: '0xf3770501c3898aec204e8878fc12cfc84f9986a7'
  says: the stored signer at the block
  for:
  - action
- id: role
  call: '0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xf3770501c3898aec204e8878fc12cfc84f9986a7'
  is: 'true'
  says: the signer holds SIGNER_ROLE, so it can call setSignerAddress
  for:
  - action
- id: signer-code
  code: '0xf3770501c3898aec204e8878fc12cfc84f9986a7'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: sold-token
  call: '0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e'
  fn: tokenAddress()(address)
  is: '0x87fdd1e031b356bdc1c55a3231cfe266552d8284'
  says: the token the sale sends
  for:
  - what
- id: empty
  call: '0x87fdd1e031b356bdc1c55a3231cfe266552d8284'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e'
  is: '0'
  says: the sale holds none of the token it sells
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0874fa12-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: buyToken (lines 122-148) calls verifySign (lines 207-232), which recovers an eth_sign signature
    over payment type, recipient, caller, amount and nonce with ecrecover and requires it to equal the stored signer.
    setSignerAddress (lines 103-113) is callable by SIGNER_ROLE, which the current signer holds; it revokes the
    old signer''s role and grants it to the new one. The signer at the block is an account with no code. The contract
    holds no sale token (PBMC) at the block, so purchases would fail until refilled. INFORMATIONAL PQ-17 (was LOW),
    as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passed on the node: purchases need the stored signer's ecrecover approval, and the signer is a codeless account holding SIGNER_ROLE, so it can rotate through setSignerAddress. PQ-17, migration-notice, INFORMATIONAL and liveness follow the rules."
  claims: "08b5727f9d554cd657950fd874df3d15fc0402b068418085d5db64471acb36fe"
related: []
---

## What happens

This token sale sells a token only when the stored signer approves each purchase with an ECDSA signature. If the signer's account moves to real code, purchases fail; an EIP-7702 delegation keeps working. At the block it holds none of the token it sells.

## Evidence

- [verifySign](https://etherscan.io/address/0x0874fa1297bda957bf1cbe5f3c44dfd1e60a4f4e#code) requires the stored signer to equal the ecrecover result.

## Reviewer notes

### Mechanism

buyToken (lines 122-148) calls verifySign (lines 207-232), which recovers an eth_sign signature over payment type, recipient, caller, amount and nonce with ecrecover and requires it to equal the stored signer. setSignerAddress (lines 103-113) is callable by SIGNER_ROLE, which the current signer holds; it revokes the old signer's role and grants it to the new one. The signer at the block is an account with no code. The contract holds no sale token (PBMC) at the block, so purchases would fail until refilled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifySign has none (lines 217-231).
- Ruled out: a direct purchase path without a signature: buyToken is the only buy function and always calls verifySign (lines 133-138).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
