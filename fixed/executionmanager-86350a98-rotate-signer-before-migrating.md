---
id: executionmanager-86350a98-rotate-signer-before-migrating
format: 2
title: Executor signatures stop counting once an executor's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an executor moves its account to real code; the owner can replace its role first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86350a98802c71a143644ca740d40e00aaa2f3be'
  name: ExecutionManager
  code: verified
  code_url: https://etherscan.io/address/0x86350a98802c71a143644ca740d40e00aaa2f3be#code
  copies: 1
  upgradeable: 'no'
  admin: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the executor role to a new key and revoke the old one with grantRole and revokeRole before an executor's
  account takes real code.
evidence_level: source
checks:
- id: isexec
  source: '0x86350a98802c71a143644ca740d40e00aaa2f3be'
  file: contracts/ExecutionManager.sol
  lines:
  - 23
  - 32
  has: isValidExecutor = _hasRole(EXECUTOR_ROLE, executor);
  says: isExecutor reports whether the recovered address holds the executor role
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x86350a98802c71a143644ca740d40e00aaa2f3be'
  file: contracts/libraries/SignatureVerifierLib.sol
  line: 32
  has: signer = ecrecover(digest, sigV, sigR, sigS);
  says: the signer is recovered with ecrecover and no ERC-1271 path exists
  for:
  - evidence-1
  - what
- id: socket
  source: '0x86350a98802c71a143644ca740d40e00aaa2f3be'
  file: contracts/socket/SocketDst.sol
  line: 98
  has: if (!isValidExecutor) revert NotExecutor();
  says: execute reverts when the recovered address is not an executor
  for:
  - what
- id: zero
  call: '0x86350a98802c71a143644ca740d40e00aaa2f3be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address does not hold the executor role, so a failed recovery is refused
  for:
  - what
- id: grant
  source: '0x86350a98802c71a143644ca740d40e00aaa2f3be'
  file: contracts/utils/AccessControl.sol
  lines:
  - 23
  - 28
  has: external virtual onlyOwner
  says: grantRole is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x86350a98802c71a143644ca740d40e00aaa2f3be'
  file: contracts/utils/AccessControl.sol
  lines:
  - 30
  - 35
  has: external virtual onlyOwner
  says: revokeRole is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x86350a98802c71a143644ca740d40e00aaa2f3be'
  fn: owner()(address)
  is: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  says: the owner who can grant and revoke roles
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  min: 1
  says: the owner's account has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Socket protocol ExecutionManager (verified source; this row stands for 2 addresses, this card is
    this address only; holds about 0.0005 ETH, no call in 90 days): isExecutor (ExecutionManager.sol 23-32) recovers
    a signer with ecrecover (SignatureVerifierLib.sol 32), no ERC-1271 path, and returns whether it holds EXECUTOR_ROLE;
    Socket.execute reverts NotExecutor otherwise; the owner, a live account without code, grants and revokes the
    role; the zero address does not hold the role: INFORMATIONAL PQ-17 notice, candidate (role holders and whether
    any Socket still points at this manager need logs). Refuter unsure, no sentence false; could only not check
    whether an executor is a live EOA (needs a log scan the gateway refuses). The card does not state dormancy beyond
    the header (0 transactions in 90 days).'
related: []
---

## What happens

The execution manager recovers an executor's ECDSA signature and accepts it if that address holds the executor role. An executor whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner, a live account, grants and revokes the role.

## Evidence

- [isExecutor](https://etherscan.io/address/0x86350a98802c71a143644ca740d40e00aaa2f3be#code) recovers the signer with ecrecover and checks the executor role.
- [grantRole and revokeRole](https://etherscan.io/address/0x86350a98802c71a143644ca740d40e00aaa2f3be#code) are owner-only; the owner is an account without code.

## Reviewer notes

### Mechanism

Socket.execute (SocketDst.sol 96-98) calls ExecutionManager.isExecutor with the packed message and the signature. isExecutor (ExecutionManager.sol 23-32) recovers the signer with ecrecover (SignatureVerifierLib.sol 32) and returns whether that address holds EXECUTOR_ROLE; execute reverts NotExecutor when it does not. With EIP-8151, ecrecover returns nothing for an account with real code, so the recovered address is the zero address, which does not hold the role at the block, and the executor is refused. The owner (a live account, nonce above zero, no code) can grantRole a new executor key and revokeRole the old one (AccessControl.sol 23-35). Nothing needs a signature to rotate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for executors with code: isExecutor has none (ExecutionManager.sol 23-32); it only recovers and checks the role.
- Ruled out: the zero address holding the role, which would make a failed recovery pass: hasRole is false for it at the block.
- Ruled out: a function that bypasses the signature: the only caller path in the source is Socket.execute, which needs isValidExecutor.
- Ruled out: fixed gas or a signature checked later: the recovery is not given a gas amount and nothing is stored from it, so no rated issue sits beside this notice.
- Ruled out: copies: the dossier lists no other address with this code.

### Questions

- Who holds EXECUTOR_ROLE at the block? Needs the RoleGranted and RoleRevoked logs of this address; hasRole cannot be read without knowing the keys.
- Does any Socket on mainnet use this address as its executionManager__, and is it live? The address received no call in the last 90 days and holds 0.0005 ETH; this needs logs or a known Socket address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
