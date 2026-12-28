---
id: contract-f0ca5b85-fixed-signer
format: 2
title: Anyone can pass this contract's owner check once the owner's account has code
status: candidate
severity: INFORMATIONAL
justification: An empty recovery matches the empty owner, so any caller passes; the caller, not the owner, sends, so no vouch
  helps.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  code: bytecode
  code_url: https://etherscan.io/address/0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: Withdraw the ETH with the owner's signature before the owner's account takes real code; neither a vouch nor
  a warm signer prevents it after.
evidence_level: bytecode
checks:
- id: owner
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: owner() returns 0x3ef4…f0fd, the key every signed path is matched with
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner's account has no code today
  for:
  - what
- id: owner-live
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  min: 3700
  says: the owner's account has sent at least 3,700 transactions, so its key is live
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  is: 150000000
  says: the contract holds 150,000,000 wei
  for:
  - what
- id: slot0
  storage: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  slot: 0
  is: 27
  says: slot 0 holds v = 27 of the stored owner signature
  for:
  - what
- id: slot1
  storage: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  slot: 1
  is: '0x4f1b0fc51d06a7e9465be1161365b91e54a63bdec344e00951b1bb4b775439b7'
  says: slot 1 holds the s value of the stored owner signature
  for:
  - what
- id: slot2
  storage: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  slot: 2
  is: '0x39b6f361754d21125ba1e79b7208ba9f33caf42d6575262b324eaba21cf463f9'
  says: slot 2 holds the r value of the stored owner signature
  for:
  - what
- id: derive
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  fn: owner()(address)
  is: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x7954a79a6d7c0c1397612dcec7075566dec87056f7b30e1de2fc767e465a89f4'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x260a6206599bb289e7352076d2a2cd5abed83713413cc6c072eac5f416730ea6'
  says: 'with slots 0 to 2 set to another key''s signature, owner() returns that key: the owner is recovered from
    storage'
  for:
  - evidence-1
  - what
- id: derive-code
  bytecode: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  has: 7fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14
  says: owner() recovers the signer of this constant hash from the stored signature
  for:
  - evidence-1
  - what
- id: sweep-ok
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  data: '0x56c91c6f00562c287b75e9320b45e8c3aa3045d55d5488371e182a6eab28fedc1e3319845292f7353bc753ac41b20d31039618b1538250dc6738dd0740544288824f9af6000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  override:
    '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x7954a79a6d7c0c1397612dcec7075566dec87056f7b30e1de2fc767e465a89f4'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x260a6206599bb289e7352076d2a2cd5abed83713413cc6c072eac5f416730ea6'
  says: with the owner set to a test key, a withdrawal signed by that key and naming the caller succeeds
  for:
  - action
  - evidence-1
  - what
- id: whole-balance
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  data: '0x56c91c6f00562c287b75e9320b45e8c3aa3045d55d5488371e182a6eab28fedc1e3319845292f7353bc753ac41b20d31039618b1538250dc6738dd0740544288824f9af6000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  override:
    '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x7954a79a6d7c0c1397612dcec7075566dec87056f7b30e1de2fc767e465a89f4'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x260a6206599bb289e7352076d2a2cd5abed83713413cc6c072eac5f416730ea6'
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x346308f0d18014600d575f5ffd5b00'
  says: 'the owner receives exactly 150,000,000 wei: its stub code reverts for any other amount'
  for:
  - what
- id: owner-must-take
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  data: '0x56c91c6f00562c287b75e9320b45e8c3aa3045d55d5488371e182a6eab28fedc1e3319845292f7353bc753ac41b20d31039618b1538250dc6738dd0740544288824f9af6000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts: true
  override:
    '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x7954a79a6d7c0c1397612dcec7075566dec87056f7b30e1de2fc767e465a89f4'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x260a6206599bb289e7352076d2a2cd5abed83713413cc6c072eac5f416730ea6'
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x346308f0d18114600d575f5ffd5b00'
  says: if the owner does not accept the payment, the withdrawal reverts
  for:
  - notes
- id: sweep-code
  bytecode: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  has: 6103a961073c565b47905af1
  says: after the check the code calls owner() and sends it its whole balance (SELFBALANCE, CALL)
  for:
  - action
  - evidence-1
  - what
  - whose
- id: sweep-real
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  data: '0x56c91c6f00562c287b75e9320b45e8c3aa3045d55d5488371e182a6eab28fedc1e3319845292f7353bc753ac41b20d31039618b1538250dc6738dd0740544288824f9af6000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x5cd5d233'
  says: the same signed withdrawal reverts against the real owner key
  for:
  - evidence-1
  - what
- id: caller
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  data: '0x56c91c6f00562c287b75e9320b45e8c3aa3045d55d5488371e182a6eab28fedc1e3319845292f7353bc753ac41b20d31039618b1538250dc6738dd0740544288824f9af6000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x3cb9597b'
  override:
    '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x7954a79a6d7c0c1397612dcec7075566dec87056f7b30e1de2fc767e465a89f4'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x260a6206599bb289e7352076d2a2cd5abed83713413cc6c072eac5f416730ea6'
  says: a valid owner signature sent by another caller than the one it names reverts
  for:
  - what
