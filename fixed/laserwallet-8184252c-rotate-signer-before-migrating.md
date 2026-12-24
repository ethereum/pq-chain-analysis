---
id: laserwallet-8184252c-rotate-signer-before-migrating
format: 2
title: Laser wallet owner must hand over to a new key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8184252c2f231fec64d68fb88cc98186902ea688'
  name: LaserWallet
  code: verified
  code_url: https://etherscan.io/address/0x9172496a9bce4eb81ca4f6edda98460050b4131a#code
  proxy_of: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0cf5c6d3c1122504091ead6a3dc5bd31f7bbede3'
value:
  usd: 161
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Tell the owner to call changeOwner to a key without real code, or move the funds out, before its account
  takes real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x8184252c2f231fec64d68fb88cc98186902ea688'
  slot: '0x0'
  is: '0x0000000000000000000000009172496a9bce4eb81ca4f6edda98460050b4131a'
  says: slot 0 of the proxy holds the singleton 0x9172496a...
  for:
  - proxy_of
- id: singleton
  call: '0x8184252c2f231fec64d68fb88cc98186902ea688'
  fn: singleton()(address)
  is: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  says: singleton() returns 0x9172496a...
  for:
  - proxy_of
- id: delegatecall
  bytecode: '0x8184252c2f231fec64d68fb88cc98186902ea688'
  has: 600080366000845af4
  says: the proxy's code delegate-calls the address read from slot 0 with all calldata
  for:
  - proxy_of
- id: name
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/LaserWallet.sol
  line: 17
  has: contract LaserWallet is
  says: the singleton's contract is LaserWallet
  for:
  - name
