---
id: magicalcoin-03273302-signed-shortcut-lost
format: 2
title: LST holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x032733025c697a2c30617663ac9ef75944d87101'
  name: MagicalCoin
  code: verified
  code_url: https://etherscan.io/address/0x032733025c697a2c30617663ac9ef75944d87101#code
  copies: 30
  family: b3146cf18845d4755a4b35e45631c04a
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone
  bytecode: '0x032733025c697a2c30617663ac9ef75944d87101'
  has: 73d76a40bc63a3e5a937796d10b74daf2b59993cc25af4
  says: the address delegates every call to the fixed implementation 0xd76a40bc...
  for:
  - what
- id: clone-size
  code: '0x032733025c697a2c30617663ac9ef75944d87101'
  is: contract
  bytes: 44
  says: the address holds a 44-byte minimal clone with no upgrade function
  for:
  - notes
- id: no-1271
  bytecode: '0xd76a40bc63a3e5a937796d10b74daf2b59993cc2'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd76a40bc63a3e5a937796d10b74daf2b59993cc2'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xd76a40bc63a3e5a937796d10b74daf2b59993cc2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
- id: approve-fn
  selector: '0xd76a40bc63a3e5a937796d10b74daf2b59993cc2'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x032733025c697a2c30617663ac9ef75944d87101'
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
  source: '0x032733025c697a2c30617663ac9ef75944d87101'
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
  source: '0x032733025c697a2c30617663ac9ef75944d87101'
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
  source: '0x032733025c697a2c30617663ac9ef75944d87101'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 215
  has: function approve(address spender, uint256 amount)
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x032733025c697a2c30617663ac9ef75944d87101'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x032733025c697a2c30617663ac9ef75944d87101'
  fn: symbol()(string)
  is: LST
  says: the token's symbol is LST
  for:
  - what
- id: init
  storage: '0x032733025c697a2c30617663ac9ef75944d87101'
  slot: 3
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the clone's initialized flag is set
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
- who: r-03273302, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MagicalCoin (LST) at 0x03273302 is a 44-byte minimal clone that delegates every call to the fixed
    implementation 0xd76a40bc. Its code has no upgrade path. At block 26438999 it is initialized (slot 3 = 1) with
    totalSupply 1e27, and initialize cannot run again. Solady ERC20 permit (lines 389-469) calls ecrecover with
    all gas (line 448) and reverts unless the result equals the holder (line 454). An empty recovery is compared
    with the digest, so the permit reverts. Neither ERC-1271 selector is in the implementation''s code. approve
    (line 186) still sets the caller''s own allowance directly. The signed path is live: its only guards are the
    deadline and a Permit2 spender rule. Rating INFORMATIONAL, pattern signed-shortcut-lost: a holder whose account
    takes real code loses permit; an EIP-7702 delegation keeps working. Holds 0 ETH. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks and verified source confirm the initialized clone's live ECDSA-only permit and surviving direct approve, matching PQ-19; no duplicate is listed."
  claims: "46ef5424755a52530b05d4eebb1d8c7973e2c4998e587e69575ddc025e97f436"
related: []
---

## What happens

The LST token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x032733025c697a2c30617663ac9ef75944d87101#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x032733025c697a2c30617663ac9ef75944d87101#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegates every call to the fixed implementation 0xd76a40bc...; its code holds no upgrade path. The clone was initialized as LST with a supply of 1,000,000,000 tokens, and initialize cannot run again. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest and calls the ecrecover precompile with all gas (line 448); the recovered address must equal the holder (line 454), else it reverts with InvalidPermit, before the nonce and allowance are written. When the precompile returns nothing, the check compares the holder with the digest and reverts. approve (line 186) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the implementation's code. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits are refused; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 30 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 389-469).
- Ruled out: another signed function: no function in the source recovers a signature except permit.
- Ruled out: an unused clone: totalSupply() at this address is 1,000,000,000 tokens and the initialized flag (slot 3) is set.
- Ruled out: a guard closing the signed path: between the entry of permit and the recovery there is only the deadline and a Permit2 spender rule (lines 389-448).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
