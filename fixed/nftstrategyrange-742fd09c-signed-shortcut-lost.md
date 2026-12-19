---
id: nftstrategyrange-742fd09c-signed-shortcut-lost
format: 2
title: SQUIGSTR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  name: NFTStrategyRange
  project: tokenworks
  code: verified
  code_url: https://etherscan.io/address/0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 141
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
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
  source: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  file: src/NFTStrategyRange.sol
  line: 14
  has: '@author TokenWorks'
  says: the source names TokenWorks as its author
  for:
  - project
- id: supply
  call: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  fn: symbol()(string)
  is: SQUIGSTR
  says: the token's symbol is SQUIGSTR
  for:
  - what
- id: twap
  call: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  fn: lastTwapBlock()(uint256)
  is: '26295581'
  says: 'the last buy-and-burn ran at block 26,295,581: the token is in use'
  for:
  - notes
- id: pool
  call: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '557098702085413888769824144'
  says: the Uniswap v4 PoolManager holds SQUIGSTR liquidity
  for:
  - notes
- id: copy-unlaunched
  call: '0x42c62ac2a06f9ccecb48aeec0850e0787d345986'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05852ed6b0397F252969Ec6A92b26C725Bd975ff'
  is: '1000000000000000000000000000'
  says: the other SquiggleStrategy copy's whole supply is still with the factory
  for:
  - notes
- id: copy-twap
  call: '0x42c62ac2a06f9ccecb48aeec0850e0787d345986'
  fn: lastTwapBlock()(uint256)
  is: '0'
  says: the other copy never ran a buy-and-burn
  for:
  - notes
- id: rename
  source: '0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6'
  file: src/NFTStrategyRange.sol
  lines:
  - 143
  - 146
  has: if (msg.sender != factory) revert NotFactory();
  says: only the factory can rename the token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-742fd09c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SquiggleStrategy (SQUIGSTR) token in use (verified NFTStrategyRange): Solady permit (lines 448/454)
    uses only ecrecover, no ERC-1271, nothing gates it (deadline, nonce, fixed Permit2 allowance); approve works
    directly. Project tokenworks from the ''@author TokenWorks'' line (line 14). The never-launched copy 0x42c62ac2
    was removed. PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SquiggleStrategy (SQUIGSTR) token in use (verified NFTStrategyRange): Solady permit (lines 448/454) uses only ecrecover, no ERC-1271, nothing gates it (deadline, nonce, fixed Permit2 allowance); ap..."
  claims: "b2a33d8e496463c0306301a355fdcfe9a9e8ef55eaf8596ead42aa1149cf463e"
related: []
---

## What happens

The SQUIGSTR token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6#code) calls the ecrecover precompile in assembly and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x742fd09cbbeb1ec4e3d6404dfc959a324deb50e6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

NFTStrategyRange overrides neither approve nor permit, so the solady ERC20 versions run. permit (lib/solady/src/tokens/ERC20.sol, line 389) checks the deadline (lines 413-416), builds its digest with the holder's nonce and the current name, recovers the signer with a staticcall to the precompile with all gas (line 448), and requires the result to equal the holder (line 454) before it sets the allowance. approve (line 186) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The signed path is open at the block: no pause, phase or switch guards permit; its only guards are the deadline, the per-holder nonce and the fixed infinite Permit2 allowance. The router restriction in _afterTokenTransfer (lines 319-328, routerRestrict() true on the factory) applies to transfers, not to approve or permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector is in the runtime code and permit has no such branch.
- Ruled out: an override of approve or permit in NFTStrategyRange: the contract declares neither, so the solady functions are the most derived ones that run.
- Ruled out: an unused copy: totalSupply() here is 1e27 base units, the Uniswap v4 PoolManager holds 557,098,702 SQUIGSTR, and lastTwapBlock() is 26,295,581, the last buy-and-burn.
- Ruled out: other copies: 0x42c62ac2a06f9ccecb48aeec0850e0787d345986 is also named SquiggleStrategy with the same factory, but the factory still holds its whole supply, it holds no ETH and its lastTwapBlock() is 0: never launched, removed.
- Ruled out: a closed path: the factory can rename the token (updateName, lines 143-146), which changes the permit domain and voids outstanding permits, but nothing closes permit itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
