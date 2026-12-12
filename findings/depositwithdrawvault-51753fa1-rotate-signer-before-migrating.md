---
id: depositwithdrawvault-51753fa1-rotate-signer-before-migrating
format: 2
title: Idle vault's withdrawals would stop if a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code; no signer is set, and the owner can replace
  them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  name: DepositWithdrawVault
  code: verified
  code_url: https://etherscan.io/address/0x51753fa13f87cf620718ecaa8610ba8e17874e1f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00004e2c68cb726796cfa0ba3b6a0839701e6a8a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer through the timelocked signer update before its account takes real code, if this vault
  is ever started.
evidence_level: source
checks:
- id: ecdsa
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: (address recovered, ECDSA.RecoverError err) = ECDSA.tryRecover(digest, signatures[i]);
  says: each withdrawal signature is recovered with ECDSA
  line: 898
  for:
  - evidence-1
  - what
- id: skip
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: if (!isSigner[recovered]) continue;
  says: a failed recovery or an address outside the stored signer set is not counted
  lines:
  - 899
  - 900
  for:
  - evidence-1
  - what
- id: thresh
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: require(validSignatures >= threshold, ErrorsLib.InvalidSignature());
  says: withdraw reverts with InvalidSignature when fewer signers than the threshold count
  line: 885
  for:
  - evidence-1
  - what
- id: verify
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: _verifyWithdrawSignatures(token, user, amount, nonce, deadline, fee, signatures);
  says: withdraw checks the signatures before it pays
  line: 208
  for:
  - evidence-1
  - what
- id: payout
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: IERC20(token).safeTransfer(user, userAmount);
  says: a withdrawal pays the user's tokens out
  line: 838
  for:
  - what
- id: onlyexec
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: external nonReentrant onlyExecutor whenNotPaused
  says: only the executor can call withdraw
  line: 197
  for:
  - notes
- id: setsigners
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: _setSignersAndThreshold(_signers, newThreshold);
  says: a timelocked action replaces the signer set and threshold
  lines:
  - 526
  - 528
  for:
  - action
  - evidence-1
  - justification
  - what