- id: upgrade
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/core/Singleton.sol
  line: 21
  has: function upgradeSingleton(address _singleton) external authorized {
  says: upgradeSingleton is callable by the wallet itself
  for:
  - upgradeable
- id: upgrade-set
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/core/Singleton.sol
  line: 29
  has: singleton = _singleton;
  says: upgradeSingleton writes a new singleton
  for:
  - upgradeable
- id: authorized
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/core/SelfAuthorized.sol
  line: 11
  has: if (msg.sender != address(this)) revert SelfAuthorized__notWallet();
  says: authorized functions accept only calls from the wallet itself
  for:
  - action
  - evidence-2
  - upgradeable
- id: validate-ep
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/LaserWallet.sol
  lines:
  - 79
  - 111
  has: verifySignatures(_access, dataHash, userOp.signature);
  says: validateUserOp, onlyEntryPoint, verifies the operation's signatures
  for:
  - evidence-1
  - what
- id: exec-ep
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/LaserWallet.sol
  lines:
  - 124
  - 128
  has: ) external onlyEntryPoint {
  says: exec, which moves value, is callable by the EntryPoint alone
  for:
  - what
- id: ep-modifier
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/LaserWallet.sol
  line: 38
  has: if (msg.sender != entryPoint) revert LW__notEntryPoint();
  says: onlyEntryPoint refuses any caller but the stored EntryPoint
  for:
  - notes
- id: access-owner
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/ssr/SSR.sol
  line: 219
  has: else return Access.Owner;
  says: any call other than the lock and recovery functions needs the owner's signature
  for:
  - what
  - whose
- id: verify-owner
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/ssr/SSR.sol
  line: 239
  has: if (recovered != owner) revert SSR__verifyOwner__notOwner();
  says: verifyOwner reverts unless the recovered address is the stored owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/utils/Utils.sol
  line: 33
  has: signer = ecrecover(dataHash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero-reverts
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/utils/Utils.sol
  line: 35
  has: if (signer == address(0)) revert Utils__InvalidSignature();
  says: an empty recovery reverts
  for:
  - what
- id: change-owner
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/core/Owner.sol
  lines:
  - 22
  - 25
  has: owner = newOwner;
  says: changeOwner, an authorized function, replaces the owner
  for:
  - action
  - evidence-2
  - justification
- id: change-owner-eoa
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/core/Owner.sol
  line: 23
  has: if (newOwner.code.length != 0 || newOwner == address(0))
  says: changeOwner refuses a new owner that has code
  for:
  - action
  - evidence-2
- id: entrypoint
  call: '0x8184252c2f231fec64d68fb88cc98186902ea688'
  fn: entryPoint()(address)
  is: '0x602ab3881ff3fa8da60a8f44cf633e91ba1fdb69'
  says: the wallet's EntryPoint is 0x602ab388...
  for:
  - what
- id: handleops
  source: '0x602ab3881ff3fa8da60a8f44cf633e91ba1fdb69'
  file: contracts/EntryPoint.sol
  line: 87
  has: function handleOps(UserOperation[] calldata ops, address payable beneficiary) public {
  says: the EntryPoint's handleOps is public, open to any sender
  for:
  - what
- id: owner-now
  call: '0x8184252c2f231fec64d68fb88cc98186902ea688'
  fn: owner()(address)
  is: '0x0cf5c6d3c1122504091ead6a3dc5bd31f7bbede3'
  says: the stored owner is 0x0cf5c6d3...
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x0cf5c6d3c1122504091ead6a3dc5bd31f7bbede3'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x0cf5c6d3c1122504091ead6a3dc5bd31f7bbede3'
  is: 103
  says: the owner has sent 103 transactions
  for:
  - notes
- id: unlocked
  call: '0x8184252c2f231fec64d68fb88cc98186902ea688'
  fn: isLocked()(bool)
  is: false
  says: the wallet is not locked
  for:
  - notes
- id: wallet-nonce
  call: '0x8184252c2f231fec64d68fb88cc98186902ea688'
  fn: nonce()(uint256)
  is: 12
  says: the wallet has validated 12 user operations
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8184252c2f231fec64d68fb88cc98186902ea688'
  is: 88979316206717134
  says: the wallet holds 0.089 ETH
  for:
  - what
  - whose
- id: recovery-not-guardian
  call: '0x8184252c2f231fec64d68fb88cc98186902ea688'
  fn: isGuardian(address)(bool)
  args:
  - '0xdf9bfae89dc85f90dd19e62d15dbf590b4bac567'
  is: false
  says: the recovery owner is not a guardian
  for:
  - notes
- id: guardian-code
  code: '0xd824ff5a2decea5325e2d17ce77b01283748a12b'
  is: empty
  says: the only guardian has no code
  for:
  - notes
- id: recover-twice
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/ssr/SSR.sol
  lines:
  - 361
  - 369
  has: address recoveredGuardian = returnSigner(dataHash, r, s, v);
  says: the recovery check recovers the first signature again for the guardian
  for:
  - notes
- id: is-1271-owner
  source: '0x9172496a9bce4eb81ca4f6edda98460050b4131a'
  file: contracts/LaserWallet.sol
  line: 176
  has: if (recovered != owner) revert LW__isValidSignature__invalidSigner();
  says: the wallet's ERC-1271 answer also compares an ECDSA recovery with the owner
  for:
  - notes
- id: handleops-open
  call: '0x602ab3881ff3fa8da60a8f44cf633e91ba1fdb69'
  data: '0x2815c17b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "the wallet's EntryPoint 0x602ab388... runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8184252c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Laser wallet; re-labelled from a fixed signer to an owner changeOwner replaces, PQ-17, INFORMATIONAL,
    funds-locked, unfixed: no-vouch. The owner has no direct call, and the recovery path does not work with its
    present keys. The refuter agreed and noted 0.0079 ETH more at the EntryPoint; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp is onlyEntryPoint and compares ecrecover with the stored owner; exec is onlyEntryPoint and every setter only the wallet's own call; changeOwner replaces the key first."
  claims: "b6f22ec182a82037b6d66b827c02850f9d48555bd4db399188effcf9f7c262c3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to the wallet's EntryPoint 0x602ab388... itself; its own wallet runs first in that transaction and vouches for its signature."
- who: "skylenet:T-01a2a6e3-ace6-7157-9780-875fe94fa348, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and exec are onlyEntryPoint and compare ecrecover with the owner; the owner can send its own operation to EntryPoint 0x602ab388, which takes a caller with code."
  claims: "905013245dee46de809f87da62264fbb89d6e873963e7573efa8c303b0353d19"
related: []
---

## What happens

This Laser wallet moves its ETH only through user operations that ECDSA recovers as signed by its stored owner. If the owner's account takes real code, it can send its own operation to the wallet's EntryPoint, so its wallet runs first and vouches; one that can't vouch leaves the ETH locked.

## Evidence

- In the [verified source](https://etherscan.io/address/0x9172496a9bce4eb81ca4f6edda98460050b4131a#code), validateUserOp accepts an operation only when ECDSA recovers the stored owner.
- In the [same source](https://etherscan.io/address/0x9172496a9bce4eb81ca4f6edda98460050b4131a#code), changeOwner, called by the wallet itself, sets a new owner that has no code.

## Reviewer notes

### Mechanism

The address is a 118-byte proxy that delegates every call to the singleton stored in slot 0 (LaserWallet 1.0.0). validateUserOp (LaserWallet.sol line 83, onlyEntryPoint, lines 37-38) picks the required signer by the called selector (SSR.sol access, line 219: everything but lock, unlock, recoveryUnlock and recover needs the owner) and verifyOwner (SSR.sol line 239) compares returnSigner (Utils.sol line 33, raw ecrecover; line 35 reverts on a zero result) with the stored owner. exec (line 128) is also onlyEntryPoint, and every setter (changeOwner, upgradeSingleton, guardians) is authorized, i.e. callable only by the wallet itself (SelfAuthorized.sol line 11), so the owner acts only through signed user operations. The EntryPoint at slot 1 (0x602ab388...) has a public handleOps (EntryPoint.sol line 87) that calls validateUserOp; the owner can call it itself, so its wallet runs first and vouches. changeOwner (Owner.sol lines 22-25) refuses a new owner with code. At the block the owner 0x0cf5c6d3... has no code and nonce 103, the wallet is not locked, its nonce is 12, and it holds 0.089 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct call by the owner: validateUserOp and exec are onlyEntryPoint, and every setter is callable only by the wallet itself (SelfAuthorized.sol line 11), so there is no owner shortcut.
- Ruled out: An ERC-1271 path for an owner with code: verifyOwner and isValidSignature (LaserWallet.sol line 176) only compare an ECDSA recovery with the owner, and changeOwner refuses an owner with code.
- Ruled out: Recovery by the recovery owner and a guardian as a way out: verifyRecoveryOwnerAndGurdian (SSR.sol lines 361-369) recovers the first signature twice, the recovery owner 0xdf9bfae8... is not a guardian (isGuardian false) and the only guardian 0xd824ff5a... has no code, so the guardian check is not met with these keys; left out of the card.
- Ruled out: A fixed gas amount: the EntryPoint calls validateUserOp with the operation's own verificationGas and the recovery is a plain ecrecover with all remaining gas.
- Ruled out: An implementation never used: this address is an initialized proxy with its own owner, nonce 12 and an ETH balance.
- Ruled out: Old root issue (a fixed signer): the owner is stored in slot 2 and changeOwner replaces it, so it is a key to rotate first.
- Covered by the amended text: the signer can be its own bundler: the wallet's EntryPoint 0x602ab388... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
