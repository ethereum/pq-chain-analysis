---
id: contract-8490c7b1-rotate-signer-before-migrating
format: 2
title: Smart-account keeper key must be rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a keeper moves to real code; the owner can then add a new keeper key with setKeeper.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  code: bytecode
  code_url: https://etherscan.io/address/0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469#code
  copies: 2
  family: a43a8ac9691b04d37d96b3323356ef70
  upgradeable: 'no'
  admin: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Add a new keeper key with setKeeper and remove the old one before moving a keeper's account to real code.
evidence_level: bytecode
checks:
- id: validate-sel
  selector: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: the module has the ERC-4337 user operation validation entry
  for:
  - what
- id: ecrecover
  bytecode: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: keeper-lookup
  bytecode: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  has: 6005602052604081205460ff16
  says: after recovery the code reads the recovered address's entry in the keeper mapping at slot 5
  for:
  - evidence-1
  - justification
  - what
- id: keeper-slot
  storage: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  slot: '0x9bab273111ae0986f980edb8ffd34b56dec13d4015a38d9d65b3064d80caa444'
  is: 1
  says: the owner's entry in the slot-5 keeper mapping is set
  for:
  - what
- id: owner
  call: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  fn: owner()(address)
  is: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  says: the owner is 0x38cead40...
  for:
  - action
  - justification
  - what
- id: owner-keeper
  call: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  fn: isKeeper(address)(bool)
  args:
  - '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  is: true
  says: the owner's address is a keeper
  for:
  - what
- id: owner-code
  code: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  is: empty
  says: the owner and keeper account has no code at the block
  for:
  - what
- id: no-1271
  bytecode: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: no-1271-oz
  bytecode: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the code either
  for:
  - evidence-1
- id: setkeeper-sel
  selector: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  fn: setKeeper(address,bool)
  says: the module has setKeeper
  for:
  - evidence-2
- id: keeper-event
  bytecode: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  has: 786c9db967bf0c6b16c7c91adae8a8c554b15a57d373fa2059607300f4616c00
  says: the code emits KeeperUpdated(address,bool)
  for:
  - evidence-2
- id: setkeeper-owner
  call: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  data: '0xd1b9e853000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  is: 0x
  says: the owner can call setKeeper to add a keeper
  for:
  - action
  - evidence-2
  - justification
- id: setkeeper-other
  call: '0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469'
  data: '0xd1b9e853000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf1d1aba8bd488c0f0b1ea4d2085b243091f9d410'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x7801da3c3f88c715d0c792a714c9fa5322aa2bd1'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: "account 0x7801da3c..., whose operations this module validates, trusts EntryPoint v0.8"
  for: [what]
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8490c7b1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified smart-account validator, read from bytecode (stays a candidate): a user operation
    passes only when ecrecover (all gas) returns an address in the slot-5 keeper list; zero rejected; no ERC-1271
    selector in either form. The keeper is the owner (no code), who can replace keepers with setKeeper; anyone else
    is refused. Published replays: passes under EIP-8151, reverts when the keeper has code, passes with an EIP-7702
    delegation. Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed.
    Lead: the paymaster 0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981 signs with the same key.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode reads keepers[recovered] (slot 5) after ecrecover; owner is a keeper with no code; setKeeper owner-only by eth_call; no pause guard found (0x8432e3a6 is setDeadlineWindow)."
  claims: "c487ac48f6f6abf4b0aab42e3188bb1549b2b035bb3f4cdb462736eb3e2ca4c3"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers a stored keeper in the bundler's transaction, before the keeper's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "1762d1dc63fa559cb80b3eae6c1d298b3e9b7bb329ea1ee82fabc810a30322c4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "1587cef2d65f589ca3744c671e9ec5705754a72404ecac30bb54c67cb12b85ee"
related: []
---

## What happens

This smart-account validator module accepts a user operation when its signature recovers to an address marked as a keeper. If a keeper's account takes real code, it can send the operation to EntryPoint v0.8 itself, so its wallet vouches first; the owner can also name a new keeper by a direct call.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469#code) recovers the signer with ECDSA and checks it against the keeper list; it never asks a signer through ERC-1271.
- In the [bytecode](https://etherscan.io/address/0x8490c7b1f0a404d32cda9f9e5665c8bda66d0469#code), setKeeper lets the owner add or remove keepers and refuses any other caller.

## Reviewer notes

### Mechanism

Unverified ERC-7579 validator module (isModuleType 1) used with EntryPoint v0.8. validateUserOp (0x97003203) checks the call (execute, an allowed account per the router 0xc2c6aade...), the paymaster and a deadline, then runs OpenZeppelin tryRecover (precompile 1 called with all gas, offset 0xe54) and, when recovery succeeds, reads keepers[recovered] in mapping slot 5 (offset 0x879-0x893); it returns 0 for a keeper and 1 (validation failed) otherwise. setKeeper(address,bool) is owner-only (OwnableUnauthorizedAccount 0x118cdaa7 for others), writes slot 5 and emits KeeperUpdated. Owner (slot 0) is 0x38cead40..., an EOA with nonce 26 and no code, itself a keeper (slot 5 entry = 1). The owner calls setKeeper directly, so it can rotate keepers even after its own account takes code; Ownable2Step lets it hand over ownership.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a keeper with code: neither 0x1626ba7e nor its shifted form 0b135d3f is in the code; isValidSignatureWithSender (0xf551e2ee) returns the constant 0xffffffff.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (PUSH1 1, GAS, STATICCALL), and the study's replay of 0x9b458e42... under EIP-8151 alone succeeds.
- Ruled out: citing the replay 0x9b458e42... whose signer-with-code run reverts: the same user operation's paymaster 0x8f421f3b... has signingAuthority() = the same key 0x38cead40..., so the revert is not this contract's alone; evidence stays bytecode. That paymaster may need its own notice.
- Ruled out: an unused implementation: not a proxy, owner set, and real user operations validated by it in the 90 days to the block (dossier window: 7 recoveries of 0x38cead40...).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Which other addresses are keepers at the block? Only KeeperUpdated logs show the full list; the card names only the owner's key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
