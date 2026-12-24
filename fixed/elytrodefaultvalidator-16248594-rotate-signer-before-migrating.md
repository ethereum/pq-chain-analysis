---
id: elytrodefaultvalidator-16248594-rotate-signer-before-migrating
format: 2
title: A wallet validator stops accepting an ECDSA owner once its account takes code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the stored owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x162485941ba1faf21013656dab1e60e9d7226dc0"
  name: "ElytroDefaultValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x162485941ba1faf21013656dab1e60e9d7226dc0#code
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
impact: liveness
action: Add a new owner, or a passkey, to each wallet before an ECDSA owner's account takes real code.
evidence_level: source
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a193-6f86-74a7-8cba-0f49b60d53d0, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source recovers ECDSA owners with no ERC-1271 branch, in validation; the wallets run calls only for the entry point. Four wallets use it, two with no guardians set, so the owner must act before migrating."
  claims: "0e4b7fc8938503bbe117ccd7518bef955a4795c9dfe43b9fb1094909cbe7d1f3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The stored owner signs for its own account, which trusts EntryPoint v0.7; it can send handleOps itself, so its wallet vouches first: covered."
  claims: "9a600402b6f3486a3fa5a75b32fe55d217fc5f6564d98705fda7d3ebb2dd7af1"
related: []
checks:
- id: recover
  source: '0x162485941ba1faf21013656dab1e60e9d7226dc0'
  file: contracts/validator/ElytroDefaultValidator.sol
  line: 138
  has: ECDSA.tryRecover(rawHash, rawSignature)
  says: an ECDSA signature type is recovered with plain ECDSA, with no ERC-1271 branch
  for:
  - what
  - evidence-1
  - justification
- id: owner-compare
  source: '0x162485941ba1faf21013656dab1e60e9d7226dc0'
  file: contracts/validator/ElytroDefaultValidator.sol
  line: 128
  has: return IOwnable(address(msg.sender)).isOwner(recovered);
  says: the recovered address must be an owner stored in the calling wallet
  for:
  - what
  - evidence-1
- id: in-validation
  source: '0x162485941ba1faf21013656dab1e60e9d7226dc0'
  file: contracts/validator/ElytroDefaultValidator.sol
  lines:
  - 44
  - 48
  has: bool ownerCheck = _isOwner(recovered);
  says: the check runs in validateUserOp, the wallet's user-operation validation
  for:
  - what
  - notes
- id: validator-installed
  call: '0x43333dcb00a571e4f19de4275a278d2739ff5624'
  fn: listValidator()(address[])
  is:
  - '0x162485941ba1faf21013656dab1e60e9d7226dc0'
  says: a wallet at the block uses this validator as its only validator
  for:
  - what
  - notes
- id: ecdsa-owner
  call: '0x43333dcb00a571e4f19de4275a278d2739ff5624'
  fn: listOwner()(bytes32[])
  is:
  - '0x0000000000000000000000009fce06105a9046e77964f5df5db5f3d5d889a88f'
  says: that wallet's only owner is a plain account key
  for:
  - what
  - notes
- id: owner-plain
  code: '0x9fce06105a9046e77964f5df5db5f3d5d889a88f'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: execute-entrypoint-only
  call: '0x43333dcb00a571e4f19de4275a278d2739ff5624'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  - '0x'
  from: '0x9fce06105a9046e77964f5df5db5f3d5d889a88f'
  reverts_with: '0x901db2b5'
  says: the owner cannot call the wallet directly (CALLER_MUST_BE_ENTRY_POINT); only the entry point can
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: add-owner
  source: '0x186b91ae45dd22def329bf6b4233cf910e157c84'
  file: lib/soulwallet-core/contracts/base/OwnerManager.sol
  lines:
  - 52
  - 54
  has: ownerManagementAccess();
  says: the wallet adds an owner by a call from itself (a user operation) or from a module
  for:
  - justification
  - action