- id: direct-owner
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000090000000000000000000000003ef438c34ce51a697a24247fe033c4562c94f0fd'
  from: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  reverts_with: '0x5cd5d233'
  says: 'the owner itself calling with a junk signature is refused: even the owner must sign'
  for:
  - notes
- id: migrated-owner
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  override:
    '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: when the stored signature recovers nothing, as for an owner with real code, owner() is zero
  for:
  - evidence-2
  - justification
  - what
- id: migrated-sweep
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  data: '0x56c91c6f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  override:
    '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: in that state a withdrawal with a junk signature from any caller succeeds
  for:
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - action
  - justification
  - what
- id: no-transfer-owner
  selector: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - action
  - justification
  - what
- id: no-set-owner
  selector: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  fn: setOwner(address)
  absent: true
  says: the code has no setOwner function
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
  - what
- id: owner-cmp
  bytecode: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  has: 60015afa156103e5575f5173ffffffffffffffffffffffffffffffffffffffff806108d561073c56
  says: the signed fallback compares the ecrecover result with owner() and asks no contract
  for:
  - notes
- id: fallback
  bytecode: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  has: '506107363661079356'
  says: calldata of 0x75 bytes or more matching no function goes to the owner-signature check
  for:
  - notes
- id: all-gas
  bytecode: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  has: 60015afa
  says: recoveries call the precompile with all remaining gas (PUSH1 1 GAS STATICCALL)
  for:
  - notes
- id: migrated-other-key
  call: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  data: '0x56c91c6f00562c287b75e9320b45e8c3aa3045d55d5488371e182a6eab28fedc1e3319845292f7353bc753ac41b20d31039618b1538250dc6738dd0740544288824f9af6000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x5cd5d233'
  override:
    '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'in that state a valid signature from another key still fails: only a signature that recovers nothing passes'
  for:
  - notes
- id: batch-call
  bytecode: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  has: 82873560601c5af1
  says: the signed fallback calls a target read from calldata
  for:
  - notes
- id: batch-zero-value
  bytecode: '0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77'
  has: 5f806001976106f497
  says: the zero that the fallback's CALL takes as its value is pushed here
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0ca5b85, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer, PQ-17 INFORMATIONAL: the owner comes from a stored signature nothing can
    change and no direct path skips it; refuter agrees, and its checks answer the fallback question (zero-value
    calls only).'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sweep-ok runs the signed withdrawal at the block's state; owner() recovers from slots 0-2, only SSTOREs are to the used-salt mapping (slot 3), and migrated-sweep shows the fail-open"
  claims: "d1dc7aba67d5cd1d235fa986ca7bf079ce2a23911e7bded49d33f701793b0311"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: derive, sweep-ok and sweep-code show owner() recovered from slots 0-2 and paid on its signature; migrated-owner and migrated-sweep show the fail-open; PQ-17 'Not covered' fits third-party"
  claims: "0f77af50db7f6c20b92e4f3c389ea4eda471123fb744816c63371971efdec4b4"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Part B holds: ETH leaves only by the withdrawal to owner() (sweep-code; fallback calls carry zero value), so the 150,000,000 wei is the owner's own; junk-signature pass is run."
  claims: "3f2126f6c6ee6680789922ea197f0c14bd0b640fac884373b2601df0d065c50c"
related: []
---

## What happens

It pays all its ETH to its owner on the owner's signature, read from a stored signature. If the owner's account has code, both recoveries return empty and match, so a junk signature passes; the caller sends and skips the vouch; warming changes nothing. The ETH is the owner's own.

## Evidence

- The [deployed code](https://etherscan.io/address/0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77#code) recovers its owner from a signature kept in storage and pays out only to a withdrawal whose signature recovers to that owner.
- Simulated with that stored signature unrecoverable, as for an owner with real code, a junk-signed withdrawal from any caller succeeds ([code](https://etherscan.io/address/0xf0ca5b85fcfb6b06c9c02f7b1a5b84550956ab77#code)).

## Reviewer notes

### Mechanism

owner() calls ecrecover on a constant hash with v, s and r read from slots 0, 1 and 2, and returns 0x3ef4…f0fd. Selector 0x56c91c6f takes r, s, v, a salt and an address that must be the caller; it hashes chain id, this address, the caller, the salt and 0x77, recovers the EIP-191 signer with all remaining gas, compares it with owner() and sends the whole balance to owner(). Calldata of 0x75 bytes or more that matches no function goes through the same owner-signature check before its payload is processed. The code has no owner setter or upgrade function and is not a proxy. If the owner's account takes real code, ecrecover returns nothing for the stored signature, owner() reads zero, and any unrecoverable signature also reads zero, so the comparison passes for anyone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a second check: the signed fallback compares the ecrecover result with owner() and calls no contract.
- Ruled out: a direct call: the owner calling with a junk signature is refused, so even the owner must sign.
- Ruled out: a fixed gas amount: the recoveries give the precompile all remaining gas.
- Ruled out: a proxy or an owner setter: the EIP-1967 slot is empty and the code has no transferOwnership, setOwner or upgradeTo.
- Ruled out: The owner-signed fallback sending ETH: its calls take a target from calldata but always carry zero value, so the ETH leaves only by the withdrawal to owner().

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: an empty recovery matches the empty owner, and the caller who gains sends the transaction without the owner's vouch.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
