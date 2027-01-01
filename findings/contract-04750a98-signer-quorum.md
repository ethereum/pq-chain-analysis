---
id: contract-04750a98-signer-quorum
format: 2
title: "Message bridge runs calls on both validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged validator keys run a fake message; the proxy's owner can upgrade the bridge to a post-quantum check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x04750a981778856abfaae060139c7e657f7b59d3"
  name: "EternalStorageProxy"
  project:
  label:
  code: "bytecode"
  code_url: "https://etherscan.io/address/0x9604d36d29fe2cadeb51a6290700ed3e84a5428d#code"
  proxy_of: "0x9604d36d29fe2cadeb51a6290700ed3e84a5428d"
  copies: 3
  family: '0x06ed3b3595659ed155eb01f38dccfdfe5b12a31afe3af3c490948f5b00e43f71'
  upgradeable: "yes"
  admin: "0x9af49b6b4c4ea23d254d224dd7a360494df54f44"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: executed
checks:
- id: "oo"
  call: "0x90bede81ae6a0699ab598d07642be4632e745c70"
  fn: "owner()(address)"
  is: "0xdac26bf679a57c10e1c1f41f547a9af073505a86"
  says: "the validator contract's owner"
  for:
  - evidence-2
- id: "req"
  call: "0x90bede81ae6a0699ab598d07642be4632e745c70"
  fn: "requiredSignatures()(uint256)"
  is: "2"
  says: "two signatures are required"
  for:
  - what
- id: "cnt"
  call: "0x90bede81ae6a0699ab598d07642be4632e745c70"
  fn: "validatorCount()(uint256)"
  is: "2"
  says: "the validator contract lists two validators"
  for:
  - what
- id: "impl"
  call: "0x04750a981778856abfaae060139c7e657f7b59d3"
  fn: "implementation()(address)"
  is: "0x9604d36d29fe2cadeb51a6290700ed3e84a5428d"
  says: "the proxy forwards to this implementation"
  for:
  - proxy_of
  - justification
  - action
- id: "owner-now"
  call: "0x04750a981778856abfaae060139c7e657f7b59d3"
  fn: "owner()(address)"
  is: "0x9af49b6b4c4ea23d254d224dd7a360494df54f44"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "real"
  call: "0x04750a981778856abfaae060139c7e657f7b59d3"
  data: "0x3f7658fd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000009600050000fb9ec690bea04ef92f7b6d2bea814fa44157dd770000000000000008ab043dd8932af1274d1962bea3d34ab99766a75eac577b29ca67c222ccb5f2715e60108b7d88944b0007a120020100a86a018b6c0354000000000000000000000000813929d7d0aae0c589460b5ab90d36f4d9efe52300000000000000000000000000000000000000000000001043561a8829300000000000000000000000000000000000000000000000000000000000000000000000000000000000000083021c1b1ac1c554360bb0f35454f9e80e4cee780d361747d6fc4405c810cf6f1ff5834c571aebc7529dee795af2fb317929f2ec8196a5e6ace8ad673557a37f7654ebd06d84f792cb359b976652f6b1784ca900f2c19dd005758b5975d93f01e26319195853238a77359a3a04d0304637152a5077ce621299b9efc597b7ab5a19dcb6210000000000000000000000000000000000000000000000000000000000"
  from: "0x0b1837a12f40bf4dcb08ed385fdb3570cd2e1fbd"
  at: 14268666
  is: "0x"
  says: "a real message with both signatures passes when re-run one block before it"
  for:
  - what
  - evidence-1
  - notes
  - justification
- id: "tampered"
  call: "0x04750a981778856abfaae060139c7e657f7b59d3"
  data: "0x3f7658fd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000009600050000fb9ec690bea04ef92f7b6d2bea814fa44157dd770000000000000008ab043dd8932af1274d1962bea3d34ab99766a75eac577b29ca67c222ccb5f2715e60108b7d88944b0007a120020100a86a018b6c0354000000000000000000000000813929d7d0aae0c589460b5ab90d36f4d9efe52300000000000000000000000000000000000000000000001043561a8829300000000000000000000000000000000000000000000000000000000000000000000000000000000000000083021c1b1ac0c554360bb0f35454f9e80e4cee780d361747d6fc4405c810cf6f1ff5834c571aebc7529dee795af2fb317929f2ec8196a5e6ace8ad673557a37f7654ebd06d84f792cb359b976652f6b1784ca900f2c19dd005758b5975d93f01e26319195853238a77359a3a04d0304637152a5077ce621299b9efc597b7ab5a19dcb6210000000000000000000000000000000000000000000000000000000000"
  from: "0x0b1837a12f40bf4dcb08ed385fdb3570cd2e1fbd"
  at: 14268666
  reverts: true
  says: "with one digit of one signature changed, the same message is refused"
  for:
  - what
  - evidence-1
  - notes
- id: "ecr"
  bytecode: "0x9604d36d29fe2cadeb51a6290700ed3e84a5428d"
  has: "6040516020810390808403906000865af1"
  says: "the implementation holds Solidity's built-in ecrecover call"
  for:
  - what
  - evidence-1
  - notes
- id: "vc"
  call: "0x04750a981778856abfaae060139c7e657f7b59d3"
  fn: "validatorContract()(address)"
  is: "0x90bede81ae6a0699ab598d07642be4632e745c70"
  says: "the bridge asks this contract who its validators are"
  for:
  - what
  - evidence-2
