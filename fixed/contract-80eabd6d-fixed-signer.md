---
id: contract-80eabd6d-fixed-signer
format: 2
title: A relay bot accepts signed instructions only from one hardcoded key
status: candidate
severity: INFORMATIONAL
justification: The signer is a code literal with no setter; real code on its account stops the bot accepting it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80eabd6df366b62fbb970029363c3e52eff00953'
  code: decompiled
  code_url: code/0x6ea0d0e038983fd5759b6fab18168a4e430dfeae3121add68228b147caca3b71.sol
  copies: 1
value:
  usd: 14
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a successor relay with a key that can rotate before moving 0x1440...c961's account to real code;
  this one cannot replace it.
evidence_level: bytecode
checks:
- id: constbc
  bytecode: '0x80eabd6df366b62fbb970029363c3e52eff00953'
  has: 7314400c746c6137268317f8017bf7560756e9c961
  says: the runtime code pushes the fixed signer address as a literal, not a storage read
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gasall
  bytecode: '0x80eabd6df366b62fbb970029363c3e52eff00953'
  has: 3560605260205f60808160015afa15
  says: the ecrecover call forwards all remaining gas (GAS then STATICCALL), not a fixed amount
  for:
  - justification
- id: recoveries
  tx: '0x986aee518ccd30e2e140c299ac87eb343e32f0a54073e170718add5e15a5e32d'
  to: '0x80eabd6df366b62fbb970029363c3e52eff00953'
  ok: true
  says: a real relayed call to this contract succeeded
  for:
  - justification
  - what
- id: relaytx
  tx: '0x986aee518ccd30e2e140c299ac87eb343e32f0a54073e170718add5e15a5e32d'
  to: '0x80eabd6df366b62fbb970029363c3e52eff00953'
  ok: true
  says: same transaction, cited as evidence of a signed relay reaching this contract
  for:
  - evidence-2
- id: directwithdraw
  bytecode: '0x80eabd6df366b62fbb970029363c3e52eff00953'
  has: 73f61df1c4506a62ef85abb7ae90607bc28704bd3733
  says: msg.sender == 0xf61df1...4bd37 is checked directly (CALLER, not a recovery) before the WETH withdraw/deposit
    and ETH transfer branch
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80eabd6df366b62fbb970029363c3e52eff00953'
  is: '139654741694148'
  says: the contract holds 0.00014 ETH
  for:
  - what
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80eabd6df366b62fbb970029363c3e52eff00953'
  is: '1999762005999747'
  says: the contract holds about 0.002 WETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80eabd6d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A relay bot accepts signed instructions only from one hardcoded key. This bot''s fallback lets
    anyone relay an instruction signed by one fixed key, matched by ecrecover against a bytecode constant. Under
    EIP-8151 that match fails once the key''s account takes real code; a separate key can still pull the ETH and
    WETH held here directly. Deploy a successor relay with a key that can rotate before moving 0x1440...c961''s
    account to real code; INFORMATIONAL PQ-17 (candidate), re-rated from the old MEDIUM entry. Refuter agreed.'
related: []
---

## What happens

This bot's fallback lets anyone relay an instruction signed by one fixed key, matched by ecrecover against a bytecode constant. Under EIP-8151 that match fails once the key's account takes real code; a separate key can still pull the ETH and WETH held here directly.

## Evidence

- [Runtime code](https://etherscan.io/address/0x80eabd6df366b62fbb970029363c3e52eff00953#code) pushes the literal 0x1440...c961 and compares it to the ecrecover result.
- [A relayed call](https://etherscan.io/tx/0x986aee518ccd30e2e140c299ac87eb343e32f0a54073e170718add5e15a5e32d) recovered exactly that address.

## Reviewer notes

### Mechanism

Unverified code (disassembly). The contract has no function selectors, only a fallback that branches on raw calldata bytes. One branch recovers (v, r, s) from the calldata with ecrecover (STATICCALL to 0x01 forwarding all gas, bytes 'GAS STATICCALL' before the call, so this is not a fixed-gas issue) and requires the result equal the literal PUSH20 0x14400c746c6137268317f8017bf7560756e9c961 found in the runtime code; no SLOAD backs this value, so no function can ever replace it. Seven real calls recovered exactly this address, the last at block 21,606,865. A separate branch, gated on msg.sender or tx.origin equal to the literal 0xf61df1c4506a62ef85abb7ae90607bc28704bd37 (also a direct PUSH20 comparison, not a recovery), lets that EOA deposit or withdraw WETH and send this contract's ETH directly, with no signature. The contract holds 0.00014 ETH and about 0.002 WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds-locked: the direct withdraw branch for 0xf61df1...4bd37 needs no signature and is untouched by EIP-8151, so the bot's own held ETH and WETH stay reachable even once the signer migrates.
- Ruled out: A wrong verdict: a failed recovery just fails the equality check and the call reverts; no instruction executes on a bad or absent signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
