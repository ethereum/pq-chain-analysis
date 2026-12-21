---
id: contract-b96b4c37-wallets-fixed-signers
format: 2
title: Two-signature wallet locks its USDT once owners take real code
status: candidate
severity: INFORMATIONAL
justification: Each payout needs two owners' ECDSA signatures and the owners are fixed; a direct call is not enough.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  code: decompiled
  code_url: code/0xb00e670c4898db513332b22b9a374145b48306f7cf091a677b0fc6330adc1f5a.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 240
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have the owners move the funds to a wallet with replaceable owners before either owner account takes real
  code.
evidence_level: bytecode
checks:
- id: callerowner
  bytecode: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  has: 60015f3373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff16610235
  says: tranCoin requires the caller to be an owner (mapping in slot 1)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  has: 565b6020604051602081039080840390855afa1580156105b2
  says: each signature is recovered by a staticcall to the precompile forwarding the remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recowner
  bytecode: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  has: 60015f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff16610612
  says: a recovered address counts only if it is an owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: required
  bytecode: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  has: '600254821015'
  says: the count of distinct owner signatures is compared with the value in slot 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: req2
  storage: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: two owner signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: o1
  call: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  fn: isOwner(address)(bool)
  args:
  - '0xe49d13fc77098e85e5d0fffcd9fe8037f94beab0'
  is: true
  says: 0xe49d… is an owner
  for:
  - action
  - evidence-2
  - what
- id: o2
  call: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  fn: isOwner(address)(bool)
  args:
  - '0xb8388584ce45bd044aaeffd62211ce7232734a2c'
  is: true
  says: 0xb838… is an owner
  for:
  - action
  - evidence-2
  - what
- id: c1
  code: '0xe49d13fc77098e85e5d0fffcd9fe8037f94beab0'
  is: empty
  says: owner 0xe49d… has no code
  for:
  - action
  - evidence-2
- id: c2
  code: '0xb8388584ce45bd044aaeffd62211ce7232734a2c'
  is: empty
  says: owner 0xb838… has no code
  for:
  - action
  - evidence-2
- id: n2
  nonce: '0xb8388584ce45bd044aaeffd62211ce7232734a2c'
  is: 1872
  says: owner 0xb838… has sent 1,872 transactions
  for:
  - notes
- id: tx
  tx: '0xf35cffef87f375f5a13c6ac24c0232f781310bb95a5bcb5113691eaad9f98ec8'
  to: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  ok: true
  says: a tranCoin call by 0xb838… that succeeded; its two signatures recover 0xe49d… and 0xb838…
  for:
  - evidence-2
- id: no1271a
  selector: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: isValidSignature(bytes32,bytes) is not in the code
  for:
  - what
- id: no1271b
  selector: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: isValidSignature(bytes,bytes) is not in the code
  for:
  - what
- id: noset
  selector: '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  fn: addOwner(address)
  absent: true
  says: no owner-adding function
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  is: '2000000000000000'
  says: the wallet holds 0.002 ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb96b4c37ea1b11ca02397206100f0501f975a326'
  is: '236790883'
  says: the wallet holds 236.79 USDT
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b96b4c37, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified wallet (236.79 USDT): an owner calls and ECDSA signatures of both owners are recovered;
    the refuter read the creation transaction and the owners array: exactly two owners, threshold 2, no setter.
    Locks once either owner takes real code. Re-rated HIGH to INFORMATIONAL, PQ-17. The card''s question on the
    owner set is answered here (two owners).'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed owners lose; an owner sends tranCoin itself (code/0xb00e670c4898db513332b22b9a374145b48306f7cf091a677b0fc6330adc1f5a.sol:26; isOwner[CALLER], card check callerowner, disassembly 0x1b0) and each migrated owner's wallet vouches for its signature (card checks ecrec, recowner); ETH leaves by a GAS CALL to the signed recipient (0x2dc) and tokens by a GAS CALL (0x7a1), no stipend."
related: []
---

## What happens

This wallet pays ETH or tokens when an owner calls it with ECDSA signatures of two distinct fixed owners. An owner whose account takes real code no longer signs; with the two owners seen, either one doing so locks the funds. An EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xb96b4c37ea1b11ca02397206100f0501f975a326) requires an owner caller and two recovered owner signatures.
- [A payout](https://etherscan.io/tx/0xf35cffef87f375f5a13c6ac24c0232f781310bb95a5bcb5113691eaad9f98ec8) was signed by both owners seen, who hold no code. The wallet holds 236.79 USDT.

## Reviewer notes

### Mechanism

Unverified code with three functions: tranCoin(address,address,uint256,bytes32[],bytes32[],uint8[]) (0x22023bd7), isOwner(address) and nonce(). tranCoin hashes (token, this, to, nonce, amount, msg.sender), increments the nonce in slot 3, requires isOwner[msg.sender] (mapping in slot 1), then recovers each (v,r,s) with a staticcall to the precompile forwarding remaining gas, counts recovered addresses that are owners and not already counted, and requires the count to reach the value in slot 2 (2 at the block). It then sends ETH (token zero) or calls transfer on the token. No function changes the owners or the requirement. The caller's own signature counts if included, but the caller alone never suffices. Recovering the example payout's two signatures with that hash gives 0xe49d13fc… and 0xb8388584… (the caller), both owners.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19: no direct-call path pays out; every payout needs two recovered owner signatures.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: an owner setter or upgrade: the dispatcher has three selectors (tranCoin, isOwner, nonce); not a proxy.
- Ruled out: breaks by itself: the recovery forwards the remaining gas.
- Ruled out: an owner already with real code: both owners seen are empty at the block.

### Questions

- The owner set is a mapping: what owner addresses did the constructor store (creation transaction's arguments)? If more than two, the funds lock only once all but one owner have real code, and the What happens sentence on 'either one' must change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
