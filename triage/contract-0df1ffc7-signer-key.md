---
id: contract-0df1ffc7-signer-key
format: 2
title: "Bridge vault trusts checkpoints one fixed ECDSA key signs"
status: candidate
severity: MEDIUM
justification: "One forged key fakes a checkpoint the vault pays on; the set can't change, but it still signs."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f#code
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
  tx: "0x02f7cf347f46b5b16b582adf26bbf8fd957368ac40c43140c0384fb04b9c8778"
  to: "0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  ok: true
  says: "a checkpoint was stored"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "vault"
  bytecode: "0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c"
  has: "0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  says: "the vault names this contract in its code"
  for:
  - evidence-2
  - what
- id: "set-now"
  call: "0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  fn: "validatorSetHash()(bytes32)"
  is: "0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1"
  says: "the validator set is the same at the block"
  for:
  - what
  - justification
  - action
- id: "no-setter"
  selector: "0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  fn: "updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64)"
  absent: true
  says: "the code has no updateValidatorSet function"
  for:
  - justification
  - action
- id: "exit"
  call: "0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c"
  fn: "exitWindow()(uint256)"
  is: 2592000
  says: "the vault has an exit window of 2,592,000 seconds"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-0df1ffc7-fixed-signer
---

## What happens

This contract stores checkpoints of another chain when its fixed validator set, one account, has signed them with ECDSA. A bridge vault pays withdrawals against them. A quantum attacker who derives that key can store a false checkpoint and empty the vault.

## Evidence

- A [checkpoint](https://etherscan.io/tx/0x02f7cf347f46b5b16b582adf26bbf8fd957368ac40c43140c0384fb04b9c8778) was stored this way; with one digit of the validator's signature changed, the same call is refused.
- A [vault](https://etherscan.io/address/0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c#code) has this contract's address fixed in its code.

## Reviewer notes

### Mechanism

0x7abc822d takes a height, a time, a root, the validators, their powers, a threshold and signatures. It wants the hash of the set to equal validatorSetHash (slot 0), recovers each signature over the checkpoint with ecrecover, compares it with the validator at its place and adds the powers up. It then stores the root. It does not limit who sends it (a checkpoint from an unrelated address passes) and is the only function that changes state; it does not write slot 0. The code is that of the confirmed contract-14cf439e, which differs only in the compiler's metadata hash. Rated MEDIUM (exposure rubric, step 3): the validator still signs, so users can leave for a new vault.

### Checks

- eth_getCode at block 26,700,000: 6,241 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
