---
id: pendleerc4626notredeemabletoassetsyv2-a0a2c8c9-signed-shortcut-lost
format: 2
title: SY-sUSN holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop for holders whose accounts move to real code; approve by direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0a2c8c94bf30227f84af6e054025945a51d0eff'
  name: PendleERC4626NotRedeemableToAssetSYV2
  code: verified
  code_url: https://etherscan.io/address/0xa0a2c8c94bf30227f84af6e054025945a51d0eff#code
  copies: 7
  family: 9157f96eeaeeb8a6b27916e107487219
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve by a direct call instead of a signed permit once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xa0a2c8c94bf30227f84af6e054025945a51d0eff'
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
  source: '0xa0a2c8c94bf30227f84af6e054025945a51d0eff'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 130
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0xa0a2c8c94bf30227f84af6e054025945a51d0eff'
  fn: symbol()(string)
  is: SY-sUSN
  says: the token is SY-sUSN
  for:
  - what
- id: supply
  call: '0xa0a2c8c94bf30227f84af6e054025945a51d0eff'
  fn: totalSupply()(uint256)
  is: '1021957341101692758657873'
  says: users hold SY-sUSN at the block
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover signer == owner (PendleERC20Permit.sol:49-50), no ERC-1271 path in source; approve (PendleERC20.sol:129) stays as the direct call, fitting PQ-19."
  claims: "64130d05541692f5da211e39cfa2faf35dd206ad83c3c023caa76041c188ace6"
related: []
---

## What happens

This SY-sUSN token lets a holder approve a spender by an ECDSA-signed permit, whose recovered signer must equal the holder. A holder whose account takes real code loses that path; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xa0a2c8c94bf30227f84af6e054025945a51d0eff#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) hashes the EIP-712 permit, recovers the signer with ECDSA.recover and requires signer == owner before _approve. approve (PendleERC20.sol, line 129) sets the allowance of msg.sender with no signature. At the block the token is not paused and has a supply of about 1.02 million SY-sUSN.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none, so an account with real code cannot use permit at all.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses the ecrecover builtin.
- Ruled out: 6 other addresses run the same code (family of the parent card for SY-yUSD); this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
