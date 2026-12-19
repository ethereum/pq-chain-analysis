---
id: contract-69c35697-signed-shortcut-lost
format: 2
title: PugLifeSwap pool share permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code, who can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  code: bytecode
  code_url: https://etherscan.io/address/0x69c356974417592486acce7f3275c80a9cd8e5b2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once the holder's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: name()(string)
  is: PugLifeSwap
  says: the pool's share token is named PugLifeSwap
  for:
  - what
- id: pair
  call: '0xfb474d7ca8ceefc9ccde77dad53ee33ffdae4418'
  fn: getPair(address,address)(address)
  args:
  - '0x5167f7cdeb771417d8722e654ccc3e1734a01878'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  says: the pair factory names this address its pool of these two tokens
  for:
  - what
- id: token0
  call: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: token0()(address)
  is: '0x5167f7cdeb771417d8722e654ccc3e1734a01878'
  says: the pool's first token
  for:
  - what
- id: token1
  call: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: blast
  call: '0x5167f7cdeb771417d8722e654ccc3e1734a01878'
  fn: symbol()(string)
  is: BLAST
  says: the first token's symbol is BLAST
  for:
  - what
- id: permit-ok
  call: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b8a5c93d071f93fbb74adba760f8ac770703590118ecd1682a05626758326104776dbe39bafa73781210c812d306913d7059e8ce8309964a538c60d8fb4bbd33c'
  is: 0x
  says: a permit signed with ECDSA by the owner named in the call (test key 1, owner 0x7e5f…5bdf) is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2ec5ebac21b1a03facbff9edbf4c906737f9e8f5'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'PugLifeSwap: INVALID_SIGNATURE'
  says: a signature that does not recover to the named owner is refused
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - evidence-1
  - what
- id: approve
  call: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x2ec5ebac21b1a03facbff9edbf4c906737f9e8f5'
  is: true
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fee-to
  call: '0xfb474d7ca8ceefc9ccde77dad53ee33ffdae4418'
  fn: feeTo()(address)
  is: '0xa9629253d56986b7087e00ded281c2716b576122'
  says: the factory's fee address
  for:
  - whose
- id: fee-to-shares
  call: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9629253d56986b7087e00ded281c2716b576122'
  is: 207508061703169287
  says: the factory's fee address holds the pool's shares
  for:
  - whose
- id: supply
  call: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: totalSupply()(uint256)
  is: 207508061703170287
  says: all shares but the 1,000 burned ones are the fee address's
  for:
  - whose
- id: tx
  tx: '0x5e6cb156ae9f58933fee4e5f168aa57c3ba76a0a291172b538b96bbad585f80e'
  to: '0x25b43a8204427fb5a4e4f5338da2f6fd2cb6698d'
  ok: true
  says: a liquidity removal with a signed permit through the router succeeded in 2021
  for:
  - evidence-3
- id: router-factory
  call: '0x25b43a8204427fb5a4e4f5338da2f6fd2cb6698d'
  fn: factory()(address)
  is: '0xfb474d7ca8ceefc9ccde77dad53ee33ffdae4418'
  says: the router belongs to this pair's factory
  for:
  - evidence-3
- id: used-nonce
  call: '0x69c356974417592486acce7f3275c80a9cd8e5b2'
  fn: nonces(address)(uint256)
  args:
  - '0x2ec5ebac21b1a03facbff9edbf4c906737f9e8f5'
  is: 1
  says: the sender of that withdrawal used one permit on this pool
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-69c35697, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PugLifeSwap BLAST/WETH pair (unverified Uniswap V2 copy): permit requires a non-zero recovered
    owner, no ERC-1271; approve stays open. PQ-19, candidate on bytecode; whose = operator (factory fee address
    holds all but the burned shares). INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Simulated permits show ecrecover must equal the named owner, no ERC-1271 selector exists, direct approve works; getPair(BLAST, WETH) names this pool and the 2021 router tx used its permit"
  claims: "6c8590f3b23ae3b500a002fdd645f5c6ec76686a93149bf86648c81d1ef5e42c"
related: []
---

## What happens

This PugLifeSwap pool of BLAST and WETH lets a holder of its pool shares approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code loses the permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x69c356974417592486acce7f3275c80a9cd8e5b2#code) accepts a signature only when the address it recovers is the owner named in the call; the code never asks ERC-1271.
- [approve](https://etherscan.io/address/0x69c356974417592486acce7f3275c80a9cd8e5b2#code) sets an allowance for the caller with no signature.
- [A 2021 withdrawal](https://etherscan.io/tx/0x5e6cb156ae9f58933fee4e5f168aa57c3ba76a0a291172b538b96bbad585f80e) used a signed permit for this pool's shares through a router of the same factory.

## Reviewer notes

### Mechanism

Unverified code: a Uniswap V2 pair fork whose revert strings read 'PugLifeSwap: …' and whose PERMIT_TYPEHASH is Uniswap's (0x6e71…26c9). permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest from DOMAIN_SEPARATOR and nonces[owner], recovers the signer with ecrecover and reverts with 'PugLifeSwap: INVALID_SIGNATURE' unless it equals owner, then sets the allowance. A simulated permit signed by a test key for its own address passes at the block; one with a random signature reverts with that reason. approve(spender, value) sets allowance[msg.sender][spender] with no signature (a simulated call returns true). There is no isValidSignature call. The factory's getPair(BLAST, WETH) returns this address, so it is the live pair. Its shares, apart from the 1,000 burned at the zero address, are all held by the factory's feeTo address. The router 0x25b4…698d, whose factory() is this pair's factory, used the permit at block 13,482,301 in removeLiquidityETHWithPermitSupportingFeeOnTransferTokens for 0x2ec5…e8f5, whose permit nonce here is 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature(bytes32,bytes) nor the legacy isValidSignature(bytes,bytes) selector is in the code.
- Ruled out: an unused implementation: the factory's getPair(BLAST, WETH) returns this address and its shares are held, so the address is in use itself.
- Ruled out: a rated issue breaking by itself: the dossier lists no replays, and the scanner recorded no constant gas on the recovery call (a lead only); the only signed function is the shares' own permit.
- Ruled out: a signature another party already holds and relies on: a permit only sets an allowance, and the holder can reset it with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
