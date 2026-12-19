---
id: pendleerc4626notredeemabletoassetsyv2-d3f2cc98-signed-shortcut-lost
format: 2
title: SY-yUSD holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop for holders whose accounts move to real code; approve by direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3f2cc98cf302365582757fcd6288efb92e8d254'
  name: PendleERC4626NotRedeemableToAssetSYV2
  label: 'Pendle: SY-yUSD Token'
  code: verified
  code_url: https://etherscan.io/address/0xd3f2cc98cf302365582757fcd6288efb92e8d254#code
  copies: 7
  family: 9157f96eeaeeb8a6b27916e107487219
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Tell holders to approve by a direct call instead of a signed permit once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xd3f2cc98cf302365582757fcd6288efb92e8d254'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner before approving
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd3f2cc98cf302365582757fcd6288efb92e8d254'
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
  call: '0xd3f2cc98cf302365582757fcd6288efb92e8d254'
  fn: symbol()(string)
  is: SY-yUSD
  says: the token is SY-yUSD
  for:
  - what
- id: supply
  call: '0xd3f2cc98cf302365582757fcd6288efb92e8d254'
  fn: totalSupply()(uint256)
  is: '43860464400552404709283'
  says: users hold SY-yUSD at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3f2cc98, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-yUSD (verified PendleERC4626NotRedeemableToAssetSYV2): permit accepts only a signature
    that recovers to the holder (PendleERC20Permit.sol lines 49-50), no ERC-1271 path; approve stays a direct call
    (PendleERC20.sol lines 129-132); the pause blocks transfers only. INFORMATIONAL PQ-19 confirmed; supply about
    43,860 SY-yUSD, holds no ETH. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show permit requires the ECDSA-recovered signer to equal the owner and approve stays open by direct call, matching PQ-19; INFORMATIONAL migration notice with liveness impact and a direct-call action follows the rules."
  claims: "baa68e3a081be57fc79708c315b700aa7c694db0462244a0660e1c4c9300598a"
related: []
---

## What happens

This Pendle SY-yUSD token lets a holder approve a spender by an ECDSA-signed permit, whose recovered signer must equal the holder. A holder whose account takes real code loses that path; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xd3f2cc98cf302365582757fcd6288efb92e8d254#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) hashes the EIP-712 permit, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover with all gas forwarded) and requires signer == owner before _approve. approve (PendleERC20.sol, lines 129-133) sets the allowance of msg.sender with no signature and is not gated by the pause. At the block the token is not paused and has supply 43,860 SY.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses the ecrecover builtin, the scanner found no constant gas
- Ruled out: an ERC-1271 path: permit has none, so an account with real code cannot use permit at all
- Ruled out: pause blocking approve: _approve is not gated; only transfers are (SYBase.sol line 170)
- Ruled out: 6 other addresses run the same code; this card covers this address only

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
