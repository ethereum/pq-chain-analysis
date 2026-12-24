---
id: paypangeaaccount-5811a9d8-signed-shortcut-lost
format: 2
title: Wallet owner loses signed operations if its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5811a9d8e681427931b1fe4c41e7d57d02eb71f2'
  name: PayPangeaAccount
  project: paypangea
  code: verified
  code_url: https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code
  proxy_of: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x530c3b73302e822ff4bd901e911df85efeb4a421'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Send this wallet's calls directly from the owner, or upgrade it to ask the owner via ERC-1271, before the
  owner takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  line: 108
  has: if (owner != ECDSA.recover(hash, userOp.signature))
  says: a user operation counts only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: exec-gate
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  line: 101
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the entry point or a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 58
  - 61
  has: _requireFromEntryPointOrOwner();
  says: execute runs any call after the entry-point-or-owner check
  for:
  - evidence-2
  - what
- id: only-owner
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  line: 49
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: owner-only functions accept the owner directly or the account itself
  for:
  - evidence-2
- id: upgrade-gate
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 145
  - 148
  has: _onlyOwner();
  says: an upgrade is authorised only for the owner or the account itself
  for:
  - action
  - evidence-2
- id: no1271
  selector: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - action
  - evidence-1
  - what
- id: impl
  storage: '0x5811a9d8e681427931b1fe4c41e7d57d02eb71f2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  says: the proxy runs the PayPangeaAccount implementation
  for:
  - notes
- id: owner
  call: '0x5811a9d8e681427931b1fe4c41e7d57d02eb71f2'
  fn: owner()(address)
  is: '0x530c3b73302e822ff4bd901e911df85efeb4a421'
  says: the wallet's stored owner
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0x530c3b73302e822ff4bd901e911df85efeb4a421'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x530c3b73302e822ff4bd901e911df85efeb4a421'
  is: 0
  says: the owner has sent no transaction itself
  for:
  - evidence-3
- id: ep
  call: '0x5811a9d8e681427931b1fe4c41e7d57d02eb71f2'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the wallet trusts the ERC-4337 v0.7 entry point
  for:
  - evidence-3
  - what
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x5811a9d8e681427931b1fe4c41e7d57d02eb71f2'
  - 0
  is: 1
  says: the entry point has run one user operation for this wallet
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5811a9d8e681427931b1fe4c41e7d57d02eb71f2'
  is: 0
  says: the wallet holds no ETH
  for:
  - notes
- id: team
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: src/PayPangeaAccount.sol
  line: 7
  has: contract PayPangeaAccount is SimpleAccount {
  says: the verified implementation is PayPangea's account contract
  for:
  - project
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
- who: r-5811a9d8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PayPangea''s ERC-4337 account (verified SimpleAccount-based PayPangeaAccount) whose owner, a key
    without code, signs user operations by ECDSA. Moved from signer-upgrade-only (was HIGH) to signed-shortcut-lost,
    INFORMATIONAL PQ-19: if the owner''s account takes real code only relayed operations stop; the owner can still
    call execute and upgradeToAndCall directly, so nothing is locked, and the wallet holds $0. Fix: use the direct
    path, or upgrade to code that accepts ERC-1271. The refuter agreed; reader note: the one-operation count reads
    nonce key 0 only.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed userOps need ECDSA to recover the owner (SimpleAccount.sol:108, no 1271 selector) while execute accepts the owner directly (:101); node checks of owner, code, nonce and EP all match"
  claims: "25dd8dc73696f2ee5a35dca4706ebc68af7df9e60d24a2253ed314b8972cc1d9"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "9c2bc48d1a649e6cc3643cc0b78c47121829bbde0619bba640c675d1873f842e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "8e2ab6293d2c66946c12ff7ba55a41e7346c4da4ae23f08dc960bbfa109dcb7e"
related: []
---

## What happens

This wallet runs calls for its owner, sent through the ERC-4337 entry point with the owner's ECDSA signature or sent directly by the owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches.

## Evidence

- [The signature check](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) accepts an operation only when ECDSA recovers the stored owner; it has no ERC-1271 path.
- [execute](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) also takes a direct call from the owner, and only the owner can upgrade the account.
- [The owner](https://etherscan.io/address/0x530c3b73302e822ff4bd901e911df85efeb4a421) has no code and has sent no transaction itself; the entry point counts one operation for this wallet.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to PayPangeaAccount, a SimpleAccount (ERC-4337 v0.7) with one stored owner. validateUserOp, callable only by the entry point, calls _validateSignature, which recovers the owner from the EIP-191 hash of the operation with OpenZeppelin ECDSA (Solidity ecrecover, all gas forwarded) and returns failure unless it equals the stored owner. execute and executeBatch accept the entry point or the owner as msg.sender, so the owner can do the same calls without a signature. The owner is written only by initialize; no setter replaces it, but _authorizeUpgrade lets the owner (or the account itself) upgrade the implementation through upgradeToAndCall, directly or through a signed operation. Under EIP-8151 an owner with real code no longer recovers, so signed (relayed, sponsored) operations stop; its direct calls and its upgrade by direct call remain. At the block the owner is an account with no code and nonce 0, the entry point counts one operation for this wallet, and the wallet holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old root issue (owner replaceable only by an upgrade, HIGH): the owner can still call execute, executeBatch and upgradeToAndCall directly, so the act stays open by a direct call; this is the signed-shortcut notice, informational.
- Ruled out: an ERC-1271 path for an owner with code: the implementation has no isValidSignature(bytes32,bytes) selector and _validateSignature only compares the ECDSA result.
- Ruled out: an unused implementation: this address is the proxy itself, initialized with its own owner, and the entry point counts one operation for it.
- Ruled out: a key already unusable: the owner has no code at the block.
- Ruled out: a fixed gas amount: the recovery is Solidity ecrecover through OpenZeppelin ECDSA, which forwards all gas. A user operation's signed verification gas limit could be tight under the new price; the dossier has no replay, so that is not shown here.
- Ruled out: the entry point's own re-check of pending operations is the entry point's issue, not this wallet's.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
