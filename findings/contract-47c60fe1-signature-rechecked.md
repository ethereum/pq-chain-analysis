---
id: contract-47c60fe1-signature-rechecked
format: 2
title: Proofs against a producer fail once its account takes real code
status: confirmed
severity: LOW
justification: A producer whose account takes real code escapes the proof; the admin's key can announce an upgrade.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x47c60fe101573066b6850c043c7eb9eba2c00f77"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x47c60fe101573066b6850c043c7eb9eba2c00f77#code
  proxy_of: "0x3470028b5bc9b3f59628f592f15754f891b63b5c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the proof check to verify producers through ERC-1271 when their account has real code, while its settings return zero.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x47c60fe101573066b6850c043c7eb9eba2c00f77'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003470028b5bc9b3f59628f592f15754f891b63b5c'
  says: the proxy's EIP-1967 slot names the implementation 0x3470028b
  for: [what]
- id: recover
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '60015afa156104dc575f5190610e7b6001600160a01b0383161515610c5b56'
  says: the code calls the ecrecover precompile with all its gas and tests whether the result is zero
  for: [what, evidence-1, justification]
- id: bad-signature
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '7450726f6f66733a20626164207369676e617475726560581b'
  says: "that rejection reads \"Proofs: bad signature\""
  for: [what, evidence-1]
- id: two-outputs
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '5b161491826106b8575b50816106aa575b508061069c575b1561064b57'
  says: three conditions must all hold, else a jump to the revert at 0x64b
  for: [what, justification, notes]
- id: outputs-same-input
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '5b90506064850135145f61031b56'
  says: one condition is that the two outputs' calldata words at +0x64 are equal
  for: [what, justification, notes]
- id: outputs-differ
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '5b50608484013583141561032256'
  says: another is that the two outputs' calldata words at +0x84 differ
  for: [what, justification, notes]
- id: outputs-revert
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '50726f6f66733a206e6f742074776f206f757470757473206f66206f6e652069'
  says: 'the revert at 0x64b reads "Proofs: not two outputs of one i[nput]"'
  for: [what, justification, notes]
- id: same-signer
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '5b6001600160a01b03868116911603610a5a57'
  says: two recovered addresses are subtracted and a difference jumps to a revert, so the two must be equal
  for: [what, evidence-2]
- id: one-producer
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '50726f6f66733a206e6f74206f6e652070726f6475636572'
  says: "that revert reads \"Proofs: not one producer\""
  for: [what, evidence-2]
- id: opening
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '01356001600160a01b038116908190036104e7576001600160a01b0389161491826107af575b50501561075f57'
  says: on the opening path a recovered address is compared for equality with an address word read from the call data
  for: [what, evidence-2]
- id: opening-text
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '50726f6f66733a206e6f74207468652070726f64756365722773206f70656e69'
  says: "failing that comparison reverts with \"Proofs: not the producer's opening\""
  for: [what, evidence-2]
- id: report
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '63e57d605160e01b855260018060a01b03169c8d60048601521660248401523360448401525af1'
  says: the code makes a CALL to function 0xe57d6051 with an address, a 64-bit value and CALLER as its arguments
  for: [what]
- id: no-1271
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '1626ba7e'
  absent: true
  says: no ERC-1271 selector appears
  for: [what, evidence-2, action]
- id: no-1271-shift
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '630b135d3f60e11b'
  absent: true
  says: nor is that selector built by a shift
  for: [what, evidence-2, action]
- id: config-read
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '63daddb17960e01b81526020816004817f000000000000000000000000e3b72ff4f16a20c881e6365524168f8fc137dea96001600160a01b03165afa'
  says: the code staticcalls function 0xdaddb179 on 0xe3b72ff4, the settings contract
  for: [what, evidence-3]
- id: settled
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '634c18768d60e01b84521660048301525afa9081156104dc57'
  says: the code staticcalls function 0x4c18768d and tests whether the call succeeded
  for: [what]
- id: opening-verify
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '63f6da23c160e01b'
  says: the opening path builds a call to function 0xf6da23c1
  for: [what]
- id: config-zero
  call: '0xe3b72ff4f16a20c881e6365524168f8fc137dea9'
  data: '0xdaddb179'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the settings contract returns the zero address for 0xdaddb179
  for: [what, evidence-3]
- id: config-zero-2
  call: '0xe3b72ff4f16a20c881e6365524168f8fc137dea9'
  data: '0x47dd63f5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the settings contract also returns zero for 0x47dd63f5
  for: [notes]
- id: x-chain
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '6347dd63f560e01b815292839182905afa9081156104dc576004916020915f9161051a575b506040516306fde13b60e21b815292839182906001600160a01b03165afa9081156104dc575f916104eb57'
  says: it staticcalls 0x47dd63f5, jumps to decode (0x051a), then staticcalls 0x1bf784ec on a 160-bit address and jumps to decode (0x04eb)
  for: [notes, action]
