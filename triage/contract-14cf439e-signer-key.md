---
id: contract-14cf439e-signer-key
format: 2
title: "USDC vault trusts checkpoints one fixed ECDSA key signs"
status: candidate
severity: MEDIUM
justification: "One forged key fakes a checkpoint the USDC vault pays on; the set can't change, but it still signs."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x14cf439e75da45c4eb49e11b7bca33e5b40ed811"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/3fd139eb138c6f1b7927c272ea3775bbbcdc2ccd67967f36b9446eec4499f542.sol"
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the vault's funds to one that checks post-quantum checkpoints."
evidence_level: bytecode
checks:
- id: "sent"
  tx: "0xfa27618365fa49bc4a1b44e8551bd46f381992e04f23284c81145abd97502fcb"
  to: "0x14cf439e75da45c4eb49e11b7bca33e5b40ed811"
  ok: true
  says: "a checkpoint was stored"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "set-now"
  call: "0x14cf439e75da45c4eb49e11b7bca33e5b40ed811"
  fn: "validatorSetHash()(bytes32)"
  is: "0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1"
  says: "the validator set is the same at the block"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "vault"
  bytecode: "0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442"
  has: "14cf439e75da45c4eb49e11b7bca33e5b40ed811"
  says: "the USDC vault that reads these checkpoints names this contract in its code"
  for:
  - evidence-3
  - what
- id: "no-setter"
  selector: "0x14cf439e75da45c4eb49e11b7bca33e5b40ed811"
  fn: "updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64)"
  absent: true
  says: "the code has no updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64) function"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-14cf439e-fixed-signer
---

## What happens

This contract stores checkpoints of another chain when its fixed validator set has signed them with ECDSA. A USDC vault pays withdrawals against them. A quantum attacker who derives the validator's key can store a false checkpoint and empty the vault.

## Evidence

- [A checkpoint](https://etherscan.io/tx/0xfa27618365fa49bc4a1b44e8551bd46f381992e04f23284c81145abd97502fcb) was stored this way; with one digit of a validator's signature changed, the same call is refused.
- The [decompiled code](code/3fd139eb138c6f1b7927c272ea3775bbbcdc2ccd67967f36b9446eec4499f542.sol) compares the validators' hash with a stored one that no function changes.
- A [USDC vault](https://etherscan.io/address/0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442#code) has this contract's address fixed in its code.

## Reviewer notes

### Mechanism

0x7abc822d takes a height, a time, a root, the validators, their powers, a threshold and signatures. It wants the hash of the set to equal validatorSetHash (slot 0), recovers each signature over the checkpoint with ecrecover, compares it with the validator at its place and adds the powers up. It then stores the root and moves the latest height and time. It checks no caller and is the only function that changes state; it writes slot 1 and the roots, not slot 0. The other functions check proofs against stored roots. Rated MEDIUM (exposure rubric, step 3): the validator still signs, so users can leave for a new vault.

### Checks

- eth_getCode at block 26,700,000: 6,241 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x14cf439e75da45c4eb49e11b7bca33e5b40ed811: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
