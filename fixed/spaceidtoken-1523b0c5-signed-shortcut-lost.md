---
id: spaceidtoken-1523b0c5-signed-shortcut-lost
format: 2
title: SPACE ID token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a signed approval is lost; a holder can still call approve directly, and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1523b0c563a7c2ed21b00bc660c2af498fe158a9'
  name: SpaceIDToken
  code: verified
  code_url: https://etherscan.io/address/0x1523b0c563a7c2ed21b00bc660c2af498fe158a9#code
  copies: 3
  family: 6d4c4b46578ddf4f3d8463d3894271e4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x1523b0c563a7c2ed21b00bc660c2af498fe158a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to be the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1523b0c563a7c2ed21b00bc660c2af498fe158a9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x1523b0c563a7c2ed21b00bc660c2af498fe158a9'
  fn: name()(string)
  is: SPACE ID
  says: the token's name is SPACE ID
  for:
  - what
- id: supply
  call: '0x1523b0c563a7c2ed21b00bc660c2af498fe158a9'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - what
- id: minter
  call: '0x1523b0c563a7c2ed21b00bc660c2af498fe158a9'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: one account holds MINTER_ROLE
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1523b0c5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SpaceIDToken (verified): permit accepts only the holder''s ECDSA signature, with no ERC-1271
    path, and approve needs no signature. Re-rated from LOW to INFORMATIONAL PQ-19. Total supply is 0 at the block,
    but one minter (a Safe) holds the role, so tokens can still be minted and the path is open; not paused. Refuter
    agreed; no correction by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (draft-ERC20Permit.sol:64-67, no ERC-1271) while approve (ERC20.sol:136-138) stays open; node confirms supply 0, unpaused, one minter with code"
  claims: "dfb54d583e68116f612d3983218d738a5d84603679b1182338c5e7c6aad09c03"
related: []
---

## What happens

This SPACE ID token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. The token has no supply; one account can mint.

## Evidence

- [permit](https://etherscan.io/address/0x1523b0c563a7c2ed21b00bc660c2af498fe158a9#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes no signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, lines 64-67) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (ECDSA.sol line 152, the ecrecover precompile) and requires it to equal owner, then sets the allowance. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20.sol, lines 136-138) sets the caller's allowance with no signature, so the same act stays open by a direct call. At block 26,438,999 totalSupply is 0 and the token is not paused; MINTER_ROLE has one member, 0x9aa595e585b9ba5277f55922c800f6c0c67fc026, which is also the admin and holds contract code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (lines 64-65), with no code check or isValidSignature call.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and no other party holds a permit that the contract re-checks later; the scan lists no replays for this code.
- Ruled out: a closed path: the supply is 0, but the minter role has a member, so tokens can be minted and permit used again.
- Ruled out: use: the dossier records no calls to this address in the 90 days to the block; the row's 19,475 transactions are not backed by any read here and are not stated. The family has 3 addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
