---
id: contract-14cf439e-fixed-signer
format: 2
title: A bridge gets no new checkpoints once its fixed validators have real code
status: confirmed
severity: INFORMATIONAL
justification: Each checkpoint needs the fixed validators' signatures; with real code there, senders cannot make them vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x14cf439e75da45c4eb49e11b7bca33e5b40ed811'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/3fd139eb138c6f1b7927c272ea3775bbbcdc2ccd67967f36b9446eec4499f542.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before a validator's account takes real code, move the bridge to a checkpoint contract with new validator keys.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checkpoint signature passes one block before it was sent and fails with one digit changed; the validator hash is unchanged, no function replaces it, and the vault names this contract."
  claims: "363bd4f61560245f6d91dc3192cfb32113fe59c5e6768b6b7af5cc4bd7fa6966"
related: []
unfixed: third-party
checks:
- id: sent
  tx: '0xfa27618365fa49bc4a1b44e8551bd46f381992e04f23284c81145abd97502fcb'
  to: '0x14cf439e75da45c4eb49e11b7bca33e5b40ed811'
  ok: true
  says: a checkpoint was stored
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0x14cf439e75da45c4eb49e11b7bca33e5b40ed811'
  data: '0x7abc822d0000000000000000000000000000000000000000000000000000000000088a4d000000000000000000000000000000000000000000000000000000006b0d24e1c9348866ae4798d12d509628c431ab5d4626eeea3c0ec27882150a3847a0522800000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a120000000000000000000000000000000000000000000000000000000000000000166fc97a8ed8cdcfd7d2b331572aa927177ea6f73d4d0a0cb91120e16abefa4565582103b3a69729901ba3e20b2473cf6b9969f57c954034000d521656bf7a4b7000000000000000000000000000000000000000000000000000000000000001c'
  at: 26526580
  is: 0x
  from: '0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04'
  says: a real checkpoint passes in the block before it was sent
  for:
  - what
  - notes
  - evidence-1
- id: changed
  call: '0x14cf439e75da45c4eb49e11b7bca33e5b40ed811'
  data: '0x7abc822d0000000000000000000000000000000000000000000000000000000000088a4d000000000000000000000000000000000000000000000000000000006b0d24e1c9348866ae4798d12d509628c431ab5d4626eeea3c0ec27882150a3847a0522800000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a120000000000000000000000000000000000000000000000000000000000000000166fc97a8ed8cdcfd7d2b131572aa927177ea6f73d4d0a0cb91120e16abefa4565582103b3a69729901ba3e20b2473cf6b9969f57c954034000d521656bf7a4b7000000000000000000000000000000000000000000000000000000000000001c'
  at: 26526580
  reverts_with: '0xa1c97319'
  from: '0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04'
  says: the same checkpoint with one digit of the validator's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: set-start
  call: '0x14cf439e75da45c4eb49e11b7bca33e5b40ed811'
  fn: validatorSetHash()(bytes32)
  at: 26526581
  is: '0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1'
  says: the hash of the validator set just after the first checkpoint
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: set-now
  call: '0x14cf439e75da45c4eb49e11b7bca33e5b40ed811'
  fn: validatorSetHash()(bytes32)
  is: '0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1'
  says: the validator set is the same at the block
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: vault
  bytecode: '0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442'
  has: 14cf439e75da45c4eb49e11b7bca33e5b40ed811
  says: the USDC vault that reads these checkpoints names this contract in its code
  for:
  - evidence-3
  - notes
- id: no-setter
  selector: '0x14cf439e75da45c4eb49e11b7bca33e5b40ed811'
  fn: updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64)
  absent: true
  says: the code has no updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64) function
  for:
  - justification
  - action
  - notes
- id: no-1271
  bytecode: '0x14cf439e75da45c4eb49e11b7bca33e5b40ed811'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This contract stores checkpoints of another chain, signed by a fixed set of validators; a USDC vault checks withdrawals against them. If too many validators' accounts take real code, no new checkpoint is accepted, and nothing replaces them. The path is open.

## Evidence

- [A checkpoint](https://etherscan.io/tx/0xfa27618365fa49bc4a1b44e8551bd46f381992e04f23284c81145abd97502fcb) was stored this way; with one digit of a validator's signature changed, the same call is refused.
- The [decompiled code](code/3fd139eb138c6f1b7927c272ea3775bbbcdc2ccd67967f36b9446eec4499f542.sol) compares the validators' hash with a stored one that no function changes.
- A [USDC vault](https://etherscan.io/address/0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442#code) has this contract's address fixed in its code.

## Reviewer notes

### Mechanism

0x7abc822d takes a height, a time, a root, the validators, their powers, a threshold and signatures. It wants the hash of the set to equal validatorSetHash (slot 0), recovers each signature over the checkpoint with ecrecover, compares it with the validator at its place and adds the powers up. It then stores the root and moves the latest height and time. It checks no caller and is the only function that changes state; it writes slot 1 and the roots, not slot 0. The other functions check proofs against stored roots.

### Checks

- eth_getCode at block 26,660,000: 6,241 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x14cf439e75da45c4eb49e11b7bca33e5b40ed811: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The vault is contract-7a7ff3b3; its own signed deposits are another card. It has a second set of exits for the case that checkpoints stop, so this card says liveness.
- The checkpoints so far came from two senders.
- The last checkpoint was stored in block 26,536,830.
- Ruled out: an ERC-1271 path, a change of the validators, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed: others send the validators' signatures, and the vault's users lose the service.
