---
id: curvetwocryptooptimized-081e363a-signed-shortcut-lost
format: 2
title: Aivnir/USDC LP permit stops for holders whose accounts take real code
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
  address: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x081e363a1383a112e20b4b16d362e96d2b725fda#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: team
  source: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: lp-token
  source: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20  # <--------------------- AMM contract is also the LP token.'
  says: the pool contract is its own LP token
  for:
  - what
- id: permit-fn
  selector: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve from a fresh account returns true without a signature
  for:
  - evidence-2
  - what
- id: permit-bad
  call: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a permit whose signature does not recover the owner reverts
  for:
  - evidence-1
- id: version
  call: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  fn: version()(string)
  is: v2.1.0
  says: the deployed code answers the version constant of the verified source
  for:
  - notes
- id: name
  call: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  fn: name()(string)
  is: Aivnir/USDC
  says: the pool's token name is Aivnir/USDC
  for:
  - what
- id: supply
  call: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  fn: totalSupply()(uint256)
  is: 0
  says: the pool has no LP tokens at the block
  for:
  - evidence-2
  - what
- id: balances0
  call: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: 0
  says: the pool's tracked balance of coin 0 is zero
  for:
  - what
- id: balances1
  call: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: 0
  says: the pool's tracked balance of coin 1 is zero
  for:
  - what
- id: coin0
  call: '0xcc0f6a4cad352f16a94bf5ecca39337a23b49c73'
  fn: balanceOf(address)(uint256)
  args:
  - '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  is: 0
  says: the pool holds no Aivnir tokens at the block
  for:
  - what
- id: coin1
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  is: 0
  says: the pool holds no USDC at the block
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  is: 0
  says: the pool holds no ETH at the block
  for:
  - what
- id: deposit
  source: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  file: CurveTwocryptoOptimized.vy
  line: 457
  has: def add_liquidity(
  says: add_liquidity is an external function with no caller restriction
  for:
  - what
- id: first-mint
  source: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  file: CurveTwocryptoOptimized.vy
  line: 549
  has: '# (re)instatiating an empty pool:'
  says: a deposit into an empty pool re-instantiates it and mints LP tokens to the receiver
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: code-here
  code: '0x081e363a1383a112e20b4b16d362e96d2b725fda'
  is: contract
  says: the address holds the code the notes describe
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
- who: r-081e363a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: CurveTwocryptoOptimized pool LP permit asserts ecrecover == _owner
    with no ERC-1271, direct approve stays open; pool empty at block (totalSupply 0, balances 0) and permissionless
    add_liquidity reopens it; project curve from source'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; Curve pool permit asserts ecrecover == owner with no ERC-1271, approve is direct, pool empty at block and permissionless add_liquidity reopens it; project curve backed by source author line."
  claims: "9e8b1fe7bce949a540ad24c9c06cdcb085dce8d9ae4ad3228e36bacbc4b6648d"
related: []
---

## What happens

This Curve pool is its own LP token; a holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The pool is empty at the block, with no LP tokens; anyone can deposit to reopen it.

## Evidence

- [permit](https://etherscan.io/address/0x081e363a1383a112e20b4b16d362e96d2b725fda#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x081e363a1383a112e20b4b16d362e96d2b725fda#code) sets the caller's own allowance without a signature; the pool has no LP tokens at the block.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, lines 1366-1410) asserts the owner is not the zero address (line 1391) and the deadline has not passed (line 1392), builds the EIP-2612 digest over the stored nonce (lines 1394-1405), and on line 1406 asserts that ecrecover(digest, v, r, s) equals the owner. It then bumps the nonce (line 1408) and sets the allowance (line 1409). approve (line 1352) sets the caller's own allowance on line 1361 with no signature. The source has no other ecrecover, no isValidSignature call and no code test, so under EIP-8151 an owner whose account has real code recovers to no address and its permit reverts; a delegated account still recovers. The pool is its own LP token (line 13), so permit gates LP-token allowances only; swaps and liquidity take no signature. At the block totalSupply is 0: the pool is empty. add_liquidity (line 457) has no owner gate, and on an empty pool it re-instantiates the pool and mints the first LP tokens (lines 549-556), so any depositor reopens it and the permit path with it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: the source has no isValidSignature, no 1271 selector and no code-length test; checks no-1271 and no-1271-legacy re-test this on the deployed bytecode.
- Ruled out: another signed function: line 1406 is the only ecrecover in the verified source; swaps and liquidity functions take no signature.
- Ruled out: a pause or kill switch on permit: the source has none; permit's guards are the non-zero owner, the deadline and the per-owner nonce, none of which a setting changes.
- Ruled out: a fixed gas amount for the recovery: Vyper's ecrecover builtin is used, not a raw call with a gas constant; the compiler pragma is 0.3.10 (line 1).
- Ruled out: a rated issue: the dossier lists no replay for this code and no transaction that fails under EIP-8151 alone; nothing breaks with nobody migrating.
- Ruled out: a proxy: the tool found the EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; the source uses immutables and has no raw_call or delegatecall; version() answers the verified source's v2.1.0.
- Ruled out: a path closed for good: the pool holds no LP supply, but add_liquidity is open to anyone and mints on an empty pool (lines 549-556), so the permit path reopens with the first deposit.
- Ruled out: recent use: the row records no transaction to this address in the 90 days to the block, and the dossier holds no study leads for this address.
- Ruled out: copies: the row records this address alone running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
