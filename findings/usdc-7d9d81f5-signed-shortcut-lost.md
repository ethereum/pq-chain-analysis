---
id: usdc-7d9d81f5-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d9d81f5d060fdf2d2208ea596de49f3916e955a'
  name: USDC
  code: verified
  code_url: https://etherscan.io/address/0x7d9d81f5d060fdf2d2208ea596de49f3916e955a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xddcea799ef0e0fc3c5530540cf9abe09c7084d91'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their account takes real code; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: token-name
  source: '0x7d9d81f5d060fdf2d2208ea596de49f3916e955a'
  file: usdc.sol
  line: 24
  has: ERC20("USDC", "USD.C")
  says: the token's name is USDC and its symbol USD.C
  for:
  - what
- id: permit-recover
  source: '0x7d9d81f5d060fdf2d2208ea596de49f3916e955a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x7d9d81f5d060fdf2d2208ea596de49f3916e955a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner, then sets the allowance
  for:
  - evidence-1
- id: ecrecover
  source: '0x7d9d81f5d060fdf2d2208ea596de49f3916e955a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all gas, with no ERC-1271 branch
  for:
  - what
- id: approve
  source: '0x7d9d81f5d060fdf2d2208ea596de49f3916e955a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x7d9d81f5d060fdf2d2208ea596de49f3916e955a'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: 100,000,000,000 tokens exist at the block
  for:
  - whose
- id: owner-balance
  call: '0x7d9d81f5d060fdf2d2208ea596de49f3916e955a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xddcea799ef0e0fc3c5530540cf9abe09c7084d91'
  is: '99999947030923037599670615836'
  says: the owner holds almost the whole supply; other holders hold the rest
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d9d81f5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A token named USDC with symbol USD.C (not Circle''s): permit recovers ECDSA only, no ERC-1271
    path; holders who move to real code keep approve. Not upgradeable; the owner, holding almost all supply, can
    only update the token image. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only signed path beside a direct call, a PQ-19 INFORMATIONAL notice"
  claims: "790ae5ebee717ec1a78e3108c0f7e1dbb2091bff4532d2a4a8516df4deeb4723"
related: []
---

## What happens

This token, named USDC with symbol USD.C, lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x7d9d81f5d060fdf2d2208ea596de49f3916e955a#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x7d9d81f5d060fdf2d2208ea596de49f3916e955a#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

USDC (usdc.sol line 10) inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 42-65) builds the EIP-712 digest, calls ECDSA.recover (ECDSA.sol line 190 uses the ecrecover builtin, which forwards all gas) and reverts unless the recovered address equals owner, then calls _approve. There is no ERC-1271 branch. Under EIP-8151 an owner whose account has real code recovers to nothing, so permit reverts for it; ERC20.approve (lines 120-122) sets the allowance of msg.sender without a signature and still works. The contract is not a proxy and has no upgrade path; the Ownable owner can only change the token image (updateTokenImage). At the block the owner holds 99,999,947,030.92 of the 100,000,000,000 tokens and is an EOA with an EIP-7702 delegation. It is not Circle's USDC contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSA.recover only (ERC20Permit.sol lines 55-62), so none exists.
- Ruled out: a fixed gas amount: ECDSA.sol line 190 uses the ecrecover builtin, which forwards all gas; nothing breaks for a holder that does not migrate.
- Ruled out: a signature another party holds and acts on later: a permit is consumed at once with its nonce, and the holder can change the allowance with approve without migrating.
- Ruled out: an upgrade or owner setter that changes permit: the only owner-only function is updateTokenImage (usdc.sol lines 60-63).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
