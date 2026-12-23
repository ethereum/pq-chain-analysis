---
id: contract-fc1bbe75-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves to real code, and that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc1bbe75c631175c43c6864b61c176a243fd8863#code
  copies: 1
  upgradeable: config-only
  admin: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once a holder's account moves to real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: invsig
  bytecode: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: the code holds the revert reason for a signature that does not match
  for:
  - evidence-1
- id: no1271
  selector: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never pushes the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: permitok
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000012ab000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b96f731946846f289cd883820bfb957aeda0dcdef75156ccdd04aa553b7df50457147ac4f6354ee1769134ea7d24f2601dffa8e05c6bb9239a0b76954d66aa1ed'
  is: 0x
  says: a permit signed with ECDSA by a test key succeeds
  for:
  - what
- id: stub1271
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000045ef00000000000000000000000000000000000000000000000000000000000012ab000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b96f731946846f289cd883820bfb957aeda0dcdef75156ccdd04aa553b7df50457147ac4f6354ee1769134ea7d24f2601dffa8e05c6bb9239a0b76954d66aa1ed'
  override:
    '0x00000000000000000000000000000000000045ef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: an owner with code that answers ERC-1271's magic value is still refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000012ab'
  - 1
  from: '0x00000000000000000000000000000000000045ef'
  is: true
  says: any account can call approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: totalSupply()(uint256)
  is: 1000
  says: the share supply is 1000 base units
  for:
  - evidence-2
  - what
- id: zeroheld
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole share supply
  for:
  - evidence-2
  - what
- id: tok0
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH's address
  for:
  - what
- id: tok1
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's second token is USDT's address
  for:
  - what
- id: sym0
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: the first token's symbol is WETH
  for:
  - notes
- id: sym1
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the second token's symbol is USDT
  for:
  - notes
- id: bal0
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  is: 17712782
  says: the pool's WETH balance in base units
  for:
  - notes
- id: bal1
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  is: 1
  says: the pool's USDT balance in base units
  for:
  - notes
- id: balself
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  is: 0
  says: the pool holds none of its own shares
  for:
  - notes
- id: typehash
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit uses the standard EIP-2612 Permit type hash
  for:
  - notes
- id: factory
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the pool's factory() returns 0x5c69bee7…aa6f
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: that factory lists another address as the pair of the same two tokens
  for:
  - notes
- id: mintok
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: mint(address)(uint256)
  args:
  - '0x00000000000000000000000000000000000012ab'
  from: '0x00000000000000000000000000000000000012ab'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x0d16d12be699b61cca1bbc3c204ab9b893986abec2f150722879780799c3c835': '0x000000000000000000000000000000000000000000000000000000000b9d081a'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x7c17138bde220ae19c238a689af7eebbb1a493f5ef537d5c7fddedfa951cca9f': '0x000000000000000000000000000000000000000000000000000000000000000b'
  is: 10000
  says: with both tokens sent to the pool, an arbitrary caller mints shares
  for:
  - what
- id: slot5owner
  storage: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  slot: 5
  is: '0x0000000000000000000000009bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  says: slot 5 holds 0x9bac1cd6..., the account initialize accepts
  for:
  - admin
  - upgradeable
  - what
- id: initowner
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  data: '0x485cc955000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  from: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  is: 0x
  says: initialize(token0, token1) succeeds when 0x9bac1cd6... calls it
  for:
  - admin
  - upgradeable
  - what
- id: initother
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  data: '0x485cc955000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  from: '0x00000000000000000000000000000000000012ab'
  reverts_with: 'UniswapV2: FORBIDDEN'
  says: initialize is refused for any other caller
  for:
  - admin
  - upgradeable
  - what
