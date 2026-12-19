---
id: contract-0f036b1c-signed-shortcut-lost
format: 2
title: RRSwap DOGZ-WETH LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  code: bytecode
  code_url: https://etherscan.io/address/0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2#code
  copies: 3
  family: 113e7e17d80cff931d70c09acc454b53
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-cmp
  bytecode: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  has: 6001600160a01b0381161580159061191c5750886001600160a01b0316816001600160a01b0316145b61196d57
  says: after the recovery, permit continues only if the recovered address is non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  has: 5b611978898989611f0e56
  says: after the signature check, permit calls the internal approval step 0x1f0e with owner, spender and value
  for:
  - evidence-2
- id: approve-body
  bytecode: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  has: 5b6000610b2d338484611f0e56
  says: approve calls the same internal approval step with the caller (CALLER) as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a direct approve by an account with no signature succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: good-sig
  call: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c193a0999bc5fb046a05dcb2958568dc97ee8ba34e1c2006cf658c47708d176684437c9df0e9c91291b0d87b876320e85a1b10e7b7e673306b6b5d2c8c24fa18e'
  is: 0x
  says: a permit for owner 0x7e5f...5bdf signed with ECDSA by that owner's key is accepted at the block
  for:
  - evidence-1
  - what
- id: bad-sig
  call: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c193a0999bc5fb046a05dcb2958568dc97ee8ba34e1c2006cf658c47708d176684437c9df0e9c91291b0d87b876320e85a1b10e7b7e673306b6b5d2c8c24fa18e'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature for an owner whose key did not sign it is refused
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  fn: name()(string)
  is: RRSwap LP Token
  says: the token names itself RRSwap LP Token
  for:
  - what
- id: pair
  call: '0x75211c5b068943b7d0d1e161c4e4f8bf671c79b8'
  fn: getPair(address,address)(address)
  args:
  - '0x82A77710495A35549D2aDD797412b4a4497D33eF'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  says: this address's factory lists it as the DOGZ-WETH pair
  for:
  - what
- id: token0
  call: '0x82a77710495a35549d2add797412b4a4497d33ef'
  fn: symbol()(string)
  is: DOGZ
  says: the pair's token0 is DOGZ
  for:
  - what
- id: token1
  call: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pair's token1 is WETH
  for:
  - what
- id: reserves
  call: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 8993652467301747721667
  - 80740631929465
  - 1770853055
  says: the reserves were last updated at timestamp 1,770,853,055 (2026-02-11 23:37 UTC)
  for:
  - what
- id: supply
  call: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  fn: totalSupply()(uint256)
  is: 848528137423857029
  says: the LP token has a supply at this address
  for:
  - notes
- id: burnt
  call: '0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: only the 1,000 locked units sit at the zero address; the rest is held by others
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f036b1c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An RRSwap DOGZ/WETH pair (unverified): permit accepts only an ECDSA recovery equal to the owner,
    no ERC-1271 path; approve sets the same allowance directly. Re-rated from LOW to INFORMATIONAL PQ-19 on the
    same root issue: a holder whose account takes real code loses only permit. Reserves last updated 2026-02-11;
    about $0.15 of WETH. The refuter agreed and confirmed a test-key permit passes and an empty recovery reverts.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit requires recovered == owner then jumps to 0x1f0e, approve calls 0x1f0e with CALLER; good-sig, bad-sig, approve-call and pair checks ok"
  claims: "40627e93d40e2f1692568b5f3ba379b83ed4cd39e0cbab7ca8c41aa63b04755d"
related: []
---

## What happens

This RRSwap pool of DOGZ and WETH lets an LP holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool's reserves were last updated on 11 February 2026.

## Evidence

- [permit](https://etherscan.io/address/0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2#code) (unverified code) refuses a signature unless the recovered address is the owner named in the call.
- [approve](https://etherscan.io/address/0x0f036b1c5ad2c9186ad6023287d7d5fd8003bda2#code) sets the caller's own allowance without a signature, through the same step permit uses.

## Reviewer notes

### Mechanism

The code is a Uniswap V2 pair (its revert strings read 'UniswapV2: ...'); the source is not verified, so this reads the bytecode. permit (selector 0xd505accf) checks the deadline against the block time, reads DOMAIN_SEPARATOR, increments the owner's nonce, builds the EIP-712 digest with the permit type hash, and calls the ecrecover precompile forwarding all remaining gas. It then requires the recovered address to be non-zero and equal to the owner argument, else it reverts with 'UniswapV2: INVALID_SIGNATURE', and calls the internal approval step (0x1f0e) with owner, spender and value. approve (0x095ea7b3) calls the same step with the caller as owner and returns true. Nothing in the code asks the owner's account: neither ERC-1271 selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits revert; an EIP-7702 delegated account still recovers. A simulated permit signed with a test key is accepted at the block, and the same signature for another owner reverts. State at block 26,438,999: factory 0x7521...79b8 lists this pair for DOGZ (0x82a7...33ef) and WETH; totalSupply 848,528,137,423,857,029 with 1,000 at the zero address; reserves 8,993.65 DOGZ and 0.0000807 WETH, last updated at timestamp 1,770,853,055 (2026-02-11).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or other path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the permit path makes one call, to the recovery.
- Ruled out: a fixed gas amount for the recovery: GAS is pushed right before the STATICCALL, so all remaining gas is forwarded; nothing breaks with nobody migrating.
- Ruled out: an unused implementation or retired copy: the factory's getPair(DOGZ, WETH) returns this address, token0 and token1 are set, and 848,528,137,423,856,029 LP units sit outside the zero address.
- Ruled out: other copies: the factory's other two pairs, 0x1738fd72a838eb4940b47d70940d35cc7ee60bcf and 0x4edc9f446305ae4ee51eefb630f40288d431b08f, run the same code as separate pools with their own holders; they are not this card.
- Ruled out: a replay: the dossier lists no replays for this code and no recoveries by this address in its traces; nothing called it in the 90 days before the block.

### Questions

- Who holds the 848,528,137,423,856,029 LP units outside the zero address (this address's Transfer logs)? It decides whose the pool's reserves are, and so `whose`.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
