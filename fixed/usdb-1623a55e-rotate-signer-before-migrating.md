---
id: usdb-1623a55e-rotate-signer-before-migrating
format: 2
title: USDb redemptions to USDC stop if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account moves to real code; the pool manager can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  name: USDb
  project: bondlink
  code: verified
  code_url: https://etherscan.io/address/0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc5cee90999f659bbc70e77d7aeca04be020c3b5'
value:
  usd: 217
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: modifier
  source: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  file: src/core/USDb.sol
  lines:
  - 124
  - 133
  has: signerAddress == _recoverToAddress(
  says: the modifier requires the recovered address to equal the stored signerAddress, for the caller and its nonce
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  file: src/core/USDb.sol
  line: 641
  has: return ECDSA.recover(_hash(contractAddress, account, nonce), signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cdredeem
  source: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  file: src/core/USDb.sol
  line: 267
  has: function cdRedeem(uint256 _amount, bytes calldata _signature) external whenNotPaused checkCollateralRate
    isValidSignature(_signature)
  says: starting a redemption to USDC needs the signer's signature
  for:
  - evidence-1
  - what
- id: redeem
  source: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  file: src/core/USDb.sol
  lines:
  - 347
  - 356
  has: function redeem(bytes calldata _signature) external isValidSignature(_signature)
  says: claiming the USDC after the cooldown needs the signer's signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  file: src/core/USDb.sol
  lines:
  - 657
  - 659
  has: function setSignerAddress(address _signerAddress) external onlyRole(POOL_MANAGER_ROLE)
  says: the pool manager role can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role
  call: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6077685936c8169d09204a1d97db12e41713588c38e1d29a61867d3dcee98aff'
  - '0xcc5cee90999f659bbc70e77d7aeca04be020c3b5'
  is: true
  says: the admin account holds POOL_MANAGER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0xcc5cee90999f659bbc70e77d7aeca04be020c3b5'
  is: empty
  says: the admin account has no code
  for:
  - action
  - evidence-2
- id: signer
  call: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  fn: signerAddress()(address)
  is: '0xe5ce7ef9b044502112cc7dbf6ab1548d556e4b9c'
  says: the stored signer at the block
  for:
  - evidence-3
- id: signercode
  code: '0xe5ce7ef9b044502112cc7dbf6ab1548d556e4b9c'
  is: empty
  says: the signer account has no code
  for:
  - evidence-3
- id: tx
  tx: '0x19d42bb4a13a3004a27f9d8d24e6e4303d80a7071670e28719b897af2638f0cf'
  to: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  ok: true
  says: a cdRedeem call (selector 0x3c4f18b9) to USDb succeeded
  for:
  - evidence-3
- id: sigrec
  call: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  fn: checkRecoverAddress(address,address,uint256,bytes)(address)
  args:
  - '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  - '0x1c12fb8f5a8234738e6e4974354314c742779b23'
  - 0
  - '0x27bbb0aad30db3c345f2a41a277143b56c233cf0bffce1dda507d2383198c441510621b6976f780302c073648c1f8f43aac12d20afe10bd4b508491d183cb07a1b'
  is: '0xe5ce7ef9b044502112cc7dbf6ab1548d556e4b9c'
  says: the signature in that transaction, for its sender at nonce 0, recovers to the current signer
  for:
  - evidence-3
- id: backspct
  source: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  file: src/core/USDb.sol
  lines:
  - 367
  - 374
  has: function redeemBackSPCT(uint256 _amount) external whenNotPaused checkCollateralRate
  says: holders swap USDb back to SPCT without a signature
  for:
  - what
- id: paused
  call: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: mode
  call: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  fn: mode()(bool)
  is: false
  says: 'migration mode is off: deposits are open'
  for:
  - notes
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  is: 217161294
  says: USDb holds 217.16 USDC
  for:
  - whose
- id: incd
  call: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  fn: totalRedeemInCD()(uint256)
  is: 1000000
  says: 1 USDC of it is booked for redemptions in cooldown
  for:
  - whose
- id: rescue
  source: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  file: src/core/USDb.sol
  lines:
  - 599
  - 604
  has: function rescueERC20(IERC20 token, address to, uint256 amount) external onlyRole(POOL_MANAGER_ROLE)
  says: the pool manager can move any USDC the contract holds; only SPCT is limited
  for:
  - whose
- id: team
  source: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  file: src/core/USDb.sol
  line: 15
  has: Stablecoin backed by RWA for Bondlink protocol.
  says: the verified source names the Bondlink protocol
  for:
  - project
- id: backspct-reverts
  call: '0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5'
  fn: redeemBackSPCT(uint256)()
  args:
  - 1000000000000000000
  from: '0x1c12fb8f5a8234738e6e4974354314c742779b23'
  reverts_with: UNVERIFIED_RECIPIENT
  says: 'the largest holder cannot swap 1 USDb back to SPCT: SPCT refuses an unverified recipient'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1623a55e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the SPCT swap-back is not open to holders in general; SPCT refuses unverified recipients
    (redeemBackSPCT from the largest holder reverts UNVERIFIED_RECIPIENT). The card should say only SPCT-verified
    holders can swap back, so for others USDC redemptions stop until the signer is replaced (the card was edited
    after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDb (Bondlink): starting and claiming a USDC redemption need an ECDSA signature from the stored
    signerAddress, which the pool manager (admin, no code) can replace. Refuter showed redeemBackSPCT reverts UNVERIFIED_RECIPIENT
    for the largest holder; the reader rewrote the third line to say only SPCT-verified holders have that exit and
    added the refuter''s check. INFORMATIONAL PQ-17 migration notice.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cdRedeem/redeem need ECDSA.recover == stored signerAddress (USDb.sol:124-133,267,347); setSignerAddress (657) needs POOL_MANAGER_ROLE, held by the codeless admin; node checks all ok"
  claims: "87660b28512073bab2a91110875a51cb82cd2dd8cd874af91a8b0b3e05948d72"
related: []
---

## What happens

Starting or claiming a USDC redemption needs an ECDSA signature from USDb's stored signer. If that account takes real code, redemptions stop until the pool manager sets a new signer; 7702 delegation still works. Only SPCT-verified holders can swap back to SPCT unsigned; the largest holder cannot.

## Evidence

- [cdRedeem and redeem](https://etherscan.io/address/0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5#code) require a signature that recovers with ECDSA to the stored signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x1623a55e0ba2384afd7511d6d7f77cf28790b5c5#code) replaces the signer; its pool manager role is held by the [admin account](https://etherscan.io/address/0xcc5cee90999f659bbc70e77d7aeca04be020c3b5).
- A [real redemption](https://etherscan.io/tx/0x19d42bb4a13a3004a27f9d8d24e6e4303d80a7071670e28719b897af2638f0cf) passed with a signature that recovers to the current signer, an account without code.

## Reviewer notes

### Mechanism

The isValidSignature modifier (USDb.sol, lines 124-135) requires signerAddress == ECDSA.recover of an EIP-712 hash of (this contract, msg.sender, the caller's next nonce). cdRedeem (line 267) burns the caller's USDb and books a USDC claim after the cooldown; redeem (line 347) pays that claim. Both carry the modifier. ECDSA.recover uses Solidity's ecrecover, which forwards all gas, and reverts when it returns zero. Under EIP-8151, once the signer account has real code the recovery returns nothing, the comparison fails and both functions revert. setSignerAddress (lines 657-660) replaces the signer; it needs POOL_MANAGER_ROLE, whose admin role is DEFAULT_ADMIN_ROLE; the admin account 0xcc5c...c3b5, an account without code, holds both. At the block the contract is not paused, deposits are open (mode false), the cooldown is 604,800 seconds and 1 USDC is booked in cooldown claims. redeemBackSPCT (lines 367-389) burns USDb for SPCT without a signature and stays open while the contract is not paused. The signer 0xe5ce...4b9c has no code and has sent no transaction; it signs off chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the modifier compares only the ECDSA result with signerAddress (lines 124-135).
- Ruled out: a fixed gas amount: ECDSA.recover calls Solidity's ecrecover, which forwards all gas (ECDSA.sol line 148).
- Ruled out: the key being unset or already code: signerAddress is 0xe5ce...4b9c, an account without code, and a real cdRedeem signature recovers to it.
- Ruled out: the path being closed: the contract is not paused and mode is false at the block.
- Ruled out: the token's permit is a separate signed shortcut for holders (approve stays open) and is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
