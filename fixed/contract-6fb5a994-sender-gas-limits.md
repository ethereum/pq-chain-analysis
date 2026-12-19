---
id: contract-6fb5a994-sender-gas-limits
format: 2
title: Signed bankroll withdrawals sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Real withdrawals set limits 192 and 536 above the least that passes, below the 3,100 one recovery
  adds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fb5a99485621b695d5e895838ff882f41743a9a'
  code: decompiled
  code_url: code/0x01b4cf546b7a5a676df91cdce7dff78b209296f7013c54186aeaf5c07333a56b.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 1163
  basis: held
activity:
  txs_90d: 59
impact: liveness
action: Re-estimate gas limits under EIP-8151 in the account that sends the signed withdrawals (0x98a8c50e), before
  it activates.
evidence_level: executed
checks:
- id: tx1
  tx: '0x43be36c53d4d536e9a7024220bc2203c0cec22a772199030a427f53bcfe6fcbe'
  to: '0x6fb5a99485621b695d5e895838ff882f41743a9a'
  ok: true
  says: a token withdrawal 0x881efde6 with gas limit 112,753 on 2026-11-08; it succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0x77f18578c103eddc870f3c085b0fe8dc79a3d60e5186bfc4ff1d8626a0f5c4c4'
  to: '0x6fb5a99485621b695d5e895838ff882f41743a9a'
  ok: true
  says: an ETH withdrawal 0x8490457e with gas limit 76,007 on 2026-11-17; it succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx3
  tx: '0x79866674fbba87966d57fd90de1648f2a654c1db20ff744083adb0402f90bf0b'
  to: '0x6fb5a99485621b695d5e895838ff882f41743a9a'
  ok: true
  says: the same sender still sends token withdrawals on 2026-12-01, again 192 above the least that passes
  for:
  - action
- id: rp1-today
  replay: '0x43be36c53d4d536e9a7024220bc2203c0cec22a772199030a427f53bcfe6fcbe'
  run: today
  ok: true
  says: the token withdrawal passes as sent on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: rp1-8151
  replay: '0x43be36c53d4d536e9a7024220bc2203c0cec22a772199030a427f53bcfe6fcbe'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it runs out of gas at its sender's limit
  for:
  - evidence-1
  - justification
  - what
- id: rp2-today
  replay: '0x77f18578c103eddc870f3c085b0fe8dc79a3d60e5186bfc4ff1d8626a0f5c4c4'
  run: today
  ok: true
  says: the ETH withdrawal passes as sent on the fork engine
  for:
  - evidence-2
  - what
- id: rp2-8151
  replay: '0x77f18578c103eddc870f3c085b0fe8dc79a3d60e5186bfc4ff1d8626a0f5c4c4'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it runs out of gas at its sender's limit
  for:
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x98a8c50e449d40501a839e951960d33fe65178c3'
  is: empty
  says: the sender is a plain account that sets its own gas limit
  for:
  - action
- id: signer-code
  code: '0x945639cd3ca6b237d7269ee209580d3ad9bc1f1a'
  is: empty
  says: the recovered signer has no code
  for:
  - what
- id: allgas
  bytecode: '0x6fb5a99485621b695d5e895838ff882f41743a9a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with GAS, no fixed gas amount
  for:
  - action
  - evidence-3
  - justification
  - what
- id: name
  bytecode: '0x6fb5a99485621b695d5e895838ff882f41743a9a'
  has: 42616e6b726f6c6c
  says: the EIP-712 domain name in the code is Bankroll
  for:
  - what
- id: role-code
  bytecode: '0x6fb5a99485621b695d5e895838ff882f41743a9a'
  has: 2120a725a927a6262fa7a822a920aa27a9
  says: the code holds the role name BANKROLL_OPERATOR that the recovered signer must hold
  for:
  - what
- id: registry-code
  bytecode: '0x6fb5a99485621b695d5e895838ff882f41743a9a'
  has: 693aef0bbbc1060cd55c858485c8bd939fece281
  says: the role registry 0x693aef0b is a constant in the code
  for:
  - what
