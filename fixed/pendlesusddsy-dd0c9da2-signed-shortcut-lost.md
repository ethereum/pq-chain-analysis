---
id: pendlesusddsy-dd0c9da2-signed-shortcut-lost
format: 2
title: Pendle SY-sUSDD permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4'
  name: PendleSUSDDSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4#code
  copies: 2
  family: 2ad11d828c88b60ff73eb4b7a243c0bb
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1029
impact: liveness
action: Approve spenders with a direct approve call, not permit, before moving a holder account to real code.
evidence_level: source
checks:
- id: name
  source: '0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4'
  file: lib/pendle-sy/contracts/core/StandardizedYield/implementations/USDD/PendleSUSDDSY.sol
  line: 7
  has: contract PendleSUSDDSY is PendleERC4626SY
  says: the verified contract is PendleSUSDDSY, a Pendle SY token
  for:
  - name
  - project
  - what
- id: recover
  source: '0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to be the owner, then approves
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4'
  file: lib/pendle-sy/contracts/core/StandardizedYield/SYBase.sol
  line: 58
  has: _mint(receiver, amountSharesOut);
  says: deposit mints SY shares to the depositor's receiver
  for:
  - what
  - whose
- id: held
  call: '0xc5d6a7b61d18afa11435a889557b068bb9f29930'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4'
  is: '24795569227440592662107733'
  says: the token holds 24.8M sUSDD at the block
  for:
  - what
  - whose
- id: supply
  call: '0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4'
  fn: totalSupply()(uint256)
  is: '24795569227440592662107733'
  says: 24.8M SY-sUSDD shares are outstanding, matching the sUSDD held
  for:
  - whose
- id: unpaused
  call: '0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd0c9da2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-sUSDD: permit ECDSA only, approve direct; holds 24.8M sUSDD matching supply (users).
    PQ-19 INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified Pendle source: permit ECDSA only, no 1271; approve direct; holdings match supply. PQ-19 INFORMATIONAL fits."
  claims: "eb461c4d9d88332a4cc984c5259904e9d4263130d98ccba6eb41fb033f5f8d3d"
related: []
---

## What happens

Pendle's SY-sUSDD token wraps sUSDD and lets a holder approve a spender by signed permit. Permit recovers the signer with ECDSA and requires the holder; a holder whose account takes real code loses it, while an EIP-7702 delegation keeps working and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4#code) recovers the signer with ECDSA and requires it to equal the owner before approving.
- [approve](https://etherscan.io/address/0xdd0c9da25f8eb47116f3bed8a311899a5eb449b4#code) lets the holder set the same allowance by calling the token itself.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 49), requires signer == owner (line 50) and calls _approve (line 52). There is no ERC-1271 branch. approve (PendleERC20.sol, lines 129-132) sets the caller's own allowance with no signature, so the same act stays open by direct call. At block 26,438,999 the token is not paused, has 24,795,569 SY-sUSDD in supply and holds the same amount of sUSDD, which deposit mints as shares to depositors (SYBase.sol, line 58).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the verified source has no isValidSignature call; permit uses ECDSA.recover only (lines 49-50).
- Ruled out: unused implementation: the address is not a proxy, holds 24.8M sUSDD and has that supply of SY-sUSDD at the block, so it is in use on its own.
- Ruled out: a rated finding: nothing here breaks with nobody migrating; ECDSA.recover forwards all gas to the precompile and the dossier lists no replay for this code.
- Ruled out: pause: paused() is false at the block, and permit and approve do not check the pause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
