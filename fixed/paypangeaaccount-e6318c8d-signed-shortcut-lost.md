---
id: paypangeaaccount-e6318c8d-signed-shortcut-lost
format: 2
title: Smart account owner with real code loses signed operations, keeps execute
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  name: PayPangeaAccount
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
action: Before the owner takes real code, plan on direct execute calls, or upgrade to logic that asks an owner with
  code via ERC-1271.
evidence_level: source
checks:
- id: impl
  storage: '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a472876833d58ae7b14929ee11607d42e667ace2'
  says: the proxy runs PayPangeaAccount 0xa472…ace2
  for:
  - notes
- id: init
  storage: '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy has been initialized
  for:
  - notes
- id: owner
  call: '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  fn: owner()(address)
  is: '0xf8a2b9d2099120d7b08cf81e7b6a8687db7a83cd'
  says: the account's single owner
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0xf8a2b9d2099120d7b08cf81e7b6a8687db7a83cd'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
- id: ownernonce
  nonce: '0xf8a2b9d2099120d7b08cf81e7b6a8687db7a83cd'
  is: 0
  says: the owner has sent no transaction itself
  for:
  - notes
- id: ep
  call: '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the ERC-4337 entry point that relays signed operations
  for:
  - what
- id: epnonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  - '0'
  is: '1'
  says: the entry point has accepted one signed operation for this account
  for:
  - evidence-3
- id: ecdsa
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  lines:
  - 107
  - 110
  has: if (owner != ECDSA.recover(hash, userOp.signature)) return SIG_VALIDATION_FAILED;
  says: a user operation is valid only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: execgate
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  line: 101
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the entry point or the owner's own call
  for:
  - evidence-2
  - what
- id: upgauth
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  lines:
  - 145
  - 148
  has: function _authorizeUpgrade(address newImplementation) internal view override { (newImplementation); _onlyOwner();
    }
  says: an upgrade is allowed to the owner (or the account itself)
  for:
  - action
- id: direct
  call: '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf8a2b9d2099120d7b08cf81e7b6a8687db7a83cd'
  is: 0x
  says: the owner calls execute directly, with no signature, and it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: others
  call: '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another caller is refused
  for:
  - evidence-2
- id: upgdirect
  call: '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  data: '0x4f1ef286000000000000000000000000a472876833d58ae7b14929ee11607d42e667ace200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf8a2b9d2099120d7b08cf81e7b6a8687db7a83cd'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: setonce
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  lines:
  - 90
  - 95
  has: function initialize(address anOwner) public virtual initializer {
  says: owner is written through the one-time initializer
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe6318c8d59d8021687112e215d860f8e1c7fb135'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - evidence-3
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
- who: r-e6318c8d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: SimpleAccount.sol:107-110 recovers only the owner with ECDSA, 1626ba7e absent; eth_calls from the owner to execute and upgradeToAndCall succeed while others are refused"
  claims: "f57cb265c732b373098d1a7e5b433254ecbcbfcd22022bfb04230f84f3ddeb89"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "818d7a8ab8e2284860c48163407cde34e1812448d7951e6280a26496f870ecfd"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "8f41bbe81efe2566f89cf972785c6c89e564c94168060b5755008566d7dbb441"
related: []
---

## What happens

This account runs a user operation when its owner signs it with ECDSA, and also lets the owner call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) fails a user operation unless ECDSA recovers the stored owner; there is no ERC-1271 path.
- [execute](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) accepts the owner's own call: a direct call from owner 0xf8a2…83cd succeeds and other callers are refused.
- The [account](https://etherscan.io/address/0xe6318c8d59d8021687112e215d860f8e1c7fb135) holds no ETH; its owner has no code, and the entry point has accepted one signed operation for it.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds PayPangeaAccount 0xa472…ace2, which is eth-infinitism's SimpleAccount unchanged (constructor only). The proxy is initialized (Initializable slot = 1) and its owner is 0xf8a2…83cd, an account with no code and nonce 0. validateUserOp, called by EntryPoint v0.7 0x0000…a032, reaches _validateSignature (SimpleAccount.sol line 108), which recovers the user operation's signer with OpenZeppelin ECDSA.recover and returns SIG_VALIDATION_FAILED unless it equals owner; there is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing once the owner's account has real code, so every signed operation fails. execute and executeBatch (line 101) also accept msg.sender == owner, and upgradeToAndCall is gated by _onlyOwner (lines 49, 145-148), which accepts the owner or the account itself. So an owner whose account has real code still moves funds and can upgrade the account by calling it directly; only relayed, signed operations are lost. owner is written only in _initialize (line 95), behind the initializer, so no setter replaces it; an upgrade can.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old root issue, a key only an upgrade replaces: the owner itself keeps execute, executeBatch and upgradeToAndCall by direct call (eth_call from the owner succeeds at the block), so a migrated owner loses only the signed path.
- Ruled out: an ERC-1271 path for an owner with code: _validateSignature compares owner with ECDSA.recover only, and 0x1626ba7e is absent from the implementation's code.
- Ruled out: an unused implementation: this address is an initialized proxy with its own owner, and the entry point's nonce for it is 1.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls ecrecover with all remaining gas; the dossier lists no replays of this address.
- Ruled out: a stored-key setter: owner is assigned only in _initialize (line 95), reached once through the initializer.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
