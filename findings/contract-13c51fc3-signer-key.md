---
id: contract-13c51fc3-signer-key
format: 2
title: "Chain Gates bridge pays out on one system signer's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged signer key plus the relayer's pays out transfers; the admin can replace keys, not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x13c51fc3fc9710cea11cd85cd362e353161f6a67#code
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
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the recovery is a static call to precompile 1 with all remaining gas"
  for:
  - evidence-1
  - what
- id: "exec-cmp"
  bytecode: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  has: "5b6003549091506001600160a01b03808316911614620021fc5760405162461bcd60e51b815260206004820152600e60248201526d24b73b30b634b21039b4b3b732b9"
  says: "executeProposal reverts 'Invalid signer' unless the recovered address equals the system signer in slot 3"
  for:
  - evidence-1
  - what
- id: "refund-cmp"
  bytecode: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  has: "5b6003549091506001600160a01b0380831691161462001d0c5760405162461bcd60e51b815260206004820152600e60248201526d24b73b30b634b21039b4b3b732b9"
  says: "mpcRefund reverts 'Invalid signer' unless the recovered address equals the system signer in slot 3"
  for:
  - evidence-1
- id: "dep-cmp"
  bytecode: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  has: "5b6001600160a01b03161462000ea35760405162461bcd60e51b815260206004820152601160248201527034b73b30b634b2103b30b634b230ba37b9"
  says: "depositPermit reverts 'invalid validator' unless the recovered address equals that validator"
  for:
  - evidence-1
- id: "setval"
  bytecode: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  has: "5b60006200133f8162002409565b6001600160a01b0382166200135357600080fd5b50600480546001600160a01b0319166001600160a01b039290921691909117905556"
  says: "setValidator checks the caller's DEFAULT_ADMIN_ROLE, refuses the zero address and writes slot 4"
  for:
  - evidence-2
- id: "setsys"
  bytecode: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  has: "5b6000620013838162002409565b6001600160a01b0382166200139757600080fd5b600380546001600160a01b0319166001600160a01b038416179055620013bd336200241556"
  says: "setSystemSigner checks the caller's DEFAULT_ADMIN_ROLE, refuses the zero address, writes slot 3 and then unpauses"
  for:
  - evidence-2
- id: "needs-pause"
  bytecode: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  has: "5b60005460ff16620023df5760405162461bcd60e51b815260206004820152601460248201527314185d5cd8589b194e881b9bdd081c185d5cd959"
  says: "the check at 0x2803 reverts 'Pausable: not paused' unless the bridge is paused"
  for:
  - evidence-2
- id: "admin"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xfc7642852701456d19f2db721cc94ce90da71f86"]
  is: "true"
  says: "0xfc764285... holds the default admin role"
  for:
  - evidence-2
- id: "exec-guard"
  bytecode: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  has: "5b620020d862002397565b600080516020620054bc833981519152620020f3816200240956"
  says: "executeProposal first requires the bridge unpaused and the caller to hold the role kept at 0x54bc (RELAY_ROLE)"
  for:
  - what
  - justification
  - action
- id: "relay-role"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  fn: "RELAY_ROLE()(bytes32)"
  is: "0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7"
  says: "RELAY_ROLE is the hash stored at 0x54bc in the code"
  for:
  - justification
  - action
- id: "signer"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  fn: "_SystemSigner()(address)"
  is: "0x7402B39D66A5f09989994465f40990fe04946D3f"
  says: "the stored system signer is 0x7402b39d..."
  for:
  - notes
  - justification
  - what
- id: "signer-eoa"
  code: "0x7402b39d66a5f09989994465f40990fe04946d3f"
  is: "empty"
  says: "the system signer's account has no code"
  for:
  - notes
  - justification
  - what
- id: "validator"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  fn: "_validator()(address)"
  is: "0xE5E97CADE89d3B328D8d34822F2b6baB479ffb09"
  says: "the stored validator is 0xe5e97cad..."
  for:
  - notes
  - justification
  - what
- id: "validator-eoa"
  code: "0xe5e97cade89d3b328d8d34822f2b6bab479ffb09"
  is: "empty"
  says: "the validator's account has no code"
  for:
  - notes
  - justification
  - what
- id: "unpaused"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  fn: "paused()(bool)"
  is: "false"
  says: "the bridge is not paused"
  for:
  - notes
  - justification
  - what
