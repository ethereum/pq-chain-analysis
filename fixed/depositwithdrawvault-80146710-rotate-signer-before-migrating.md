---
id: depositwithdrawvault-80146710-rotate-signer-before-migrating
format: 2
title: DepositWithdrawVault signers must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The owner can replace signers; a signer that moves to real code first cannot sign a withdrawal until
  replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80146710089c5c709a045933731543838c3dfeaf'
  name: DepositWithdrawVault
  code: verified
  code_url: https://etherscan.io/address/0x80146710089c5c709a045933731543838c3dfeaf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any signer key through the owner's timelock before that signer moves its account to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x80146710089c5c709a045933731543838c3dfeaf'
  is: contract
  bytes: 23832
  says: the address runs its own 23,832 bytes of code, not a proxy or delegation
  for:
  - notes
- id: withdraw
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  lines:
  - 215
  - 224
  has: ) external nonReentrant onlyExecutor whenNotPaused {
  says: the withdraw entry point is restricted to the executor
  for:
  - evidence-1
  - what
- id: verify
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  lines:
  - 946
  - 955
  has: require(validSignatures >= threshold, ErrorsLib.InvalidSignature());
  says: withdraw requires at least threshold valid signatures
  for:
  - what
- id: recover
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  line: 967
  has: address recovered = ECDSA.recover(digest, signatures[i]);
  says: each withdrawal signature is recovered with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  line: 968
  has: require(isSigner[recovered], ErrorsLib.InvalidSigner());
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: dedup
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  lines:
  - 961
  - 980
  has: if (seen & mask != 0) continue;
  says: each signer counts once, so three signatures need three distinct signers
  for:
  - what
- id: same-call
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  line: 236
  has: _verifyWithdrawSignatures(token, requestUser, recipient, amount, nonce, deadline, fee, signatures);
  says: withdraw verifies the signatures in the same call that submits them
  for:
  - notes
- id: threshold
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: threshold()(uint256)
  is: 3
  says: the withdrawal threshold is three valid signatures
  for:
  - evidence-3
  - what
- id: signercount
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: signerCount()(uint256)
  is: 3
  says: three signers are stored
  for:
  - evidence-3
  - what
- id: signers
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: getSigners()(address[])
  is:
  - '0x9e6ee7c19ae3ecbe4a21c4264256713c77c29fa7'
  - '0x8353d7b4abc538d73db6ad3ee082ce6d11cc1171'
  - '0x3f1dc467a002504030c0402e1b544a447be9d1e1'
  says: the stored signer set is these three addresses
  for:
  - evidence-3
  - what
- id: paused
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: emergencyPaused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: ecr
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - what
- id: oz-reject
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: the library treats an empty recovery as an invalid signature
  for:
  - what
- id: oz-throw
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 88
  - 91
  has: _throwError(error);
  says: recover reverts when the recovery fails
  for:
  - what
- id: rotate
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  lines:
  - 664
  - 691
  has: function _setSignersAndThreshold(address[] memory _signers, uint256 newThreshold) internal {
  says: the signer list and threshold are stored and replaced by this function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: timelock-action
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  lines:
  - 554
  - 556
  has: TimelockTypes.TimelockAction.SET_SIGNERS_AND_THRESHOLD
  says: a timelock operation can replace the signer set and threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: propose
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  lines:
  - 316
  - 321
  has: external onlyOwner returns (uint256 operationId)
  says: only the owner can propose a timelock operation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  line: 340
  has: function execute(uint256 operationId) external onlyOwner nonReentrant {
  says: only the owner can execute a timelock operation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delay-src
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  line: 37
  has: uint256 public constant TIMELOCK_DELAY = 72 hours;
  says: the timelock delay is 72 hours
  for:
  - action
  - evidence-2
  - what
- id: delay
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: TIMELOCK_DELAY()(uint256)
  is: 259200
  says: the delay constant returns 259,200 at the block
  for:
  - notes
- id: wait
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  line: 499
  has: uint256 executeAfter = block.timestamp + TIMELOCK_DELAY;
  says: a proposed operation becomes executable after the delay
  for:
  - evidence-2
  - what
- id: execute-after
  source: '0x80146710089c5c709a045933731543838c3dfeaf'
  file: src/DepositWithdrawVault.sol
  line: 518
  has: require(block.timestamp >= op.executeAfter, TimelockNotElapsed());
  says: execution requires the delay to have elapsed
  for:
  - evidence-2
  - what
- id: owner
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the owner that can propose and execute a signer change
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-version
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0 multisig
  for:
  - notes
- id: owner-threshold
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs three of its owners
  for:
  - notes
- id: owner-owners
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getOwners()(address[])
  is:
  - '0x3f1dc467a002504030c0402e1b544a447be9d1e1'
  - '0x6044eef7179034319e2c8636ea885b37cbfa9aba'
  - '0xb3e1859e64a0001f7812017652f7ca0087398621'
  - '0x861c373ea4e04b1736e2aeadf68cd42fc0af28ee'
  - '0x011c99220db1b61d535e4615710cacf158f9911f'
  says: the owner Safe has five owners
  for:
  - notes
- id: signer1-code
  code: '0x9e6ee7c19ae3ecbe4a21c4264256713c77c29fa7'
  is: empty
  says: the first stored signer is an account with no code at the block
  for:
  - evidence-3
- id: signer2-code
  code: '0x8353d7b4abc538d73db6ad3ee082ce6d11cc1171'
  is: empty
  says: the second stored signer is an account with no code at the block
  for:
  - evidence-3
- id: signer3-code
  code: '0x3f1dc467a002504030c0402e1b544a447be9d1e1'
  is: empty
  says: the third stored signer is an account with no code at the block
  for:
  - evidence-3
- id: no-1271
  selector: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 entry point exists in the code
  for:
  - notes
- id: last-op
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: lastOperationId()(uint256)
  is: 0
  says: no timelock operation has been proposed
  for:
  - notes
- id: pending-owner
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80146710089c5c709a045933731543838c3dfeaf'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80146710089c5c709a045933731543838c3dfeaf'
  is: 0
  says: the vault holds no USDT at the block
  for:
  - notes
- id: wnlp-bal
  call: '0xc31daeeb822790e9ca730e7e34a9ef497fffc959'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80146710089c5c709a045933731543838c3dfeaf'
  is: 0
  says: the vault holds no wNLP at the block
  for:
  - notes
- id: underlying-bal
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: underlyingBalance(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: the vault tracks no USDT principal
  for:
  - notes
- id: deposit-nonce
  call: '0x80146710089c5c709a045933731543838c3dfeaf'
  fn: depositNonce()(uint256)
  is: 0
  says: no deposit has been recorded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-80146710, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DepositWithdrawVault 0x80146710: withdraw needs a signature that ECDSA-recovers to one of a stored
    3-of-3 signer set (threshold equals the signer count); no ERC-1271 path. INFORMATIONAL PQ-17 migration notice:
    all three signers are EOAs at the block; the owner, a Safe 1.3.0 (5 owners, threshold 3), alone can replace
    the signer set through a 72-hour timelock. Holds 0 ETH/USDT/wNLP at the block; no project named. Refuter agreed
    with no objection; no corrections.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers ECDSA directly against a stored 3-of-3 signer set with no ERC-1271 path; the owner Safe can replace the set through a 72-hour timelock."
  claims: "0acb29580bc459e8fca1f8a20f5f3ec9b076c659fae8aa90f4951c00f553d305"
related: []
---

## What happens

Withdrawals from this vault need ECDSA signatures from all three stored signers. If one signer's account takes real code, its signature is rejected, so withdrawals stop until the owner replaces the signer set through a 72-hour timelock. An EIP-7702 delegation still signs.

## Evidence

- [withdraw](https://etherscan.io/address/0x80146710089c5c709a045933731543838c3dfeaf#code) recovers each signature with ECDSA and requires the recovered address to be a stored signer.
- The [owner](https://etherscan.io/address/0x83fc28e6962e41e38f7854308eff827e3f6b906b) can replace the signer set through a 72-hour timelock.
- The [vault](https://etherscan.io/address/0x80146710089c5c709a045933731543838c3dfeaf#code) requires all three stored signers, which are accounts with no code at the block, and is not paused.

## Reviewer notes

### Mechanism

withdraw (src/DepositWithdrawVault.sol lines 215-252) is onlyExecutor and calls _verifyWithdrawSignatures (lines 946-955), which builds the EIP-712 digest and calls _countValidSignatures (lines 961-980). That loop recovers each signature with ECDSA.recover (line 967; OpenZeppelin ECDSA.sol line 139 calls the ecrecover precompile) and requires isSigner[recovered] (line 968), counting each signer once; validSignatures must reach threshold (line 954). At block 26,438,999 threshold is 3 and signerCount is 3, so all three stored signers must sign. _setSignersAndThreshold (lines 664-691) replaces the signer list, isSigner mapping and threshold; it runs only from _executeAction for SET_SIGNERS_AND_THRESHOLD (lines 554-556), reached through propose and execute (lines 316-321 and 340-342, both onlyOwner) after TIMELOCK_DELAY = 72 hours (line 37). The owner at the block is a Safe 1.3.0 (5 owners, threshold 3) at 0x83fc28e6962e41e38f7854308eff827e3f6b906b. Under EIP-8151 ecrecover returns nothing for an account with real code; OpenZeppelin ECDSA.recover reverts on the empty result (ECDSA.sol lines 139-142 and 88-91), and omitting the migrated signer's signature leaves two of three. A signer whose account takes real code therefore stops withdrawals until the owner replaces the set; the key can be rotated first. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector is in the code, and _countValidSignatures only calls ECDSA.recover and checks isSigner[recovered] (lines 961-980); a signer with real code is never asked another way.
- Ruled out: Fixed gas (PQ-14): the recovery is Solidity ecrecover in OpenZeppelin ECDSA.sol line 139, which forwards all gas; no constant gas cap is on the path.
- Ruled out: Rechecked later (PQ-15): withdraw verifies the signatures in the same call that submits them (line 236); no signature is stored and checked in a later transaction.
- Ruled out: Unused implementation: the address runs its own 23,832 bytes of code (not a proxy or delegation); owner(), signers(), threshold() and signerCount() read from this address.
- Ruled out: Path closed: emergencyPaused() is false, threshold is 3 (MIN_THRESHOLD is 3), and the owner can propose and execute a signer change; nothing locks the signed path.
- Ruled out: Direct call: withdraw is onlyExecutor and still requires threshold signatures; no function lets a signer authorise a withdrawal without the executor path.
- Ruled out: State at the block: the three stored signers have empty code; the owner is a Safe 1.3.0 with five owners and threshold 3; lastOperationId is 0 and pendingOwner is zero. Balances read: ETH 0, USDT 0, wNLP 0, underlyingBalance[USDT] 0, depositNonce 0; this card does not claim no other token was ever received.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
