---
id: pegsato-d5e6ad1a-signed-shortcut-lost
format: 2
title: pegSato holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  name: PegSato
  code: verified
  code_url: https://etherscan.io/address/0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit
  for:
  - what
- id: approve-fn
  selector: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 209
  has: function approve(address spender, uint256 amount)
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit2-default
  source: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 667
  - 668
  has: return true;
  says: Permit2 gets an infinite allowance by default
  for:
  - notes
- id: supply
  call: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  fn: totalSupply()(uint256)
  is: 992410396442857469408
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  fn: symbol()(string)
  is: pegSato
  says: the token's symbol is pegSato
  for:
  - what
- id: holders
  call: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  fn: holdersCount()(uint256)
  is: 8
  says: the registry counts 8 holders
  for:
  - what
- id: started
  call: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  fn: isStarted()(bool)
  is: true
  says: the token is started
  for:
  - notes
- id: owner
  call: '0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() returns the zero address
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
- who: r-d5e6ad1a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PegSato (0xd5e6ad1a), verified Solady ERC20 + NFT registry. permit calls the ecrecover precompile
    with all gas (ERC20.sol l.448) and reverts unless the result equals the holder (l.454); no ERC-1271 branch,
    neither isValidSignature selector in runtime code. approve (l.186) gives the same allowance by direct call.
    Not upgradeable; owner() is zero at 26,438,999. Live: isStarted true, totalSupply ~992.4 tokens, holdersCount
    8. Permit2 infinite allowance by default sets allowance in Permit2, a different act. Rated INFORMATIONAL, PQ-19
    signed-shortcut-lost: a holder whose account takes real code loses permit only; an EIP-7702 delegation keeps
    working. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; source guards and pinned-block checks support the live path and stated facts, with no duplicate."
  claims: "95c2128b1635057b03187006e7bc4b1ed20d21c2a96b2080f0888639257020cf"
related: []
---

## What happens

The pegSato token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xd5e6ad1a0d7d0617ee36c08e23a06287302a2273#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

PegSato is a Solady ERC20 with an NFT registry that follows whole-token balances. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest and calls the ecrecover precompile with all gas (line 448); the recovered address must equal the holder (line 454), else it reverts with InvalidPermit before the nonce and allowance are written. When the precompile returns nothing, the check compares the holder with the digest and reverts. approve (line 186) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the runtime code. At block 26,438,999 the token is started (pool set), its supply is about 992.4 tokens and the registry counts 8 holders; owner() returns the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no such branch (lines 389-469).
- Ruled out: another signed function: PegSato.sol and Piece.sol recover no signature; permit is the only one.
- Ruled out: a guard closing the signed path: between the entry of permit and the recovery there is only the deadline and a Permit2 spender rule (lines 389-448); nothing in PegSato overrides permit.
- Ruled out: Permit2: the token gives Permit2 an infinite allowance by default (line 667-668), but a Permit2 signature sets an allowance in Permit2, not this token's allowance, so it is a different act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
