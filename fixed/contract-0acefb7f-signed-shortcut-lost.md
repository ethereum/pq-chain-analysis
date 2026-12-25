---
id: contract-0acefb7f-signed-shortcut-lost
format: 2
title: Owner whose account takes real code loses signed user operations here
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  code: bytecode
  code_url: https://etherscan.io/address/0x0acefb7fc888a6ff74eace243e700abb456c90d4#code
  copies: 6
  family: f1617082c4b5ed0d38a39cb31ab5ac2a
  upgradeable: 'no'
  admin: '0x474a4cc792930d395c3f8f7bc9029dd0ba169f1f'
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner's account takes real code, act by calling execute directly, or set a new owner key with
  setOwner.
evidence_level: bytecode
checks:
- id: dispatcher
  bytecode: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  has: 5f3560e01c806313af4035146100585780633a871cdd146100805780638da5cb5b146100bc578063b0d691fe146100e6578063b61d27f6146101105761005456
  says: 'the dispatcher lists five functions: setOwner, validateUserOp, owner, entryPoint, execute'
  for:
  - notes
- id: validate-gate
  bytecode: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  has: 7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d278973ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146103d3
  says: validateUserOp reverts unless the caller is EntryPoint v0.6
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  has: 5f6001888386866040515f815260200160405260405161072d9493929190610e4d565b6020604051602081039080840390855afa15801561074d
  says: the signature is recovered by a STATICCALL to precompile 0x01 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: cmp-owner
  bytecode: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  has: 6020604051035190505f8054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the owner in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: fail-1
  bytecode: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  has: 5b6103fa57600190506104b056
  says: when the comparison fails, validateUserOp returns 1, a signature failure
  for:
  - evidence-1
- id: exec-owner
  bytecode: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  has: 7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d278973ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614806105a257505f8054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: execute accepts the entry point or a call whose sender is the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setowner-gate
  bytecode: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  has: 3373ffffffffffffffffffffffffffffffffffffffff1614806101dc57505f8054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: setOwner accepts the entry point or a call whose sender is the owner in slot 0
  for:
  - action
  - evidence-2
  - what
- id: setowner-store
  bytecode: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  has: 805f806101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setOwner writes the new owner into slot 0
  for:
  - action
- id: no-1271
  bytecode: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: owner-slot
  storage: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  slot: '0x0'
  is: '0x474a4cc792930d395c3f8f7bc9029dd0ba169f1f'
  says: the owner in slot 0 is 0x474a…9f1f
  for:
  - what
  - whose
- id: owner-code
  code: '0x474a4cc792930d395c3f8f7bc9029dd0ba169f1f'
  is: empty
  says: the owner is a plain address with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x474a4cc792930d395c3f8f7bc9029dd0ba169f1f'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: exec-direct-owner
  call: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x474a4cc792930d395c3f8f7bc9029dd0ba169f1f'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-direct-other
  call: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not authorized
  says: another address cannot call execute
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  is: '4945532'
  says: the account holds 4.945532 USDC
  for:
  - evidence-3
  - whose
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  - 0
  is: 4
  says: EntryPoint v0.6 has run four user operations for this account (nonce key 0)
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x0acefb7fc888a6ff74eace243e700abb456c90d4'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0acefb7f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified ERC-4337 account (EntryPoint v0.6), judged from bytecode (candidate): validateUserOp
    accepts a user operation only when ECDSA recovers the stored owner, no ERC-1271; the owner (no code) can still
    call execute and setOwner directly. Moved from rotate-signer-before-migrating to signed-shortcut-lost: the owner
    loses only the signed route. INFORMATIONAL PQ-19 (was LOW). Holds 4.95 USDC. The 5 other copies are not covered.
    No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp's ecrecover gate on the slot-0 owner, the owner's direct execute/setOwner (exec-direct-owner ok, other reverts) and no 1271 all pass on the node; PQ-19 fits"
  claims: "d4b1cb0f214d63f0bc2dc21d5c304130f82a0e20ab1082bf1a36b8a7c951ce87"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "c0e24885cfe56a5b876ff182deda5281d87617143190be7bd1bc825d1ed22d1a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "0ef41b7731fa627216c3f74a5729116fd60c1f5dc232b8287a38c65fd35cd00a"
related: []
---

## What happens

This ERC-4337 account runs a user operation only when ECDSA recovers its stored owner from the signature; the owner can also call execute or setOwner directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x0acefb7fc888a6ff74eace243e700abb456c90d4#code) recovers the signer with ECDSA and fails the operation unless it is the stored owner.
- [execute and setOwner](https://etherscan.io/address/0x0acefb7fc888a6ff74eace243e700abb456c90d4#code) also accept a direct call from the owner, with no signature.
- The [account](https://etherscan.io/address/0x0acefb7fc888a6ff74eace243e700abb456c90d4) holds 4.95 USDC; its entry point counts four user operations.

## Reviewer notes

### Mechanism

Unverified 3,886-byte ERC-4337 account for EntryPoint v0.6 (0x5ff137d4…2789, an immutable). The dispatcher has five functions: setOwner, validateUserOp, owner, entryPoint, execute. validateUserOp reverts unless the caller is the entry point, then requires a 65-byte signature, normalises v, rejects high s, and STATICCALLs precompile 0x01 with all remaining gas on the raw userOpHash. The recovered address is compared with the owner in slot 0; on a mismatch it returns 1 (signature failure) and pays no prefund, on a match it pays the missing funds to the entry point and returns 0. execute(address,uint256,bytes) and setOwner(address) accept the entry point or a direct call from the owner in slot 0; setOwner refuses the zero address, emits an event and writes slot 0. The owner 0x474a…9f1f is a plain address (no code) with nonce 0, so it has only signed user operations so far; the entry point's nonce for this account is 4. There is no ERC-1271 selector and no code-size branch, so an owner with real code never passes validateUserOp, while its direct calls to execute and setOwner still work.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a stored key the account refuses until it is replaced (the row's old root issue): the owner keeps execute and setOwner by direct call, confirmed by an eth_call from the owner that succeeds and one from another address that reverts with Not authorized.
- Ruled out: an ERC-1271 path for an owner with code: the selector 0x1626ba7e is absent and validateUserOp only compares the recovered address with slot 0.
- Ruled out: a break with nobody migrating: the recovery STATICCALL forwards all remaining gas (GAS before STATICCALL), no fixed amount.
- Ruled out: an unset owner: slot 0 holds 0x474a4cc792930d395c3f8f7bc9029dd0ba169f1f, a plain address.
- Ruled out: the five other addresses running this code were not read here; each has its own owner and holdings.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
