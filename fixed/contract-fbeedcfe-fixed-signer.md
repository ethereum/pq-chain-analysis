---
id: contract-fbeedcfe-fixed-signer
format: 2
title: 1inch maker stops filling orders if its fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator moves its own key 0xa009fa1a to real code; it can redeploy first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  code: bytecode
  code_url: https://etherscan.io/address/0xfbeedcfe378866dab6abbafd8b2986f5c1768737#code
  copies: 1
value:
  usd: 875904
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Before moving 0xa009fa1a to real code, deploy a maker that accepts the new account and move the inventory.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  has: 604051602081039080840390855afa
  says: a function calls the ecrecover precompile with the standard Solidity inline-assembly pattern
  for:
  - evidence-1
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
  - action
  - whose
- id: not-proxy
  code: '0xfbeedcfe378866dab6abbafd8b2986f5c1768737'
  is: contract
  bytes: 20373
  says: the address holds 20,373 bytes of its own contract code, not a proxy
  for:
  - action
  - justification
  - what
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
  - justification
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbeedcfe, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 1inch maker stops filling orders if its fixed signer moves to real code. This maker contract
    approves 1inch orders only when they recover by ECDSA to 0xa009fa1a…, an address fixed in its code. If that
    account takes real code, every order is refused (an EIP-7702 delegation keeps working). It holds about 417.5
    WETH, 21,818 USDC, 49,999 USDT and 9.97 ETH. Before moving 0xa009fa1a to real code, deploy a maker that accepts
    the new account and move the inventory. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry.
    Refuter agreed.'
related: []
---

## What happens

This maker contract approves 1inch orders only when they recover by ECDSA to 0xa009fa1a…, an address fixed in its code. If that account takes real code, every order is refused (an EIP-7702 delegation keeps working). It holds about 417.5 WETH, 21,818 USDC, 49,999 USDT and 9.97 ETH.

## Evidence

- [The contract](https://etherscan.io/address/0xfbeedcfe378866dab6abbafd8b2986f5c1768737#code) compares the recovered address with the constant 0xa009fa1a… and returns the ERC-1271 value only on a match.
- A real [1inch fill](https://etherscan.io/tx/0x55419b7a0b9928ecdb0f642c2bffc52e54fca3bca0667b433f823a82f7177b76) against this contract succeeded.

## Reviewer notes

### Mechanism

Unverified, non-proxy contract. isValidSignature (0x1626ba7e) recovers the signer with ecrecover (all gas) and compares it with the literal constant 0xa009fa1a… compiled into the comparison; a match returns 0x1626ba7e, else 0xffffffff. No setter or proxy can change the constant. An admin function checks msg.sender against the same constant, so that direct call does not use recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a storage-backed or upgradeable signer: the comparison uses a PUSH32 constant and the contract is not a proxy.
- Ruled out: breaks by itself (gas): the recovery forwards all gas.

### Questions

- Does the admin function gated on caller 0xa009fa1a… let it withdraw the inventory, so that nothing locks if the signer takes real code?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