- id: x-decode
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '5b61050d915060203d602011610513575b6105058183610ae8565b810190610b1d565b5f6103c7565b503d6104fb565b6105319150823d8411610513576105058183610ae8565b5f61039b56'
  says: both decodes run the decoder at 0x0b1d, then resume at 0x03c7 and 0x039b
  for: [notes, action]
- id: short-answer
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '5b908160209103126104e757516001600160a01b03811681036104e7579056'
  says: the decoder at 0x0b1d reverts unless at least 32 bytes come back holding an address
  for: [notes, action]
- id: zero-no-code
  code: '0x0000000000000000000000000000000000000000'
  is: empty
  says: the zero address has no code
  for: [notes, action]
- id: size-test
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '6001600160a01b03166103da82610b5f565b95813b156104e7576001600160401b0360645f9283604051958694859363e57d605160e01b'
  says: an address word gets EXTCODESIZE ISZERO and a jump to a revert, then the call to 0xe57d6051 is built
  for: [notes]
- id: admin
  storage: '0x47c60fe101573066b6850c043c7eb9eba2c00f77'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the proxy's EIP-1967 admin slot names 0x4841eb2b
  for: [justification, action]
- id: key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: the admin contract's key is 0x594aa03b
  for: [justification, action]
- id: key-eoa
  code: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: empty
  says: that key has no code
  for: [justification]
- id: announce-key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000047c60fe101573066b6850c043c7eb9eba2c00f7700000000000000000000000000000000000000000000000000000000000000010000000000000000000000003470028b5bc9b3f59628f592f15754f891b63b5c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: '0xb02851baff1890a0d627f08e4b06ded43ad9e6ff0e601c1e8d1fa655219599ca'
  says: the key can announce an upgrade of this proxy (announce, 0xecec5a55)
  for: [justification, action]
- id: announce-other
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000047c60fe101573066b6850c043c7eb9eba2c00f7700000000000000000000000000000000000000000000000000000000000000010000000000000000000000003470028b5bc9b3f59628f592f15754f891b63b5c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1e629b72'
  says: the same call from 0x…dead reverts with 0x1e629b72
  for: [justification]
- id: delay
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: DELAY()(uint256)
  is: 43200
  says: the admin contract's DELAY() is 43200 seconds (12 hours)
  for: [notes]
- id: upgrade-call
  bytecode: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  has: '278f7943'
  says: the admin contract builds the proxy's upgradeToAndCall selector (0x278f7943 shifted left by one bit)
  for: [justification, notes]
- id: not-ended
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: ended()(bool)
  is: false
  says: the admin contract's ended() returns false
  for: [justification]
- id: settings-setup
  call: '0xe3b72ff4f16a20c881e6365524168f8fc137dea9'
  fn: setup()(address)
  is: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  says: the settings contract names 0x14f63914 as its setup contract
  for: [what, notes]
- id: wire-stranger
  call: '0xe3b72ff4f16a20c881e6365524168f8fc137dea9'
  data: '0x23fc7923000000000000000000000000656b9c47e896a4b615b6a766e317fa72c6396b1000000000000000000000000065d74f0cd185658817212125964ada48bad9d35600000000000000000000000077ecf412a27c1f0eebc4b83dd16848fdf675dbc7000000000000000000000000691b92477336d08a7d73c8fbb3f1cc35aaa58b69'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Dealing: not setup'
  says: 'the settings contract''s 0x23fc7923 (wire) reverts "Dealing: not setup" when 0x…dead calls it'
  for: [notes]
- id: wire-setup
  call: '0xe3b72ff4f16a20c881e6365524168f8fc137dea9'
  data: '0x23fc7923000000000000000000000000656b9c47e896a4b615b6a766e317fa72c6396b1000000000000000000000000065d74f0cd185658817212125964ada48bad9d35600000000000000000000000077ecf412a27c1f0eebc4b83dd16848fdf675dbc7000000000000000000000000691b92477336d08a7d73c8fbb3f1cc35aaa58b69'
  from: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  is: '0x'
  says: the same call from the setup contract succeeds
  for: [what, notes]
- id: setup-open
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  fn: locked()(bool)
  is: false
  says: the setup contract is not locked
  for: [what, notes]
- id: setup-owner
  storage: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  slot: '0x0'
  is: '0x000000000000000000000000cf1959eb8c004c30e4636b05a6dd741f6109f617'
  says: the setup contract's owner is 0xcf1959eb
  for: [notes]
- id: setup-owner-live
  nonce: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  min: 1
  says: that owner has sent transactions
  for: [notes]
- id: add-part
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  data: '0xe0c35dcf000000000000000000000000e3b72ff4f16a20c881e6365524168f8fc137dea9'
  from: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  is: '0x'
  says: the owner can register the settings contract as a part of the setup
  for: [what, notes]
