---
id: collateral-016ea665-signed-shortcut-lost
format: 2
title: Impermax collateral holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for holders whose accounts take real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x016ea66555f408c1b9e278bc7a7fe0dc69bbb930'
  name: Collateral
  project: impermax
  code: verified
  code_url: https://etherscan.io/address/0x016ea66555f408c1b9e278bc7a7fe0dc69bbb930#code
  copies: 35
  family: 5aeb741efa98b2b3e7dff1567703809a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x016ea66555f408c1b9e278bc7a7fe0dc69bbb930'
  file: ImpermaxERC20.sol
  lines:
  - 94
  - 95
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "Impermax: INVALID_SIGNATURE");'
  says: the ECDSA-recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x016ea66555f408c1b9e278bc7a7fe0dc69bbb930'
  file: ImpermaxERC20.sol
  lines:
  - 100
  - 103
  has: _approve(owner, spender, value);
  says: permit sets the owner's allowance after the signature check
  for:
  - evidence-1
  - what
- id: approve
  source: '0x016ea66555f408c1b9e278bc7a7fe0dc69bbb930'
  file: ImpermaxERC20.sol
  lines:
  - 67
  - 70
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x016ea66555f408c1b9e278bc7a7fe0dc69bbb930'
  file: PoolToken.sol
  lines:
  - 43
  - 56
  has: _mint(minter, mintTokens);
  says: deposited LP tokens are credited to the depositor as pool tokens
  for:
  - what
  - whose
- id: held
  call: '0x08650bb9dc722c9c8c62e79c2bafa2d3fc5b3293'
  fn: balanceOf(address)(uint256)
  args:
  - '0x016ea66555f408c1b9e278bc7a7fe0dc69bbb930'
  is: '328077499793956'
  says: the contract holds UNI-V2 LP tokens of its underlying pair
  for:
  - what
  - whose
- id: named
  call: '0x016ea66555f408c1b9e278bc7a7fe0dc69bbb930'
  fn: name()(string)
  is: 'Impermax UniV2: WETH-AMP-23'
  says: the token names itself an Impermax pool token on chain
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-016ea665, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Impermax collateral token iWETH-AMP-23: its permit recovers only the holder''s ECDSA signature (ImpermaxERC20.sol
    lines 94-95, no ERC-1271), while approve gives the same result by a direct call. PQ-19, INFORMATIONAL. Project
    impermax rests on the token''s on-chain name(). Value is $0 because the tool does not price the UNI-V2 LP token
    it holds. Kept as the author wrote it; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (ImpermaxERC20.sol:94-95, 100-103) and approve sets the caller's allowance unsigned (67-70); holds LP at the block"
  claims: "a8c58455c44f68418c184d7e26b658910a87312c4df0856ae7db49a0147f9e7c"
related: []
---

## What happens

This Impermax pool token holds users' Uniswap WETH-AMP liquidity as collateral and lets a holder approve a spender by a signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x016ea66555f408c1b9e278bc7a7fe0dc69bbb930#code) requires the ECDSA-recovered address to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ImpermaxERC20.sol, lines 100-103) calls _checkSignature (lines 85-96), which builds the EIP-712 digest with the owner's nonce, recovers it with ecrecover and requires a non-zero result equal to owner, then sets allowance[owner][spender]. approve (lines 67-70) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. No ERC-1271 path. The contract is initialized: name() is Impermax UniV2: WETH-AMP-23, underlying is the UNI-V2 pair 0x08650bb9dc722c9c8c62e79c2bafa2d3fc5b3293, and it holds 328,077,499,793,956 units of it, matching totalBalance; mint (PoolToken.sol, lines 43-56) credits deposited LP to the minter.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: an ERC-1271 path: _checkSignature has none (lines 85-96), so a holder with real code cannot use permit at all.
- Ruled out: a gas fault: the recovery is a plain ecrecover forwarding all gas; nothing breaks under the change with nobody migrating.
- Ruled out: a rechecked signature: permit is consumed at once with a nonce; no other party holds a signature checked later.
- Ruled out: unused implementation: the address is initialized (factory, underlying and name set) and holds LP tokens; the 34 other copies of this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
