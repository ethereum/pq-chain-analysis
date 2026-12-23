---
id: pendleerc4626notredeemabletoassetsyv2-9a68bba8-signed-shortcut-lost
format: 2
title: SY-upUSDC holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop for holders whose accounts move to real code; approve by direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a68bba8074f78727a7b129e30175388e02a5b9d'
  name: PendleERC4626NotRedeemableToAssetSYV2
  code: verified
  code_url: https://etherscan.io/address/0x9a68bba8074f78727a7b129e30175388e02a5b9d#code
  copies: 7
  family: 9157f96eeaeeb8a6b27916e107487219
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 4955
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve by a direct call instead of a signed permit once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x9a68bba8074f78727a7b129e30175388e02a5b9d'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner before approving
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9a68bba8074f78727a7b129e30175388e02a5b9d'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 132
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0x9a68bba8074f78727a7b129e30175388e02a5b9d'
  fn: symbol()(string)
  is: SY-upUSDC
  says: this deployment is SY-upUSDC
  for:
  - what
- id: supply
  call: '0x9a68bba8074f78727a7b129e30175388e02a5b9d'
  fn: totalSupply()(uint256)
  is: '50777367298'
  says: users hold SY-upUSDC at the block
  for:
  - what
  - whose
- id: supply-early
  call: '0x9a68bba8074f78727a7b129e30175388e02a5b9d'
  fn: totalSupply()(uint256)
  is: '50777367298'
  at: 26400000
  says: the supply is the same at block 26,400,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover signer == owner (PendleERC20Permit.sol:49-50) with direct approve beside it (PendleERC20.sol:129-132); no ERC-1271 path in source; fits PQ-19."
  claims: "62513849bf35c048d89b1d3ad91a521bdf722c1278444fde56a35fc9b9288a48"
related: []
---

## What happens

This Pendle SY-upUSDC token lets a holder approve by an ECDSA-signed permit; the signer must equal the holder. A holder whose account takes real code loses permit; direct approve stays and an EIP-7702 delegation keeps permit working. Supply has not moved since block 26,400,000.

## Evidence

- [permit](https://etherscan.io/address/0x9a68bba8074f78727a7b129e30175388e02a5b9d#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) hashes the EIP-712 permit, recovers the signer with OpenZeppelin ECDSA.recover and requires signer == owner before _approve. approve (PendleERC20.sol, line 129-133) sets the caller's allowance with no signature. Same permit code as the d3f2cc98 SY-yUSD card, but a different deployment: SY Upshift USDC, own supply and holdings.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 49-50).
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses the ecrecover builtin.
- Ruled out: a pause blocking approve: only transfers are gated (SYBase.sol line 170); paused() is false at the block.
- Ruled out: 6 other addresses run the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
