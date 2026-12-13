---
id: contract-6471f866-fixed-signer
format: 2
title: Hyperlane ISM fails once 3 of its fixed validators take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once 3 of 5 validators take real code; the set is fixed, so users must switch ISM first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Route the messages this ISM secures to a new ISM before its validators move their accounts to real code.
evidence_level: source
checks:
- id: vt
  call: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args: ["0x"]
  is: [["0x1c0b14cba165a6ee6fcdd7cc5eb77e7fd75b49a8", "0x46a9781108593c95b289dc3e1cd4f13ac93c4089", "0x5957a112fd0c75077a3028c6f8c97da4717dd756", "0x8ccf761bfcfa583f7cee2ada990de3a953d1f37a", "0xb9d04a459072170beb13e7b5fcbcfcd3c097bcda"], 3]
  says: the clone's fixed set is 5 validators with a threshold of 3
  for: [what, justification, evidence-2]
- id: clone
  bytecode: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a14205af4"
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for: [what, evidence-1]
- id: noowner
  call: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  fn: owner()(address)
  reverts: true
  says: the clone has no owner function
  for: [what, justification]
- id: args
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: validators and threshold come from the clone's own code, so they cannot be changed
  for: [what, justification, evidence-1, action]
- id: recover
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: verify recovers threshold ECDSA signatures and matches them to validators in order
  for: [what, justification, evidence-1]
- id: validator-1
  code: "0x1c0b14cba165a6ee6fcdd7cc5eb77e7fd75b49a8"
  is: empty
  says: validator 1 has no code at the block
  for: [notes]
- id: validator-2
  code: "0x46a9781108593c95b289dc3e1cd4f13ac93c4089"
  is: empty
  says: validator 2 has no code at the block
  for: [notes]
- id: validator-3
  code: "0x5957a112fd0c75077a3028c6f8c97da4717dd756"
  is: empty
  says: validator 3 has no code at the block
  for: [notes]
- id: validator-4
  code: "0x8ccf761bfcfa583f7cee2ada990de3a953d1f37a"
  is: empty
  says: validator 4 has no code at the block
  for: [notes]
- id: validator-5
  code: "0xb9d04a459072170beb13e7b5fcbcfcd3c097bcda"
  is: empty
  says: validator 5 has no code at the block
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: a clone passes a message only on threshold ECDSA signatures of validators fixed in its code, no owner or setter; it breaks only when validators migrate and users switch ISM; matches the migration notice."
  claims: "d69673333b34a469cd29896c7cb101b1a3c6bf31dcaf7641438cc01ea7242ede"
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: a clone passes a message only on threshold ECDSA signatures of validators fixed in its code, no owner or setter; it breaks only when validators migrate and users switch ISM; matches the migration notice."
  claims: "c754777889f66afb46080c0147a48da69adc92b8cc7e174b3ae32531dca6f797"
related: []
---

## What happens

This Hyperlane interchain security module passes a message when 3 of its 5 fixed validators sign; each signature is recovered by ECDSA and
the set is fixed in its code. Once that many validators' accounts take real code, it rejects every message, and its
users must switch to a new module.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [The clone](https://etherscan.io/address/0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0#readContract) lists its validators and threshold; it has no owner and no setter.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of StaticMessageIdMultisigIsm 0x5371942d; validatorsAndThreshold decodes the validators and
threshold from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers
threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. Under
EIP-8151 a validator with real code is not recovered, so once fewer than the threshold remain, nothing verifies.

### Checks

- Header facts at block 26,590,000; row 478 of the post-snapshot proxy rows (#524), family `0xafbd2e31`; the six
  clones of that family each embed their own validator set, one card each. No validator has code at the block.
- Not established: which Mailbox route or recipient uses this ISM; the card does not depend on it.
- eth_getCode at block 26,590,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation, as the registry's card for the Base ISM 0x5bdfda33 (task #561).
