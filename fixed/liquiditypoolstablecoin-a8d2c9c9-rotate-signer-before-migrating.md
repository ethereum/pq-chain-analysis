---
id: liquiditypoolstablecoin-a8d2c9c9-rotate-signer-before-migrating
format: 2
title: Pool's MPC signer key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Borrows need an ECDSA signature from the stored MPC key; an admin function can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8d2c9c9453e61e3ca961512403d388dee0a3672'
  name: LiquidityPoolStablecoin
  code: verified
  code_url: https://etherscan.io/address/0xa8d2c9c9453e61e3ca961512403d388dee0a3672#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0xa8d2c9c9453e61e3ca961512403d388dee0a3672'
  file: contracts/LiquidityPool.sol
  lines:
  - 460
  - 461
  has: address signer = digest.recover(signature);
  says: the borrow signature is recovered with ECDSA and compared with mpcAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa8d2c9c9453e61e3ca961512403d388dee0a3672'
  file: contracts/LiquidityPool.sol
  line: 320
  has: function setMPCAddress(address mpcAddress_) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: an admin-role function replaces the MPC key
  for:
  - justification
- id: mpc
  call: '0xa8d2c9c9453e61e3ca961512403d388dee0a3672'
  fn: mpcAddress()(address)
  is: '0x3F68D470701522F1c9bb21CF44a33dBFa8E299C2'
  says: the stored MPC key at the block
  for:
  - justification
  - what
- id: paused
  call: '0xa8d2c9c9453e61e3ca961512403d388dee0a3672'
  fn: paused()(bool)
  is: 'true'
  says: the pool is paused
  for:
  - what
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa8d2c9c9453e61e3ca961512403d388dee0a3672'
  is: '0'
  says: the pool holds no USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a8d2c9c9, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action is empty: should tell the admin to setMPCAddress to a fresh key before the MPC account
    gets code; admin role holder not established, so whether rotation is possible is unchecked (the card was edited
    after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pool''s MPC signer key must be rotated before its account moves to real code. This stablecoin pool
    lets a caller borrow only with an ECDSA signature from its stored MPC key. If that key''s account moves to real
    code, signatures stop counting; an EIP-7702 delegation keeps working. The pool is paused and holds no USDC.
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as the reader''s
    notes, none a failing part: action is empty: should tell the admin to setMPCAddress to a fresh key before the
    MPC account gets code; admin role holder not established, so whether rotation is possible is unchecked. Reader
    (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

This stablecoin pool lets a caller borrow only with an ECDSA signature from its stored MPC key. If that key's account moves to real code, signatures stop counting; an EIP-7702 delegation keeps working. The pool is paused and holds no USDC.

## Evidence

- [Signature check](https://etherscan.io/address/0xa8d2c9c9453e61e3ca961512403d388dee0a3672#code): the recovered address must equal the stored MPC address.

## Reviewer notes

### Mechanism

borrow, borrowMany, borrowAndSwap and borrowAndSwapMany call _validateSig, which recovers the signer with ECDSA and requires it to equal mpcAddress. No ERC-1271 path. setMPCAddress replaces it, restricted to DEFAULT_ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for the MPC key: _validateSig has none.
- Ruled out: isValidSignature (signerAddress) is a separate path and is not used for borrows.

### Questions

- Who holds DEFAULT_ADMIN_ROLE (set in the constructor, visible only in RoleGranted logs)? If nobody can act, the action would change. Also who holds PAUSER_ROLE and whether the pool will be unpaused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
