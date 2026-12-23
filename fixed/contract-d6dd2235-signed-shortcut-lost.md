---
id: contract-d6dd2235-signed-shortcut-lost
format: 2
title: Nomiswap USDC-USDT pool token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  code: bytecode
  code_url: https://etherscan.io/address/0xd6dd223588f894ea186fbbbe6877fb287c6e0478#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: symbol()(string)
  is: NMX-EPCSLP-USDC-USDT
  says: the pool token's symbol is NMX-EPCSLP-USDC-USDT
  for:
  - what
- id: name
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: name()(string)
  is: Nomiswap EPCS LPs
  says: the pool token's name is Nomiswap EPCS LPs
  for:
  - what
- id: permit-fn
  selector: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - notes
- id: approve-call
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve from any account succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  has: 60015afa
  says: the code makes one staticcall to the ecrecover precompile, forwarding all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig-str
  bytecode: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  has: 4e6f6d69737761703a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text Nomiswap: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: bad-sig
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Nomiswap: INVALID_SIGNATURE'
  says: permit rejects a signature that does not recover to the holder
  for:
  - evidence-1
  - what
- id: zero-sig
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 99999999999
  - 0
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Nomiswap: INVALID_SIGNATURE'
  says: permit refuses the zero address as holder when recovery fails
  for:
  - what
- id: no-1271
  bytecode: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's supply is 1,000 base units
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 base units of supply
  for:
  - evidence-2
  - what
- id: self-bal
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  is: 0
  says: the pool holds none of its own token
  for:
  - notes
- id: base
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: baseToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pool's base token is the USDC contract
  for:
  - what
- id: quote
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: quoteToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's quote token is the USDT contract
  for:
  - what
- id: usdc-sym
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the base token's symbol is USDC
  for:
  - what
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the quote token's symbol is USDT
  for:
  - what
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  is: 921
  says: the pool holds 921 base units of USDC
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  is: 79
  says: the pool holds 79 base units of USDT
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
- id: whitelist-off
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: whitelistEnabled()(bool)
  is: false
  says: the pool's whitelist is switched off
  for:
  - what
- id: mint-open
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x1cb8440e726ce741c54fbec6279950a6ea961dff99f835510cfc1d2ed65bf467': '0x00000000000000000000000000000000000000000000000000000000000f45d9'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x80d91832c97a9f48367eeb670eb848394abe5b0fd5c2d40194374ea353de3e0f': '0x00000000000000000000000000000000000000000000000000000000000f428f'
  is: 1085776
  says: with 1 USDC and 1 USDT more in the pool, a mint by any account issues new pool tokens
  for:
  - what
- id: no-proxy
  storage: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - notes
- id: wl-slot
  storage: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: 0
  says: the whitelist flag, storage slot 5, is zero at the block (read, not overridden)
  for:
  - what
- id: mint-whitelisted
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x1cb8440e726ce741c54fbec6279950a6ea961dff99f835510cfc1d2ed65bf467': '0x00000000000000000000000000000000000000000000000000000000000f45d9'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x80d91832c97a9f48367eeb670eb848394abe5b0fd5c2d40194374ea353de3e0f': '0x00000000000000000000000000000000000000000000000000000000000f428f'
    '0xd6dd223588f894ea186fbbbe6877fb287c6e0478':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'AccessControl: account 0x1111111111111111111111111111111111111111 is missing role 0x8429d542926e6695b59ac6fbdcd9b37e8b1aeb757afab06ab60b1bb5878c3b49'
  says: with the whitelist switched on, mint needs the WHITELISTED_ROLE
  for:
  - what
- id: pool-wl-admin
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x28f5a99355973cc89255b8c4ac88405f27c78ded7608b040ee77a8bdf44d15e2'
  - '0x143527dc7703d818ea96ae326824dd60b9cc8875'
  is: true
  says: the factory holds the pool's WHITELIST_ADMIN_ROLE, which gates setWhitelistEnabled
  for:
  - what
- id: fac-setter-forbidden
  call: '0x143527dc7703d818ea96ae326824dd60b9cc8875'
  fn: setWhitelistEnabled(address,bool)()
  args:
  - '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  - true
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Nomiswap: FORBIDDEN'
  says: an arbitrary account cannot switch the whitelist through the factory
  for:
  - what
- id: fac-setter-ok
  call: '0x143527dc7703d818ea96ae326824dd60b9cc8875'
  data: '0xf6e4b62b000000000000000000000000d6dd223588f894ea186fbbbe6877fb287c6e04780000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe56214d3430608eec7270bfe7cf1d1aacc1b8b6d'
  is: 0x
  says: the factory's feeToSetter can switch the pool's whitelist on
  for:
  - what
