---
id: paypangeaaccount-9e35b2bb-signed-shortcut-lost
format: 2
title: PayPangea account owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  name: PayPangeaAccount
  code: verified
  code_url: https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code
  proxy_of: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a472876833d58ae7b14929ee11607d42e667ace2'
  says: the proxy runs the verified PayPangeaAccount implementation
  for:
  - notes
- id: ep
  call: '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the wallet trusts EntryPoint v0.7
  for:
  - evidence-3
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  - '0'
  is: '1'
  says: the EntryPoint has run one user operation of this wallet (nonce key 0)
  for:
  - evidence-3
- id: recover
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 105
  - 111
  has: if (owner != ECDSA.recover(hash, userOp.signature))
  says: a user operation passes only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/core/BaseAccount.sol
  lines:
  - 35
  - 44
  has: validationData = _validateSignature(userOp, userOpHash);
  says: validateUserOp checks the signature through _validateSignature
  for:
  - evidence-1
- id: ecrec
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with all gas and no code check
  for:
  - notes
- id: no1271
  selector: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 100
  - 102
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the EntryPoint or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-src
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 145
  - 148
  has: _onlyOwner();
  says: an upgrade needs the owner or the wallet itself as caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  fn: owner()(address)
  is: '0xD770D4aeC280b140741Ee2E10bc5125da9BDDC37'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: 0
  says: the owner has sent no transaction itself
  for:
  - notes
- id: exec-owner
  call: '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  data: '0xb61d27f6000000000000000000000000d770d4aec280b140741ee2e10bc5125da9bddc37000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  data: '0xb61d27f6000000000000000000000000d770d4aec280b140741ee2e10bc5125da9bddc37000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  data: '0x4f1ef286000000000000000000000000a472876833d58ae7b14929ee11607d42e667ace200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  data: '0x4f1ef286000000000000000000000000a472876833d58ae7b14929ee11607d42e667ace200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - evidence-2
- id: init
  call: '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot set another owner (InvalidInitialization)
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8'
  is: '0'
  says: the wallet holds no ETH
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
- who: r-9e35b2bb, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: SimpleAccount.sol:105-111 recovers only the owner with ECDSA, no 1271; line 101 and 145-148 plus node calls show the owner keeps execute and upgrade directly"
  claims: "11eea035ab1c2dd0cd17716e86bcfc749143e903712bf117c790bcf7eb44c823"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "bf34e274ab766bfeb37c5695aa6401dc1b0f9927417eb7ae0cc058d9abf416e3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "17abe149afb2841bdfa64e6ca78e64724497052b84b0ee3dc493ea11ae70857f"
related: []
---

## What happens

This PayPangea wallet runs a user operation only when ECDSA recovers its owner; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the wallet.
- The [wallet](https://etherscan.io/address/0x9e35b2bba6bcf0a6cc301555e34665c599d5f1e8) holds no ETH; its EntryPoint counts one user operation of it.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of PayPangeaAccount 0xa472876833d58ae7b14929ee11607d42e667ace2, an unchanged SimpleAccount (EntryPoint v0.7 0x0000000071727de22e5e9d8baf0edac6f37da032). validateUserOp (BaseAccount, line 41) calls _validateSignature (SimpleAccount, lines 105-111), which compares the stored owner with ECDSA.recover of the eth-signed user operation hash; OpenZeppelin's recover calls ecrecover with all gas and no code check (ECDSA line 142). owner is written only by initialize (line 90), which reverts as already initialized at the block. execute and executeBatch accept the EntryPoint or a direct call from the owner (line 101), and _authorizeUpgrade (lines 145-148) lets the owner, or the wallet itself, upgrade through upgradeToAndCall. The owner 0xd770...dc37 has no code and nonce 0: it has only signed user operations, but as a plain address it can send a transaction itself. An owner whose account takes real code no longer passes _validateSignature, but keeps execute, executeBatch and upgradeToAndCall by direct call, so only the signed route is lost. An EIP-7702 delegation at the owner still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's upgrade-only signer issue: there is no owner setter, but the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), so this is a lost signed shortcut, not a key the wallet refuses until an upgrade.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature(bytes32,bytes) selector, and _validateSignature asks no account.
- Ruled out: a new owner through initialize: it reverts with InvalidInitialization at the block.
- Ruled out: a break with nobody migrating: the recovery gets all gas, no fixed amount; the dossier lists no replays for this address.
- Ruled out: an unused implementation: this is an initialized proxy with its own owner, and its EntryPoint nonce is 1; it holds no ETH and the tool found no priced tokens.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
