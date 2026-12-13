---
id: darktokenv2-40191e92-signed-shortcut-lost
format: 2
title: 'Dark Crystal token: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve sets the
  same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  name: DarkTokenV2
  code: verified
  code_url: https://etherscan.io/address/0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: name()(string)
  is: Dark Crystal
  says: the token is named Dark Crystal
  for:
  - what
- id: symbol
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: symbol()(string)
  is: DARK
  says: its symbol is DARK
  for:
  - what
- id: recover
  source: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit asks the ecrecover precompile for the signer of the EIP-712 digest, passing all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts with InvalidPermit() unless the recovered address is the owner named in the call; an empty
    or zero answer never matches
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 459
  - 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: after a match permit bumps the owner's nonce and sets the allowance
  for:
  - what
- id: guards
  source: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 398
  - 418
  has: if gt(timestamp(), deadline) {
  says: before the signature permit checks only that a Permit2 spender gets the maximum value and that the deadline
    has not passed
  for:
  - notes
- id: zero-revert
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  data: '0xd505accf000000000000000000000000fbce9a1e5e5ea346683b0f9a6d7e2017852d08b7000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: a permit whose signature recovers nothing (r = 0) reverts with InvalidPermit() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-live
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  data: '0xd505accf000000000000000000000000fbce9a1e5e5ea346683b0f9a6d7e2017852d08b7000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c7a4b3cc917192743361dc691320f7e23c0d58a24a8d3ad0df39c2a017e904580495733259c48cd6e9906dce384e108d8714d4285fa25237b26a5c08e629754f2'
  is: 0x
  says: 'a permit correctly signed by a fresh key (owner 0xfbce9a1e, an account without code) succeeds at the block:
    the signed path is open'
  for:
  - evidence-1
  - what
- id: fresh-code
  code: '0xfbce9a1e5e5ea346683b0f9a6d7e2017852d08b7'
  is: empty
  says: the fresh signer of the live permit has no code at the block
  for:
  - notes
- id: approve-src
  source: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 208
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder's account through the legacy ERC-1271 interface
  for:
  - action
  - what
- id: owner
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the token''s owner role is renounced: owner() is zero'
  for:
  - notes
- id: supply
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the supply is 1,000,000,000 DARK (18 decimals)
  for:
  - what
  - whose
- id: mint-log
  logs: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25187395
  to: 25187395
  count: 1
  has: 068b1ecfef19074369b6685ad80da62218326d4d
  says: the whole supply is minted to 0x068b1ecf at deployment, block 25,187,395
  for:
  - what
- id: deploy-before
  code: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  is: empty
  at: 25187394
  says: no code at this address at block 25,187,394
  for:
  - notes
- id: deploy-after
  code: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  is: contract
  at: 25187395
  says: the token's code is in place at block 25,187,395
  for:
  - notes
- id: dep-code
  code: '0x068b1ecfef19074369b6685ad80da62218326d4d'
  is: empty
  says: 0x068b1ecf is an account without code
  for:
  - notes
- id: dep-bal
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x068b1ecfef19074369b6685ad80da62218326d4d'
  is: 288657009289389339429378818
  says: 0x068b1ecf holds 288.66 million DARK, about 28.9% of the supply
  for:
  - what
  - whose
- id: rew-bal
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1add6dc17696cd7d7918a76741d9c725e22b84b'
  is: 300000000000000000000000000
  says: the rewards pool 0xe1add6dc holds 300 million DARK, 30% of the supply
  for:
  - what
  - whose
- id: rew-owner
  call: '0xe1add6dc17696cd7d7918a76741d9c725e22b84b'
  fn: owner()(address)
  is: '0x068b1ecfef19074369b6685ad80da62218326d4d'
  says: 0x068b1ecf owns the rewards pool
  for:
  - what
  - whose
- id: rew-dark
  call: '0xe1add6dc17696cd7d7918a76741d9c725e22b84b'
  fn: dark()(address)
  is: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  says: the rewards pool is built for this token
  for:
  - notes
- id: rew-staked
  call: '0xe1add6dc17696cd7d7918a76741d9c725e22b84b'
  fn: totalStaked()(uint256)
  is: 0
  says: nothing is staked in the rewards pool
  for:
  - notes
- id: dep-nonce-before
  nonce: '0x068b1ecfef19074369b6685ad80da62218326d4d'
  is: 9
  at: 25187563
  says: 0x068b1ecf had sent 9 transactions by block 25,187,563
  for:
  - notes
- id: dep-nonce-last
  nonce: '0x068b1ecfef19074369b6685ad80da62218326d4d'
  is: 10
  at: 25187564
  says: its 10th transaction is in block 25,187,564
  for:
  - notes
- id: dep-nonce-now
  nonce: '0x068b1ecfef19074369b6685ad80da62218326d4d'
  is: 10
  says: 'still 10 at the block: no transaction from 0x068b1ecf since block 25,187,564'
  for:
  - notes
- id: pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: '0xeB9CA5301836182aE41B93c30522a8B81A5109aA'
  says: 0xeb9ca530 is the token's Uniswap V2 pool against WETH
  for:
  - evidence-3
  - what
- id: pair-bal
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb9ca5301836182ae41b93c30522a8b81a5109aa'
  is: 20166592040532176325900098
  says: the Uniswap pool holds 20.17 million DARK, about 2% of the supply
  for:
  - whose
- id: pool-before
  call: '0xeb9ca5301836182ae41b93c30522a8b81a5109aa'
  fn: getReserves()(uint112,uint112,uint32)
  at: 25187649
  is:
  - 469366123210571546028
  - 198004594620910250
  - 1779896555
  says: before block 25,187,650 the pool's last update has an earlier timestamp
  for:
  - evidence-3
  - what
- id: pool-last
  call: '0xeb9ca5301836182ae41b93c30522a8b81a5109aa'
  fn: getReserves()(uint112,uint112,uint32)
  at: 25187650
  is:
  - 20166592040532176325900098
  - 4622312542102
  - 1779896747
  says: 'the pool trades in block 25,187,650: its reserves and the timestamp of its last update change'
  for:
  - evidence-3
  - what
- id: pool-now
  call: '0xeb9ca5301836182ae41b93c30522a8b81a5109aa'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 20166592040532176325900098
  - 4622312542102
  - 1779896747
  says: the last-update timestamp is unchanged; each swap, mint, burn or sync rewrites it, so no trade since block
    25,187,650
  for:
  - evidence-3
  - what
- id: h01
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x032d3a6fb2a887b5abcd952dce41d04c005a5972'
  is: 38717144622844218705711306
  says: holder 0x032d3a6f holds part of the DARK supply
  for:
  - whose
- id: h02
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d39eec05826a3b11a6b83392f57a3b0311cd6dc'
  is: 21063645847869137136272040
  says: holder 0x0d39eec0 holds part of the DARK supply
  for:
  - whose
- id: h03
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a6288e2d1435176d290a485c4e08638a70e798a'
  is: 47883900954461419438442417
  says: holder 0x1a6288e2 holds part of the DARK supply
  for:
  - whose
- id: h04
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ac8885a28e45ffae97651b562fa895931f0db6f'
  is: 1162754224470244858910636
  says: holder 0x1ac8885a holds part of the DARK supply
  for:
  - whose
- id: h05
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f2f10d1c40777ae1da742455c65828ff36df387'
  is: 72057594037927936
  says: holder 0x1f2f10d1 holds part of the DARK supply
  for:
  - whose
- id: h06
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2bbcf8dab59529472e924dc1b235cd84a1d88ba0'
  is: 28329694695032011386590650
  says: holder 0x2bbcf8da holds part of the DARK supply
  for:
  - whose
- id: h07
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x345120c5627d89da48223643ea0dce2cf4a0cef6'
  is: 27341014288895503298748406
  says: holder 0x345120c5 holds part of the DARK supply
  for:
  - whose
- id: h08
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a0c59e6dfefb137147220352f3d61215b0c3cf5'
  is: 1949655601152276955197250
  says: holder 0x5a0c59e6 holds part of the DARK supply
  for:
  - whose
- id: h09
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x60492f11b8ce5d4188553152a2dd048942ca9122'
  is: 20207411357114376480261940
  says: holder 0x60492f11 holds part of the DARK supply
  for:
  - whose
- id: h10
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x77326f10a0f8f79ffdc43643a21ebb04f4ec79a8'
  is: 16896835159204669544855118
  says: holder 0x77326f10 holds part of the DARK supply
  for:
  - whose
- id: h11
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f09c6a1bfe1ab848eab147acf0c9e1c246a2d9d'
  is: 12401160049535317612273612
  says: holder 0x7f09c6a1 holds part of the DARK supply
  for:
  - whose
- id: h12
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8452e2233a8699717ad7e33a60306209a1893ade'
  is: 4379066595761801263501319
  says: holder 0x8452e223 holds part of the DARK supply
  for:
  - whose
- id: h13
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x87f4597fcc53a8caa386f77a0c6813c4ad5206c0'
  is: 18304698530375166279175471
  says: holder 0x87f4597f holds part of the DARK supply
  for:
  - whose
- id: h14
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e464152e1e2226d3110a73df51cd22b5f4e324a'
  is: 12955441276086364286321241
  says: holder 0x8e464152 holds part of the DARK supply
  for:
  - whose
- id: h15
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaa02b886fdf25195a3b3244b08b5590c7e9dc668'
  is: 57700072893382826634524711
  says: holder 0xaa02b886 holds part of the DARK supply
  for:
  - whose
- id: h16
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaa25ac6367aa7830dc0e4df27eeee281e811645a'
  is: 80326175
  says: holder 0xaa25ac63 holds part of the DARK supply
  for:
  - whose
- id: h17
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7bdd1ba8d87647638868be776225e8dd14a44cd'
  is: 47554771090593411109458272
  says: holder 0xb7bdd1ba holds part of the DARK supply
  for:
  - whose
- id: h18
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf1a94c11063ca105ac7844617c10a123025e84f'
  is: 22675009791669781831663838
  says: holder 0xdf1a94c1 holds part of the DARK supply
  for:
  - whose
- id: h19
  call: '0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec5227ccf60be8932f71d7936646d6871730c670'
  is: 11654121619572363304558746
  says: holder 0xec5227cc holds part of the DARK supply
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-40191e92, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dark Crystal (DARK) DarkTokenV2: permit is ECDSA only; approve stays open; owner renounced; a
    fresh-key permit succeeds, so live. The launch account (28.9%) and its rewards pool (30%, nothing staked) hold
    59%; the Uniswap pair 2%, 19 other accounts 39% (whose = mixed). Idle: the pair''s last update is block 25,187,650.
    LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and live-call checks establish PQ-19; direct approve survives, pinned-block reads support the holdings and activity claims, and no duplicate is filed."
  claims: "467534c0e1c433c43e829e912da42ebceb81ca5a405a85049919ee6bca293cae"
related: []
---

## What happens

Dark Crystal (DARK) lets a holder approve a spender by signed permit or by a direct approve call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. Its pool has not traded since block 25,187,650; the launch account and a rewards pool it owns hold 59%.

## Evidence

- [permit](https://etherscan.io/address/0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a#code) recovers the signer with ecrecover and reverts with InvalidPermit() unless it is the named owner, so a zero recovery always reverts.
- [approve](https://etherscan.io/address/0x40191e92153923a7c02cc9e50ab3cac04b6fbd1a#code) sets the caller's own allowance with no signature.
- [The DARK/WETH Uniswap pool](https://etherscan.io/address/0xeb9ca5301836182ae41b93c30522a8b81a5109aa) last updated its reserves in block 25,187,650.

## Reviewer notes

### Mechanism

permit (ERC20.sol, lines 389-469) checks that a Permit2 spender gets only the maximum value and that the deadline has not passed (lines 398-418), builds the EIP-712 digest with the owner's nonce and calls the ecrecover precompile with all remaining gas (line 448). It reverts with InvalidPermit() unless the returned address equals the owner named in the call (lines 454-456); an empty or zero answer never equals a non-zero owner. It then bumps the nonce and sets the allowance (lines 459-463). Under EIP-8151 ecrecover returns zero for a signer whose account has real code, so that holder's permit reverts with InvalidPermit(); an EIP-7702 delegation still recovers. approve (lines 186-208) sets the caller's own allowance without a signature. A permit signed by a fresh key succeeds in a call at the block, so the path is open. The owner role is renounced (owner() is zero), and nothing else gates permit. At the block 0x068b1ecf, which received the whole supply at deployment, holds 28.9% of DARK and owns the rewards pool 0xe1add6dc, which holds 30% with nothing staked; the Uniswap pool holds 2%, and 19 other accounts hold the other 39% (the 22 balances read sum to the supply). 0x068b1ecf has sent nothing since block 25,187,564 and the pool has not traded since block 25,187,650.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 389-469).
- Ruled out: a gas amount fixed in the code: permit passes all remaining gas to the precompile (line 448).
- Ruled out: a closed path: a permit correctly signed by a fresh key succeeds in a call at the block; permit has no owner-controlled switch.
- Ruled out: an unused implementation or a retired copy: the address is no proxy, runs its own code with its own supply, and 0x068b1ecf has sent no transaction since block 25,187,564, so it has made no later deployment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
