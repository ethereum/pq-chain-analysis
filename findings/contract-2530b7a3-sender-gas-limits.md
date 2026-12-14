---
id: contract-2530b7a3-sender-gas-limits
format: 2
title: Round submissions to this oracle run out of gas once a recovery costs more
status: candidate
severity: LOW
justification: 690 gas of headroom today, about 2,410 short under a cold recovery's 3,100; the sender can re-estimate.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  code: bytecode
  code_url: https://etherscan.io/address/0x2530b7a34d070c079ca05a4357dfa48887c76c70#code
  proxy_of: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  copies: 1
  upgradeable: 'yes'
  admin: '0x628c1274bab9cbf1e0423c3aea18aad7bfbf9fa7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limits of submitRounds submissions under EIP-8151 instead of reusing today's estimates.
evidence_level: bytecode
checks:
- id: delegate
  storage: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  says: the proxy runs the code at 0x0a25a733…
  for:
  - evidence-1
  - what
- id: selector
  selector: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  fn: submitRounds((uint64,uint64,bytes32)[],uint64,uint256,uint256,bytes)
  says: the code has the submitRounds entry point
  for:
  - evidence-1
  - what
- id: ec-gas
  bytecode: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature check is a STATICCALL to 0x01 that is given GAS, so no gas amount is fixed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0x37ae4d13d67e0b2e9aaf95bd159038f2b45567c84a6d311ff427e2359a4f2fd4'
  to: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  ok: true
  says: a real submission to this proxy succeeded as sent
  for:
  - action
  - evidence-2
  - evidence-3
  - what
- id: round
  logs: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  topic: '0x6f7efb5b00900843c192802a77e52da9f18fee1daa04089fc4bf159963c7968c'
  from: 26288922
  to: 26288922
  min: 1
  says: the submission recorded a round
  for:
  - what
- id: log
  logs: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  topic: '0x66d3b3a53f97d0ca9c3e3df2d021d50358ee2110678472c2dd7ebd9e2834634d'
  from: 26288922
  to: 26288922
  has: 5654b98fb9402c65abc43cd19ce6c5228c91333817460d28f3e78c9c5226429e
  says: the submission's log carries the digest 0x5654b98f…
  for:
  - evidence-2
- id: recovers
  call: '0x0000000000000000000000000000000000000001'
  data: '0x5654b98fb9402c65abc43cd19ce6c5228c91333817460d28f3e78c9c5226429e000000000000000000000000000000000000000000000000000000000000001cab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a24'
  is: '0x000000000000000000000000840128d46e23ccc5786840798a87db42461131e1'
  says: the submission's signature recovers the reporter 0x840128d4…31e1
  for:
  - evidence-2
  - what
- id: reporter
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  fn: reporter()(address)
  at: 26288921
  is: '0x840128d46e23ccc5786840798a87db42461131e1'
  says: the reporter stored before the transaction is the address the signature recovers
  for:
  - evidence-2
  - what
- id: sig-ok
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  data: '0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5a1f2581fdcb8d0104a3bd519a8ab4289fbd2b0b'
  at: 26288921
  is: 0x
  says: the submission's own calldata passes at the block before
  for:
  - evidence-2
  - what
- id: sig-bad
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  data: '0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c600000000000000000000000000000000000000000000000000000000000000413ca8c8a04c0d7430284adcd53102e5fb78fa4cdc6c6d8489895523720ea5cb8c5619583efe3bfaabb4ac1cbe786f9aef41646b6e7118c28bdf0f88b8e2982fdf1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5a1f2581fdcb8d0104a3bd519a8ab4289fbd2b0b'
  at: 26288921
  reverts: true
  says: the same call with a signature from another key over the same digest reverts
  for:
  - evidence-2
  - what
- id: rep-eoa
  code: '0x840128d46e23ccc5786840798a87db42461131e1'
  is: empty
  says: the reporter has no code, so the recovery still returns it after the change
  for:
  - justification
  - what
- id: sender-eoa
  code: '0x5a1f2581fdcb8d0104a3bd519a8ab4289fbd2b0b'
  is: empty
  says: the submission's sender has no code and sets its own gas limit
  for:
  - action
  - evidence-3
  - what
