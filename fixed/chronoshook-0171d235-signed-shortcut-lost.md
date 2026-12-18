---
id: chronoshook-0171d235-signed-shortcut-lost
format: 2
title: Chronos holders lose permit if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves to real code, and approve stays open; no one but the contract
  holds tokens yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0171d235018c95d6195741c4cfab5ea21d278040'
  name: ChronosHook
  code: verified
  code_url: https://etherscan.io/address/0x0171d235018c95d6195741c4cfab5ea21d278040#code
  copies: 2
  family: 0b075f593f55bc535ecfb05bf477b840
  upgradeable: 'no'
  admin: '0x2b1c752f4de269d06693605e9ff22bdee7268ec3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0171d235018c95d6195741c4cfab5ea21d278040'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 448
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit recovers the signer with the ecrecover precompile and reverts unless it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0x0171d235018c95d6195741c4cfab5ea21d278040'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
- id: approve
  source: '0x0171d235018c95d6195741c4cfab5ea21d278040'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 209
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seeded
  call: '0x0171d235018c95d6195741c4cfab5ea21d278040'
  fn: seeded()(bool)
  is: false
  says: the owner has not seeded the pool
  for:
  - evidence-2
  - what
- id: supply
  call: '0x0171d235018c95d6195741c4cfab5ea21d278040'
  fn: totalSupply()(uint256)
  is: 5000000000000000000000
  says: the supply is 5,000 CHRONOS
  for:
  - evidence-2
  - justification
  - what
- id: self-balance
  call: '0x0171d235018c95d6195741c4cfab5ea21d278040'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0171d235018c95d6195741c4cfab5ea21d278040'
  is: 5000000000000000000000
  says: the contract itself holds the whole supply
  for:
  - evidence-2
  - justification
  - what
- id: seed-owner
  source: '0x0171d235018c95d6195741c4cfab5ea21d278040'
  file: src/ChronosHook.sol
  lines:
  - 392
  - 399
  has: ) external onlyOwner returns (uint256 tokenId) {
  says: only the owner can seed, once
  for:
  - notes
- id: owner
  call: '0x0171d235018c95d6195741c4cfab5ea21d278040'
  fn: owner()(address)
  is: '0x2b1c752f4de269d06693605e9ff22bdee7268ec3'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x2b1c752f4de269d06693605e9ff22bdee7268ec3'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x2b1c752f4de269d06693605e9ff22bdee7268ec3'
  is: 9
  says: the owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0171d235, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ChronosHook: the token''s permit accepts only the holder''s ECDSA signature, beside a direct approve:
    PQ-19, INFORMATIONAL. Pool not seeded; the contract holds all 5,000 CHRONOS and an EOA owner can still seed
    it (dormant, not closed). Permit2''s ERC-1271 path stays open to holders with code. The row''s second copy is
    unnamed (copy hunt). Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only an ecrecover match with owner (ERC20.sol:448-456), approve sets the caller's allowance unsigned (186-209); seeded false, self-balance equals 5,000 supply"
  claims: "170e0fbf816b1c2582cb63c50f939506713da2afbd6b03ff1ec74f4bef0f910e"
related: []
---

## What happens

Chronos's permit sets an allowance only on the holder's ECDSA signature; approve sets one by a direct call. Holders whose accounts take real code lose permit, not approve; an EIP-7702 delegation keeps working. Its pool is not seeded: the contract holds all 5,000 tokens.

## Evidence

- [permit](https://etherscan.io/address/0x0171d235018c95d6195741c4cfab5ea21d278040#code) recovers the signer with ecrecover and reverts unless it is the owner; approve takes no signature.
- [seeded()](https://etherscan.io/address/0x0171d235018c95d6195741c4cfab5ea21d278040#readContract) is false, and the contract's own balance is the whole supply of 5,000 CHRONOS.

## Reviewer notes

### Mechanism

ChronosHook is a Uniswap v4 hook and a Solady ERC20 (name Chronos, symbol CHRONOS). permit (Solady ERC20.sol, lines 389-469) builds the EIP-712 digest, calls the ecrecover precompile with all gas, and reverts with InvalidPermit unless the recovered address equals the owner argument; it then sets the allowance. ChronosHook does not override permit, approve or transfer. approve (lines 186-209) sets the caller's allowance with no signature, so a holder whose account takes real code keeps the same act by a direct call. The constructor mints the whole supply of 5,000 CHRONOS to the contract itself (ChronosHook.sol line 351). seed (lines 392-423, onlyOwner) creates the pool position from that supply; at the block seeded() is false and totalSupply equals the contract's own balance, so no other account holds the token and nobody can use permit for a balance yet. The owner is an account without code with 9 transactions, so it can still seed the pool and the notice then applies to holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a recovery with fixed gas: permit calls the precompile with gas() (ERC20.sol line 448).
- Ruled out: an ERC-1271 path for holders with code in permit: none (lines 389-469); approve is the direct path.
- Ruled out: a path closed for good: seed is onlyOwner and not yet called, and the owner has no code and a nonce of 9, so it can still open trading.
- Ruled out: other copies: the row counts one more address running this code, but the dossier names none, so nothing about them is said here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
