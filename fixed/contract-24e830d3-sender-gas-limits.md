---
id: contract-24e830d3-sender-gas-limits
format: 2
title: TAStakingV2 claims sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Real claims had limits 15 and 16 above the least that passes, below the 3,100 EIP-8151 adds; senders
  can raise them.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  code: decompiled
  code_url: code/0x2ba087d28076964c0ffcc88afab48d6e9e6dc80fa7fe75af744830fb7cfe869d.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x8a746def6502ae8bab2f2ab024a90788a929ae16'
value:
  usd: 7101
  basis: held
activity:
  txs_90d: 2437
impact: liveness
action: Re-estimate claim gas limits under EIP-8151 wherever claim transactions are built, before it activates.
evidence_level: bytecode
checks:
- id: name
  bytecode: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  has: 7f54415374616b696e67563200000000000000000000000000000000000000000b
  says: the code's EIP-712 domain name is the short string TAStakingV2
  for:
  - what
- id: tx1
  tx: '0xd1cdb3bf001bf5887e5c66fea000625d67e8007f58c20305fc1f261b1e33faf3'
  to: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  ok: true
  says: a direct claim with gas limit 97,531 on 2026-11-11; it succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0xb5af56485e498369b91a9f8a33c589f61dcb5dc39d7a6967101482d6d2879eda'
  to: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  ok: true
  says: a direct claim with gas limit 97,592 on 2026-11-17; it succeeded
  for:
  - evidence-2
  - justification
  - what
- id: rp-today
  replay: '0xd1cdb3bf001bf5887e5c66fea000625d67e8007f58c20305fc1f261b1e33faf3'
  run: today
  ok: true
  says: the claim passes as sent on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: rp-8151
  replay: '0xd1cdb3bf001bf5887e5c66fea000625d67e8007f58c20305fc1f261b1e33faf3'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it runs out of gas at its sender's limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: send1-code
  code: '0x4534293120aa13d3653f139b4600360c0d1d8d81'
  is: empty
  says: the first sender is a plain account that sets its own gas limit
  for:
  - action
- id: send1-nonce
  nonce: '0x4534293120aa13d3653f139b4600360c0d1d8d81'
  is: 12
  says: the first sender has nonce 12 at the block
  for:
  - notes
- id: send2-code
  code: '0xa543d923540547778d07b2e2b66a6a87fa6ef615'
  is: empty
  says: the second sender is a plain account that sets its own gas limit
  for:
  - evidence-2
- id: signer
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  fn: signer()(address)
  is: '0x8c722b8a58fbd519c21f2ef8bf09c13e6f85accc'
  says: the stored signer key at the block
  for:
  - what
- id: signer-code
  code: '0x8c722b8a58fbd519c21f2ef8bf09c13e6f85accc'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x8c722b8a58fbd519c21f2ef8bf09c13e6f85accc'
  is: 0
  says: the signer key has nonce 0
  for:
  - what
- id: forged
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  data: '0xd5fa19a900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000415b120087f9eab712f8b74c00debca215c5d800815580c192ab4c6b011ea6c14d441fcfde9a96801aef088508627392f4d2e1c72dbbe00bac1fe8bf790d3ec4001c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000005678'
  reverts_with: Invalid signature
  says: a claim whose signature recovers to another address than the signer is refused
  for:
  - what
- id: allgas
  bytecode: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  has: 602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - action
  - evidence-3
  - justification
  - what
- id: paused
  call: '0x24e830d3205e08bc124d8de8a3cfea28cab8a313'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-24e830d3-gas, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified TAStakingV2: USDT claims recover the stored signer (cold, +3,100) with no fixed gas; claims
    0xd1cdb3bf and 0xb5af5648, sent straight here by two plain accounts, had limits 15 and 16 above the least that
    passes (author''s and refuter''s bisects); the EIP-8151 replay of the first runs out of gas. Not paused; claims
    continue. LOW PQ-18, liveness, candidate (no more-gas run). Refuter agreed with no objection.'
related: []
---

## What happens

This staking contract pays a USDT claim on its stored signer's signature, recovered with ecrecover and no fixed gas amount. Real claims set limits 15 and 16 above the least that passes; under EIP-8151 recovering the untouched signer costs up to 3,100 more, and a replay of one fails.

## Evidence

- [A real claim on 2026-11-11](https://etherscan.io/tx/0xd1cdb3bf001bf5887e5c66fea000625d67e8007f58c20305fc1f261b1e33faf3) passes as sent and runs out of gas when replayed under EIP-8151.
- [Another claim on 2026-11-17](https://etherscan.io/tx/0xb5af56485e498369b91a9f8a33c589f61dcb5dc39d7a6967101482d6d2879eda), from another sender, was sent with a limit 16 above the least that passes.
- [Runtime code](https://etherscan.io/address/0x24e830d3205e08bc124d8de8a3cfea28cab8a313#code) recovers the signer with a STATICCALL to address 1 that fixes no gas amount.

## Reviewer notes

### Mechanism

Unverified code (EIP-712 domain TAStakingV2), read from the bytecode and a decompilation. The claim function (selector 0xd5fa19a9) checks the deadline and the caller's nonce, recovers an EIP-712 hash with OpenZeppelin ECDSA (STATICCALL to address 1 with GAS), requires the stored signer (slot 7), pays USDT to the caller and burns the caller's TA. Claim 0xd1cdb3bf001bf5887e5c66fea000625d67e8007f58c20305fc1f261b1e33faf3 (block 26,390,035) from 0x4534293120aa13d3653f139b4600360c0d1d8d81 (no code, nonce 12) had limit 97,531; claim 0xb5af56485e498369b91a9f8a33c589f61dcb5dc39d7a6967101482d6d2879eda (block 26,432,375) from 0xa543d923540547778d07b2e2b66a6a87fa6ef615 (no code, nonce 32) had limit 97,592. Least passing limits, by bisecting eth_call at the block before each with the original sender, calldata and zero value: 97,516 and 97,576, so limits 15 and 16 above the least that passes (failing calls got a 502 or out of gas; not re-runnable through the gateway). The signer 0x8c722b8a58fbd519c21f2ef8bf09c13e6f85accc has no code and nonce 0 and is not otherwise touched, so EIP-8151 adds the cold 3,100. The fork engine's eip8151 run of the first claim fails with OutOfGasError at its limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery's STATICCALL forwards all but 1/64 of the remaining gas, so this is not a fixed-gas card.
- Ruled out: other signed steps in the tight transactions: each is sent to this contract itself; its only other calls are USDT's transfer and TA's transferFrom, which check no signature.
- Ruled out: the signer key notice is the separate card contract-24e830d3-rotate-signer-before-migrating on this address; this card is about the gas price with nobody migrating.
- Ruled out: a relayer or another contract between sender and claim: both tight claims were sent by their own senders straight to this address.

### Questions

- No eip8151_more_gas run of 0xd1cdb3bf001bf5887e5c66fea000625d67e8007f58c20305fc1f261b1e33faf3 is in the dossier; if the study has one, please add it so that more gas fixing it rests on a run, not on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
