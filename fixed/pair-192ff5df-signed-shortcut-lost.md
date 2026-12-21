---
id: pair-192ff5df-signed-shortcut-lost
format: 2
title: ANW Finance LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit fails for a holder after it moves its account to real code; a direct approve does the same
  act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  name: Pair
  project: anw-finance
  code: verified
  code_url: https://etherscan.io/address/0x192ff5df74d3d9fab4b5463d35fe0255716fcfad#code
  copies: 9
  family: c068083e4e39b703d036bab37be5ccbc
  upgradeable: 'no'
value:
  usd: 202
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their accounts take real code, and that approve still works.
evidence_level: source
checks:
- id: recover
  source: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  file: contracts/pair/PairERC20.sol
  line: 37
  has: address signer = ECDSA.recover(digest, signature);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  file: contracts/pair/PairERC20.sol
  line: 38
  has: 'require(signer != address(0) && signer == owner, "PoolERC20::permit: INVALID_SIGNATURE");'
  says: permit requires the recovered address to be the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  file: contracts/pair/PairERC20.sol
  line: 41
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve-direct
  source: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  file: contracts/pair/ANWERC20.sol
  lines:
  - 132
  - 133
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: token0
  call: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  fn: token0()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: token0 is USDC
  for:
  - what
- id: token1
  call: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  is: 101117209
  says: the pool holds 101.117209 USDC
  for:
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  is: 100925229
  says: the pool holds 100.925229 USDT
  for:
  - what
- id: reserves
  call: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 101117209
  - 100925229
  - 1770590567
  says: reserves equal the balances and were last updated at 2026-02-08 22:42 UTC
  for:
  - notes
- id: team
  source: '0x192ff5df74d3d9fab4b5463d35fe0255716fcfad'
  file: contracts/pair/PairERC20.sol
  line: 18
  has: ANWERC20("ANW Finance LPs", "ANWFI-LP") EIP712("ANW Finance LPs", "1.0.0")
  says: the verified source names the LP token and its signing domain ANW Finance
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-192ff5df, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ANW Finance USDC/USDT pair (verified): permit accepts only an ECDSA signature from the named
    owner, with no ERC-1271 path; approve sets the caller''s allowance directly. Re-rated from LOW to INFORMATIONAL
    PQ-19 on the same root issue: a holder whose account takes real code loses only permit. Holds 101.12 USDC and
    100.93 USDT against 101,000,000 LP units; who holds them is not established. The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ECDSA only and requires signer == owner (PairERC20.sol:37-38, no 1626ba7e), while approve sets the caller's allowance directly (ANWERC20.sol:132-133)"
  claims: "85790127de515100cd63a456cd6b9be8a9fc91018927effd0752b36ddad176a7"
related: []
---

## What happens

This USDC-USDT pool's LP token sets an allowance by an ECDSA-signed permit, or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still signs. The pool holds about 101 USDC and 101 USDT.

## Evidence

- [permit](https://etherscan.io/address/0x192ff5df74d3d9fab4b5463d35fe0255716fcfad#code) recovers the signer with ECDSA and requires it to be the named owner; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x192ff5df74d3d9fab4b5463d35fe0255716fcfad#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

Pair.permit (Pair.sol lines 50-59) calls PairERC20.permit (PairERC20.sol lines 22-42): it checks the deadline and that the owner's salt is unused, builds the EIP-712 digest, recovers the signer with OpenZeppelin ECDSA.recover (line 37), requires signer != 0 and signer == owner (line 38), marks the salt and sets the allowance with _approve(owner, spender, value) (line 41). There is no ERC-1271 branch, and the runtime code does not contain the isValidSignature selector. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts; an EIP-7702 delegation still recovers. ANWERC20.approve (lines 132-135) sets the caller's allowance with no signature, so the same act stays open to the holder by a direct call (as is increaseAllowance). Nothing else in the contract recovers a signature: mint, burn and swap are restricted to the factory's router and take no signature. State at block 26,438,999: token0 is USDC, token1 is USDT; the pool holds 101.117209 USDC and 100.925229 USDT, equal to its reserves; LP supply is 101,000,000 units, of which 1,000 sit at the zero address; the last reserve update (getReserves timestamp 1770590567) was on 2026-02-08, so no swap, mint, burn or sync has run since then. The contract has no owner and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (PairERC20.sol lines 22-42) and the runtime code lacks the selector 0x1626ba7e.
- Ruled out: a loss with nobody migrating: the recovery goes through Solidity's ecrecover with all remaining gas (OpenZeppelin ECDSA.tryRecover), no fixed gas amount; the dossier lists no replays and no recoveries in the traced window.
- Ruled out: a rechecked signature that another party relies on: the permit signature is checked in the same call that sets the allowance.
- Ruled out: the activity figures disagree: the row claims 187 transactions in 90 days (last 2026-11-15) while the dossier's own read finds no calls in the 90 days to the block; the card states no activity, and the reserve timestamp shows only that no swap, mint, burn or sync ran after 2026-02-08.
- Ruled out: the 8 other addresses running this code are not part of this card; the dossier lists none by address.

### Questions

- Who holds the 100,999,000 LP units outside the zero address (the Transfer logs of this address)? That decides whether the pool's funds are users' or the operator's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