- id: "admin-eoa"
  code: "0xfc7642852701456d19f2db721cc94ce90da71f86"
  is: "empty"
  says: "the admin is an account without code"
  for:
  - notes
  - justification
  - what
- id: "admin-live"
  nonce: "0xfc7642852701456d19f2db721cc94ce90da71f86"
  says: "the admin has sent 23 transactions, so its key is live"
  for:
  - notes
  - justification
  - what
  min: 23
- id: "sim-setval"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  data: "0x1327d3d80000000000000000000000000000000000000000000000000000000000000001"
  from: "0xfc7642852701456d19f2db721cc94ce90da71f86"
  is: "0x"
  says: "setValidator called by the admin succeeds at the block"
  for:
  - notes
  - justification
  - what
- id: "sim-pause"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  data: "0x80ae1c28"
  from: "0xfc7642852701456d19f2db721cc94ce90da71f86"
  is: "0x"
  says: "adminPauseTransfers called by the admin succeeds at the block"
  for:
  - notes
  - justification
  - what
- id: "sim-setsys-paused"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  data: "0x14f223870000000000000000000000000000000000000000000000000000000000000001"
  from: "0xfc7642852701456d19f2db721cc94ce90da71f86"
  override:
    "0x13c51fc3fc9710cea11cd85cd362e353161f6a67":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with the paused flag set, setSystemSigner called by the admin succeeds"
  for:
  - notes
  - justification
  - what
- id: "executed"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  data: "0xe3a791e300000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000143"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "proposal nonce 323 from domain 56 is marked executed"
  for:
  - notes
  - justification
  - what
- id: "handler"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  fn: "_resourceIDToHandlerAddress(bytes32)(address)"
  args: ["0x0000000000000000000000fd4f2caf941b6d737382dce420b368de3fc7f2d401"]
  is: "0xA25900D23AA98094f83d3bf550681273FBc3A143"
  says: "resource 0x...fd4f2caf...01 is handled by 0xa25900d2..."
  for:
  - notes
  - justification
  - what
- id: "handler-bal"
  call: "0xfd4f2caf941b6d737382dce420b368de3fc7f2d4"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa25900d23aa98094f83d3bf550681273fbc3a143"]
  is: "7926795900381125173041299"
  says: "that handler holds 7926795900381125173041299 raw units of the token 0xfd4f2caf..."
  for:
  - notes
  - justification
  - what
- id: "token-sym"
  call: "0xfd4f2caf941b6d737382dce420b368de3fc7f2d4"
  fn: "symbol()(string)"
  is: "PATEX"
  says: "the token 0xfd4f2caf... is PATEX"
  for:
  - notes
  - justification
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: signer and validator keys, not paused, proposals executed, PATEX in handler, admin key swaps keys only; MEDIUM per step 3."
  claims: "33e18b6c5bfc2d4f0eb5f1c586cff70481cc0290dd70fc952b82bdf09bf4bac5"
related:
- contract-13c51fc3-rotate-signer-before-migrating
---

## What happens

This Chain Gates bridge carries out transfers from other chains when its relayer brings one stored signer's ECDSA signature. A quantum attacker who derives the signer's and the relayer's keys can pay itself what the bridge holds.

## Evidence

- The [code](https://etherscan.io/address/0x13c51fc3fc9710cea11cd85cd362e353161f6a67#code) reverts 'Invalid signer' or 'invalid validator' unless an ecrecover result matches the stored key.
- In the [code](https://etherscan.io/address/0x13c51fc3fc9710cea11cd85cd362e353161f6a67#code), the admin sets the validator with setValidator, and the system signer with setSystemSigner once paused.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. setValidator writes slot 4 for a holder of the default admin role. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to. At the block the bridge is not paused and has executed proposals; its handler holds PATEX. The system signer and the validator are key accounts without code. The admin, a live key account, replaces the validator at once and the system signer after a pause, and can only set other keys.

### Checks

- eth_getCode at block 26,700,000: 21,777 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x13c51fc3fc9710cea11cd85cd362e353161f6a67: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the stored keys, the pause flag, executed proposals, the handler balance and the admin read at the block; MEDIUM kept (exposure rubric, step 3: keys can only be other keys, so the fix is a new deployment).