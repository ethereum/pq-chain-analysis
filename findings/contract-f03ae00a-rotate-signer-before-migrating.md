---
id: contract-f03ae00a-rotate-signer-before-migrating
format: 2
title: Presale signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Purchases stop only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf03ae00a461663814bf8d83b06ee1dfc81d91cca'
  code: bytecode
  code_url: https://etherscan.io/address/0xf03ae00a461663814bf8d83b06ee1dfc81d91cca#code
  proxy_of: '0x3fa3f89bfcc734848a67d66500cf91decdcb16df'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2c73e646b3446eee618bff1cc2ec89676f6af739'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with the owner-only setSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xf03ae00a461663814bf8d83b06ee1dfc81d91cca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003fa3f89bfcc734848a67d66500cf91decdcb16df'
  says: this proxy runs the implementation 0x3fa3f89bfcc734848a67d66500cf91decdcb16df
  for:
  - evidence-1
- id: buy
  selector: '0x3fa3f89bfcc734848a67d66500cf91decdcb16df'
  fn: buy((uint256,uint256,uint8,bytes32,bytes32))
  says: the implementation has a buy function that takes a signature (v, r, s)
  for:
  - what
- id: usdt
  call: '0xf03ae00a461663814bf8d83b06ee1dfc81d91cca'
  fn: USDT()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the payment token is USDT
  for:
  - what
- id: usdt-load
  bytecode: '0x3fa3f89bfcc734848a67d66500cf91decdcb16df'
  has: 5b61239361237a6101055473ffffffffffffffffffffffffffffffffffffffff16
  says: after the signature check, buy loads the payment token from slot 0x105 for the transferFrom
  for:
  - what
- id: recover-cmp
  bytecode: '0x3fa3f89bfcc734848a67d66500cf91decdcb16df'
  has: 5b61298d610af86101e36101065473ffffffffffffffffffffffffffffffffffffffff1690565b0361299457565b6040517f8baa579f000000000000000000000000000000000000000000000000000000008152600490fd
  says: the recovered address must equal the signer stored in slot 0x106, else the call reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-gas
  bytecode: '0x3fa3f89bfcc734848a67d66500cf91decdcb16df'
  has: 838052039060015afa15
  says: the recovery calls the ecrecover precompile forwarding all remaining gas
  for:
  - what
- id: signer
  call: '0xf03ae00a461663814bf8d83b06ee1dfc81d91cca'
  fn: getSigner()(address)
  is: '0x91ca4F4398c2Daa16ec295EB0c13D015E905BDaA'
  says: the stored signer is 0x91ca4f4398c2daa16ec295eb0c13d015e905bdaa
  for:
  - what
- id: signer-slot
  storage: '0xf03ae00a461663814bf8d83b06ee1dfc81d91cca'
  slot: '0x106'
  is: '0x00000000000000000000000091ca4f4398c2daa16ec295eb0c13d015e905bdaa'
  says: slot 0x106 holds that signer
  for:
  - notes
- id: signer-eoa
  code: '0x91ca4f4398c2daa16ec295eb0c13d015e905bdaa'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: setter
  bytecode: '0x3fa3f89bfcc734848a67d66500cf91decdcb16df'
  has: 5b6101e19061293e610aca565b6101e190610106610c1256
  says: setSigner runs the owner check and writes the new address into slot 0x106
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-owner
  call: '0xf03ae00a461663814bf8d83b06ee1dfc81d91cca'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner is restricted to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xf03ae00a461663814bf8d83b06ee1dfc81d91cca'
  fn: owner()(address)
  is: '0x2C73e646B3446Eee618Bff1CC2Ec89676F6aF739'
  says: the owner is 0x2c73e646b3446eee618bff1cc2ec89676f6af739
  for:
  - action
  - justification
