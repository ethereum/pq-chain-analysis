---
id: dubxpair-99d52b1c-signed-shortcut-lost
format: 2
title: WETH/OpenCoin pool's LP-token permit stops for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  name: DUBXPair
  project: dubx
  code: bytecode
  code_url: https://etherscan.io/address/0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964#code
  copies: 2
  family: a9e84d5a4633fdec91b0d14f662cbcf8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers to call approve instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x0f7a8bb1fb65c875617303da161bff04c878810f'
  file: DUBXFactory.sol
  lines:
  - 304
  - 307
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: permit accepts only a signature that ECDSA recovers to the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x0f7a8bb1fb65c875617303da161bff04c878810f'
  file: DUBXFactory.sol
  lines:
  - 286
  - 287
  has: 'require(deadline >= block.timestamp, "DUBX: EXPIRED");'
  says: permit is external with no modifier, and its first guard is its deadline
  for:
  - what
- id: approve
  source: '0x0f7a8bb1fb65c875617303da161bff04c878810f'
  file: DUBXFactory.sol
  lines:
  - 254
  - 257
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pair-contract
  source: '0x0f7a8bb1fb65c875617303da161bff04c878810f'
  file: DUBXFactory.sol
  line: 390
  has: contract DUBXPair is IDUBXPair, DUBXERC20
  says: the factory's verified source holds the DUBX pair contract
  for:
  - name
  - what
- id: team
  source: '0x0f7a8bb1fb65c875617303da161bff04c878810f'
  file: DUBXFactory.sol
  line: 667
  has: contract DUBXFactory is IDUBXFactory
  says: the factory that created this pool names DUBX
  for:
  - project
- id: same-code-factory
  bytecode: '0x0f7a8bb1fb65c875617303da161bff04c878810f'
  has: 65627a7a72315820e9142148eed9d59bf6a7ae92fef77ba50a079ed4981ba3163e925351c4a05f2864736f6c63430005100032
  says: the verified factory embeds pair code with this metadata hash
  for:
  - evidence-1
  - name
- id: same-code-pair
  bytecode: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  has: 65627a7a72315820e9142148eed9d59bf6a7ae92fef77ba50a079ed4981ba3163e925351c4a05f2864736f6c63430005100032
  says: this pool's code carries the metadata hash of the pair code in the verified factory
  for:
  - evidence-1
  - name
- id: factory
  call: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  fn: factory()(address)
  args: []
  is: '0x0f7a8bb1fb65c875617303da161bff04c878810f'
  says: the pool's factory is the verified DUBX factory
  for:
  - evidence-1
  - name
  - project
  - what
- id: token0
  call: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: reserves
  call: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - 1197095330495
  - 854642919
  - 1716069395
  says: the pool's reserves last changed at 2024-05-18 21:56:35 UTC
  for:
  - what
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  is: 1197095330495
  says: the pool holds 1,197,095,330,495 wei of WETH, equal to its reserve
  for:
  - notes
- id: token1-bal
  call: '0xd35382d748017ed745e12f34b2e6853c5cae7f00'
  fn: balanceOf(address)(uint256)
  args:
  - '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  is: 854642919
  says: the pool holds 854,642,919 base units of its second token, equal to its reserve
  for:
  - notes
- id: token1
  call: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  fn: token1()(address)
  args: []
  is: '0xd35382d748017ed745e12f34b2e6853c5cae7f00'
  says: the pool's second token
  for:
  - what
- id: recover-call
  bytecode: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  has: 855afa1580156116df
  says: permit's call to the ecrecover precompile is a STATICCALL that passes all remaining gas
  for:
  - notes
- id: match
  bytecode: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  has: 6001600160a01b038116158015906117155750886001600160a01b0316816001600160a01b0316145b611766
  says: after the recovery, permit requires the recovered address to be non-zero and equal to the owner argument
  for:
  - evidence-1
- id: revert-msg
  bytecode: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  has: 445542583a20494e56414c49445f5349474e4154555245
  says: 'the mismatch reverts with DUBX: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve-code
  bytecode: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  has: 6000610b8c338484611cfb56
  says: approve passes CALLER as the owner to the internal allowance setter at 0x1cfb
  for:
  - evidence-2
- id: permit-end
  bytecode: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  has: 5b611771898989611cfb56
  says: permit ends in the same internal allowance setter at 0x1cfb
  for:
  - evidence-2
