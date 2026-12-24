---
id: paypangeaaccount-fa1d2757-signed-shortcut-lost
format: 2
title: Owner moving to real code loses this PayPangea account's signed operations
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa1d2757d021438ab9da7473e1140989dd18a079'
  name: PayPangeaAccount
  code: verified
  code_url: https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code
  proxy_of: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell the owner that signed operations stop if its account takes real code, and that it can still call execute
  directly.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 107
  - 110
  has: if (owner != ECDSA.recover(hash, userOp.signature)) return SIG_VALIDATION_FAILED;
  says: a signed operation fails unless ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 58
  - 61
  has: function execute(address dest, uint256 value, bytes calldata func) external { _requireFromEntryPointOrOwner();
    _call(dest, value, func);
  says: execute makes any call once the caller passes _requireFromEntryPointOrOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  line: 101
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: the entry point or the owner itself may call execute, so the owner has a direct path without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 145
  - 148
  has: function _authorizeUpgrade(address newImplementation) internal view override { (newImplementation); _onlyOwner();
  says: only the owner or the account itself can upgrade the account
  for:
  - notes
- id: impl
  storage: '0xfa1d2757d021438ab9da7473e1140989dd18a079'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  says: the proxy runs the PayPangeaAccount implementation
  for:
  - evidence-1
  - what
- id: owner
  call: '0xfa1d2757d021438ab9da7473e1140989dd18a079'
  fn: owner()(address)
  is: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  says: the account's owner, its only signer
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: empty
  says: the owner's account has no code at the block, so its signatures count today
  for:
  - evidence-2
- id: entrypoint
  call: '0xfa1d2757d021438ab9da7473e1140989dd18a079'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the account trusts the ERC-4337 v0.7 entry point
  for:
  - what
- id: used
  call: '0xfa1d2757d021438ab9da7473e1140989dd18a079'
  fn: getNonce()(uint256)
  is: 1
  says: one signed operation has run through the entry point
  for:
  - notes
- id: inited
  storage: '0xfa1d2757d021438ab9da7473e1140989dd18a079'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy was initialized
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa1d2757d021438ab9da7473e1140989dd18a079'
  is: 0
  says: the account holds no ETH
  for:
  - notes
- id: no1271
  selector: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation answers no ERC-1271 query
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-fa1d2757, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A PayPangea account (verified PayPangeaAccount, SimpleAccount-based ERC-4337 wallet) whose owner,
    an account without code, signs user operations by ECDSA with no ERC-1271 path. Moved from signer-upgrade-only
    (was HIGH) to signed-shortcut-lost, INFORMATIONAL PQ-19: if the owner''s account takes real code only relayed
    operations stop; the owner can still call execute and upgradeToAndCall directly, so nothing is locked, and the
    account holds $0. Fix: use the direct path, or upgrade to code that accepts ERC-1271. Same code and outcome
    as 0x5811a9d8 (batch 5); this copy keeps its own row and card per the README''s family rule. The refuter agreed
    with every part.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SimpleAccount.sol:107-110 fails ops unless ECDSA recovers the owner, no 1271 selector; line 101 keeps the owner direct execute; node reads confirm owner, impl and nonce"
  claims: "9dfec9ab48766d881d00e089664fb0f081edae2b4de0e14aead833d642847fdd"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "f4162f58d8fa571281cb9ef05dc570a4dc7940a881afaa7080ffcb78ff69347e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "f05a952f6f8e782660836b3ca8b41b242f4578cbe8b7849e5f4aba71fd091125"
related: []
---

## What happens

This PayPangea account runs operations its owner signs with ECDSA through the ERC-4337 entry point, and also takes the owner's direct calls. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) fails an operation unless ECDSA recovers the stored owner.
- [execute](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) also accepts a direct call from the owner, an account without code.

## Reviewer notes

### Mechanism

The proxy delegates to PayPangeaAccount, a copy of the ERC-4337 SimpleAccount sample. validateUserOp, callable only by the entry point 0x0000000071727De22E5E9d8BAf0edAc6f37da032, calls _validateSignature, which hashes the operation hash as an Ethereum signed message, recovers it with OpenZeppelin ECDSA.recover and returns SIG_VALIDATION_FAILED unless the result equals the stored owner. execute and executeBatch accept msg.sender equal to the entry point or the owner, so the owner can do the same act by a direct call. The owner is set once by initialize; no function replaces it, but the owner (or the account itself) can call upgradeToAndCall, which _authorizeUpgrade gates with _onlyOwner, and move the account to code that trusts another key or asks ERC-1271. At the block the owner is 0xd770d4aec280b140741ee2e10bc5125da9bddc37, an account without code, the account's entry point nonce is 1 (one signed operation ran), and it holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: _validateSignature has none (lines 105-111), and the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: an unused implementation: this is the proxy in use; its EIP-1967 slot points at 0xa4728768, initialize ran (initializable slot is 1), the owner is set and the entry point nonce is 1.
- Ruled out: the old root issue signer-upgrade-only: the stored owner is replaceable only by an upgrade, but the owner keeps direct calls to execute, executeBatch and upgradeToAndCall, so moving to real code loses only the signed shortcut.
- Ruled out: a break with nobody migrating: ECDSA.recover calls the precompile without a fixed gas amount; the dossier holds no replay of this account's operations, so no tight signed verification gas limit was measured.
- Ruled out: a signature another party acts on and that is re-checked later: the entry point checks the signature in the same handleOps call that executes the operation.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
