---
id: contract-67cac8b7-fixed-signer
format: 2
title: 'Weighted multisig: fixed owners, funds lock if enough of them get real code'
status: candidate
severity: INFORMATIONAL
justification: Works until owners move to real code; owners are fixed, so losing enough signing weight locks funds.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67cac8b75357e944d893d426d349f64013ddba76'
  code: decompiled
  code_url: code/0x2292f359a7f12f381115525c993737376254f796b80aca2fec58a64a8c83d5b6.sol
  copies: 2
  family: 6ffdfcead3bc1a0c8da82f1c4a8fe8de
value:
  usd: 927
  basis: held
activity:
  txs_90d: 1480
impact: funds-locked
action: 'Owners: move the funds to a wallet with replaceable owners before owner 0x924c…2b2d, or both other owners,
  move their accounts to real code.'
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x67cac8b75357e944d893d426d349f64013ddba76'
  has: 6080604052600436106100a05760003560e01c806396c82e571161006457806396c82e5714610205578063a0e67e2b14610230578063a7cac8461461025b578063abde249a14610298578063affed0e0146102d5578063e75235b814610300576100f5565b8063025e7c27146100fa5780632f54bf6e146101375780633aecd0e31461017457806342cde4e8146101b157806384d2176c146101dc576100f5565b
  says: 'the dispatcher lists eleven functions: execute plus views; none sets owners, weights or the threshold'
  for:
  - justification
  - what
- id: notowner
  bytecode: '0x67cac8b75357e944d893d426d349f64013ddba76'
  has: 6e6f74206f776e6572
  says: execute reverts 'not owner' unless the caller is an owner
  for:
  - what
- id: invalid
  bytecode: '0x67cac8b75357e944d893d426d349f64013ddba76'
  has: 496e76616c6964207369676e6572
  says: a recovered address that is not an owner reverts 'Invalid signer'
  for:
  - notes
- id: weightadd
  bytecode: '0x67cac8b75357e944d893d426d349f64013ddba76'
  has: '6000205483610883919061'
  says: each recovered signer's weight is read from the weights mapping and added to the running sum
  for:
  - justification
  - what
- id: thresholdcmp
  bytecode: '0x67cac8b75357e944d893d426d349f64013ddba76'
  has: 506004548110156108df57
  says: the sum is compared with the threshold in slot 4
  for:
  - what
- id: owners
  call: '0x67cac8b75357e944d893d426d349f64013ddba76'
  data: '0xa0e67e2b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000924c7387c0dabe05dfd644be2c0586d961701b2d000000000000000000000000ce37e8fb5698f9ca2474e8630bb265434b7907a2000000000000000000000000d3c0d33895fffb4519b220b57a0ee004a4daa78b'
  says: the wallet has three owners
  for:
  - action
  - what
- id: thresh
  storage: '0x67cac8b75357e944d893d426d349f64013ddba76'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the threshold is 3
  for:
  - action
  - justification
  - what
- id: w0
  storage: '0x67cac8b75357e944d893d426d349f64013ddba76'
  slot: '0xe34dabfaae9285a65c95e9baa1498c6485ea2ecd267e87785bccee5a8f5a23ae'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: owner 0x924c weighs 2
  for:
  - action
  - what
- id: w1
  storage: '0x67cac8b75357e944d893d426d349f64013ddba76'
  slot: '0x3aed8be38aed61fe2b199a5dda47e5071e68928c398247747e32c042e2a0db8b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0xce37 weighs 1
  for:
  - action
  - what
- id: w2
  storage: '0x67cac8b75357e944d893d426d349f64013ddba76'
  slot: '0x93b3316373f8fb4416a9e022d75009adaef1226d74ca7e668aa91e21754cb9c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0xd3c0 weighs 1
  for:
  - action
  - what
- id: c0
  code: '0x924c7387c0dabe05dfd644be2c0586d961701b2d'
  is: empty
  says: owner 0x924c has no code
  for:
  - evidence-2
- id: c1
  code: '0xce37e8fb5698f9ca2474e8630bb265434b7907a2'
  is: empty
  says: owner 0xce37 has no code
  for:
  - evidence-2
- id: c2
  code: '0xd3c0d33895fffb4519b220b57a0ee004a4daa78b'
  is: empty
  says: owner 0xd3c0 has no code
  for:
  - evidence-2
