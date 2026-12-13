---
id: contract-e146ffb5-rotate-signer-before-migrating
format: 2
title: Swap route signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Swaps stop if the route signer's account moves to real code; the admin Safe can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  code: bytecode
  code_url: https://etherscan.io/address/0xe146ffb504582f604438d1d6fc48091b5c7767ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbe19c48b0025b28ca91c916467b0637260652e61'
value:
  usd: 10
  basis: held
activity:
  txs_90d: 192
impact: liveness
action: Set a new route signer with setRouteSigner from the admin Safe before the current signer's account moves
  to real code.
evidence_level: executed
checks:
- id: recover
  bytecode: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers the signer with a STATICCALL to the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  has: 5b6035549091506001600160a01b0316610dbd8286610813565b6001600160a01b031614
  says: the recovered address is compared with the route signer stored in slot 0x35
  for:
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  has: 6038548960600151610e7b565b61096057
  says: the swap function calls the signature check and reverts when it fails
  for:
  - what
- id: signer
  call: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  fn: routeSigner()(address)
  is: '0xeecc68cd0e1bfe85a50f11d8e8695a04d3b8c8b9'
  says: the stored route signer at the block
  for:
  - what
- id: signer-code
  code: '0xeecc68cd0e1bfe85a50f11d8e8695a04d3b8c8b9'
  is: empty
  says: the route signer's account has no code at the block
  for:
  - notes
- id: setter
  bytecode: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  has: 5b6034546001600160a01b0316331461031c57
  says: setRouteSigner requires the caller to be the admin in slot 0x34
  for:
  - action
  - justification
  - what
- id: setter-write
  bytecode: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  has: 5b603580546001600160a01b0319166001600160a01b039290921691909117905556
  says: setRouteSigner then writes the new address into slot 0x35
  for:
  - notes
- id: setter-sel
  selector: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  fn: setRouteSigner(address)
  says: the code exposes setRouteSigner
  for:
  - notes
- id: admin
  call: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  fn: admin()(address)
  is: '0xbe19c48b0025b28ca91c916467b0637260652e61'
  says: the admin at the block is a Safe
  for:
  - action
  - justification
  - what
- id: threshold
  call: '0xbe19c48b0025b28ca91c916467b0637260652e61'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin Safe needs two owner approvals
  for:
  - action
  - what
- id: owners
  call: '0xbe19c48b0025b28ca91c916467b0637260652e61'
  fn: getOwners()(address[])
  is:
  - '0x4226be77178d64dfb5f665a08ff14e36a0447aac'
  - '0xa0f14d9a9df05f4d992f142edff22a35b648faea'
  - '0xb6af7c04f67b5eb61f0dc7ac4a760888ec3e3887'
  says: the admin Safe has three owners
  for:
  - what
- id: no-1271
  selector: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: swap-tx
  tx: '0x7de12303114fe3f242e398a2817451bfa3122e97c2e8b2d133bc32b537e2a2a1'
  to: '0xe146ffb504582f604438d1d6fc48091b5c7767ae'
  ok: true
  says: a real swap sent straight to this contract succeeded
  for:
  - evidence-2
- id: replay-8151
  replay: '0x7de12303114fe3f242e398a2817451bfa3122e97c2e8b2d133bc32b537e2a2a1'
  run: eip8151
  ok: true
  says: the swap still succeeds under EIP-8151 when nobody migrates
  for:
  - what
- id: replay-code
  replay: '0x7de12303114fe3f242e398a2817451bfa3122e97c2e8b2d133bc32b537e2a2a1'
  run: eip8151_signer_code
  ok: false
  says: the swap reverts when the route signer's account holds real code
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0x7de12303114fe3f242e398a2817451bfa3122e97c2e8b2d133bc32b537e2a2a1'
  run: eip8151_signer_delegated
  ok: true
  says: the swap passes when the route signer holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e146ffb5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified swap contract: both signed swap paths compare the ECDSA-recovered address with the stored
    route signer, no ERC-1271; replays show success under EIP-8151 and with a delegation, revert with real code;
    its 2-of-3 Safe admin can call setRouteSigner. PQ-17, INFORMATIONAL, confirmed (executed). Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode at 26438999: 0xa4335ca2 gates on 0xe7b, which ecrecovers via precompile 1 (all gas) and compares to slot 0x35; setRouteSigner (0x2e9) needs admin slot 0x34, a 2-of-3 Safe."
  claims: "b961e4d9caf2684a624e9fc6a986d8cb8bae104329f2781a38f2d1e8d89c41b4"
related: []
---

## What happens

This contract runs a token swap only when the stored route signer has signed the request with ECDSA. If that signer's account moves to real code, the swap reverts; an EIP-7702 delegation keeps working. Its admin, a 2-of-3 Safe, can replace the signer.

## Evidence

- The [unverified code](https://etherscan.io/address/0xe146ffb504582f604438d1d6fc48091b5c7767ae#code) compares the ECDSA-recovered address with the stored route signer and has no ERC-1271 call.
- [A real swap](https://etherscan.io/tx/0x7de12303114fe3f242e398a2817451bfa3122e97c2e8b2d133bc32b537e2a2a1) reverts when the route signer's account holds real code, and passes with a delegation.

## Reviewer notes

### Mechanism

Selector 0xa4335ca2 (offset 0x8cf) rejects a signature already in usedSignatures, then calls the check at 0xe7b with the nonce in slot 0x38 before any external call; it reverts if the check fails. The check hashes the request (0x783), wraps it in the Ethereum signed-message prefix (0xecc), recovers with a STATICCALL to precompile 1 forwarding all gas (0x853) and requires the result to equal slot 0x35, the route signer (0xeecc...c8b9 at the block). Selector 0x4a66c471 (0x36d) does the same through 0xd87 with the nonce in slot 0x39. setRouteSigner (0x2e9) requires msg.sender == slot 0x34 (admin) and writes slot 0x35. The admin is a Safe 1.4.1 with threshold 2 of 3 owners; one owner sent the replayed swap. withdraw_admin (0xdd6) lets the admin take tokens held here without a signature, but no admin function runs the swap itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code has no isValidSignature selector and the recovered address is only compared with slot 0x35.
- Ruled out: a break with nobody migrating: the replay under EIP-8151 alone succeeds, and the recovery forwards all gas.
- Ruled out: another step checking the same signer in the replayed transaction: the signature check runs before the function's first external call, and the code-at-signer run reverts after 58,026 gas.
- Ruled out: an unset or already-coded key: the route signer has no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
