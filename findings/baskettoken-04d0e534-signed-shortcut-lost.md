---
id: baskettoken-04d0e534-signed-shortcut-lost
format: 2
title: Cove staging basket share permits fail for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders moving to real code stop; approve sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  name: BasketToken
  code: verified
  code_url: https://etherscan.io/address/0xa6c420e8c06e8751daf5f31fee637dec74c08671#code
  proxy_of: '0xa6c420e8c06e8751daf5f31fee637dec74c08671'
  copies: 3
  family: e7d1cc9061560265bd0ecababc60cfcc
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-no-balance
  source: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 57
  - 72
  has: _approve(owner, spender, value);
  says: permit checks only the deadline, nonce and signature, then sets the allowance without reading any balance
    or supply
  for:
  - notes
- id: permit-recover
  source: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  file: dependencies/@openzeppelin-contracts-5.1.0/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is treated as an invalid signature, so permit reverts
  for:
  - what
- id: approve
  source: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: request-open
  source: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  file: src/BasketToken.sol
  lines:
  - 310
  - 337
  has: if (AssetRegistry(assetRegistry).hasPausedAssets(bitFlag)) {
  says: requestDeposit reverts on zero assets, an outstanding or claimable request of the controller, or a paused
    basket asset
  for:
  - what
- id: name
  call: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  fn: name()(string)
  is: CoveBasket Staging_BasketToken_StablesV2
  says: the token names itself a Cove staging basket
  for:
  - what
- id: supply
  call: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: not-paused
  call: '0xfc7bd58a53d67d0c3a86c1424e1ee9c87bd81e4a'
  fn: hasPausedAssets(uint256)(bool)
  args:
  - '61'
  is: 'false'
  says: no asset of this basket (bit flag 61) is paused, so requestDeposit does not revert on that check
  for:
  - what
- id: bitflag
  call: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  fn: bitFlag()(uint256)
  is: '61'
  says: the basket's asset bit flag is 61
  for:
  - what
- id: registry
  call: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  fn: assetRegistry()(address)
  is: '0xFc7Bd58A53d67D0C3a86C1424e1eE9C87bd81e4A'
  says: the token reads pauses from the asset registry at 0xfc7b...1e4a
  for:
  - what
- id: manager
  call: '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  fn: basketManager()(address)
  is: '0xb87b81037957f421503565ef3C330423B8804246'
  says: the token's basket manager is 0xb87b...4246
  for:
  - what
- id: registered
  call: '0xb87b81037957f421503565ef3c330423b8804246'
  fn: basketTokenToIndex(address)(uint256)
  args:
  - '0x04d0e53442b6ef492602ff656d1a6a53472f15ca'
  is: '1'
  says: the basket manager lists this token as its basket at index 1
  for:
  - what
- id: baskets
  call: '0xb87b81037957f421503565ef3c330423b8804246'
  fn: basketTokens()(address[])
  is:
  - '0x9Fb639CD458CD31588e36bf08D9E62585032c2DD'
  - '0x04d0e53442B6eF492602Ff656D1A6a53472f15Ca'
  says: the basket manager lists exactly two baskets, this token second
  for:
  - notes
- id: bm-paused
  call: '0xb87b81037957f421503565ef3c330423b8804246'
  fn: paused()(bool)
  is: 'false'
  says: the basket manager is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-04d0e534, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BasketToken 0x04d0e534 is an EIP-1167 clone of 0xa6c4...8671, initialized by the Cove BasketManager
    0xb87b...4246 and registered there at index 1. Its permit (OZ 5.1 ERC20PermitUpgradeable) runs ECDSA.recover
    and reverts unless the recovered address equals owner. There is no ERC-1271 branch. A zero recovery reverts
    with ECDSAInvalidSignature. approve and setOperator do the same act by a direct call. At block 26438999: totalSupply
    0, hasPausedAssets(61) false, BasketManager not paused, requestDeposit open. Dormant, not closed: no shares
    exist, but a deposit the manager fulfils creates new ones. Holds no ETH and no USDC. Rating INFORMATIONAL, PQ-19
    signed-shortcut-lost; whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; source and pinned-block checks confirm the live path despite zero supply, open deposit requests, and no duplicate."
  claims: "3285d60b769a4eaeaeb8ce23d7b5df2ef5337c8c661e74c5124cd7a42b287826"
related: []
---

## What happens

This Cove staging basket token lets share holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No shares exist at the block; deposit requests stay open.

## Evidence

- [permit](https://etherscan.io/address/0x04d0e53442b6ef492602ff656d1a6a53472f15ca#code) accepts a signature only when ECDSA recovery returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of the BasketToken code at 0xa6c4...8671, initialized by the BasketManager at 0xb87b...4246, which lists it among its two baskets. permit (ERC20PermitUpgradeable, lines 57-72) builds the EIP-712 digest, recovers it with ECDSA.recover and reverts unless the recovered address equals owner, then sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; ECDSA.recover then reverts with ECDSAInvalidSignature (ECDSA lines 149-150, 172-173), so permit fails. approve (ERC20Upgradeable lines 150-152) sets the same allowance for msg.sender with no signature, and setOperator (BasketToken lines 652-656) lets a holder name an operator directly. There is no ERC-1271 branch. permit reads no balance or supply before it sets the allowance (line 71), so it works at the block even though totalSupply is 0. requestDeposit (BasketToken lines 310-337) takes a depositor's own funds; it reverts on zero assets, while the controller has a pending or claimable request or claimable fallback assets, or when an asset of the basket is paused. hasPausedAssets(61) is false, so the pause check does not stop new requests.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable lines 66-68).
- Ruled out: a rated issue: the recovery forwards all gas, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: the permit2 wrapper (BasketToken lines 1135-1148): it forwards a permit to another token or to Permit2, so the recovery it reaches is that token's, not this contract's.
- Ruled out: a closed path: permit needs no shares or supply (ERC20PermitUpgradeable lines 57-72), so a totalSupply of 0 does not close it; deposit requests are also open and the basket is registered with an unpaused BasketManager.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