- id: n0
  nonce: '0x924c7387c0dabe05dfd644be2c0586d961701b2d'
  is: 6083
  says: owner 0x924c has sent 6,083 transactions
  for:
  - evidence-2
  - justification
- id: n1
  nonce: '0xce37e8fb5698f9ca2474e8630bb265434b7907a2'
  is: 229
  says: owner 0xce37 has sent 229 transactions
  for:
  - justification
- id: n2
  nonce: '0xd3c0d33895fffb4519b220b57a0ee004a4daa78b'
  is: 0
  says: owner 0xd3c0 signs but has never sent a transaction
  for:
  - justification
- id: tx
  tx: '0x000ab01904fef9623a27be6930e6142ae1cf5567489382a5543cfe811de5c611'
  to: '0x67cac8b75357e944d893d426d349f64013ddba76'
  ok: true
  says: a real execute call to this wallet succeeded
  for:
  - evidence-1
- id: tx2
  tx: '0x96412a1bbe14f0b5c2f241df4ea2ab35153a0a62efb9057c15e6014ac4788f92'
  to: '0x67cac8b75357e944d893d426d349f64013ddba76'
  ok: true
  says: another recent execute call succeeded
  for:
  - evidence-2
- id: replaycode
  replay: '0x000ab01904fef9623a27be6930e6142ae1cf5567489382a5543cfe811de5c611'
  run: eip8151_signer_code
  ok: false
  says: with real code at co-signer 0xd3c0 the transfer reverts
  for:
  - evidence-1
  - what
- id: replaydeleg
  replay: '0x000ab01904fef9623a27be6930e6142ae1cf5567489382a5543cfe811de5c611'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the co-signer it still passes
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-67cac8b7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified weighted multisig (owners weighted 2/1/1, threshold 3, no setter): only recovered
    signers add weight, never the caller; a real replay reverts under EIP-8151 once a signer has code and passes
    with a delegation. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose and an owner sends: execute (0x84d2176c, code/0x2292f359a7f12f381115525c993737376254f796b80aca2fec58a64a8c83d5b6.sol:82) requires the caller to be an owner (:103) and adds the weight of each recovered owner signature up to the threshold (:116, :132); the owners' wallets vouch, called first in the sending owner's transaction; destinations and amounts are arguments (:105-106)."
related: []
---

## What happens

This wallet pays out when an owner calls it with ECDSA signatures of owners whose weights reach 3; the three fixed owners weigh 2, 1 and 1. An owner with real code no longer adds weight; an EIP-7702 delegation keeps working. If the weight-2 owner or both others take real code, the funds lock.

## Evidence

- [A real transfer](https://etherscan.io/tx/0x000ab01904fef9623a27be6930e6142ae1cf5567489382a5543cfe811de5c611) passes today and reverts on the fork once co-signer 0xd3c0…a78b has real code.
- [The wallet](https://etherscan.io/address/0x67cac8b75357e944d893d426d349f64013ddba76#code) is in use: owner 0x924c…2b2d has sent 6,083 transactions; no owner has code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly with the decompiler as a lead. execute (selector 0x84d2176c) requires isOwner[msg.sender] ('not owner'), at least one signature, then for each signature recovers the signer with the precompile (STATICCALL forwarding all gas), requires it to be an owner ('Invalid signer') and not a duplicate, and adds weights[signer] (mapping at slot 1) to a sum that starts at zero; weight comes only from signatures in the array, so a caller counts its own weight only by also signing (as the real transactions do: owner 0x924c calls with two signatures). The sum must reach the threshold in slot 4 (3). Owners are slot 0's array (3 entries), weights 2/1/1, total weight 4 (slot 3). The only SSTORE in the runtime increments the nonce (slot 5); no function writes owners, weights or the threshold, and there is no proxy or delegatecall. So once enough of the signing owners have real code that the remaining signers' weights cannot reach 3, execute reverts for everyone: concretely if owner 0x924c (weight 2) has real code, the other two together reach only 2; if both weight-1 owners have real code, 0x924c alone reaches only 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas to the precompile: the recovery STATICCALL forwards GAS; the eip8151 replay passes.
- Ruled out: a direct-call path for an owner: the caller must be an owner, but that address check alone adds no weight; only signatures recovered from the array do, so an owner with real code must still sign to count.
- Ruled out: an ERC-1271 path: no 0x1626ba7e or 0x20c13b0b selector in the dispatcher.
- Ruled out: owners already with code: all three owner accounts are empty at the block.
- Ruled out: a fault that someone can use today: not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
