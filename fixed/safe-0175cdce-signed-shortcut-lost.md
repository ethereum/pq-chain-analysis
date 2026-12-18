---
id: safe-0175cdce-signed-shortcut-lost
format: 2
title: Safe owners' ECDSA signatures stop counting once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it still approves on-chain, and the owners
  can swap it out.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  name: Safe
  code: verified
  code_url: https://etherscan.io/address/0xeb53f5f6795c9513a1902b9b53f9db17006bfd22#code
  proxy_of: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  copies: 2
  family: eb674171e63611f29223e80315a66542
  upgradeable: 'yes'
  admin: '0x45407e1ba87e49c2879647493b3bb3ee2d225067'
value:
  usd: 32
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have an owner approve on-chain with approveHash, or swap it out with swapOwner, before its account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  file: contracts/Safe.sol
  line: 232
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an entry with v other than 1 or above 30 recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: ethsign
  source: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  file: contracts/Safe.sol
  lines:
  - 223
  - 224
  has: keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash))
  says: an entry with v above 30 recovers an eth_sign ECDSA signature
  for:
  - evidence-1
- id: ownercheck
  source: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  file: contracts/Safe.sol
  line: 234
  has: owners[currentOwner] == address(0)
  says: each recovered or approving address must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: approved
  source: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  file: contracts/Safe.sol
  line: 219
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0) revertWithError("GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  file: contracts/Safe.sol
  lines:
  - 280
  - 284
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the implementation
  for:
  - evidence-1
- id: no1271-legacy
  bytecode: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 magic value is absent from the implementation
  for:
  - evidence-1
- id: approve-o1
  call: '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x63fac9201494f0bd17b9892b9fae4d52fe3bd377'
  is: ''
  says: owner 0x63fa...d377 can approve a hash by a direct call at the block
  for:
  - action
  - evidence-2
- id: approve-o2
  call: '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x276765dc82fe6deb210ff2892c44d21b6fa3a8ec'
  is: ''
  says: owner 0x2767...a8ec can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o3
  call: '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x5748c30ff68db1776b4418cf94a6c3f35dcf5b43'
  is: ''
  says: owner 0x5748...5b43 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o4
  call: '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x646632b7552e0d7603a6967a38e93702869bb505'
  is: ''
  says: owner 0x6466...b505 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: a non-owner cannot approve
  for:
  - evidence-2
- id: swap
  source: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  file: contracts/base/OwnerManager.sol
  lines:
  - 86
  - 96
  has: owners[prevOwner] = newOwner;
  says: swapOwner, callable only as authorized, puts a new owner in the old one's place
  for:
  - action
  - justification
- id: selfauth
  source: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - action
  - justification
- id: threshold
  call: '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner approvals are needed
  for:
  - what
- id: owners
  call: '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  fn: getOwners()(address[])
  is:
  - '0x63fac9201494f0bd17b9892b9fae4d52fe3bd377'
  - '0x276765dc82fe6deb210ff2892c44d21b6fa3a8ec'
  - '0x5748c30ff68db1776b4418cf94a6c3f35dcf5b43'
  - '0x646632b7552e0d7603a6967a38e93702869bb505'
  says: the Safe has four owners
  for:
  - what
- id: safe-nonce
  call: '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  fn: nonce()(uint256)
  is: '13'
  says: the Safe's transaction nonce is 13
  for:
  - what
- id: o1
  code: '0x63fac9201494f0bd17b9892b9fae4d52fe3bd377'
  is: delegation
  target: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  says: owner 0x63fa...d377 holds an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: o2
  code: '0x276765dc82fe6deb210ff2892c44d21b6fa3a8ec'
  is: empty
  says: owner 0x2767...a8ec has no code
  for:
  - notes
- id: o3
  code: '0x5748c30ff68db1776b4418cf94a6c3f35dcf5b43'
  is: empty
  says: owner 0x5748...5b43 has no code
  for:
  - notes
- id: o4
  code: '0x646632b7552e0d7603a6967a38e93702869bb505'
  is: empty
  says: owner 0x6466...b505 has no code
  for:
  - notes
- id: nomodule
  selector: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  fn: execTransactionFromModule(address,uint256,bytes,uint8)
  absent: true
  says: the implementation has no module execution path that skips owner approvals
  for:
  - notes
- id: controls
  source: '0xeb53f5f6795c9513a1902b9b53f9db17006bfd22'
  file: contracts/Safe.sol
  line: 23
  has: 'Owners: List of addresses that control the Safe.'
  says: the Safe's owners control the wallet and what it holds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0175cdce27dea126dfaf8fe22fce0a3a6795ab5d'
  is: '17916612726405061'
  says: the Safe holds 0.0179 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0175cdce, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Modified Safe: an owner with real code loses only its ECDSA signature, approveHash stays; moved
    to signed-shortcut-lost, PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Modified Safe: an owner with real code loses only its ECDSA signature, approveHash stays; moved to signed-shortcut-lost, PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "5f8adb10171cb86e311cdbc3a68057f65e4e7c0ce42d085dcad320446a47bca1"
related: []
---

## What happens

This Safe wallet, at a Safe nonce of 13, runs a transaction when two of its four owners approve it, by ECDSA signature or on-chain. An owner whose account takes real code can no longer sign; it can still approve on-chain. An EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xeb53f5f6795c9513a1902b9b53f9db17006bfd22#code) counts an owner by ECDSA signature or by on-chain approval; it has no ERC-1271 path.
- [approveHash](https://etherscan.io/address/0xeb53f5f6795c9513a1902b9b53f9db17006bfd22#code) lets an owner approve a transaction hash by a direct call, with no signature.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin 5.0 TransparentUpgradeableProxy whose EIP-1967 slot points at a modified Safe (VERSION "1", Safe.sol). execTransaction (lines 87-153) hashes the transaction with nonce++ and calls checkSignatures, which needs threshold (2) entries in checkNSignatures (197-239): v=1 counts the owner named in r if it sends the transaction or called approveHash (217-219); v>30 recovers an eth_sign signature (223); any other v goes to ecrecover(dataHash, v, r, s) (232). Each address must be a stored owner in ascending order (234). There is no ERC-1271 branch: a v=0 entry recovers with v=0 and fails. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so its off-chain signature fails with GS026; a 7702 delegation still recovers. The owner keeps approveHash (280-284) and sending execTransaction itself. swapOwner (OwnerManager 86-99) is authorized (SelfAuthorized line 12), so replacing an owner needs a Safe transaction approved by two owners. At the block: four owners, threshold 2, Safe nonce 13, 0.0179 ETH; owner 0x63fa...d377 holds an EIP-7702 delegation, the other three have no code. No module functions exist in this Safe.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code is not refused, it still approves by approveHash or by sending the transaction, so this is a lost signed shortcut (patterns.md, Choosing between patterns, step 3).
- Ruled out: a signature-checker library: none is used; the Safe calls ecrecover itself, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a module path that skips owner approvals: enableModule, execTransactionFromModule and getModules selectors are absent from the implementation.
- Ruled out: already-affected owners: one owner holds an EIP-7702 delegation, which still recovers; the other three have empty code.
- Ruled out: a rated issue: the family has no replays and the dossier lists no window recoveries; nothing fails here with nobody migrating (recovery forwards all gas).
- Ruled out: the proxy admin 0x45407e...5067 is owned by 0xdb71...7533, which runs the same ProxyAdmin code and is owned by owner 0x2767...a8ec; the upgrade path is not judged here. The owners' quantum exposure is a separate wallet-owner-keys issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
