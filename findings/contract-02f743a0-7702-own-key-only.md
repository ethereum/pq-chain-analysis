---
id: contract-02f743a0-7702-own-key-only
format: 2
title: Trading account's own-key logic would stop working if it took real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02f743a011590201439b85bc97a2134851a7c118'
  code: bytecode
  code_url: https://etherscan.io/address/0x02f743a011590201439b85bc97a2134851a7c118#code
  copies: 6
  family: '0x7cedb53b726d44969937181334ea55bd575ec6403669f3a57dbeef1b8393af71'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move any funds out first, before this account takes real code that runs
  this logic.
evidence_level: bytecode
checks:
- id: delegated
  code: '0x02f743a011590201439b85bc97a2134851a7c118'
  is: delegation
  target: '0x244e7d674a86473085a70b4cd09d1df4bd65e740'
  says: the account holds an EIP-7702 delegation to the trading logic
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-required
  bytecode: '0x244e7d674a86473085a70b4cd09d1df4bd65e740'
  has: 5b610953838383610eec565b61098957
  says: the signed batch calls the signature check first and reverts when it fails
  for:
  - what
- id: self-sig
  bytecode: '0x244e7d674a86473085a70b4cd09d1df4bd65e740'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461112157
  says: the recovered signer is compared with the address the code runs at (ADDRESS EQ), else InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  bytecode: '0x244e7d674a86473085a70b4cd09d1df4bd65e740'
  has: 5b4282608001351015610fa257
  says: the batch reverts when the signed deadline is before the block time
  for:
  - what
- id: no-1271
  selector: '0x244e7d674a86473085a70b4cd09d1df4bd65e740'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0x244e7d674a86473085a70b4cd09d1df4bd65e740'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the logic offers no legacy ERC-1271 path
  for:
  - notes
- id: no-owner
  selector: '0x244e7d674a86473085a70b4cd09d1df4bd65e740'
  fn: owner()
  absent: true
  says: the logic has no owner function
  for:
  - notes
- id: nonce-used
  call: '0x02f743a011590201439b85bc97a2134851a7c118'
  fn: sigs(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '8'
  says: the account's sequential batch nonce stands at 8
  for:
  - what
- id: last-tx
  tx: '0x6e89f124a8af3b3f3235308efa5bc4b1db3a78d8b5e13e0d5407bbd7ff93ecb6'
  to: '0x02f743a011590201439b85bc97a2134851a7c118'
  ok: true
  says: a signed batch to the account succeeded
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02f743a011590201439b85bc97a2134851a7c118'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: iotai
  call: '0xd8e154ede9401dabb860fe84fecd2761b895bc50'
  fn: balanceOf(address)(uint256)
  args:
  - '0x02f743a011590201439b85bc97a2134851a7c118'
  is: '0'
  says: the account holds no IoTAI, the token it received
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x02f743a011590201439b85bc97a2134851a7c118'
  is: '0'
  says: the account holds no WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02f743a0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegated to unverified trading logic that runs a swap batch only on the account''s
    own ECDSA signature, no ERC-1271, owner or second key. INFORMATIONAL PQ-20 candidate; live (only calls hash,
    deadline and nonce guard it). The account holds nothing. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation to 0x244e7d67, ADDRESS-EQ signer check, no 1271/owner selectors, sigs(0)=8 and a relayed 0xf58b8f78 batch succeeded (live), zero ETH/IoTAI/WETH: all re-read at the block."
  claims: "afe9fceee3f4eecfa3bc0a467131cbdbf17512c27913adf5f576670ec497f501"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok: self-key signed batches (no 1271, no owner), path live (nonce 8, real batch succeeded), balances 0; no duplicate filed."
  claims: "e0c77c325c1789f26ce179dc6131239500b25f508b4b16b0e7460ffee8e84990"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 6, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "7e3fc52893d978b6a93981e1afa15b9ec546fcb0b2920ebc21db10ab56f12a58"
related: []
---

## What happens

This account delegates to trading logic that runs swap batches only when its own key signs them before a signed deadline. The path is live: signed batches ran through it. An EIP-7702 delegation keeps working. If the account took this logic as real code, no signature would count; it holds nothing.

## Evidence

- The account [delegates](https://etherscan.io/address/0x02f743a011590201439b85bc97a2134851a7c118) to [trading logic](https://etherscan.io/address/0x244e7d674a86473085a70b4cd09d1df4bd65e740#code) that compares the recovered signer with its own address.
- A [signed batch](https://etherscan.io/tx/0x6e89f124a8af3b3f3235308efa5bc4b1db3a78d8b5e13e0d5407bbd7ff93ecb6) ran through this logic.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x244e7d67 (unverified, 19,213 bytes). Its batch entry (selector 0xf58b8f78) first calls an internal verify (0x0eec) and reverts InvalidSignature() if it fails (0x0948). Verify requires the calls hash to match ('InvalidCallsHash'), the signed deadline to be at or after the block time ('DeadlineExpired', 0x0f5b), hashes the meta fields with the nonce kept in sigs(0) or a per-signature slot, applies the Ethereum signed-message prefix, recovers with OpenZeppelin recover (65-byte signature, STATICCALL to 0x01 forwarding all gas, 0x2e86) and requires the recovered address to equal ADDRESS (0x10b4, 'InvalidSigner'). It then runs swap actions. The Uniswap and PancakeSwap V3 callbacks pay only the pool stored in transient slot 1 during the account's own swap (CALLER check at 0x03f3). No stored key, owner or ERC-1271 path exists, so with real code at the account nothing could authorise a batch.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 accounts delegate to this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the logic.
- Ruled out: an owner or admin path that moves funds: no owner() selector; the dispatcher has six selectors (two V3 callbacks, sigs, two quote views, the signed batch).
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, so nothing breaks under EIP-8151 with nobody migrating; the dossier lists no replays.
- Ruled out: a dormant path: the signed batch has no pause flag; sigs(0) reads 8 and a batch in block 25,387,324 succeeded.
- Ruled out: holdings: Etherscan lists only IoTAI and WETH transfers for this account and no NFTs; both balances, and ETH, read 0 at the block.
- Ruled out: other copies: the family has 7 addresses; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 7 -> 6, every account on the delegate at block 26,438,999 (#3670).