- id: state
  storage: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  slot: '0x3'
  is: '0x00000000000000000001d300840128d46e23ccc5786840798a87db42461131e1'
  says: the reporter is set and the pause byte above it is clear at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change charges 3,100 more for a cold recovery, 6,100 against 3,000
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2530b7a3g-3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-3, evidence-2 and justification: the 690 and 124,078 are not measured by any check the card
    can run - `tx` reads only the transaction''s `to` and status, and the study''s replay record holds no run of
    this transaction. The figures are right (a gas-capped eth_call at block 26,288,921 passes at 124,078 and reverts
    at 124,077, and 124,768 - 124,078 = 690), but AGENTS.md says a sentence no check can back is dropped or made
    a question; keep it a candidate or add a replay.; question 3 is answerable'
- who: reader-63, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: author a-2530b7a3g + three refuters agree: 690 gas of headroom today, about 2,410 short under the
    3,100 cold price; the bisect is a question'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the submission goes to this proxy, the reporter has no code, and a hand bisect gives 124,078 as the least limit against the 124,768 sent, 690 short of the 3,100 a cold recovery adds."
  claims: "93bd04db1c1702b22b4c842882a9f9d8fa6c49206f141340d3ec095142cc191b"
related: []
---

## What happens

This oracle records rounds; submitRounds accepts one signed by the stored reporter. The proxy's delegatecall runs the code on 63/64 of the gas left, so the sender's limit is the budget. A real submission leaves 690 gas over today's need; a cold recovery adds 3,100, so it is about 2,410 short.

## Evidence

- The [code behind this proxy](https://etherscan.io/address/0x0a25a7337fde482830ac9e14028fc50ce8623097#code) recovers the signer with a call that gets all but 1/64 of the gas left.
- [A real submission](https://etherscan.io/tx/0x37ae4d13d67e0b2e9aaf95bd159038f2b45567c84a6d311ff427e2359a4f2fd4) recovers the stored reporter; its 124,768 limit is 690 over the 124,078 a hand bisect gives at the block before.
- Its sender, [0x5a1f...2b0b](https://etherscan.io/address/0x5A1f2581FdcB8d0104a3bd519A8ab4289FBD2b0b), is an account with no code, which sets the gas limit.

## Reviewer notes

### Mechanism

The proxy delegates to 0x0a25a733…, whose code has no verified source, so this is read from the runtime bytecode. Selector 0xa653e51e (submitRounds) reaches a body that reads the reporter slot and its pause byte, then recovers the signer with a STATICCALL to 0x01 that forwards GAS (0x2e4a-0x2e60) and bubbles its failure; the recovered address must equal the stored reporter (slot 3: 0x840128d4…31e1, pause byte clear), and a valid signature from another key over the same digest reverts with error 0xc27d68ba. Transaction 0x37ae4d13… at block 26,288,922 used 122,628 gas of a 124,768 limit by its receipt; at block 26,288,921 the same calldata from the same sender passes at 124,078 and fails at 124,077, so the limit leaves 690; slot 3 at the pinned block still holds 467 above the reporter, the round this submission carried. The sender 0x5a1f…2b0b has no code and is not the reporter, so that account is cold: EIP-8151 charges 3,100 more for a cold recovery, above both 690 and 2,140. Nothing else in the call touches the reporter's account: warming it in an access list moves the requirement by exactly the 2,400 intrinsic cost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the call to the precompile is given GAS, so the sender's limit decides.
- Ruled out: the reporter having real code: its account is empty at the block, so the recovery still returns it and the fee is the issue.
- Ruled out: the reporter key's rotation before migrating: that is the rotate-signer issue on this address, a card of its own.
- Ruled out: another key's signature: a valid one over the same digest reverts.
- Ruled out: an unused or paused address: the submission succeeded and slot 3 holds the reporter with a clear pause byte.
- Ruled out: a bundled step that checks the same signer first: the calldata is one call with one signature.

### Questions

- The published replay record holds no run of 0x37ae4d13…: please add its today, eip8151 and eip8151_more_gas runs, so that the failure and the fix rest on a replay rather than on the receipt, my bisect and the code forwarding all gas.
- Who runs 0x5a1f…, the account without code that sends submitRounds and sets its limit?
- Why the least limit that passes at block 26,288,921 (124,078) is 1,450 above the receipt's 122,628; a second submission shows the same offset and I did not settle it.
- The exact margin is a hand bisect (124,078 passes, 124,077 reverts at block 26,288,921): no published run measures it, and a replay would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
