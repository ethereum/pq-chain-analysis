---
id: contract-13c51fc3-signer-key
format: 2
title: "Chain Gates bridge pays out on one system signer's ECDSA key"
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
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

Unverified code, read from the bytecode. setValidator writes slot 4 for a holder of the default admin role. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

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
