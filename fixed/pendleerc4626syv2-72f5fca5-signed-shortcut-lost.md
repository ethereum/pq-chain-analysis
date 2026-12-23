---
id: pendleerc4626syv2-72f5fca5-signed-shortcut-lost
format: 2
title: Pendle cUSDO SY permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost for a holder that moves to real code; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72f5fca5e8437302b666c4366e8ed090975c28c6'
  name: PendleERC4626SYV2
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x72f5fca5e8437302b666c4366e8ed090975c28c6#code
  copies: 11
  family: 97f74ca03312e78fc8f41bfb188201d2
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x72f5fca5e8437302b666c4366e8ed090975c28c6'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x72f5fca5e8437302b666c4366e8ed090975c28c6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x72f5fca5e8437302b666c4366e8ed090975c28c6'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x72f5fca5e8437302b666c4366e8ed090975c28c6'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  line: 58
  has: _mint(receiver, amountSharesOut);
  says: deposits mint the token to the depositors
  for:
  - whose
- id: supply
  call: '0x72f5fca5e8437302b666c4366e8ed090975c28c6'
  fn: totalSupply()(uint256)
  is: '1960933054040695750'
  says: the token has holders at the block
  for:
  - what
  - whose
- id: symbol
  call: '0x72f5fca5e8437302b666c4366e8ed090975c28c6'
  fn: symbol()(string)
  is: cUSDO
  says: the token's symbol is cUSDO
  for:
  - what
- id: team
  source: '0x72f5fca5e8437302b666c4366e8ed090975c28c6'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/PendleERC4626SYV2.sol
  line: 7
  has: contract PendleERC4626SYV2 is SYBase {
  says: the verified source names Pendle's SY contract
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-72f5fca5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x72f5fca5 is the Pendle-named cUSDO SY token (PendleERC4626SYV2, verified): permit accepts only
    the owner''s ECDSA signature, with no ERC-1271 path, so a holder whose account takes real code loses permit;
    approve stays open and the token is not paused. Its cUSDO shares equal its supply, so the money is depositors''.
    PQ-19, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA and requires signer==owner (PendleERC20Permit.sol:49-50), no ERC-1271 branch; approve (PendleERC20.sol:129-133) does the same act by direct call \u2014 PQ-19 fits"
  claims: "b9bd4a2062585e2dbf69e4c3313309c6867763074b18b83380017234a5122d59"
related: []
---

## What happens

This Pendle yield token (cUSDO SY) lets a holder approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x72f5fca5e8437302b666c4366e8ed090975c28c6#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSA.recover (OpenZeppelin, which calls ecrecover at line 139) and requires signer == owner before _approve. There is no ERC-1271 branch. approve (PendleERC20.sol, lines 129-133) sets the allowance of msg.sender with no signature, so a holder whose account has real code keeps the same act by direct call. At block 26,438,999 the token is live: symbol cUSDO, totalSupply 1.96e18, paused() false.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 34-53).
- Ruled out: an unused implementation: the address is not a proxy target in the dossier, has its own supply of 1.96e18 and is not paused at the block.
- Ruled out: a rated issue: no replay is listed for this code and nothing here fails under EIP-8151 unless a holder moves to real code; ECDSA.recover forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
