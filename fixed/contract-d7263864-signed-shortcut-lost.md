---
id: contract-d7263864-signed-shortcut-lost
format: 2
title: Pool token permit is lost to holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: approve still works, and an EIP-7702 delegation keeps permit working.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  code: bytecode
  code_url: https://etherscan.io/address/0xd7263864cd23de464f25071e25ff4988b414bbe5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use a direct approve call instead of permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: token0
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH's contract
  for:
  - what
- id: token1
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's second token is USDT's contract
  for:
  - what
- id: sym0
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: token0's symbol is WETH
  for:
  - what
- id: sym1
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: token1's symbol is USDT
  for:
  - what
- id: dec
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: decimals()(uint8)
  is: 18
  says: the pool token has 18 decimals, so 1,000 is in base units
  for:
  - notes
- id: permit-ok
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cbc1091fa3195398fedc4962d7f36b3131a1efc4602b70ef5e9bbad741dd07768582822b5fa78b3915d4555ea6c1114d5e49d7b35e8c9212f7ff5ac4e31f85b4d'
  is: 0x
  says: a permit signed with the owner's own ECDSA key is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cbc1091fa3195398fedc4962d7f36b3131a1efc4602b70ef5e9bbad741dd07768582822b5fa78b3915d4555ea6c1114d5e49d7b35e8c9212f7ff5ac4e31f85b4d'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature for another owner is refused with INVALID_SIGNATURE
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature call to ask an account with code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-old
  selector: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector either
  for:
  - notes
- id: approve
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000003'
  is: true
  says: any holder can approve a spender by a direct call, no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's total supply is 1,000 base units
  for:
  - evidence-2
  - what
- id: bal0
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 base units of the pool token
  for:
  - evidence-2
  - what
- id: mint-open
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  data: '0x6a6278420000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000003'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x70499433823def22ec8186870b29a5258e7b7928baae78da8770aa66ee6236a4': '0x00000000000000000000000000000000000000000000000000000000011b026a'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x6c0da87e61be2e1d640ae344fdd6e09c95b9b980c10530fb7da4fc5b06645223': '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: with both tokens added, mint from any caller gives 1,000 new units
  for:
  - evidence-2
  - what
- id: mint-open-set
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  data: '0x6a6278420000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000003'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x70499433823def22ec8186870b29a5258e7b7928baae78da8770aa66ee6236a4': '0x00000000000000000000000000000000000000000000000000000000011b026a'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x6c0da87e61be2e1d640ae344fdd6e09c95b9b980c10530fb7da4fc5b06645223': '0x0000000000000000000000000000000000000000000000000000000000000002'
    '0xd7263864cd23de464f25071e25ff4988b414bbe5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000000000000000000000000000000000000000dead'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: mint stays open with slots 6, 11 and 12 overwritten
  for:
  - notes
- id: gated
  bytecode: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  has: 600554163314612752565b600b5516600c5500
  says: a function checks the caller against slot 5 and writes slots 11 and 12
  for:
  - notes
- id: gated-rec
  bytecode: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  has: 600554163314612752565b167fffffffffffffffffffffffff00000000000000000000000000000000000000006006541617600655
  says: a function checks the caller against slot 5 and writes slot 6
  for:
  - notes
- id: init
  bytecode: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  has: '6008541617600855'
  says: initialize writes the token0 slot 8
  for:
  - notes
- id: slot5
  storage: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  slot: 5
  is: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  says: slot 5 holds 0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618
  for:
  - what
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap's factory lists another pair for WETH and USDT
  for:
  - notes
- id: factory
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the pool's factory() answers Uniswap V2's factory address
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  is: 9273653
  says: the pool holds 9,273,653 wei of WETH
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  is: 1
  says: the pool holds 1 base unit of USDT
  for:
  - notes
- id: own-bal
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  is: 0
  says: the pool holds none of its own pool token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
- id: init-forbidden
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  fn: initialize(address,address)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000beef'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: 'UniswapV2: FORBIDDEN'
  says: initialize is refused to other callers
  for:
  - what
- id: init-owner
  call: '0xd7263864cd23de464f25071e25ff4988b414bbe5'
  data: '0x485cc955000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  is: 0x
  says: the slot-5 account can call initialize again at the block and repoint token0/token1
  for:
  - what