- id: fee-to-setter
  call: '0x143527dc7703d818ea96ae326824dd60b9cc8875'
  fn: feeToSetter()(address)
  is: '0xe56214d3430608eec7270bfe7cf1d1aacc1b8b6d'
  says: the factory's feeToSetter is 0xe56214d3430608eec7270bfe7cf1d1aacc1b8b6d
  for:
  - what
- id: fee-to-setter-eoa
  code: '0xe56214d3430608eec7270bfe7cf1d1aacc1b8b6d'
  is: empty
  says: the feeToSetter is a key with no code
  for:
  - what
- id: fac-getpair
  call: '0x143527dc7703d818ea96ae326824dd60b9cc8875'
  fn: getPair(address,address)(address)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  says: the factory lists this address as its USDC-USDT pair
  for:
  - what
- id: stop-fn
  selector: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: stop()
  says: the code has an emergency stop() function
  for:
  - notes
- id: stop-role
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: stop()()
  from: '0x143527dc7703d818ea96ae326824dd60b9cc8875'
  reverts_with: is missing role 0xdc882e12f5b8cf973047e20ece7167f89c4c0d401afaebea3031a0b4acb97489
  says: stop() needs EMERGENCY_MANAGER_ROLE; the factory lacks it
  for:
  - notes
- id: stop-setter
  call: '0xd6dd223588f894ea186fbbbe6877fb287c6e0478'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdc882e12f5b8cf973047e20ece7167f89c4c0d401afaebea3031a0b4acb97489'
  - '0xe56214d3430608eec7270bfe7cf1d1aacc1b8b6d'
  is: false
  says: the feeToSetter does not hold EMERGENCY_MANAGER_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d6dd2235, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: say that one key, the factory''s feeToSetter (an EOA), can switch on the pool''s whitelist
    through the factory''s setWhitelistEnabled, after which only accounts with the whitelisted role can mint; minting
    is open to anyone only while it stays off, as it is at the block (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s objection applied: minting is open only while the whitelist stays off, and the factory''s
    feeToSetter can turn it on. Who holds the emergency stop role stays open; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit's ecrecover with no ERC-1271 (bytecode, bad-sig, no-1271) beside a working approve-call is settled; dormant state read: supply all at zero address, whitelist off, mint-open succeeds."
  claims: "04baba3258d4eb9dc5e6293f513d700f6af69bfdcd6475f4a0c7a225751d53bc"
related: []
---

## What happens

Nomiswap's USDC-USDT LP token has ECDSA permit and approve. Holders whose accounts take real code (not 7702 delegation) lose permit. Permit is dormant: address zero holds all supply. Anyone may mint while the whitelist is off; factory feeToSetter 0xe562…8b6d can turn it on for WHITELISTED_ROLE only.

## Evidence

- The [code](https://etherscan.io/address/0xd6dd223588f894ea186fbbbe6877fb287c6e0478#code) calls the ecrecover precompile, rejects a wrong signature with "Nomiswap: INVALID_SIGNATURE" and holds no ERC-1271 selector.
- The [token](https://etherscan.io/address/0xd6dd223588f894ea186fbbbe6877fb287c6e0478#code) has a supply of 1,000 base units, all held by the zero address; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified code. permit makes the code's only staticcall to the ecrecover precompile (all gas forwarded) and reverts with Nomiswap: INVALID_SIGNATURE when the recovered address is not the holder, the zero address included. No ERC-1271 selector, modern or legacy, is in the code. approve sets the caller's allowance with no signature. Under EIP-8151 recovery returns nothing for a holder whose account has real code; a delegated account still recovers. At the block the supply is 1,000 base units, all at the zero address, so nobody can sign a permit today. The whitelist flag (slot 5) is off, and a mint by any account issues tokens once the pool receives USDC and USDT, which reopens permit. The factory, which lists this pool as its USDC-USDT pair, holds the pool's WHITELIST_ADMIN_ROLE; its setWhitelistEnabled is callable by its feeToSetter, a key with no code, and refused to others. With the flag on, mint needs WHITELISTED_ROLE. stop() needs EMERGENCY_MANAGER_ROLE, which neither the factory nor the feeToSetter holds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.
- Ruled out: a gas fault: the one recovery forwards all gas to the precompile.
- Ruled out: a closed path: the whitelist is off in storage, and a mint by any account issues tokens once the pool receives both tokens.

### Questions

- The code is unverified; permit's digest and checks are read from bytecode and calls only.
- Who holds EMERGENCY_MANAGER_ROLE, and which functions does stop() halt (permit, approve, mint)? Role holders are known only from logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