- id: mintrepointed
  call: '0xfc1bbe75c631175c43c6864b61c176a243fd8863'
  fn: mint(address)(uint256)
  args:
  - '0x00000000000000000000000000000000000012ab'
  from: '0x00000000000000000000000000000000000012ab'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x0d16d12be699b61cca1bbc3c204ab9b893986abec2f150722879780799c3c835': '0x000000000000000000000000000000000000000000000000000000000b9d081a'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x7c17138bde220ae19c238a689af7eebbb1a493f5ef537d5c7fddedfa951cca9f': '0x000000000000000000000000000000000000000000000000000000000000000b'
    '0xfc1bbe75c631175c43c6864b61c176a243fd8863':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x00000000000000000000000000000000000000000000000000000000000012ab'
  reverts: true
  says: the funded mint reverts once token0 (slot 8) points at an address without code
  for:
  - what
- id: ownercode
  code: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an EOA with an EIP-7702 delegation
  for:
  - notes
- id: ownernonce
  nonce: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  min: 1433
  says: 'the owner has sent 1,433 transactions: a live key'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc1bbe75, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''anyone can reopen it by adding liquidity'' omits that the slot-5 owner 0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618
    (live 7702-delegated EOA) can call initialize at any time to repoint token0/token1, which stops mint; the card
    should say mint stays open only while that owner does not repoint the tokens; facts: upgradeable should be config-only
    with admin 0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618 (initialize succeeds from it, FORBIDDEN from others),
    backed by a check naming upgradeable and (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s objections applied: the stored admin can repoint the tokens through initialize and stop
    mint, now stated, and the contract is config-only with that admin. ECDSA-only permit, dormant path, direct approve
    remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only permit settled by ecr, no1271 and stub1271 (1271 stub refused), approve open; dormant state from supply/zeroheld, reopening by mint and admin initialize checked"
  claims: "cc61eb0f6318695d99accf9c039a44cb0371136452bb1a63875cd16c6bebed5d"
related: []
---

## What happens

This pool token takes approvals by ECDSA permit or approve. Permit never asks ERC-1271, so holders whose accounts take real code lose it; EIP-7702 delegations work. Dormant: the zero address holds all shares. Anyone can reopen it by adding liquidity unless the admin repoints the tokens (initialize).

## Evidence

- The [bytecode](https://etherscan.io/address/0xfc1bbe75c631175c43c6864b61c176a243fd8863#code) makes one ecrecover call and reverts on a mismatch with "UniswapV2: INVALID_SIGNATURE"; it never calls ERC-1271.
- On the [token page](https://etherscan.io/token/0xfc1bbe75c631175c43c6864b61c176a243fd8863), the supply is 1000 base units, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code. permit (selector 0xd505accf) builds the EIP-712 digest with the standard Permit type hash, calls the ecrecover precompile once with all remaining gas, and reverts with UniswapV2: INVALID_SIGNATURE unless the recovered address is non-zero and equals owner. A call with a fresh ECDSA signature succeeds; a call for an owner whose code answers 0x1626ba7e to everything still reverts, so the owner's account is never asked. approve(address,uint256) is open to any caller. totalSupply is 1000 base units and balanceOf(0x0) is 1000, so no account that can sign holds shares. mint(address) is open: with both tokens' balances of the pool raised by a state override, a call from an arbitrary address mints 10000 base units of shares. initialize(address,address) rewrites token0 and token1 (slots 8 and 9) whenever the account in slot 5, 0x9bac1cd6..., calls it; any other caller gets UniswapV2: FORBIDDEN. That account is an EOA with an EIP-7702 delegation and at least 1433 transactions. With token0 repointed to an address without code, the same funded mint reverts. token0 and token1 read WETH's and USDT's addresses; the pool holds 17712782 base units of the first and 1 of the second, and 0 of its own shares. factory() names an address whose getPair for the same two tokens returns another pool.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the only call to the precompile passes GAS, all remaining gas.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent, and a stub owner that answers the magic value is still refused.
- Ruled out: a path closed for good: any address that sends both tokens can mint shares, until the admin repoints the tokens through initialize.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
