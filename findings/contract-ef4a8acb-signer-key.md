---
id: contract-ef4a8acb-signer-key
format: 2
title: "Bridge releases tokens on its one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key releases the bridge's tokens; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c#code
  proxy_of: "0xcff5d60bdcb541b31f416ef9779048b0653d04ef"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xad0f12126b7861156fd0cb6767f4d8b9db9e543a"
value:
  usd: 10281
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum validator signature on releases."
evidence_level: bytecode
checks:
- id: "validators"
  call: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  fn: "getValidators()(address[])"
  is: ["0xa4fd2d2f54672a500756f21d2caa2d554b6ecd03"]
  says: "the stored validator list holds one account"
  for:
  - what
  - evidence-1
  - justification
- id: "count"
  bytecode: "0xcff5d60bdcb541b31f416ef9779048b0653d04ef"
  has: "816119206035611ef4565b14"
  says: "a release requires the signatures count to equal the validator count"
  for:
  - what
  - evidence-1
- id: "recover"
  bytecode: "0xcff5d60bdcb541b31f416ef9779048b0653d04ef"
  has: "905260019060a0016020604051602081039080840390855afa"
  says: "each signature is recovered by a call to the ecrecover precompile"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "compare"
  bytecode: "0xcff5d60bdcb541b31f416ef9779048b0653d04ef"
  has: "5b6001600160a01b031614611a43"
  says: "the recovered address must equal the stored validator at that position"
  for:
  - what
  - evidence-1
- id: "no1271"
  selector: "0xcff5d60bdcb541b31f416ef9779048b0653d04ef"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the implementation has no ERC-1271 call selector"
  for:
  - notes
- id: "owner-call"
  call: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  fn: "owner()(address)"
  is: "0x0BdbB412Aec895A3AC90Ef771D26CeEB4087C224"
  says: "the owner is 0x0bdbb412..c224"
  for:
  - evidence-3
- id: "owner-add"
  call: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  data: "0x4d238c8e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0bdbb412aec895a3ac90ef771d26ceeb4087c224"
  is: "0x"
  says: "the owner can call addValidator"
  for:
  - evidence-3
- id: "owner-remove"
  call: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  data: "0x40a141ff000000000000000000000000a4fd2d2f54672a500756f21d2caa2d554b6ecd03"
  from: "0x0bdbb412aec895a3ac90ef771d26ceeb4087c224"
  is: "0x"
  says: "the owner can call removeValidator on the validator"
  for:
  - evidence-3
- id: "owner-only"
  call: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  data: "0x4d238c8e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "0x118cdaa70000000000000000000000000000000000000000000000000000000000000002"
  says: "another address cannot call addValidator"
  for:
  - evidence-3
- id: "release-tx"
  tx: "0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3"
  to: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  ok: true
  says: "a real release succeeded on this proxy"
  for:
  - whose
  - evidence-2
  - what
- id: "paused"
  call: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  fn: "paused()(bool)"
  is: false
  says: "the proxy is not paused at the block"
  for:
  - notes
- id: "rescue-owner-ok"
  call: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  data: "0xcea9d26f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000bdbb412aec895a3ac90ef771d26ceeb4087c2240000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0bdbb412aec895a3ac90ef771d26ceeb4087c224"
  is: "0x"
  says: "the owner can move 1 unit of the held USDC to its own address"
  for:
  - notes
- id: "up-admin"
  storage: "0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000ad0f12126b7861156fd0cb6767f4d8b9db9e543a"
  says: "the proxy's admin contract, which can replace the code"
  for:
  - justification
  - action
- id: "up-owner"
  call: "0xad0f12126b7861156fd0cb6767f4d8b9db9e543a"
  fn: "owner()(address)"
  is: "0x0bdbb412aec895a3ac90ef771d26ceeb4087c224"
  says: "the account that controls the admin contract"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: one stored validator, the release recovers at address 1 and compares by position, a real release passed, the proxy is not paused, and the owner controls validators and the admin contract"
  claims: "d6da4a83ef1726363a5d918a005a9e1d3ea250f3548aa12169e879893f348813"
related:
- contract-ef4a8acb-rotate-signer-before-migrating
---

## What happens

This bridge releases the tokens it holds on one ECDSA signature from each stored validator, and it stores one validator. A quantum attacker who derives that key can sign releases of the tokens to any address.

## Evidence

- The [bridge](https://etherscan.io/address/0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c) lists one validator, and its code compares the recovered signer with that list.
- [A release](https://etherscan.io/tx/0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3) succeeded on this signature.
- The [owner](https://etherscan.io/address/0x0bdbb412aec895a3ac90ef771d26ceeb4087c224) can add and remove validators, who still sign with ECDSA.

## Reviewer notes

### Mechanism

Unverified implementation 0xcff5d60b. Release 0x540319aa needs as many signatures as validators and, for each index, ECDSA.recover equal to the validator there. addValidator, removeValidator and rescueTokens are the owner's. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xcff5d60bdcb541b31f416ef9779048b0653d04ef
- EIP-1967 admin slot at block 26,700,000: 0xad0f12126b7861156fd0cb6767f4d8b9db9e543a
- Sourcify for 0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0xcff5d60bdcb541b31f416ef9779048b0653d04ef: not verified
- value at block 26,700,000: 0.00 ETH + 3 priced tokens = $10,281
- Ruled out: a pause in force: paused() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; whose set to users (its releases pay the bridge's users); MEDIUM kept (exposure rubric, step 3: the owner upgrades through the admin contract).