- id: "add"
  call: "0x90bede81ae6a0699ab598d07642be4632e745c70"
  data: "0x4d238c8e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xdac26bf679a57c10e1c1f41f547a9af073505a86"
  is: "0x"
  says: "the validator contract's owner can add a validator"
  for:
  - evidence-2
  - justification
  - notes
- id: "add-other"
  call: "0x90bede81ae6a0699ab598d07642be4632e745c70"
  data: "0x4d238c8e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - evidence-2
- id: "upgrade"
  call: "0x04750a981778856abfaae060139c7e657f7b59d3"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xdac26bf679a57c10e1c1f41f547a9af073505a86"
  is: "0x"
  says: "that same account can upgrade the bridge at the block"
  for:
  - justification
  - action
  - notes
  - upgradeable
- id: "upgrade-other"
  call: "0x04750a981778856abfaae060139c7e657f7b59d3"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "slot8"
  storage: "0x04750a981778856abfaae060139c7e657f7b59d3"
  slot: "0x8"
  is: "0x0000000000000000000000009604d36d29fe2cadeb51a6290700ed3e84a5428d"
  says: "the proxy keeps its implementation, 0x9604d36d, in storage slot 8"
  for: [proxy_of, notes]
- id: "proxy-name"
  source: "0x04750a981778856abfaae060139c7e657f7b59d3"
  file: "contracts/upgradeability/EternalStorageProxy.sol"
  line: 13
  has: "contract EternalStorageProxy is EternalStorage, OwnedUpgradeabilityProxy {}"
  says: "the verified source at this address names the proxy EternalStorageProxy"
  for: [name, notes]
- id: "upgrade-src"
  source: "0x04750a981778856abfaae060139c7e657f7b59d3"
  file: "contracts/upgradeability/OwnedUpgradeabilityProxy.sol"
  line: 49
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "the proxy's upgradeability owner can change the implementation"
  for: [upgradeable, notes]
- id: "upowner"
  call: "0x04750a981778856abfaae060139c7e657f7b59d3"
  fn: "upgradeabilityOwner()(address)"
  is: "0xdac26bf679a57c10e1c1f41f547a9af073505a86"
  says: "the account that can upgrade the proxy at the block"
  for: [justification, action, notes]
- id: "real-tx"
  tx: "0xf0d8746a3e0077ded9533b9b788f683ac6e76c9e92d723c0003a111b8e04013e"
  to: "0x04750a981778856abfaae060139c7e657f7b59d3"
  ok: true
  says: "the real message transaction succeeded at block 14,268,667"
  for: [evidence-1, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acc9-79a5-7339-8b36-99db3399ddf3, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the bridge accepts messages on two ECDSA validators; the replay passes and a changed digit reverts; the proxy owner can upgrade it."
  claims: "4d1194c721a69a5825d5a08c320fb2994508001f34fd9a0c301d65dbd9c48f24"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only `family` and `copies: 3` changed; all three proxies have code hash 0x3e3b1eea\u202647ad and 0x9604d36d in slot 8, and the family is keccak of 0x9604d36d's code, as the list and card say."
  claims: "621a1b36a8299247715eb5b1f74aa56947e4dcf91bd2b2206d1308a6546d770b"
related:
- foreignamb-04750a98-rotate-signer-before-migrating
---

## What happens

This bridge runs a message from another chain when both of its validators have signed it with ECDSA. A quantum attacker who derives the two keys can fake a message, and tokens held by contracts that obey this bridge can be released.

## Evidence

- [A real message](https://etherscan.io/tx/0xf0d8746a3e0077ded9533b9b788f683ac6e76c9e92d723c0003a111b8e04013e) passes when re-run with its two validator signatures. With one digit of one signature changed, it is refused.
- [The validator contract](https://etherscan.io/address/0x90bede81ae6a0699ab598d07642be4632e745c70) lets only its owner add a validator, so the owner can replace one.

## Reviewer notes

### Mechanism

executeSignatures (0x3f7658fd) recovers each signature with ecrecover and asks the validator contract 0x90bede81 about the address; two of two validators must have signed. Re-run at block 14,268,666, one block before tx 0xf0d874..., with the same implementation, validator contract and threshold as at the card's block, the exact calldata of the linked message passes and a changed signature is refused. The account 0xdac26bf6 owns the validator contract and is the proxy's upgradeability owner; it can upgrade the bridge with upgradeTo. Rated MEDIUM (exposure rubric, step 3): the proxy owner can upgrade the bridge to a post-quantum check.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EternalStorageProxy: storage slot 8 at block 26,700,000 holds implementation 0x9604d36d; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty
- Routescan for 0x04750a98: verified, name EternalStorageProxy (the proxy shell); Sourcify and Routescan for 0x9604d36d: not verified
- owner() at block 26,700,000: 0x9af49b6b4c4ea23d254d224dd7a360494df54f44; upgradeabilityOwner() 0xdac26bf679a57c10e1c1f41f547a9af073505a86
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- The replay is the linked transaction's exact calldata at the block before it; one hex digit of one signature changed makes it revert.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- No site the gate can reach shows the implementation's source, so the card rests on calls, bytecode and re-run transactions.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; name and proxy_of from the verified proxy source; the proxy owner's upgrade is the fix.
