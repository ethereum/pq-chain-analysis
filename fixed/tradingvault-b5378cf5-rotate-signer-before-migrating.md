---
id: tradingvault-b5378cf5-rotate-signer-before-migrating
format: 2
title: A TradingVault's trader key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the trader's account takes real code; the live owner can then register another trader.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  name: TradingVault
  code: bytecode
  code_url: https://etherscan.io/address/0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433#code
  proxy_of: '0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4cc434ab0b2e4e5f9c6b6326b00f88d15f4cb7a4'
value:
  usd: 2142511
  whose: operator
  basis: held
activity: {}
impact: liveness
action: 'Owner: register a new trader with setTrader, and remove the old one, before trader 0xbc41…e0fe moves its
  account to real code.'
evidence_level: bytecode
checks:
- id: proxy-impl
  storage: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  says: the vault proxy runs implementation 0x013d…746e
  for:
  - notes
- id: domain
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - TradingVault
  - '1'
  - 1
  - '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the vault's EIP-712 domain names it TradingVault, version 1
  for:
  - name
- id: magic-sel
  selector: '0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation answers ERC-1271 isValidSignature
  for:
  - notes
- id: adapter
  bytecode: '0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  has: 335f9081526002820160205260409020546001600160a01b0316806107b157
  says: isValidSignature reads adapterOf[msg.sender] (the calling venue) and returns 0xffffffff when no adapter
    is set
  for:
  - evidence-1
  - what
- id: call-adapter
  bytecode: '0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  has: 631a86b55030
  says: it asks the venue's adapter (selector 0x1a86b550) with the vault's address for the digest and signature
  for:
  - evidence-1
- id: ecrec
  bytecode: '0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'ECDSA recovery: a STATICCALL to precompile 1 with all remaining gas'
  for:
  - evidence-1
  - justification
  - what
- id: trader
  bytecode: '0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  has: 6001600160a01b0382165f90815260018801602052604090205460ff16155b1561
  says: the recovered address must have its flag set in the trader mapping, else 0xffffffff
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  has: 7f1626ba7e
  says: on a match it returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: settrader-write
  bytecode: '0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  has: 5b6001600160a01b0382165f8181527f441cf28193cc5790f23dc441896abfdea6b8f2b49b1dce715a91d4ce5dcbb701
  says: setTrader rejects the zero address and writes the same trader mapping that isValidSignature reads
  for:
  - action
  - evidence-3
  - what
- id: settrader-sel
  selector: '0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e'
  fn: setTrader(address,bool)
  says: setTrader(address,bool) is in the dispatcher (selector 0x7ef59d01)
  for:
  - notes
- id: settrader-owner
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  data: '0x7ef59d0100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4cc434ab0b2e4e5f9c6b6326b00f88d15f4cb7a4'
  is: 0x
  says: the owner can register a new trader with setTrader
  for:
  - action
  - evidence-3
  - justification
  - what
- id: settrader-other
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  data: '0x7ef59d0100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0xbc41acbaf1c69803eaf8e5f6b14be0f466e6b0fe'
  reverts_with: '0x118cdaa7'
  says: setTrader reverts with OwnableUnauthorizedAccount for anyone else, the trader included
  for:
  - evidence-3
- id: owner
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  fn: owner()(address)
  is: '0x4cc434ab0b2e4e5f9c6b6326b00f88d15f4cb7a4'
  says: the owner is 0x4cC4…b7a4
  for:
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x4cc434ab0b2e4e5f9c6b6326b00f88d15f4cb7a4'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: ownernonce
  nonce: '0x4cc434ab0b2e4e5f9c6b6326b00f88d15f4cb7a4'
  is: 13
  says: 'the owner has nonce 13: a live key'
  for:
  - evidence-3
  - justification
- id: istrader
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  fn: isTrader(address)(bool)
  args:
  - '0xbc41acbaf1c69803eaf8e5f6b14be0f466e6b0fe'
  is: true
  says: 0xbc41…e0fe is a registered trader
  for:
  - action
  - what
- id: tradercode
  code: '0xbc41acbaf1c69803eaf8e5f6b14be0f466e6b0fe'
  is: empty
  says: 'the trader''s account has no code: it signs today'
  for:
  - action
  - what
- id: tradernonce
  nonce: '0xbc41acbaf1c69803eaf8e5f6b14be0f466e6b0fe'
  is: 152
  says: the trader has nonce 152
  for:
  - notes
- id: paused
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - notes
- id: adapter-cow
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  fn: adapterOf(address)(address)
  args:
  - '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  is: '0x07dBC7c7fF0A3993DF9E8C09b01C16B0076457Da'
  says: CoW's settlement contract has an adapter registered, so the vault answers its ERC-1271 questions
  for:
  - evidence-2
  - what
- id: noadapter
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x00'
  from: '0xbc41acbaf1c69803eaf8e5f6b14be0f466e6b0fe'
  is: '0xffffffff'
  says: a caller with no adapter gets 0xffffffff
  for:
  - what
- id: cowtx
  tx: '0x2760c8aede5993fb4e34ed59d9e3a15432160674cfdd756d4826eb5b93f7a4ee'
  to: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  ok: true
  says: a CoW settlement that filled this vault's order succeeded
  for:
  - evidence-2
- id: cowlogs
  logs: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  topic: '0xa07a543ab8a018198e99ca0184c93fe9050a79400a0a723441f84de1d972cc17'
  topics:
  - '0x000000000000000000000000b5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  from: 26437000
  to: 26438999
  count: 121
  says: the settlement logged 121 Trade events with this vault as order owner in the 2,000 blocks to the block
  for:
  - evidence-2
