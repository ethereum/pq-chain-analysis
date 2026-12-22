---
id: pendleerc4626noredeemupgsy-338e2caf-signed-shortcut-lost
format: 2
title: SY token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only after a holder moves to real code; approve still works by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x338e2cafa81e72ff422983e124e265eeccd718cb'
  name: PendleERC4626NoRedeemUpgSY
  code: verified
  code_url: https://etherscan.io/address/0xe5f75861d6908c39ca69968cc18b2716cfad0fa0#code
  proxy_of: '0xe5f75861d6908c39ca69968cc18b2716cfad0fa0'
  copies: 5
  family: 714a81f51f7d227bfe9b01568a89636e
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders who plan to move their accounts to real code to use approve instead of permit signatures.
evidence_level: source
checks:
- id: permit-recover
  source: '0xe5f75861d6908c39ca69968cc18b2716cfad0fa0'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xe5f75861d6908c39ca69968cc18b2716cfad0fa0'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: yield
  call: '0x338e2cafa81e72ff422983e124e265eeccd718cb'
  fn: yieldToken()(address)
  is: '0xDc45e7027A0489FE6C2E4A0735097d8E6952A340'
  says: the SY wraps this vault share
  for:
  - what
- id: supply
  call: '0x338e2cafa81e72ff422983e124e265eeccd718cb'
  fn: totalSupply()(uint256)
  is: '2830883601'
  says: holders hold 2,830.88 SY shares at the block
  for:
  - what
  - whose
- id: held
  call: '0xdc45e7027a0489fe6c2e4a0735097d8e6952a340'
  fn: balanceOf(address)(uint256)
  args:
  - '0x338e2cafa81e72ff422983e124e265eeccd718cb'
  is: '2830883601'
  says: the SY holds as many vault shares as its supply
  for:
  - whose
- id: redeem
  source: '0xe5f75861d6908c39ca69968cc18b2716cfad0fa0'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 80
  has: _burn(msg.sender, amountSharesToRedeem);
  says: holders redeem the underlying by burning their own shares
  for:
  - whose
- id: not-paused
  call: '0x338e2cafa81e72ff422983e124e265eeccd718cb'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-338e2caf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleERC4626NoRedeemUpgSY proxy (slot points at implementation 0xe5f7...): permit (PendleERC20PermitUpg.sol
    51-52) uses only ECDSA.recover against the holder, with no ERC-1271 path; approve (PendleERC20Upg.sol 144-146)
    sets the allowance directly. A holder whose account takes real code loses permit. Re-rated LOW to INFORMATIONAL
    PQ-19. Not paused; supply equals the 2,830,883,601 vault shares it holds, so the funds are users''. Project
    left empty: the name alone does not establish the team. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: permit recovers with ECDSA only, approve is direct, the proxy is not paused and its supply matches the vault shares it holds. INFORMATIONAL PQ-19 fits."
  claims: "c1a98512b94212d6a0e0315e5ca4ad6691c1ad0bacf40f22295fad0801994dc2"
related: []
---

## What happens

This live SY token wraps a vault share and lets a holder approve a spender by ECDSA permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The same holder can still call approve directly, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xe5f75861d6908c39ca69968cc18b2716cfad0fa0#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0xe5f75861d6908c39ca69968cc18b2716cfad0fa0#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to PendleERC4626NoRedeemUpgSY. permit (PendleERC20PermitUpg, lines 36-55) builds the EIP-712 hash, recovers the signer with OpenZeppelin ECDSA.recover (line 51), requires signer == owner (line 52) and calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner. approve (PendleERC20Upg, lines 144-148) calls _approve(msg.sender, spender, amount) directly, so the owner keeps the same act. This is the only signature recovery in the code. At the block the token is not paused, has a supply of 2,830.88 (6 decimals) and holds the same amount of its yield token for holders, who redeem by burning their own shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55).
- Ruled out: a pause stopping the token: paused() is false at the block.
- Ruled out: an unused address: totalSupply is 2,830,883,601 units and the proxy holds the same amount of its yield token at the block.
- Ruled out: a fault that breaks with nobody migrating: permit forwards all gas to the recovery through ECDSA.recover; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
