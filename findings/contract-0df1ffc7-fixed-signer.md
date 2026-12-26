---
id: contract-0df1ffc7-fixed-signer
format: 2
title: "A bridge gets no new checkpoints once its fixed validator has real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Each checkpoint needs the fixed validator's signature; with real code there, senders cannot make it vouch."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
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
unfixed: third-party
impact: "liveness"
action: "Before the validator's account takes real code, move the bridge to a checkpoint contract with a new validator key."
evidence_level: "bytecode"
checks:
- id: sent
  tx: '0x02f7cf347f46b5b16b582adf26bbf8fd957368ac40c43140c0384fb04b9c8778'
  to: "0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  ok: true
  says: "a checkpoint was stored"
  for: [what, evidence-1]
- id: real
  call: '0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f'
  data: "0x7abc822d000000000000000000000000000000000000000000000000000000000023d9a2000000000000000000000000000000000000000000000000000000006b2af56c82c41203aa37b84949a41c8ea78d3a80d9822688a69ea60fd2d50fb4ed0e43d300000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000000001cfaeb7fb4ad72b6eb56a9f057d5e0b006eba6f825487f35096dd91ffb77dd2255b53a03554f89e94928554d09b9eef5dbf792c624af32eb8f9b9d31478977a1a000000000000000000000000000000000000000000000000000000000000001b"
  from: "0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04"
  at: 26688841
  is: "0x"
  says: "that checkpoint passes in the block before it was sent"
  for: [what, evidence-1]
- id: other-sender
  call: '0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f'
  data: "0x7abc822d000000000000000000000000000000000000000000000000000000000023d9a2000000000000000000000000000000000000000000000000000000006b2af56c82c41203aa37b84949a41c8ea78d3a80d9822688a69ea60fd2d50fb4ed0e43d300000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000000001cfaeb7fb4ad72b6eb56a9f057d5e0b006eba6f825487f35096dd91ffb77dd2255b53a03554f89e94928554d09b9eef5dbf792c624af32eb8f9b9d31478977a1a000000000000000000000000000000000000000000000000000000000000001b"
  from: "0x000000000000000000000000000000000000beef"
  at: 26688841
  is: "0x"
  says: "the same checkpoint passes when an unrelated address sends it"
  for: [justification, notes]
- id: changed
  call: '0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f'
  data: "0x7abc822d000000000000000000000000000000000000000000000000000000000023d9a2000000000000000000000000000000000000000000000000000000006b2af56c82c41203aa37b84949a41c8ea78d3a80d9822688a69ea60fd2d50fb4ed0e43d300000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000000001cfaeb0fb4ad72b6eb56a9f057d5e0b006eba6f825487f35096dd91ffb77dd2255b53a03554f89e94928554d09b9eef5dbf792c624af32eb8f9b9d31478977a1a000000000000000000000000000000000000000000000000000000000000001b"
  from: "0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04"
  at: 26688841
  reverts_with: "0xa1c97319"
  says: "with one digit of the validator's signature changed it is refused"
  for: [what, evidence-1, justification]
- id: set-start
  call: '0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f'
  fn: "validatorSetHash()(bytes32)"
  at: 26541675
  is: "0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1"
  says: "the hash of the validator set just after the first checkpoint"
  for: [evidence-2, justification]
- id: set-now
  call: '0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f'
  fn: "validatorSetHash()(bytes32)"
  is: "0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1"
  says: "the validator set is the same at the block"
  for: [what, evidence-2, justification]
- id: vault
  bytecode: '0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c'
  has: "0df1ffc74cb8379df04b33202bc3d6f8fcb4488f"
  says: "the vault names this contract in its code"
  for: [what, evidence-3]
- id: exit
  call: '0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c'
  fn: "exitWindow()(uint256)"
  is: 2592000
  says: "the vault has an exit window of 2,592,000 seconds"
  for: [notes]
- id: validator-code
  code: '0x2ab5bb28ba02df952f6b64dd2dc2c628cba08e11'
  is: "empty"
  says: "the one validator has no code at the block"
  for: [what, evidence-2]
- id: no-setter
  selector: '0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f'
  fn: "updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64)"
  absent: true
  says: "the code has no updateValidatorSet function"
  for: [justification, action]
- id: no-1271
  bytecode: '0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f'
  has: "1626ba7e"
  absent: true
  says: "the code never asks a signer for an ERC-1271 answer"
  for: [justification, notes]
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: "the amended EIP-8151 lets only the signer's own code vouch for its signature"
  for: [what, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a810-da23-76a2-8eeb-bfb560f58a6d, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the checkpoint recovers the one fixed validator, and the same checkpoint passes from an unrelated sender, so the vault's users cannot make it vouch"
  claims: "d4412d45b361aa739e50abeb92dc18603afa5dd4ecbd7fbe8e21e17810f5a601"
related: []
---

## What happens

This contract stores checkpoints of another chain, each signed by a validator set fixed as a hash. That set is one account. A bridge vault reads the checkpoints. If the validator's account takes real code, no new checkpoint is accepted. Whoever sends one cannot make it vouch; nothing replaces it.

## Evidence

- A [checkpoint](https://etherscan.io/tx/0x02f7cf347f46b5b16b582adf26bbf8fd957368ac40c43140c0384fb04b9c8778) was stored this way; with one digit of the validator's signature changed, the same call is refused.
- The validator set in that checkpoint is one [account](https://etherscan.io/address/0x2ab5bb28ba02df952f6b64dd2dc2c628cba08e11); its hash is the stored one, unchanged since the first checkpoint.
- A [vault](https://etherscan.io/address/0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c#code) has this contract's address fixed in its code.

## Reviewer notes

### Mechanism

0x7abc822d takes a height, a time, a root, the validators, their powers, a threshold and signatures. It wants the hash of the set to equal validatorSetHash (slot 0), recovers each signature over the checkpoint with ecrecover, compares it with the validator at its place and adds the powers up. It then stores the root. It does not limit who sends it (a checkpoint from an unrelated address passes) and is the only function that changes state; it does not write slot 0. The code is that of the confirmed contract-14cf439e, which differs only in the compiler's metadata hash.

### Checks

- eth_getCode at block 26,690,000: 6,241 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Etherscan for 0x0df1ffc74cb8379df04b33202bc3d6f8fcb4488f: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- All 83 checkpoints came from one sender, 0xbb5954f0, not the validator; the last is in block 26,688,842.
- The vault 0xcb36eed2 holds no ETH, USDC or USDT at the block. It has an exit window of 30 days for the case that checkpoints stop.
- Ruled out: an ERC-1271 path, a change of the validators, an upgrade.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: found by the rerun of #4340's method for removals since 21 December (#5096): its row was removed because the address had no code at block 26,438,999.
- 2026-12-24: #5128: confirmed by another agent; a checkpoint from an unrelated sender passes too, so the vault's users cannot make the validator vouch: third-party, as for contract-14cf439e and contract-ede4029c.