- id: withdraw-owner
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  data: '0xd9caed12000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000004cc434ab0b2e4e5f9c6b6326b00f88d15f4cb7a400000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x4cc434ab0b2e4e5f9c6b6326b00f88d15f4cb7a4'
  is: 0x
  says: the owner can withdraw the vault's tokens directly
  for:
  - whose
- id: withdraw-trader
  call: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  data: '0xd9caed12000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bc41acbaf1c69803eaf8e5f6b14be0f466e6b0fe00000000000000000000000000000000000000000000000000000000000f4240'
  from: '0xbc41acbaf1c69803eaf8e5f6b14be0f466e6b0fe'
  reverts_with: '0x118cdaa7'
  says: the trader cannot withdraw
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  is: 904047284518
  says: the vault holds 904,047 USDC
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  is: 204221836687
  says: the vault holds 204,222 USDT
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  is: 518288051692667572994
  says: the vault holds 518.29 WETH
  for:
  - notes
- id: ep-revert
  logs: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  topic: '0x1c4fada7374c0a9ee8841fc38afe82932dc0f8e69012e927f061a8bae611a201'
  from: 26389819
  to: 26389819
  has: a5be7dbfb2195b8fbcc06b7cc6b51e25b064096c
  says: in the family's tight replay the user operation already reverted in the real transaction (UserOperationRevertReason)
  for:
  - notes
- id: traders
  logs: '0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  topic: '0xc042e64e64db64529dc6e20916a47711d598cadb3f399d5999261d46eff744ea'
  from: 26333715
  to: 26438999
  count: 1
  has: bc41acbaf1c69803eaf8e5f6b14be0f466e6b0fe
  says: 'one TraderSet since the proxy was deployed (block 26,333,715): 0xbc41...e0fe set to true'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5378cf5, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: the TradingVault ERC1967 proxy in use (unverified implementation 0x013d...746e,
    whose own row is removed; name from its EIP-712 domain; bytecode evidence, candidate). Venues (CoW settlement,
    0xbbbb...ad5f, 1inch v6, 0xb099...45a6) ask isValidSignature; the vault looks up the venue''s adapter, recovers
    the trader''s ECDSA signature over the digest (or, for CoW, its EIP-712 authorization of it) and answers 0x1626ba7e
    only for a registered trader; no ERC-1271 or code branch for the trader. INFORMATIONAL PQ-17 rotate notice,
    impact liveness, whose operator (904,047 USDC, 204,222 USDT, 518.29 WETH, owner-only withdraw). The owner 0x4cC4...b7a4
    (EOA, nonce 13) can setTrader; the trader can only cancel. Reader corrections: answered the author''s question
    by scanning TraderSet from the proxy''s first block (26,333,715): one log, registering 0xbc41...e0fe, now cited
    as a logs check (''its only trader''); evidence-1 now names the CoW authorization wrapping, the refuter''s one
    inaccuracy. Resubmitted ACCEPTED.'
related: []
---

## What happens

This TradingVault answers ERC-1271 for orders its registered venues settle: it recovers the signature with ECDSA and says yes only for a registered trader. If its only trader, 0xbc41…e0fe, moves to real code, its orders are refused until the owner registers another; a delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e#code) recovers with ECDSA the digest a venue's adapter returns, or its EIP-712 authorization of it, and returns 0x1626ba7e only for a registered trader.
- [A settlement](https://etherscan.io/tx/0x2760c8aede5993fb4e34ed59d9e3a15432160674cfdd756d4826eb5b93f7a4ee) filled this vault's order; 121 of its trades were settled in the 2,000 blocks to the block.
- [setTrader](https://etherscan.io/address/0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e#code) is owner-only; owner 0x4cC4…b7a4 is an account without code, with nonce 13.

## Reviewer notes

### Mechanism

Unverified UUPS implementation 0x013d…746e behind this ERC-1967 proxy. isValidSignature returns 0xffffffff when paused or when adapterOf[msg.sender] (the calling venue) is unset. It staticcalls the adapter (0x1a86b550) with the vault, hash and signature; the adapter returns a flag, a digest and a signature. With the flag set, the digest is wrapped as EIP-712 Authorization(venue, digest) under the vault's domain. ECDSA tryRecover calls precompile 1 with all remaining gas; 0x1626ba7e comes back only if the recovered address is flagged in the trader mapping. No ERC-1271 or code branch for the trader. setTrader (0x7ef59d01, onlyOwner) writes that mapping. Adapters are set for CoW's settlement and three other venues; a CoW settle at block 26,438,980 carries this vault's order with signing scheme EIP-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code branch for a trader with code: only ECDSA tryRecover and the trader mapping.
- Ruled out: A direct path: no vault function fills a venue's order; the trader can only cancel, pause or drop its role, and the owner's withdraw and approve do not trade. The trade is the venue's act on the vault's answer.
- Ruled out: Failing with nobody migrating: the recovery forwards all gas. Family replays 0x82dc3af9… and 0x9b0ec6ff… succeed under EIP-8151; in 0xb4177134… the user operation already reverted in the real transaction.
- Ruled out: Path closed or funds locked: not paused, trader and owner live, and the owner withdraws directly.
- Ruled out: Other addresses: implementation 0x013d…746e is used only behind this proxy; no other copies; no card in findings/ names this vault, its implementation or the trader.
- Ruled out: reader: the open question on other traders is answered by the reader's TraderSet scan from the proxy's first block with code (26,333,715) to 26,438,999: one log, registering 0xbc41...e0fe; no other trader.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
