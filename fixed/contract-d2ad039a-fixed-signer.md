---
id: contract-d2ad039a-fixed-signer
format: 2
title: Hyperlane ISM fails once 2 of its fixed validators take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once 2 of 3 validators take real code; the set is fixed, so users must switch ISM first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd2ad039a051109b4725951fb38fb72e7188e695d#code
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
  call: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args: ["0x"]
  is: [["0x56f7ae17802e525a7a70d6ffac500bc2432b1d4a", "0xfbdd1cfa04267b573905a6bd781e17a9f67e75db", "0xf6673329896de18d8f1282eb494d246ebc389389"], 2]
  says: the clone's fixed set is 3 validators with a threshold of 2
  for: [what, justification, evidence-2]
- id: clone
  bytecode: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a14205af4"
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for: [what, evidence-1]
- id: noowner
  call: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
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
  code: "0x56f7ae17802e525a7a70d6ffac500bc2432b1d4a"
  is: empty
  says: validator 1 has no code at the block
  for: [notes]
- id: validator-2
  code: "0xfbdd1cfa04267b573905a6bd781e17a9f67e75db"
  is: empty
  says: validator 2 has no code at the block
  for: [notes]
- id: validator-3
  code: "0xf6673329896de18d8f1282eb494d246ebc389389"
  is: empty
  says: validator 3 has no code at the block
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
  claims: "749f962f4cc7bb95f065a3e89629fc2307fc763601da772723d68efec81ad7f4"
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: a clone passes a message only on threshold ECDSA signatures of validators fixed in its code, no owner or setter; it breaks only when validators migrate and users switch ISM; matches the migration notice."
  claims: "702d0a708a7e0614bfb3b3004224dc99223604b2fc330c15e6d19571485e500a"
related: []
---

## What happens

This Hyperlane interchain security module passes a message when 2 of its 3 fixed validators sign; each signature is recovered by ECDSA and
the set is fixed in its code. Once that many validators' accounts take real code, it rejects every message, and its
users must switch to a new module.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [The clone](https://etherscan.io/address/0xd2ad039a051109b4725951fb38fb72e7188e695d#readContract) lists its validators and threshold; it has no owner and no setter.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of StaticMessageIdMultisigIsm 0x5371942d; validatorsAndThreshold decodes the validators and
threshold from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers
threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. Under
EIP-8151 a validator with real code is not recovered, so once fewer than the threshold remain, nothing verifies.

### Checks

- Header facts at block 26,590,000; row 482 of the post-snapshot proxy rows (#524), family `0xafbd2e31`; the six
  clones of that family each embed their own validator set, one card each. No validator has code at the block.
- Not established: which Mailbox route or recipient uses this ISM; the card does not depend on it.
- eth_getCode at block 26,590,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xd2ad039a051109b4725951fb38fb72e7188e695d: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation, as the registry's card for the Base ISM 0x5bdfda33 (task #561).
