---
id: paypangeaaccount-5a9c9b80-signed-shortcut-lost
format: 2
title: Signed operations stop if this account's owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a9c9b8069ce9b04c8fdcc9c856002a95018fed9'
  name: PayPangeaAccount
  project: paypangea
  code: verified
  code_url: https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code
  proxy_of: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf8a2b9d2099120d7b08cf81e7b6a8687db7a83cd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call the account directly once the owner takes real code, or send its signed operations from a wallet that vouches.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: samples/SimpleAccount.sol
  line: 108
  has: if (owner != ECDSA.recover(hash, userOp.signature))
  says: an operation's signature is recovered with ECDSA and must equal the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: core/BaseAccount.sol
  lines:
  - 40
  - 41
  has: _requireFromEntryPoint(); validationData = _validateSignature(userOp, userOpHash);
  says: the entry point's validation of an operation calls the signature check
  for:
  - evidence-1
  - what
- id: direct-exec
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: samples/SimpleAccount.sol
  lines:
  - 58
  - 60
  has: function execute(address dest, uint256 value, bytes calldata func) external { _requireFromEntryPointOrOwner();
    _call(dest, value, func);
  says: execute runs a call for the entry point or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-guard
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: samples/SimpleAccount.sol
  line: 101
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: the owner calling directly passes the guard without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-set
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: samples/SimpleAccount.sol
  lines:
  - 94
  - 95
  has: function _initialize(address anOwner) internal virtual { owner = anOwner;
  says: the owner is written only when the account is initialized
  for:
  - notes
- id: initialized
  storage: '0x5a9c9b8069ce9b04c8fdcc9c856002a95018fed9'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the account's initializer has been used, so initialize cannot set another owner
  for:
  - notes
- id: upgrade
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: samples/SimpleAccount.sol
  lines:
  - 145
  - 148
  has: function _authorizeUpgrade(address newImplementation) internal view override { (newImplementation); _onlyOwner();
  says: only the owner or the account itself can authorize an upgrade
  for:
  - notes
- id: impl
  storage: '0x5a9c9b8069ce9b04c8fdcc9c856002a95018fed9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  says: the proxy runs the PayPangeaAccount implementation
  for:
  - notes
- id: owner
  call: '0x5a9c9b8069ce9b04c8fdcc9c856002a95018fed9'
  fn: owner()(address)
  is: '0xf8a2b9d2099120d7b08cf81e7b6a8687db7a83cd'
  says: the account's owner at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xf8a2b9d2099120d7b08cf81e7b6a8687db7a83cd'
  is: empty
  says: the owner has no code, so its signatures recover today
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xf8a2b9d2099120d7b08cf81e7b6a8687db7a83cd'
  is: 0
  says: the owner has sent no transaction
  for:
  - evidence-3
- id: entrypoint
  call: '0x5a9c9b8069ce9b04c8fdcc9c856002a95018fed9'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the account trusts the ERC-4337 v0.7 entry point
  for:
  - what
- id: used
  call: '0x5a9c9b8069ce9b04c8fdcc9c856002a95018fed9'
  fn: getNonce()(uint256)
  is: 1
  says: one operation has passed validation at the entry point for this account
  for:
  - evidence-3
- id: deposit
  call: '0x5a9c9b8069ce9b04c8fdcc9c856002a95018fed9'
  fn: getDeposit()(uint256)
  is: 0
  says: the account has no deposit at the entry point
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5a9c9b8069ce9b04c8fdcc9c856002a95018fed9'
  is: 0
  says: the account holds no ETH
  for:
  - what
- id: project
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: src/PayPangeaAccount.sol
  line: 7
  has: contract PayPangeaAccount is SimpleAccount {
  says: the verified implementation names PayPangea
  for:
  - project
  - what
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
- who: r-5a9c9b80, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: SimpleAccount.sol:108 recovers only the owner with ECDSA and line 101 lets the owner call execute directly; node reads confirm owner, impl, nonce 1, zero ETH and deposit"
  claims: "2bec773e5f3df6a9069b7982e23e6d43ba457ba267e12e9f0a8469c884f028eb"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "56a928c4180a38048b99eb98b20a2c13116077839b7184c7b7c33c04786178cd"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "6b1db991d129d94a25afb1586bce29c0fa4698e845a970384ca9ed85a602e142"
related: []
---

## What happens

This PayPangea account runs operations sent through the ERC-4337 entry point when its owner signs them with ECDSA; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) accepts an operation only if ECDSA recovers the stored owner.
- [execute](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) also runs when the owner calls it directly, with no signature.
- [The account](https://etherscan.io/address/0x5a9c9b8069ce9b04c8fdcc9c856002a95018fed9) has run one signed operation; its owner is an address without code that has sent no transaction.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation slot holds 0xa4728768 (PayPangeaAccount, an unmodified SimpleAccount of eth-infinitism with entry point 0x0000000071727De22E5E9d8BAf0edAc6f37da032, v0.7). validateUserOp (BaseAccount lines 35-42) is callable only by the entry point and calls _validateSignature, which recovers the owner with ECDSA over the eth-signed userOpHash and returns SIG_VALIDATION_FAILED on mismatch (SimpleAccount lines 105-111). There is no ERC-1271 or code-size branch. execute and executeBatch accept msg.sender == entryPoint or owner (line 101), so the owner can send the same calls directly. The owner is written only by _initialize (lines 94-97), and the initializer is spent (version 1 in the ERC-7201 Initializable slot); otherwise only an upgrade, which only the owner or the account itself may authorize (lines 145-148), can change it. Under EIP-8151 an owner whose account has real code stops recovering, so operations it signs fail validation at the entry point; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: the implementation has none; _validateSignature compares ECDSA.recover with owner only (lines 105-111).
- Ruled out: an owner setter: owner is written only in _initialize, and the initializer was already used (Initializable slot is 1); an owner-authorized upgrade is the only other way.
- Ruled out: a stored or upgrade-only signer card: the owner keeps the same act by calling execute or executeBatch directly (line 101), so the code shows a lost signed shortcut, not a locked key.
- Ruled out: a break with nobody migrating: the recovery goes through OpenZeppelin ECDSA with no fixed gas; the dossier lists no replays for this address.
- Ruled out: an unused address: getNonce is 1, so one operation signed by the owner passed validation at the entry point.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