- id: owner-eoa
  nonce: '0x2c73e646b3446eee618bff1cc2ec89676f6af739'
  min: 23
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: endtime
  call: '0xf03ae00a461663814bf8d83b06ee1dfc81d91cca'
  fn: endTime()(uint256)
  is: 1749808740
  says: the sale window ended on 2025-06-13
  for:
  - what
- id: endtime-setter
  bytecode: '0x3fa3f89bfcc734848a67d66500cf91decdcb16df'
  has: 5b6101e19061291d610aca565b6101e190610103611eb556
  says: setEndTime runs the owner check and writes slot 0x103, the end time
  for:
  - what
- id: endtime-owner
  call: '0xf03ae00a461663814bf8d83b06ee1dfc81d91cca'
  data: '0xccb98ffc0000000000000000000000000000000000000000000000000000000071415c00'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: setEndTime is restricted to the owner
  for:
  - what
- id: no-1271
  selector: '0x3fa3f89bfcc734848a67d66500cf91decdcb16df'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f03ae00a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Shards presale proxy: buy() needs an ECDSA signature from one code-less signer; owner-only setSigner
    can rotate it; sale window ended but owner can reopen it. Migration notice, INFORMATIONAL (was LOW); candidate,
    unverified code. Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: buy's recovered-vs-slot 0x106 signer check (recover-cmp), owner-only setSigner/setEndTime (setter-owner, endtime-owner), no ERC-1271; slot 0x103 = endTime, ended and owner-reopenable."
  claims: "3c29b8b0f9c8a96fb821c6f41f5199cfc20cd43fec799c3493aa8cc4d8a8a2b9"
related: []
---

## What happens

This USDT presale accepts a purchase only with an ECDSA signature from one stored signer. If that signer's account takes real code, purchases fail until the owner sets a new one; an EIP-7702 delegation keeps working. Its sale window ended in June 2025, and the owner can set a new one.

## Evidence

- The [implementation bytecode](https://etherscan.io/address/0x3fa3f89bfcc734848a67d66500cf91decdcb16df#code) compares the recovered address with the stored signer; an owner-only function replaces it.

## Reviewer notes

### Mechanism

Unverified UUPS implementation 0x3fa3f89b behind this EIP-1967 proxy. buy((uint256,uint256,uint8,bytes32,bytes32)) (0x254e9ae9) checks the time window against slots 0x104/0x103 and allocation limits, builds an EIP-712 struct hash (typehash 0xc87d9d73..., including msg.sender), wraps it with the domain separator (0x1901), recovers with OpenZeppelin ECDSA (s-value bound check, STATICCALL to precompile 1 forwarding all gas, offset 0x2e1a) and requires the result to equal the address in slot 0x106, else reverts InvalidSignature (0x8baa579f, offset 0x2967). It then calls transferFrom on the token in slot 0x105 (USDT) and emits topic 0xc5620ded. setSigner(address) (0x6c19e783) passes onlyOwner (offset 0x0aca, owner in slot 0xcb) and writes slot 0x106 (offset 0x2932). setEndTime (0xccb98ffc) passes the same onlyOwner and writes slot 0x103. At the block the signer is 0x91ca4f43..., an account with no code; the owner 0x2c73e646... is an account with no code and 23 transactions; endTime is 1749808740 (2025-06-13).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation; the only recovery compares with slot 0x106.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL forwards GAS (bytes 60015afa), so nothing breaks at activation by itself.
- Ruled out: a path closed for good: the sale window has ended, but the owner, a live account, can set a new end time with setEndTime or setPreSale and can replace the signer.
- Ruled out: a purchase without the signature: buy is the only purchase selector, and it always reaches the signer comparison; the owner's setters change parameters, not allocations.
- Ruled out: a voucher checked later (PQ-15): the signature authorises the buyer's own purchase in the same call; nothing another party already acted on is re-checked, and the owner can void unused signatures by replacing the signer.
- Ruled out: the implementation itself: never initialized (its row was removed as not used alone); this card is about the proxy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