- id: good-sig
  call: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  data: '0xd505accf0000000000000000000000001d12450dce5da7efa51598cc4223daea4785ae94000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1947fbab56d520aff940bd856cbc92d1a900f29db4bf6bad3ea20f2f9617bca51e244f6c180b61d01fbe79f18cf05f403415b15d336cd3fd60900cafeb5b49ae'
  is: 0x
  says: a permit signed with ECDSA by its owner (a throwaway key, 0x1d12...ae94) is accepted at the block
  for:
  - action
  - what
- id: bad-sig
  call: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1947fbab56d520aff940bd856cbc92d1a900f29db4bf6bad3ea20f2f9617bca51e244f6c180b61d01fbe79f18cf05f403415b15d336cd3fd60900cafeb5b49ae'
  reverts_with: 'DUBX: INVALID_SIGNATURE'
  says: the same signature for an owner it does not recover to is refused
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0x1d12450dce5da7efa51598cc4223daea4785ae94'
  is: true
  says: a holder can approve a spender by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy isValidSignature
  for:
  - what
- id: token1-name
  call: '0xd35382d748017ed745e12f34b2e6853c5cae7f00'
  fn: name()(string)
  args: []
  is: OpenCoin
  says: the second token is OpenCoin
  for:
  - what
- id: lp-name
  call: '0x99d52b1ca7eb9e122105bfafa8dfa87f51ce8964'
  fn: name()(string)
  args: []
  is: DUBX LPs
  says: DUBX names the exchange's LP token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99d52b1c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title and what-1: the pool is WETH/OpenCoin (OPC) on the DUBX exchange, not a DUBX/WETH pair;
    say ''This WETH/OpenCoin pool of the DUBX exchange'' (title e.g. ''DUBX exchange''s WETH/OPC pool loses signed
    LP permits for code accounts''). (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s wording objection applied: the pool pairs WETH with OpenCoin on the DUBX exchange; the
    rest holds, PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only the named owner via ecrecover (DUBXFactory.sol:304-307), approve (254-257) is the direct twin; good-sig/bad-sig/approve-direct eth_calls pass at the block"
  claims: "99199e829078765c88f6c3600dcae3010d3317780ac1daad5f44c8307f3a2313"
related: []
---

## What happens

This DUBX exchange WETH/OpenCoin pool, whose reserves last changed on 18 May 2024, lets an LP holder approve a spender by an ECDSA-signed permit or by calling approve. Nothing pauses permit. A holder whose account takes real code loses it and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://repo.sourcify.dev/1/0x0f7A8bB1FB65c875617303da161BFF04C878810f) in the pool code, verified within its factory, approves only if ECDSA recovers the holder named in it.
- [approve](https://repo.sourcify.dev/1/0x0f7A8bB1FB65c875617303da161BFF04C878810f), called by the holder itself, sets the same allowance with no signature.

## Reviewer notes

### Mechanism

The address has no verified source of its own. Its runtime code ends with the same metadata hash as the DUBXPair creation code inside its factory 0x0f7a8bb1, verified on Sourcify; factory() on the pool returns it. DUBXERC20.permit (lines 278-309) is external with no modifier, checks deadline >= block.timestamp (line 287), builds the EIP-712 digest with nonces[owner]++, calls ecrecover and requires a non-zero result equal to owner (lines 304-307), then calls _approve(owner, spender, value). In the bytecode the recovery is a STATICCALL that forwards all remaining gas, the owner match follows it, and the mismatch reverts with DUBX: INVALID_SIGNATURE; permit ends in the internal setter at 0x1cfb, which approve also calls with CALLER as owner. An eth_call at the block with a throwaway key's valid permit succeeds; the same signature for another owner reverts with that message; approve from the throwaway account returns true. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so its permits are refused; a delegated account still recovers. The pool holds 1,197,095,330,495 wei of WETH and 854,642,919 base units of its second token, equal to its reserves.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: neither 1626ba7e nor 20c13b0b is in the code, and permit (lines 304-307) has no other branch.
- Ruled out: breaks-by-itself: the recovery STATICCALL passes all remaining gas (GAS before STATICCALL); no replay of this code is listed; nothing fails with nobody migrating.
- Ruled out: direct-path: approve (lines 254-257) sets the caller's allowance without a signature, and an eth_call from a throwaway account returns true.
- Ruled out: path-closed: permit has no pause or phase; a valid permit at the block is accepted by eth_call.
- Ruled out: wrong-code: the pool bytecode carries the same metadata hash as the pair code in the verified factory.
- Ruled out: whose: value.usd is 0, so whose stays empty; the card makes no claim about holdings or exits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
