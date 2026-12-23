---
id: rstr-44ead01e-signed-shortcut-lost
format: 2
title: RSTR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  name: RSTR
  code: verified
  code_url: https://etherscan.io/address/0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2056e8d549cc48385bd864c08f9ecd6bd76c8ed'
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
  bytecode: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit
  for:
  - what
- id: approve-fn
  selector: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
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
  source: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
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
  source: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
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
  source: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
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
- id: supply
  call: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply of 1,000,000,000 tokens
  for:
  - what
- id: symbol
  call: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  fn: symbol()(string)
  is: RSTR
  says: the token's symbol is RSTR
  for:
  - what
- id: name
  call: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  fn: name()(string)
  is: Remilio Strategy
  says: the token's name is Remilio Strategy
  for:
  - what
- id: factory
  call: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  fn: factory()(address)
  is: '0xc904798df3B2dDBf8Fec95A125f4A6a91cC33236'
  says: the factory that received the mint
  for:
  - notes
- id: factory-bal
  call: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc904798df3B2dDBf8Fec95A125f4A6a91cC33236'
  is: 18654
  says: the factory holds 18,654 base units, so the supply has left it
  for:
  - notes
- id: mint
  source: '0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87'
  file: src/RSTR.sol
  line: 51
  has: _mint(factory_, MAX_SUPPLY);
  says: the constructor minted the whole supply to the factory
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
- who: r-44ead01e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RSTR (Remilio Strategy) token 0x44ead01e, a Solady ERC20 with Ownable, verified, not upgradeable,
    owner 0xc2056e8d. permit recovers the holder''s ECDSA signature through the ecrecover precompile with all gas
    and reverts unless the result equals the holder (line 454). It has no ERC-1271 branch, and neither isValidSignature
    selector is in the runtime code. If the precompile returns nothing, the holder is compared with the digest and
    permit reverts. approve sets the caller''s own allowance without a signature. Live at block 26438999: totalSupply
    is 1e27, and the factory 0xc904798d, which got the whole mint, holds 18,654 base units. Rated INFORMATIONAL,
    PQ-19 signed-shortcut-lost: a holder whose account takes real code loses permit only. An EIP-7702 delegation
    keeps working. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve support PQ-19; source shows no global closure guard, pinned checks confirm token and factory facts, and no duplicate is listed."
  claims: "00a1ca7a5cf9f6caa429e6b223c2719abe2e7478fc5fdce6e346a222194c3dc8"
related: []
---

## What happens

The Remilio Strategy (RSTR) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x44ead01e92c0bdc5027a39f3f5b6fde1e9e15d87#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

RSTR (src/RSTR.sol) is a Solady ERC20 with Ownable; its constructor minted 1,000,000,000 tokens to the factory 0xc904798d..., which now holds 18,654 base units, so the supply has left it. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest and calls the ecrecover precompile with all gas (line 448); the recovered address must equal the holder (line 454), else it reverts with InvalidPermit before the nonce and allowance are written. When the precompile returns nothing, the check compares the holder with the digest and reverts. approve (lines 186-209) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no such branch (lines 389-469).
- Ruled out: another signed function: no function in the source recovers a signature except permit.
- Ruled out: a token not in use: totalSupply() is 1,000,000,000 tokens and the factory that received the mint holds 18,654 base units at the block.
- Ruled out: a guard closing the signed path: between the entry of permit and the recovery there is only the deadline and a Permit2 spender rule (lines 389-448).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
