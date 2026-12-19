---
id: sdl-f1dc500f-signed-shortcut-lost
format: 2
title: Saddle DAO token holders lose signed permit once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  name: SDL
  code: verified
  code_url: https://etherscan.io/address/0xf1dc500fde233a4055e25e5bbf516372bc4f6871#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 130
impact: liveness
action: Approve spenders with a direct approve call, not permit, after moving a holder account to real code.
evidence_level: source
checks:
- id: inherits
  source: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  file: contracts/SDL.sol
  line: 17
  has: contract SDL is ERC20Permit, Pausable, SimpleGovernance {
  says: SDL is an ERC-20 token with OpenZeppelin's permit
  for:
  - what
  - whose
- id: name
  call: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  fn: name()(string)
  is: Saddle DAO
  says: the token's name is Saddle DAO
  for:
  - what
- id: supply
  call: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply held by its holders
  for:
  - whose
- id: not-paused
  call: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  fn: paused()(bool)
  is: 'false'
  says: transfers are enabled at the block
  for:
  - what
- id: permit-recover
  source: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 130
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: a holder can set an allowance by calling approve directly
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: no-1271
  selector: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token has no ERC-1271 path
  for:
  - what
- id: no-delegatebysig
  selector: '0xf1dc500fde233a4055e25e5bbf516372bc4f6871'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the token has no signed delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f1dc500f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Saddle DAO (SDL, OZ ERC20Permit): permit accepts only the holder''s ECDSA signature, approve stays
    open; no signed delegation; INFORMATIONAL PQ-19. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SDL inherits OZ ERC20Permit (SDL.sol 17); permit recovers with ECDSA and requires the owner; approve needs no signature; no ERC-1271 and no delegateBySig selector"
  claims: "f39dd9219f8288c5c637ad65b6c3814c5a00a8785f55e090deb2ed8be53a0150"
related: []
---

## What happens

SDL, the Saddle DAO token, has a permit that sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. That holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0xf1dc500fde233a4055e25e5bbf516372bc4f6871#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve needs no signature.

## Reviewer notes

### Mechanism

SDL inherits OpenZeppelin ERC20Permit (SDL.sol line 17). permit (draft-ERC20Permit.sol lines 40-59) builds the EIP-712 digest, recovers the signer with ECDSA.recover, which calls the ecrecover builtin with all remaining gas (ECDSA.sol line 107), and requires the signer to equal owner (line 56) before setting the allowance. There is no ERC-1271 branch. approve (ERC20.sol line 130) and increaseAllowance set an allowance for msg.sender with no signature. At the block transfers are enabled (paused() is false), the supply is 1e27 raw units and governance is 0x3F8E527aF4e0c6e763e8f368AC679c44C45626aE. The source imports ERC20VotesComp but SDL does not inherit it, so delegateBySig is not in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses the ecrecover builtin, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature(bytes32,bytes) selector and permit has no such branch.
- Ruled out: a second signed path through delegateBySig: the selector is absent from the runtime code; SDL inherits ERC20Permit only.
- Ruled out: a pause blocking the direct path: paused() is false at the block.
- Ruled out: copies: the dossier lists none; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