- id: reinit-same-mint
  call: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  data: '0x00000000'
  from: '0x0000000000000000000000000000000000000003'
  override:
    '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618':
      code: '0x7f485cc9550000000000000000000000000000000000000000000000000000000060005273c02aaa39b223fe8d0a0e5c4f27ead9083c756cc260045273dac17f958d2ee523a2206206994597c13d831ec76024526000600060446000600073d7263864cd23de464f25071e25ff4988b414bbe55af1610083573d600060003e3d6000fd5b7f6a6278420000000000000000000000000000000000000000000000000000000060005260026004526000600060246000600073d7263864cd23de464f25071e25ff4988b414bbe55af13d600060003e6100dc573d6000fd5b3d6000f3'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x70499433823def22ec8186870b29a5258e7b7928baae78da8770aa66ee6236a4': '0x00000000000000000000000000000000000000000000000000000000011b026a'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x6c0da87e61be2e1d640ae344fdd6e09c95b9b980c10530fb7da4fc5b06645223': '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 'control: the slot-5 account (its code replaced by a helper) re-initializes to WETH/USDT, then mint with
    both tokens added gives 1,000'
  for:
  - what
- id: reinit-close-mint
  call: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  data: '0x00000000'
  from: '0x0000000000000000000000000000000000000003'
  override:
    '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618':
      code: '0x7f485cc9550000000000000000000000000000000000000000000000000000000060005273000000000000000000000000000000000000dead60045273000000000000000000000000000000000000beef6024526000600060446000600073d7263864cd23de464f25071e25ff4988b414bbe55af1610083573d600060003e3d6000fd5b7f6a6278420000000000000000000000000000000000000000000000000000000060005260026004526000600060246000600073d7263864cd23de464f25071e25ff4988b414bbe55af13d600060003e6100dc573d6000fd5b3d6000f3'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x70499433823def22ec8186870b29a5258e7b7928baae78da8770aa66ee6236a4': '0x00000000000000000000000000000000000000000000000000000000011b026a'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x6c0da87e61be2e1d640ae344fdd6e09c95b9b980c10530fb7da4fc5b06645223': '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts: true
  says: 'the slot-5 account re-initializes to two code-less tokens, then mint reverts: it can stop minting, and
    re-initialize back to restart it'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7263864, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path, direct approve remains; PQ-19 INFORMATIONAL. Corrected
    after the verifier''s note.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show ECDSA-only permit, no-1271 absent, approve works directly; dormant state backed by supply/bal0, reopening by mint-open and the slot-5 reinit checks"
  claims: "86d2768f21810065fa964144008341075e093c3147ba25b6ec3a2a65f6d96bad"
related: []
---

## What happens

Holders of this unverified WETH/USDT pool's token approve by ECDSA permit or by approve. Permit is dormant: the zero address holds all 1,000 base units. Anyone adding both tokens can mint; one stored account can stop or restart that by re-initializing. Holders with real code lose permit only.

## Evidence

- [Its permit](https://etherscan.io/address/0xd7263864cd23de464f25071e25ff4988b414bbe5#code) accepts the owner's ECDSA signature, rejects another key with INVALID_SIGNATURE, and has no ERC-1271 call.
- [All 1,000 base units](https://etherscan.io/address/0xd7263864cd23de464f25071e25ff4988b414bbe5#code) of the pool token are at the zero address; adding both tokens mints new ones to anyone.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline, builds the EIP-2612 digest from the stored domain separator, recovers the signer with ecrecover and reverts with INVALID_SIGNATURE unless it equals the owner argument; a signature by key 1 for its own address is accepted, the same signature for another owner is refused. No ERC-1271 selector is in the code. approve sets the caller's allowance with no signature. totalSupply is 1,000 and the zero address holds all of it. mint(to) gives 1,000 new units to any caller once both tokens arrive at the pool. The pool's factory() answers Uniswap's factory, but that factory lists another pair for WETH and USDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A Uniswap-listed pair: the factory's getPair for WETH and USDT returns 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, not this address.
- Ruled out: Setters closing mint: slot 5 gates functions that write slots 6, 11 and 12; with those slots overwritten mint still returns 1,000.
- Ruled out: Holdings: the pool holds 9,273,653 wei of WETH, 1 base unit of USDT, none of its own pool token and no ETH; none of this is claimed on the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