- id: forward-unregistered
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  data: '0x44b3d8c8000000000000000000000000e3b72ff4f16a20c881e6365524168f8fc137dea90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000008423fc7923000000000000000000000000656b9c47e896a4b615b6a766e317fa72c6396b1000000000000000000000000065d74f0cd185658817212125964ada48bad9d35600000000000000000000000077ecf412a27c1f0eebc4b83dd16848fdf675dbc7000000000000000000000000691b92477336d08a7d73c8fbb3f1cc35aaa58b6900000000000000000000000000000000000000000000000000000000'
  from: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  reverts_with: 'DineSetup: not a part'
  says: 'the setup contract refuses to forward wire to the settings contract with "DineSetup: not a part"'
  for: [notes]
- id: add-part-other
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  data: '0xe0c35dcf000000000000000000000000e3b72ff4f16a20c881e6365524168f8fc137dea9'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'DineSetup: not owner'
  says: '0x…dead cannot register it ("DineSetup: not owner")'
  for: [notes]
- id: twin-code
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '7f000000000000000000000000ffd198169fc28a24ede6f82e004377f1a0270946'
  says: the code of 0x2d5b1737 pushes the address 0xffd19816
  for: [notes]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a271b9-5410-776f-b05e-53c3a9be1f92, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recover, same-signer and opening checks show ecrecover-only proofs with no ERC-1271; config-zero and the setup checks show it unwired but reopenable by the live setup owner"
  claims: "5aea31e4252bbf814aca707d737517d193b31a5adc269b2907f112e5ee162dcd"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (all gas), same-signer, opening, report (CALLER beside producer) and no-1271 back the vouch clause; two-outputs, x-chain, short-answer and setup checks back the rest"
  claims: "918b30ad7c156531442265179289f33796b5f83a4647651e54ad4532027bf23c"
related: []
---

## What happens

A proof of two differing outputs of one input recovers the producer's signatures by ecrecover; with real code there, it reverts. Settings read zero, still wireable. Neither amended rule helps: only the producer's own code could vouch, which the claimant cannot force; warming only lowers the price.

## Evidence

- [The implementation](https://etherscan.io/address/0x3470028b5bc9b3f59628f592f15754f891b63b5c#code) recovers each signer with ecrecover and rejects a zero result.
- [The same code](https://etherscan.io/address/0x3470028b5bc9b3f59628f592f15754f891b63b5c#code) needs both signers to be one address, or one to match the opening's producer; it has no ERC-1271 call.
- [The settings contract](https://etherscan.io/address/0xe3b72ff4f16a20c881e6365524168f8fc137dea9#code) returns the zero address for 0xdaddb179, a getter the proof code staticcalls.

## Reviewer notes

### Mechanism

The proxy 0x47c60fe1's EIP-1967 slots name the implementation 0x3470028b and the admin 0x4841eb2b. The implementation staticcalls 0xdaddb179 on the settings contract 0xe3b72ff4 and calls the ecrecover precompile with all its gas, rejecting a zero result with "Proofs: bad signature"; no ERC-1271 selector appears in it, plain or built by a shift. On the opening path a recovered address is compared with an address word from the call data, failing with "Proofs: not the producer's opening", and the code builds a call to 0xf6da23c1. Otherwise two recovered addresses must be equal, failing with "Proofs: not one producer"; the two outputs must share the calldata word at +0x64 and differ in the word at +0x84, else "Proofs: not two outputs of one input" (two-outputs, outputs-same-input, outputs-differ). The code also staticcalls 0x4c18768d and makes a CALL to 0xe57d6051 with an address, a 64-bit value and CALLER. The revert texts call the signer a producer; the caller is passed on beside it. The code also staticcalls 0x47dd63f5, then 0x1bf784ec on the address returned; each answer goes through a decoder that reverts unless 32 bytes holding an address come back, and the zero address has no code, so a zero answer for 0x47dd63f5 stops the proof. The 0xe57d6051 target passes an EXTCODESIZE test first. Under EIP-8151 a producer with real code recovers nothing and the proof reverts.

### Checks

- Reopening (rule 7): the settings contract names 0x14f63914 as its setup contract; its wire (0x23fc7923) reverts "Dealing: not setup" for 0x…dead and succeeds from 0x14f63914, which is not locked. Its slot-0 owner 0xcf1959eb has sent transactions and can register the settings contract as a part (0xe0c35dcf), which 0x…dead cannot; forwarding wire through 0x44b3d8c8 reverts "DineSetup: not a part" until then. With 0x47dd63f5 answering zero the proof stops (see Mechanism), so the path is dormant, not closed.
- Settings contract 0xe3b72ff4 returns zero for 0xdaddb179 and 0x47dd63f5.

### History

- 2026-12-11: judged for task #561, row 475.
- 2026-12-11: read by skylenet:T-01a26390-8a69-7278-8f05-5758cc02d373 (task #1706); stays a candidate.
- 2026-12-13: checked by skylenet:T-01a271b9-5410-776f-b05e-53c3a9be1f92 (task #2432); confirmed.
- 2026-12-18: #3537: added the amended-text sentence.
