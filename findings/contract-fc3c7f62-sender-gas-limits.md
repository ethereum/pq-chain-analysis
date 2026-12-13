---
id: contract-fc3c7f62-sender-gas-limits
format: 2
title: A signed call with a tight gas limit runs out of gas under EIP-8151
status: candidate
severity: LOW
justification: The sender's own 53,224 limit leaves 2,357 spare, less than the 3,300 the change adds; a re-send
  with more gas fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4#code
  copies: 1
  admin: '0xd6f0d5c36790830a09333215da18d3427c94923e'
value:
  usd: 67
  basis: held
activity:
  txs_90d: 226
impact: liveness
action: Re-estimate the gas limit of signed calls to this contract under EIP-8151; a replayed call of it used 3,300
  gas more.
evidence_level: bytecode
checks:
- id: call-tx
  tx: '0x0b6180f792d8f02ebcfa83a1f26ad36d2001467dc238f57b98537dce98d1d3a5'
  to: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  ok: true
  says: the call the card names went to this contract and succeeded today
  for:
  - evidence-1
  - justification
  - what
- id: replay-tx
  tx: '0xca9ba923f7e4a5cb86795295032cb64f5d95cf10c3d7cf46d3a0aea5cefe5e87'
  to: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  ok: true
  says: the other call the card names also went to this contract and succeeded today
  for:
  - evidence-3
- id: replay-8151
  replay: '0xca9ba923f7e4a5cb86795295032cb64f5d95cf10c3d7cf46d3a0aea5cefe5e87'
  run: eip8151
  ok: true
  says: replayed under the change, a call of this contract still succeeds at its own 1,000,000 gas limit
  for:
  - action
  - evidence-3
  - justification
  - what
- id: gate
  call: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  data: '0x7556a6ea'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: a call to this function from an address that is neither stored key reverts
  for:
  - what
- id: key1
  call: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  data: '0x7556a6ea'
  from: '0xb14910bafbf1200766b85217d3e9824ab80b8d6e'
  is: 0x
  says: a call from the address the first recovery returns passes the check
  for:
  - notes
- id: key2
  call: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  data: '0x7556a6ea'
  from: '0x9bcd8076840378a6edffc97ed824621c48d9104a'
  is: 0x
  says: a call from the address the second recovery returns passes, after the first comparison fails
  for:
  - evidence-1
  - what
- id: ec-first
  call: '0x0000000000000000000000000000000000000001'
  data: '0x83d2ba6724ab45234ff0755c33459a13c50d5d6a41b23a681e959370565423f2000000000000000000000000000000000000000000000000000000000000001b33900d3b85a3117d74aab99b8930a2579f377c746eece4c2f233f2f210a5daea50c34bd6bde10661fdad342a29bf08a856bc8a881180ac382a33d0e423866953'
  is: '0x000000000000000000000000b14910bafbf1200766b85217d3e9824ab80b8d6e'
  says: the stored hash, v 27 and slots 7 and 8 recover 0xb14910ba, the signature the code tries first
  for:
  - evidence-1
  - justification
  - what
- id: ec-second
  call: '0x0000000000000000000000000000000000000001'
  data: '0x83d2ba6724ab45234ff0755c33459a13c50d5d6a41b23a681e959370565423f2000000000000000000000000000000000000000000000000000000000000001bf6e9a1350a0d587c8624d12f3315ef07542eafb9b1b78e6ed546d7a56c9680576f6574e2c56910ac8c736ce48a5179a64e75eb95e226c70e8a351ce016936e76'
  is: '0x0000000000000000000000009bcd8076840378a6edffc97ed824621c48d9104a'
  says: the same stored hash, v 27 and slots 10 and 11 recover 0x9bcd8076, the signature the code tries second
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  bytecode: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  has: 600160065460076002015f9054906101000a900460ff1660075f01546007600101546040515f8152602001604052604051610c1c9493929190612555565b6020604051602081039080840390855afa
  says: the first recovery is a STATICCALL to 0x01 over slot 6 and slots 7, 8 and 9, given GAS
  for:
  - evidence-2
  - what
- id: second-sig
  bytecode: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  has: 6001600654600a6002015f9054
  says: the second recovery reads the same stored hash in slot 6 and a different signature in slots 10, 11 and 12
  for:
  - notes
- id: allgas
  bytecode: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  has: 855afa
  says: each of the six recovery calls is preceded by GAS, so the recovery gas is not fixed in the code
  for:
  - action
  - evidence-2
  - what
- id: v-first
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: 9
  is: '0x1b'
  says: the first stored signature's v byte is 27
  for:
  - notes
- id: v-second
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: 12
  is: '0x1b'
  says: the second stored signature's v byte is 27
  for:
  - notes
