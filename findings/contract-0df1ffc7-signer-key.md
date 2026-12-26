---
id: contract-0df1ffc7-signer-key
format: 2
title: "Bridge vault trusts checkpoints one fixed ECDSA key signs"
status: confirmed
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
- id: "real"
  call: "0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  data: "0x7abc822d000000000000000000000000000000000000000000000000000000000023d9a2000000000000000000000000000000000000000000000000000000006b2af56c82c41203aa37b84949a41c8ea78d3a80d9822688a69ea60fd2d50fb4ed0e43d300000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000000001cfaeb7fb4ad72b6eb56a9f057d5e0b006eba6f825487f35096dd91ffb77dd2255b53a03554f89e94928554d09b9eef5dbf792c624af32eb8f9b9d31478977a1a000000000000000000000000000000000000000000000000000000000000001b"
  from: "0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04"
  at: 26688841
  is: "0x"
  says: "that checkpoint passes in the block before it was sent"
  for:
  - notes
  - evidence-1
- id: "other-sender"
  call: "0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  data: "0x7abc822d000000000000000000000000000000000000000000000000000000000023d9a2000000000000000000000000000000000000000000000000000000006b2af56c82c41203aa37b84949a41c8ea78d3a80d9822688a69ea60fd2d50fb4ed0e43d300000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000000001cfaeb7fb4ad72b6eb56a9f057d5e0b006eba6f825487f35096dd91ffb77dd2255b53a03554f89e94928554d09b9eef5dbf792c624af32eb8f9b9d31478977a1a000000000000000000000000000000000000000000000000000000000000001b"
  from: "0x000000000000000000000000000000000000beef"
  at: 26688841
  is: "0x"
  says: "the same checkpoint passes when an unrelated address sends it"
  for:
  - notes
  - evidence-1
- id: "changed"
  call: "0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  data: "0x7abc822d000000000000000000000000000000000000000000000000000000000023d9a2000000000000000000000000000000000000000000000000000000006b2af56c82c41203aa37b84949a41c8ea78d3a80d9822688a69ea60fd2d50fb4ed0e43d300000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000000001cfaeb0fb4ad72b6eb56a9f057d5e0b006eba6f825487f35096dd91ffb77dd2255b53a03554f89e94928554d09b9eef5dbf792c624af32eb8f9b9d31478977a1a000000000000000000000000000000000000000000000000000000000000001b"
  from: "0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04"
  at: 26688841
  reverts_with: "0xa1c97319"
  says: "with one digit of the validator's signature changed it is refused"
  for:
  - notes
  - evidence-1
- id: "set-start"
  call: "0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  fn: "validatorSetHash()(bytes32)"
  at: 26541675
  is: "0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1"
  says: "the hash of the validator set just after the first checkpoint"
  for:
  - notes
  - evidence-1
- id: "validator-code"
  code: "0x2ab5bb28ba02df952f6b64dd2dc2c628cba08e11"
  is: "empty"
  says: "the one validator has no code at the block"
  for:
  - notes
  - evidence-1
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read with a replayed checkpoint and a tampered one; fixed one-key set, vault exit window 30 days; MEDIUM per step 3."
  claims: "70fde9d59ea9da8bd57019883d12fb1134304b645e4d585feb5368e0e529c250"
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

0x7abc822d takes a height, a time, a root, the validators, their powers, a threshold and signatures. It wants the hash of the set to equal validatorSetHash (slot 0), recovers each signature over the checkpoint with ecrecover, compares it with the validator at its place and adds the powers up. It then stores the root. It does not limit who sends it (a checkpoint from an unrelated address passes) and is the only function that changes state; it does not write slot 0. The code is that of the confirmed contract-14cf439e, which differs only in the compiler's metadata hash. Rated MEDIUM (exposure rubric, step 3): the validator still signs, so users can leave for a new vault. At the block the validator set is the one stored at the first checkpoint, its one validator is a key account without code, and nothing guards who sends a checkpoint; the vault lets users leave through a 30-day exit window.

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

- 2026-12-24: confirmed by a second reader: a real checkpoint replayed, a tampered signature refused, the fixed validator set and the vault exit window read at the block; MEDIUM kept (exposure rubric, step 3: the set cannot change, so users leave for a new vault).