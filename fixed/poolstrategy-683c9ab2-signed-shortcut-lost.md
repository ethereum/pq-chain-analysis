---
id: poolstrategy-683c9ab2-signed-shortcut-lost
format: 2
title: RCKSTR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way of approving, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  name: PoolStrategy
  code: verified
  code_url: https://etherscan.io/address/0x683c9ab22748b7862bbcc17236c680483cb56eda#code
  copies: 5
  family: 2dbc78a47f65c664eb65d62c4f631ef4
  admin: '0x422a2f8e41ce2fe26ed20328ac7d34b1c898f756'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code-here
  code: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  is: contract
  bytes: 44
  says: the address holds 44 bytes of code
  for:
  - notes
- id: clone-target
  bytecode: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  has: 73719f9cabe63662641ac16d83ddad745372787d305af4
  says: the code delegate-calls every call to 0x719f9cabe63662641ac16d83ddad745372787d30, a fixed target
  for:
  - notes
- id: impl-code
  code: '0x719f9cabe63662641ac16d83ddad745372787d30'
  is: contract
  says: the target holds code
  for:
  - notes
- id: name
  call: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  fn: name()(string)
  is: rockstr
  says: the token's name is rockstr
  for:
  - what
- id: symbol
  call: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  fn: symbol()(string)
  is: RCKSTR
  says: the token's symbol is RCKSTR
  for:
  - what
- id: supply
  call: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the supply is 1,000,000,000 tokens
  for:
  - evidence-3
- id: pm
  call: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  fn: poolManager()(address)
  is: '0x000000000004444c5dc75cB358380D2e3dE08A90'
  says: the token's pool manager
  for:
  - evidence-3
- id: pm-bal
  call: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: 999912321813125986925157280
  says: the pool manager holds 999,912,321 RCKSTR
  for:
  - evidence-3
- id: owner
  call: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  fn: owner()(address)
  is: '0x422a2f8E41ce2Fe26ed20328Ac7D34b1C898F756'
  says: 'initialize has run: the owner is 0x422a2f8e'
  for:
  - notes
- id: owner-eoa
  code: '0x422a2f8e41ce2fe26ed20328ac7d34b1c898f756'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x422a2f8e41ce2fe26ed20328ac7d34b1c898f756'
  is: 13
  says: the owner has sent 13 transactions
  for:
  - notes
- id: mint
  source: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  file: src/PoolStrategy/PoolStrategy.sol
  line: 115
  has: _mint(factory, MAX_SUPPLY);
  says: initialize mints the whole supply to the factory
  for:
  - notes
- id: permit-fn
  selector: '0x719f9cabe63662641ac16d83ddad745372787d30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-fn
  selector: '0x719f9cabe63662641ac16d83ddad745372787d30'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 466
  has: function permit(
  says: permit is defined here, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: recover
  source: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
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
  source: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 208
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x719f9cabe63662641ac16d83ddad745372787d30'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x719f9cabe63662641ac16d83ddad745372787d30'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-ecdsa-lib
  bytecode: '0x719f9cabe63662641ac16d83ddad745372787d30'
  has: 45434453413a
  absent: true
  says: the ECDSA library's revert text is not in the code
  for:
  - notes
- id: sim-permit
  call: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  from: '0x000000000000000000000000000000000000bEEF'
  data: '0xd505accf0000000000000000000000009950bc7d7d0baf695ca9927361739b16b7bc48d3000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2b9e12702092c317a25d7d4f9521160fb1b4ea2dc25eb375156d2cf4c2e0c77335df7e26f01937af321a0d4ed063f7f4314899fea3a720f80ab2c42487bf362d'
  is: 0x
  says: a permit signed by a fresh key for 0x9950bc7d succeeds at the block
  for:
  - what
- id: sim-approve
  call: '0x683c9ab22748b7862bbcc17236c680483cb56eda'
  from: '0x000000000000000000000000000000000000bEEF'
  fn: approve(address,uint256)(bool)
  args:
  - '0x9950bc7D7d0bAF695CA9927361739B16b7BC48d3'
  - '1000'
  is: true
  says: a direct approve call returns true at the block
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-683c9ab2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PoolStrategy token rockstr (RCKSTR) at 0x683c9ab2 is a 44-byte clone of 0x719f9cab, a Solady
    ERC20. Its permit calls ecrecover with all gas (line 448). It reverts unless the result is the holder (line
    454) and has no ERC-1271 path. Under EIP-8151 an empty recovery reverts permit, so a holder whose account takes
    real code loses permit. Direct approve keeps working. The token is live at block 26,438,999: initialized, owner
    0x422a2f8e has no code and nonce 13, supply 1e9, and the pool manager 0x...4444c5dc holds 999,912,321. A permit
    signed by a fresh key succeeds, and approve returns true. Rated INFORMATIONAL PQ-19 migration notice, impact
    liveness, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20.sol:448-456 confirms recovery-only permit; pinned simulations establish live permit and direct approve, matching PQ-19. Brief checks support the remaining claims; no duplicates."
  claims: "56fe87a27ebaa7dc365be8d69bdeecc31a428d9ab36ba920c8797991227832ed"
related: []
---

## What happens

The rockstr (RCKSTR) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x683c9ab22748b7862bbcc17236c680483cb56eda#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x683c9ab22748b7862bbcc17236c680483cb56eda#code) sets the caller's own allowance without a signature.
- [rockstr](https://etherscan.io/address/0x683c9ab22748b7862bbcc17236c680483cb56eda) has a supply of 1,000,000,000 RCKSTR; its pool manager holds 999,912,321 of them at block 26,438,999.

## Reviewer notes

### Mechanism

The address is a 44-byte clone that forwards every call to 0x719f9cabe63662641ac16d83ddad745372787d30, which runs PoolStrategy, a Solady ERC20. initialize has run here: owner() is 0x422a2f8e (an account without code, nonce 13) and the whole 1,000,000,000 supply was minted to the factory (line 115). permit (ERC20.sol lines 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the result equals the holder (line 454), before the nonce and allowance are written. When the precompile returns nothing, the check compares the holder with the digest and reverts. approve (lines 186-208) sets the caller's own allowance with no signature. A permit signed by a fresh key succeeds at the block, and a direct approve returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has no such branch (lines 389-466), and neither isValidSignature selector is in the implementation's code.
- Ruled out: another recovery: the ECDSA library's revert text is not in the implementation's code, so permit is the only recovery.
- Ruled out: a closed path: a correctly signed permit by a fresh key succeeds at the block; between the entry of permit and the recovery there is only the deadline and a Permit2 spender rule (lines 398-418).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