- id: no-proxy
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc3c7f62, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PQ-18, LOW, a candidate from unverified code: the row''s claim holds, but not for the transaction
    the study replayed. 0xca9ba923 at block 26,417,051 passes under EIP-8151 because its limit is 1,000,000. The
    tight call is 0x0b6180f792d8f02ebcfa83a1f26ad36d2001467dc238f57b98537dce98d1d3a5 at block 26,350,983, sent to
    this address with a 53,224 gas limit that used 50,867, leaving 2,357 spare. It must run two stored-signature
    recoveries: the first key 0xb14910bafbf1200766b85217d3e9824ab80b8d6e is tried first from slots 7-9 and mismatches
    the sender, and the sender 0x9bcd8076840378a6edffc97ed824621c48d9104a is recovered from slots 10-12, so EIP-8151
    adds 3,100 (cold) plus 200 (warm), 3,300, which exceeds the spare. The code fixes no gas amount for the recoveries:
    all six STATICCALLs to 0x01 are preceded by GAS. The fix is the sender''s own gas limit, so a LOW. The refuter
    agreed with no objection and re-ran the two recoveries and the arithmetic itself, and I applied its three suggestions:
    the justification now says why LOW (the sender can re-send with more gas), the allgas check says only what it
    proves (the six recovery calls are not fixed), and whose is left empty with a question, because no function
    that moves the ETH has been identified and the calls seen move ERC-20 tokens. No replay with more gas is recorded
    for the tight call; that is the card''s open question.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: transaction 0x0b6180f7 went to this contract with a 53,224 gas limit and used 50,867, both stored recoveries run in it (the first key mismatches the sender, the second is the sender), all six recovery calls are STATICCALLs given GAS, and the change adds 3,100 cold plus 200 warm, 3,300, more than the 2,357 spare."
  claims: "0581f3fb8436cd7082128267faf8a46cda4bd850bdc94aab1745e76b6b33c833"
related: []
---

## What happens

Signed calls here recover the caller from two stored signatures and continue only when one matches. Each check gets all remaining gas, so a sender's tight limit decides whether the call survives the change. One real call used 50,867 of 53,224 gas and needs 3,300 more, so it runs out.

## Evidence

- [This call](https://etherscan.io/tx/0x0b6180f792d8f02ebcfa83a1f26ad36d2001467dc238f57b98537dce98d1d3a5) went to the contract, tried both stored signatures and used 50,867 of its 53,224 gas.
- The [code](https://etherscan.io/address/0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4#code) gives every signature check all remaining gas, so the sender's limit decides.
- [Another call](https://etherscan.io/tx/0xca9ba923f7e4a5cb86795295032cb64f5d95cf10c3d7cf46d3a0aea5cefe5e87) used 3,300 gas more under the change and passed at its 1,000,000 limit.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. Selector 0x7556a6ea jumps to 0x0700 and then to 0x0bc6. There the code recovers ecrecover(slot 6, byte of slot 9, slot 7, slot 8) and compares the result with the caller; when it differs it recovers ecrecover(slot 6, byte of slot 12, slot 10, slot 11) and compares again, reverting when neither matches. The precompile returns 0xb14910bafbf1200766b85217d3e9824ab80b8d6e for the first four stored words and 0x9bcd8076840378a6edffc97ed824621c48d9104a for the second four, and both v bytes are 27. Both calls are STATICCALLs to 0x01 given GAS, so the contract fixes no gas amount. In transaction 0x0b6180f792d8f02ebcfa83a1f26ad36d2001467dc238f57b98537dce98d1d3a5 the caller is 0x9bcd8076840378a6edffc97ed824621c48d9104a, so both recoveries run: 0xb14910bafbf1200766b85217d3e9824ab80b8d6e is cold there (empty access list, not the sender or the recipient) and 0x9bcd8076840378a6edffc97ed824621c48d9104a is the sender, warm. Under EIP-8151 that adds 3,100 + 200 = 3,300 gas to the 50,867 the receipt records, 54,167 against a 53,224 limit. The study's replay of another call of this contract used exactly 3,300 gas more under the change (160,952 to 164,252) and passed at its 1,000,000 limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not a fixed gas amount: every recovery call in the code is a STATICCALL given GAS, not a constant, so the sender's limit is what decides.
- Ruled out: not the replayed transaction: 0xca9ba923f7e4a5cb86795295032cb64f5d95cf10c3d7cf46d3a0aea5cefe5e87 has a 1,000,000 gas limit and still succeeds under the change; the tight call is 0x0b6180f792d8f02ebcfa83a1f26ad36d2001467dc238f57b98537dce98d1d3a5, which the study's replay record does not hold.
- Ruled out: not an open gate: a call to 0x7556a6ea from 0x1111111111111111111111111111111111111111 reverts, so only the two stored keys get through.
- Ruled out: cold and warm: 0xb14910bafbf1200766b85217d3e9824ab80b8d6e is not the sender of 0x0b6180f792d8f02ebcfa83a1f26ad36d2001467dc238f57b98537dce98d1d3a5, not its recipient and not in its empty access list, so its recovery is cold; the second key is that sender, so its recovery is warm.
- Ruled out: one address: the code runs here itself, the EIP-1967 implementation slot is empty and the study's family holds this address alone.

### Questions

- No replay of 0x0b6180f792d8f02ebcfa83a1f26ad36d2001467dc238f57b98537dce98d1d3a5 with more gas is recorded; that a higher limit makes it succeed rests on each recovery getting all remaining gas and on the 2,357 gas the call had to spare. A run with eip8151_more_gas would settle it and give the extra gas the call needs.
- Whose ETH is the balance at this address? No function that moves it is identified; the calls seen move ERC-20 tokens, so whose funds they are is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