- id: propose
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: external onlyOwner returns (uint256 operationId)
  says: only the owner proposes timelocked actions
  line: 291
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execute
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: function execute(uint256 operationId) external onlyOwner nonReentrant {
  says: only the owner executes them
  line: 312
  for:
  - action
  - justification
  - what
- id: delay
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: uint256 public constant TIMELOCK_DELAY = 72 hours;
  says: an action waits 72 hours after it is proposed
  line: 31
  for:
  - action
  - evidence-1
  - what
- id: lastop
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: operationId = ++lastOperationId;
  says: each proposal raises lastOperationId by one
  line: 469
  for:
  - evidence-2
- id: depnonce
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: src/DepositWithdrawVault.sol
  has: depositRecords[++depositNonce]
  says: each deposit raises depositNonce by one
  line: 871
  for:
  - evidence-2
- id: zero
  source: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery comes back as an InvalidSignature error, so the signature is skipped
  for:
  - what
- id: owner
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: owner()(address)
  is: '0x00004e2c68cb726796cfa0ba3b6a0839701e6a8a'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x00004e2c68cb726796cfa0ba3b6a0839701e6a8a'
  is: empty
  says: the owner has no code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x00004e2c68cb726796cfa0ba3b6a0839701e6a8a'
  is: 329
  says: the owner has sent 329 transactions
  for:
  - action
  - justification
  - what
- id: pending
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: pendingOwner()(address)
  is: '0xbf381e1cbfdb0d02f3800010e490130d3dc73118'
  says: a pending owner is named
  for:
  - notes
- id: signers
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: getSigners()(address[])
  is: []
  says: no signer is set
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: threshold()(uint256)
  is: 0
  says: the threshold is 0
  for:
  - what
- id: executor
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: executor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no executor is set, so nobody can call withdraw
  for:
  - what
- id: operator
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no operator is set
  for:
  - notes
- id: tokens
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: getSupportedUnderlyings()(address[])
  is: []
  says: no token is registered
  for:
  - what
- id: deposits
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: depositNonce()(uint256)
  is: 0
  says: no deposit was ever made
  for:
  - evidence-2
  - what
- id: ops
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: lastOperationId()(uint256)
  is: 0
  says: no timelocked action was ever proposed
  for:
  - evidence-2
  - what
- id: born0
  code: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  at: 25269419
  is: empty
  says: no code at block 25,269,419
  for:
  - evidence-2
- id: born
  code: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  at: 25269420
  is: contract
  says: the vault exists from block 25,269,420
  for:
  - evidence-2
- id: deplog
  logs: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 25269420
  to: 25269420
  count: 1
  has: '0x00004e2c68cb726796cfa0ba3b6a0839701e6a8a'
  says: at deployment ownership went from zero to the deployer's account
  for:
  - evidence-3
- id: handover
  tx: '0xbfdf07a5215ed43e3b46e48c4b723aeb4dfc8eed49dc3dcd656ff899dc5f5daf'
  to: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  ok: true
  says: the owner started an ownership transfer at block 25,269,423
  for:
  - notes
- id: name
  call: '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - DepositWithdrawVault
  - '1'
  - 1
  - '0x51753fa13f87cf620718ecaa8610ba8e17874e1f'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: this vault signs as DepositWithdrawVault
  for:
  - evidence-3
- id: lname
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - DepositWithdrawVault
  - '1'
  - 1
  - '0xc91807c59b354437eae0de32f153c06665cd2270'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the later vault signs as DepositWithdrawVault too
  for:
  - evidence-3
- id: lborn0
  code: '0xc91807c59b354437eae0de32f153c06665cd2270'
  at: 25500681
  is: empty
  says: no code at block 25,500,681
  for:
  - evidence-3
- id: lborn
  code: '0xc91807c59b354437eae0de32f153c06665cd2270'
  at: 25500682
  is: contract
  bytes: 23870
  says: the later vault exists from block 25,500,682, with 23,870 bytes of other code
  for:
  - evidence-3
- id: ldeplog
  logs: '0xc91807c59b354437eae0de32f153c06665cd2270'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 25500682
  to: 25500682
  count: 1
  has: '0x00004e2c68cb726796cfa0ba3b6a0839701e6a8a'
  says: the later vault was deployed by the same account
  for:
  - evidence-3
- id: lowner
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the later vault's owner
  for:
  - evidence-3
- id: lsigners
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: getSigners()(address[])
  is:
  - '0x87025ea6d173e9b4660ddd0d1b9a5f87264d9f78'
  - '0xd36447b67a5957ff9ab95605ea34e2c15f80d5fb'
  - '0x50789cc7aa16bda0e68baa7a05e3d3e0b99918d3'
  says: the later vault has three signers
  for:
  - evidence-3
- id: lthreshold
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: threshold()(uint256)
  is: 3
  says: the later vault needs all three
  for:
  - evidence-3
- id: ldeposits
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: depositNonce()(uint256)
  is: 214
  says: the later vault has recorded 214 deposits
  for:
  - evidence-3
- id: safeowners
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getOwners()(address[])
  is:
  - '0x3f1dc467a002504030c0402e1b544a447be9d1e1'
  - '0x6044eef7179034319e2c8636ea885b37cbfa9aba'
  - '0xb3e1859e64a0001f7812017652f7ca0087398621'
  - '0x861c373ea4e04b1736e2aeadf68cd42fc0af28ee'
  - '0x011c99220db1b61d535e4615710cacf158f9911f'
  says: the later vault's owner is a multisig of five owners
  for:
  - evidence-3
- id: safethreshold
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: 3
  says: three of the five must sign
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-51753fa1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DepositWithdrawVault (first deployment): withdrawals count only signers'' ECDSA signatures; a
    signer with code would stop counting. Dormant: never set up (no signers, threshold 0, no executor, operator,
    tokens, deposits or proposals); the owner (EOA, 329 txs) can still set signers through the 72-hour timelock.
    The same account later deployed the in-use vault 0xc91807c5 (its own card). Holds nothing. LOW -> INFORMATIONAL
    PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned reads establish ECDSA-only withdrawals, a dormant but restartable path, and owner-controlled signer rotation after 72 hours; no duplicate is listed."
  claims: "a6677b7a497d215f9927aaa956d6e2beabd4991f7071db27de569cceee4cf87a"
related: []
---

## What happens

This vault pays out withdrawals only with a threshold of ECDSA signatures from a signer set its owner replaces after a 72-hour delay. It was never set up: no signers, executor or tokens; its owner can still start it. A signer whose account takes real code would stop counting.

## Evidence

- [withdraw](https://etherscan.io/address/0x51753fa13f87cf620718ecaa8610ba8e17874e1f#code) counts only ECDSA recoveries that are stored signers and reverts below the threshold; the owner replaces the set after 72 hours.
- [Since its deployment](https://etherscan.io/tx/0x4d39f9edfaa4286b17b879b08b0dd337eeb1ca0f71f9a308858daa8dfb10efc5) at block 25,269,420 nobody has proposed a change or made a deposit; it has no signers.
- [A later DepositWithdrawVault](https://etherscan.io/address/0xc91807c59b354437eae0de32f153c06665cd2270) by the same deployer runs with 3 signers, threshold 3 and 214 deposits, owned by a 3-of-5 multisig.

## Reviewer notes

### Mechanism

withdraw (lines 189-224) is executor-only and pauseable; it calls _verifyWithdrawSignatures (877-886), which hashes the EIP-712 WithdrawRequest and runs _countValidSignatures (892-912): each signature goes through OpenZeppelin 4.9 ECDSA.tryRecover; an error or an address outside isSigner is skipped, and fewer than threshold valid signers reverts with InvalidSignature. Under EIP-8151 ecrecover returns zero for a signer with real code; tryRecover turns that into RecoverError.InvalidSignature (ECDSA.sol 139-141), so that signer is skipped and withdraw reverts with InvalidSignature once too few remain. An EIP-7702 delegation still recovers. Only the timelocked SET_SIGNERS_AND_THRESHOLD action (_setSignersAndThreshold, 629-660) replaces the set: the owner proposes it, waits 72 hours, and executes it within 7 days. At the block the vault is not set up: getSigners is empty, threshold 0, executor and operator zero, no underlying registered, depositNonce 0 and lastOperationId 0, so the signed path is dormant. The constructor sets only the owner (no initializer), so this is a standalone contract, not a template. Its owner is the deployer's account (no code, 329 transactions), which named 0xbf38...3118 pending owner at block 25,269,423; the owner can still set executor, operator and signers through the timelock. The same deployer later deployed another DepositWithdrawVault at 0xc918...2270 (block 25,500,682, different code), which is in use and owned by a 3-of-5 multisig.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _countValidSignatures (lines 892-912) has none, only ECDSA recovery.
- Ruled out: a template no one uses: the constructor sets the owner and the contract has no initializer, so it is a standalone vault its owner can still start, not implementation code for proxies.
- Ruled out: closed for good: the path is dormant (no executor, signers or tokens), but the owner, an account with no code that has sent 329 transactions, can set them through the timelock.
- Ruled out: breaks by itself: tryRecover calls Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the later DepositWithdrawVault 0xc91807c59b354437eae0de32f153c06665cd2270 runs other code (23,870 bytes) with its own signers and holdings; it is a separate row, not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
