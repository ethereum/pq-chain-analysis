---
id: simpleaccount-5d814cc9-signed-shortcut-lost
format: 2
title: Account owner loses signed operations once its own account has real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d814cc9e94b2656f59ee439d44aa1b6ca21434f'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0xf5d0c65516f0724242343c4eaa5d9de3ee4291fb#code
  proxy_of: '0xf5d0c65516f0724242343c4eaa5d9de3ee4291fb'
  copies: 2
  family: 4a7de92bd7a0be5dcffa67664003eeca
  upgradeable: 'yes'
  admin: '0xc60e71bd0f2e6d8832fea1a2d56091c48493c788'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Plan to call execute directly from the owner account before moving it to real code; its signed operations
  stop counting.
evidence_level: source
checks:
- id: validate
  source: '0xf5d0c65516f0724242343c4eaa5d9de3ee4291fb'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 122
  - 126
  has: if (owner != signerAddress && getController() != signerAddress)
  says: _validateSignature recovers the signer and accepts only the stored owner or the controller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf5d0c65516f0724242343c4eaa5d9de3ee4291fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: entrypoint
  call: '0x5d814cc9e94b2656f59ee439d44aa1b6ca21434f'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account's EntryPoint is the ERC-4337 EntryPoint
  for:
  - what
- id: controller
  call: '0x5d814cc9e94b2656f59ee439d44aa1b6ca21434f'
  fn: getController()(address)
  is: '0x3b6f68B9B4577A3D3085ead6Fcdc2951719ad2e1'
  says: a controller read from the config contract is set at the block
  for:
  - what
- id: aaconfig
  source: '0xf5d0c65516f0724242343c4eaa5d9de3ee4291fb'
  file: contracts/samples/SimpleAccount.sol
  line: 170
  has: return IAAConfig(aaconfig).controller();
  says: the controller is read from a config contract
  for:
  - what
- id: direct
  source: '0xf5d0c65516f0724242343c4eaa5d9de3ee4291fb'
  file: contracts/samples/SimpleAccount.sol
  line: 116
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute accepts the EntryPoint or a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: execute
  source: '0xf5d0c65516f0724242343c4eaa5d9de3ee4291fb'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 64
  - 66
  has: _requireFromEntryPointOrOwner();
  says: execute is gated by the EntryPoint-or-owner check
  for:
  - evidence-2
- id: owner
  call: '0x5d814cc9e94b2656f59ee439d44aa1b6ca21434f'
  fn: owner()(address)
  is: '0xc60e71bd0f2e6d8832fea1a2d56091c48493c788'
  says: the stored owner at the block
  for:
  - action
  - evidence-2
  - whose
- id: owner-code
  code: '0xc60e71bd0f2e6d8832fea1a2d56091c48493c788'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xc60e71bd0f2e6d8832fea1a2d56091c48493c788'
  is: 64
  says: the owner key has sent 64 transactions
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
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
- who: r-5d814cc9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A SimpleAccount-style ERC-4337 account (proxy to 0xf5d0c655) whose EntryPoint operations accept
    an ECDSA signature from the owner or from a controller read from a config contract, with no ERC-1271 path. Moved
    from signer-upgrade-only (PQ-17) to signed-shortcut-lost (PQ-19), INFORMATIONAL: the owner keeps a direct execute
    call, so a migrating owner loses only the signed shortcut. The refuter agreed on every part. Not covered here:
    the controller key cannot call execute directly; whether it is a separate notice is for the implementation''s
    own row of this lane (signer-upgrade-only|0xf5d0c655).'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: checks confirm _validateSignature recovers only owner or controller (SimpleAccount.sol:122-126) and execute allows a direct owner call (line 116); PQ-19 fits, no duplicate filed"
  claims: "95413a94de5aa452c6c4fa65ec13b1a5156f5009e199af1a6ba5f2d44be7bb62"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "207ff3dfba929dbf6fabd27607eaddbf0ddecfb3654e19405522119d6d71c429"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "acb656580bfdd5cccd817f66af24e08bea4627f83812808ee2e628620fbd58ca"
related: []
---

## What happens

This account runs operations when its owner, or a controller named by a config contract, signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf5d0c65516f0724242343c4eaa5d9de3ee4291fb#code) recovers the signer with ECDSA and accepts only the stored owner or the controller.
- [execute](https://etherscan.io/address/0xf5d0c65516f0724242343c4eaa5d9de3ee4291fb#code) also runs when the owner calls it directly; the owner is an account with no code at the block.

## Reviewer notes

### Mechanism

The proxy delegates to SimpleAccount (EIP-1967 slot holds 0xf5d0...91fb). validateUserOp (BaseAccount line 42-48) is callable only by the EntryPoint 0x5FF1...2789 and calls _validateSignature (SimpleAccount lines 120-127): it recovers the signer of the EthSignedMessage hash of the userOpHash with OpenZeppelin ECDSA.recover (Solidity ecrecover, all gas forwarded) and accepts it only if it equals the stored owner (0xc60e...c788, an EOA with 64 transactions) or getController(), which reads controller() from the config contract stored at initialize (0x5327...7564; controller 0x3b6f...d2e1 at the block). No ERC-1271 path. execute, executeBatch and executeBatchWithValues pass _requireFromEntryPointOrOwner (line 116): the EntryPoint or the owner calling directly. So an owner whose account takes real code loses the signed path through the EntryPoint but keeps the direct call. The owner can also upgrade directly (_authorizeUpgrade uses _onlyOwner, line 58).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: signer-upgrade-only (the old root issue): no function replaces the owner except an upgrade, but the owner keeps the same act by calling execute directly (line 116), so it is a lost signed shortcut, not a lost key.
- Ruled out: an ERC-1271 or code-size branch: _validateSignature (lines 120-127) compares only the ECDSA-recovered address.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity ecrecover (ECDSA.sol line 139), which forwards all gas.
- Ruled out: an unused implementation: the address is an initialized proxy whose owner slot is set (owner() returns 0xc60e...c788).
- Ruled out: the EntryPoint's own re-check of pending operations is a separate contract and issue; no replays of this code are listed, so no sender gas-limit failure is shown.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
