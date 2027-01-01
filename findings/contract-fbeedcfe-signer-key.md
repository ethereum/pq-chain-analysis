---
id: contract-fbeedcfe-signer-key
format: 2
title: 1inch maker trusts one hardcoded ECDSA key a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: The signer is a bytecode constant with no setter; MEDIUM, only a new deployment can replace it.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  code: decompiled
  code_url: code/0xe4655f85874e38780979963e8a05a76c8054ccbfe833ab3a3022b821470f5fdb.sol
  copies: 1
value:
  usd: 875904
  whose: operator
  basis: held
activity:
  txs_90d: 29443
impact: funds-loss
action: Deploy a new maker contract with a post-quantum isValidSignature and move the inventory to it.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  has: 604051602081039080840390855afa
  says: a function calls the ecrecover precompile with the standard Solidity inline-assembly pattern
  for:
  - evidence-1
  - justification
  - what
- id: sig-cmp
  bytecode: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  has: 60007f000000000000000000000000a009fa1ac416ec02f6f902a3a4a584b092ae61236001600160a01b031661417f8484614457565b6001600160a01b0316036141b457
  says: the recovered address is masked and compared with the literal constant 0xa009fa1a… before the recovery function
    returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-ok
  bytecode: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  has: 507f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: on a match the function pushes the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: sig-fail
  bytecode: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  has: 5b506001600160e01b03195b8060005260206000f3
  says: on a mismatch the function returns 0xffffffff
  for:
  - evidence-1
  - what
- id: admin-wl
  bytecode: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  has: 6001600160a01b037f000000000000000000000000a009fa1ac416ec02f6f902a3a4a584b092ae612316330361055f57
  says: an admin function also checks the caller against the same constant 0xa009fa1a…
  for:
  - whose
- id: not-proxy
  code: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  is: contract
  bytes: 20373
  says: the address holds 20,373 bytes of its own contract code, not a proxy
  for:
  - action
  - justification
- id: sig-code
  code: '0xa009fa1ac416ec02f6f902a3a4a584b092ae6123'
  is: empty
  says: the signer 0xa009fa1a… is an account without code
  for:
  - what
  - whose
- id: sig-nonce
  nonce: '0xa009fa1ac416ec02f6f902a3a4a584b092ae6123'
  is: 749445
  says: the signer has sent 749,445 transactions and is live
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  is: 417544857531568036581
  says: the contract holds about 417.5 WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  is: 21818306989
  says: the contract holds about 21,818 USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  is: 49999985627
  says: the contract holds about 49,999 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  is: 9965753697712897480
  says: the contract holds about 9.97 ETH
  for:
  - what
- id: tx1
  tx: '0x55419b7a0b9928ecdb0f642c2bffc52e54fca3bca0667b433f823a82f7177b76'
  to: '0x3057fe9ce0785055d546e974befa47b5e9f0cccc'
  ok: true
  says: a real 1inch fill through the router succeeded
  for:
  - evidence-2
  - what
- id: tx2
  tx: '0xf83fd11f394cd2a2a4fab370c0117edb427cde98920d0e9fd6b94a5878219531'
  to: '0x111111125421ca6dc452d289314280a0f8842a65'
  ok: true
  says: a second real 1inch fill through AggregationRouterV6 succeeded
  for:
  - evidence-3
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-bee3211a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Quantum exposure (PQ-4): an unverified 1inch maker contract compares the recovered signer to a constant
    in its code; no ERC-1271 call, no setter; two real fills show the path is live. Only a new deployment replaces
    the signer: MEDIUM kept. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run with a test key in the constant's place: its signature gets the ERC-1271 answer, another key's doesn't; the router then calls the maker, which approves the tokens for that fill."
  claims: "ff4b0632b701dd67b2f4549b6d1e834242b4acb9271385152e06ce767c47edba"
related: []
---

## What happens

The contract holds about 417.5 WETH, 21,818 USDC, 49,999 USDT and 9.97 ETH. It answers isValidSignature by ECDSA, comparing the signer to one address fixed in its bytecode, 0xa009fa1a…. Whoever forges that key can sign 1inch orders that take the inventory.

## Evidence

- The [contract](https://etherscan.io/address/0xfbeedcfe378866dab6abbafd8b2986f5c1768737#code) recovers the signer with ECDSA and compares it to the constant 0xa009fa1a…, returning the ERC-1271 magic value only on a match.
- A real [1inch fill](https://etherscan.io/tx/0x55419b7a0b9928ecdb0f642c2bffc52e54fca3bca0667b433f823a82f7177b76) through the AggregationRouterV6 succeeded against this contract.
- A second real [1inch fill](https://etherscan.io/tx/0xf83fd11f394cd2a2a4fab370c0117edb427cde98920d0e9fd6b94a5878219531) also succeeded.

## Reviewer notes

### Mechanism

Unverified, non-proxy contract (20,373 bytes). isValidSignature(bytes32,bytes) (selector 0x1626ba7e, function at offset 0x4128) decodes the order hash and signature, calls the standard ecrecover assembly (0x604051602081039080840390855afa, function at 0x4457) with all remaining gas, and compares the recovered address (masked to 160 bits) directly with the literal constant 0xa009fa1ac416ec02f6f902a3a4a584b092ae6123 embedded in the bytecode at offset 0x414c, not read from storage. On a match it returns the ERC-1271 magic value 0x1626ba7e (offset 0x418e); otherwise it returns 0xffffffff (offset 0x41b4). The path has no CALLER comparison and no code-length check, and no function can replace the constant since it is compiled into the comparison, not stored. The same address is also the first entry in a longer list of fixed addresses (from offset 0x52d) gating withdrawal and admin functions elsewhere in the bytecode, so the signer is also one of the contract's own privileged operators, not a user key. 1inch's AggregationRouterV6 calls isValidSignature on maker contracts like this one before moving their tokens; two real fills (0x55419b7a... and 0xf83fd11f...) through the router succeeded while this contract held its current inventory.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or storage-backed signer that a setter could replace: the comparison uses a literal PUSH32 constant at offset 0x414c, not an SLOAD; the contract is not a proxy (tool facts).
- Ruled out: a CALLER branch bypassing the recovery: none between the function start (0x4128) and the shared return (0x41c8-0x41bf).
- Ruled out: the old claim's signer: the dossier's recoveries list the same address, 0xa009fa1ac416ec02f6f902a3a4a584b092ae6123, 201,722 times to block 24.7M.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
