---
id: atokenforcollateral-e134e3fb-signed-shortcut-lost
format: 2
title: Sturdy aToken permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe134e3fbe36c2d3f7cdd26265dd497f3586b2825'
  name: ATokenForCollateral
  code: verified
  code_url: https://etherscan.io/address/0x603036fcfa50114770351e65787d98b2c5b78d88#code
  proxy_of: '0x603036fcfa50114770351e65787d98b2c5b78d88'
  copies: 1
value:
  usd: 153
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders of the aTokens with a direct approve call, not permit, once an account runs real code.
evidence_level: source
checks:
- id: permit
  source: '0x603036fcfa50114770351e65787d98b2c5b78d88'
  file: contracts/protocol/tokenization/ATokenForCollateral.sol
  line: 352
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit requires the recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x603036fcfa50114770351e65787d98b2c5b78d88'
  file: contracts/protocol/tokenization/IncentivizedERC20.sol
  line: 107
  has: function approve(address spender, uint256 amount) external virtual override returns (bool)
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x603036fcfa50114770351e65787d98b2c5b78d88'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0xe134e3fbe36c2d3f7cdd26265dd497f3586b2825'
  fn: totalSupply()(uint256)
  args: []
  is: '41501263677152341'
  says: the aToken has a supply at the block
  for:
  - what
  - whose
- id: name
  call: '0xe134e3fbe36c2d3f7cdd26265dd497f3586b2825'
  fn: name()(string)
  args: []
  is: Sturdy interest bearing stETH
  says: the token at this address is Sturdy's interest bearing stETH
  for:
  - what
- id: underlying
  call: '0xe134e3fbe36c2d3f7cdd26265dd497f3586b2825'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  args: []
  is: '0xae7ab96520DE3A18E5e111B5EaAb095312D7fE84'
  says: the token's underlying asset is stETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e134e3fb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The Sturdy collateral aToken 0xe134e3fb runs 0x603036fc: permit recovers the signer with ecrecover
    and requires it to equal the owner before setting the allowance, with no ERC-1271 selector, while approve sets
    the same allowance by direct call; a spender can use the allowance through transferFrom and the pool''s finalizeTransfer.
    The token has 41.5 shares of supply at the block and stETH as its underlying asset. PQ-19 migration notice,
    INFORMATIONAL; refuter agrees, card check accepted.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. permit (ATokenForCollateral.sol line 352) requires the ecrecover result to equal the owner and then sets the allowance, with no ERC-1271 selector in the implementation; approve (IncentivizedERC20.sol line 107) sets the same allowance by direct call; the token has 41.5 shares of supply and stETH as its underlying asset, so it is in use and the notice states it correctly."
  claims: "c2bf2779c6367a07e85ef7e547cc64d4fb6555a515570b40115853422e19f32f"
related: []
---

## What happens

This Sturdy aToken for stETH lets a holder approve a spender by ECDSA signature through permit. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Approve by direct call sets the same allowance, and the token has a supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0x603036fcfa50114770351e65787d98b2c5b78d88#code) requires the recovered address to equal the owner and then sets the allowance; approve takes a direct call.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation 0x603036fc is ATokenForCollateral, a Sturdy interest-bearing token. permit (ATokenForCollateral.sol line 332) hashes the EIP-2612 digest with the owner's nonce and calls ecrecover (line 352); the recovery must equal owner, and then _approve sets the allowance (line 354). There is no ERC-1271 branch, and the runtime code lacks the 0x1626ba7e selector. approve (IncentivizedERC20.sol line 107) sets the caller's allowance directly, and transferFrom (line 119) moves the tokens through the pool's finalizeTransfer (ATokenForCollateral.sol line 382), so a spender can use the allowance. The token has 41.5 shares of supply at the block and its underlying asset is stETH (0xae7ab96520DE3A18E5e111B5EaAb095312D7fE84).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none, and the implementation's runtime code lacks 0x1626ba7e.
- Ruled out: a fixed gas amount: ecrecover is called with the gas the call forwards.
- Ruled out: an allowance nobody can use: transferFrom exists and moves the tokens through the pool.
- Ruled out: a dead token: it has a supply and holders at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
