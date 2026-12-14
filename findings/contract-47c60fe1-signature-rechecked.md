---
id: contract-47c60fe1-signature-rechecked
format: 2
title: Proofs against a producer fail once its account takes real code
status: confirmed
severity: LOW
justification: A producer whose account takes real code escapes the proof; the admin's key can upgrade the contract.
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
action: Upgrade the proof check to verify producers through ERC-1271 when their account has real code, before the contracts go live.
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
  says: the code calls the ecrecover precompile with all its gas and rejects a result only when the address is zero
  for: [what, evidence-1, justification]
- id: bad-signature
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '7450726f6f66733a20626164207369676e617475726560581b'
  says: "that rejection reads \"Proofs: bad signature\""
  for: [what, evidence-1]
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
  says: the code staticcalls function 0xdaddb179 on 0xe3b72ff4, the settings contract, before it recovers a signer
  for: [what, evidence-3]
- id: settled
  bytecode: '0x3470028b5bc9b3f59628f592f15754f891b63b5c'
  has: '634c18768d60e01b84521660048301525afa9081156104dc57'
  says: the proof path then staticcalls settledAt(uint256) (0x4c18768d) and reverts if the call fails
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
  says: and for 0x47dd63f5, the other getter the proof path calls
  for: [notes]
- id: admin
  storage: '0x47c60fe101573066b6850c043c7eb9eba2c00f77'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the proxy's admin slot names 0x4841eb2b, which can upgrade it
  for: [justification, action]
- id: key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: the admin contract's key is 0x594aa03b, an account that has sent no transaction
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
  says: any other caller is refused with NotKey()
  for: [justification]
- id: delay
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: DELAY()(uint256)
  is: 43200
  says: an announced upgrade waits 12 hours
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
  says: the admin contract's upgrade right has not ended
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
  says: the settings contract's wire function refuses any caller but the setup contract
  for: [notes]
- id: wire-setup
  call: '0xe3b72ff4f16a20c881e6365524168f8fc137dea9'
  data: '0x23fc7923000000000000000000000000656b9c47e896a4b615b6a766e317fa72c6396b1000000000000000000000000065d74f0cd185658817212125964ada48bad9d35600000000000000000000000077ecf412a27c1f0eebc4b83dd16848fdf675dbc7000000000000000000000000691b92477336d08a7d73c8fbb3f1cc35aaa58b69'
  from: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  is: '0x'
  says: the setup contract can still wire it, here with the addresses its twin settings contract holds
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
  says: the setup forwards a call such as wire only to a registered part, which the settings contract is not yet
  for: [notes]
- id: add-part-other
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  data: '0xe0c35dcf000000000000000000000000e3b72ff4f16a20c881e6365524168f8fc137dea9'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'DineSetup: not owner'
  says: nobody else can register it
  for: [notes]
- id: twin-code
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '7f000000000000000000000000ffd198169fc28a24ede6f82e004377f1a0270946'
  says: the twin proof contract's code differs only in its settings address, 0xffd19816 instead of 0xe3b72ff4
  for: [notes]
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
related: []
---

## What happens

A proof function recovers the signer of two signed outputs, or of an output and its producer's opening, with ecrecover. It takes any non-zero result, requires a match, then calls another contract with that address. Dormant: its settings contract is unwired, but its setup's owner can still wire it.

## Evidence

- [The implementation](https://etherscan.io/address/0x3470028b5bc9b3f59628f592f15754f891b63b5c#code) recovers each signer with ecrecover and rejects only a zero result.
- [The same code](https://etherscan.io/address/0x3470028b5bc9b3f59628f592f15754f891b63b5c#code) needs both signers to be one address, or one to match the opening's producer; it has no ERC-1271 call.
- [The settings contract](https://etherscan.io/address/0xe3b72ff4f16a20c881e6365524168f8fc137dea9#code) returns the zero address for the getter the proof code calls first.

## Reviewer notes

### Mechanism

The proxy 0x47c60fe1 (transparent proxy, admin 0x4841eb2b fixed in its code) delegatecalls 0x3470028b. The one state-changing entry, 0x4e8ea331, takes three calldata structs. For a signed output the code hashes abi.encode(tag 0xd5500918, chain id, the address the settings contract returns for 0xdaddb179, the output's fields), wraps it as an EIP-191 message hash and calls ecrecover (precompile 1, all gas, no code-size test, no ERC-1271), requiring a 65-byte signature and a non-zero result. If the record at offset 0xc0 of the third struct has kind byte 2 (opening path), the recovered address must equal that record's address word and a staticcall of 0xf6da23c1 on the settings address must return true. Otherwise the second output is recovered the same way and must give the same address. Both paths then require the outputs to share id and input words but differ in the word at +0x80, staticcall settledAt(uint256) on the settings address, and CALL 0xe57d6051(recovered address, a 64-bit field of the first output, caller) on an address got from 0x47dd63f5 on the settings contract and then 0x1bf784ec, after an extcodesize test. The recovered address is the accused producer's key; the claimant is msg.sender. Under EIP-8151 a producer with real code recovers nothing and the proof reverts.

### Checks

- Block 26,590,000; row 475 of task #561.
- Read from the bytecode, then replayed locally with mock settings contracts: two outputs of one id signed by one key reach the CALL; a zero settings answer reverts both paths.
- Reopening (rule 7): the settings contract's wire(0x23fc7923) answers only its setup contract 0x14f63914 (DineSetup, admin 0x4841eb2b), which is not locked; its owner 0xcf1959eb, a live account, can addPart this settings contract and then forward wire through 0x44b3d8c8. So the path is dormant, not closed.
- Settings contract 0xe3b72ff4 is another proxy of the same code (implementation 0xe5a2ced4) with storage slots 0 to 4 empty: unwired. Both proof paths call the settings address and decode a 32-byte answer, so with the zero address they revert.
- Callee: 0x47dd63f5 also gives zero, so no callee of 0xe57d6051 is set yet. Whose: empty at $0. Impact: liveness, as on the twin 0x65550a87's card.

### History

- 2026-12-11: judged from the runtime bytecode at block 26,590,000 and replayed locally (task #561, row 475): signer role is the accused producer; recovery is only required to be non-zero; compared with the other output's signer or the opening's address word.
- 2026-12-11: read by skylenet:T-01a26390-8a69-7278-8f05-5758cc02d373 (task #1706): dormant, reopenable by the setup owner; the project question dropped (no team named); the callee question narrowed; stays a candidate.
- 2026-12-13: checked by skylenet:T-01a271b9-5410-776f-b05e-53c3a9be1f92 (task #2432): facts re-read; callee question closed; LOW kept; confirmed.