- id: used
  tx: '0x9ab01068a1d3aaf11dc7be701bdc0950ae19da37e2f354de7a312d00923791c0'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a user operation of that wallet was validated this way
  for:
  - evidence-3
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - justification
- id: no-guardian
  call: '0x36693563e41bcbdc8d295bd3c2608eb7c32b1ccb'
  fn: getSocialRecoveryInfo(address)(bytes32,uint256,uint256)
  args:
  - '0xd678cd47f6c2ff9cfa340c415eaa5446c59f3c45'
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 5
  says: another wallet with this validator has no guardians set in its recovery module
  for:
  - notes
- id: no-guardian-wallet
  call: '0xd678cd47f6c2ff9cfa340c415eaa5446c59f3c45'
  fn: listValidator()(address[])
  is:
  - '0x162485941ba1faf21013656dab1e60e9d7226dc0'
  says: that wallet's only validator is this one
  for:
  - notes
- id: "entrypoint"
  call: "0x43333dcb00a571e4f19de4275a278d2739ff5624"
  fn: "entryPoint()(address)"
  is: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  says: "the account trusts EntryPoint v0.7"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
---

## What happens

Elytro wallets use this validator to check their owners' signatures on user operations. It recovers an ECDSA owner's signature and asks the wallet whether that address is an owner. An owner whose account takes real code can send its operation itself through EntryPoint v0.7 and vouch first.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x162485941ba1faf21013656dab1e60e9d7226dc0#code) recovers an ECDSA owner signature and accepts it only if the calling wallet lists that address as an owner.
- [A wallet using it](https://etherscan.io/address/0x43333dcb00a571e4f19de4275a278d2739ff5624) has one owner, a plain key, and runs calls only for the entry point.
- [A user operation](https://etherscan.io/tx/0x9ab01068a1d3aaf11dc7be701bdc0950ae19da37e2f354de7a312d00923791c0) was validated this way.

## Reviewer notes

### Mechanism

The validator is stateless. validateUserOp (lines 31–53) decodes a signature type: types 0 and 1 are ECDSA, recovered with OpenZeppelin `ECDSA.tryRecover` (line 138); types 2 and 3 are WebAuthn passkeys. It then calls `isOwner(recovered)` on the calling wallet (line 128). validateSignature, used for the wallet's ERC-1271 answer, does the same. The wallets are Elytro accounts (implementation 0x186b91ae…7c84, verified): execute and executeBatch accept only the entry point, and owners are added or reset only by the wallet itself or by a module. The owner can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches for its signature. Passkey owners are not affected.

### Checks

- eth_getCode at block 26,680,000: 8,332 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Routescan for 0x162485941ba1faf21013656dab1e60e9d7226dc0: verified, name ElytroDefaultValidator
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- the validator has no SLOAD or SSTORE in its code: owners live in each wallet
- wallet 0x43333dcb…5624 at the block: an ERC-1967 proxy to the Elytro implementation, one validator (this one),
  one owner (0x9fce…a88f, no code, 148 transactions), and one module 0x36693563…1ccb (SocialRecoveryModule on
  Routescan) authorised for resetOwner and resetOwners
- ruled out: an ERC-1271 call to the owner (the 0x1626ba7e in the code is the validator's own return value)
- Use: traces of blocks 20,000,000 to 26,690,000 show four wallets calling this validator, each with one ECDSA owner and the same recovery module. Two of them set guardians there, who can reset the owner after a delay by signature, ERC-1271 or a direct approval. The other two, 0x27ac8690…2ea5 and 0xd678cd47…3c45, set none, so only a user operation signed by the owner can replace it.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: set aside earlier as a wallet whose owner sends its own transaction; re-read: the owner's signature
  is checked only inside user-operation validation of wallets that the owner cannot call directly.
- 2026-12-23: #4797: confirmed by another agent; the question on wallets and guardians is answered.
- 2026-12-24: #5006: re-judged by the owner's self-bundling ruling of 2026-12-23 and moved to fixed/: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches.