- id: role
  call: '0x693aef0bbbc1060cd55c858485c8bd939fece281'
  data: '0xac4ab3fb000000000000000000000000945639cd3ca6b237d7269ee209580d3ad9bc1f1acf8dca6d4cd8e4b271dbd359e4d4cf2b20b10750a0c47aa5f60b48c550ee524f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the recovered signer 0x945639cd holds BANKROLL_OPERATOR in the registry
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
- who: r-6fb5a994, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified Bankroll: signed token and ETH payouts recover the operator signer (cold, +3,100) with
    no fixed gas, any caller may submit; one plain sender''s payouts had limits 192 and 536 above the least that
    passes (author''s and refuter''s bisects, latest 2026-12-01); replays run out of gas under EIP-8151. LOW PQ-18,
    liveness, candidate (no more-gas run). Refuter agreed with no objection.'
related: []
---

## What happens

This bankroll pays ETH or tokens to a named address when an operator in its role registry signs; it recovers the signer at no fixed gas. Its sender sets limits 192 to 536 above the least that passes; under EIP-8151 a recovery costs up to 3,100 more, and replays of two withdrawals fail.

## Evidence

- [A token withdrawal on 2026-11-08](https://etherscan.io/tx/0x43be36c53d4d536e9a7024220bc2203c0cec22a772199030a427f53bcfe6fcbe) passes as sent and runs out of gas when replayed under EIP-8151.
- [An ETH withdrawal on 2026-11-17](https://etherscan.io/tx/0x77f18578c103eddc870f3c085b0fe8dc79a3d60e5186bfc4ff1d8626a0f5c4c4), with a limit 536 above the least that passes, also runs out of gas under EIP-8151.
- [Runtime code](https://etherscan.io/address/0x6fb5a99485621b695d5e895838ff882f41743a9a#code) recovers the signer with a STATICCALL to address 1 that fixes no gas amount.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly with a decompilation as a lead. The EIP-712 domain name is Bankroll. 0x881efde6 (token, amount, to, deadline, signature) and 0x8490457e (amount, to, deadline, signature) are nonReentrant and check no caller; each checks the recipient, the amount and the deadline, recovers the signer with OpenZeppelin-style ECDSA (STATICCALL to address 1 passing GAS), then asks the registry 0x693aef0b (constant in the code) ac4ab3fb(signer, keccak256(abi.encode("BANKROLL_OPERATOR"))) and reverts with error 0xa35b150b unless it is true, marks the signature used and pays out. The recovered signer 0x945639cd holds that role at the block, has no code and nonce 0. All withdrawals found from block 26,338,999 to 26,538,999 (35 FundsTransferred logs) were sent straight to this address by 0x98a8c50e, a plain account, with limits about 5,165 above the gas used. An eth_call bisect at the block before, from that sender with the same calldata and value 0, gives: 0x43be36c5 (block 26,372,816) limit 112,753, least passing 112,561, margin 192; 0x77f18578 (block 26,432,473) limit 76,007, least 75,471, margin 536; 0xe466a148 (block 26,433,188) margin 192; 0x79866674 (block 26,537,734, 2026-12-01) margin 192. The study's replays of 0x43be36c5 and 0x77f18578 pass today and run out of gas under EIP-8151 at the sender's limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery's STATICCALL passes GAS, all but 1/64 of what remains, so this is not a fixed-gas card.
- Ruled out: the signer taking code: 0x945639cd has no code and nonce 0; the replays fail on gas, and its run with a delegation fails the same way.
- Ruled out: a relayer or another signed step: each tight transaction is sent straight to this address by a plain account; the only other call is the token transfer or the ETH payment, which checks no signature.
- Ruled out: the operator key held in the role registry is a separate question for a migration notice; this card is about the gas price with nobody migrating.

### Questions

- No eip8151_more_gas run of 0x43be36c5 or 0x77f18578 is in the dossier; if the study has one, please add it so that more gas fixing it rests on a run, not on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
