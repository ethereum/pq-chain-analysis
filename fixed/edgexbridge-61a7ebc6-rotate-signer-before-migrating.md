---
id: edgexbridge-61a7ebc6-rotate-signer-before-migrating
format: 2
title: 'edgeX bridge: replace a signer or releaser before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer or releaser moves its account to real code; the owner Safe can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  name: EdgexBridge
  project: edgex
  code: verified
  code_url: https://etherscan.io/address/0x918cc48e8bef0683af58aa501bdabccfea9bd023#code
  proxy_of: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  copies: 2
  family: 83cce2504548dd9795515fe74547ea34
  upgradeable: 'yes'
  admin: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
value:
  usd: 3418867
  whose: users
  basis: held
activity:
  txs_90d: 24910
impact: liveness
action: Replace a signer with setSigners, or a releaser with setReleaser, from the owner Safe before that key's
  account moves to real code.
evidence_level: source
checks:
- id: edgex
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 22
  has: /// @title EdgexBridge
  says: the verified source names the contract EdgexBridge
  for:
  - what
- id: users-doc
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  lines:
  - 23
  - 25
  has: /// @notice User-fund entrypoint on non-Edge chains
  says: the bridge holds users' ETH and tokens; their USDC sits in a bound MSCA wallet
  for:
  - evidence-3
  - whose
- id: twostep
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 26
  has: '/// @dev Every withdrawal is two-step: signed request → releaser-triggered finalize.'
  says: a withdrawal is a signed request, then a finalize by a releaser
  for:
  - what
- id: msca-doc
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridgeStorage.sol
  line: 72
  has: /// @notice MSCA wallet holding USDC for users.
  says: the MSCA wallet holds USDC for users
  for:
  - evidence-3
  - whose
- id: deposit-pull
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 623
  has: IERC20(token).safeTransferFrom(from, recipient, amount);
  says: a deposit pulls the depositor's tokens into the bridge or the MSCA wallet
  for:
  - evidence-3
  - whose
- id: validate
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 670
  has: _verifySigners(ethSignedHash, signatures);
  says: every withdrawal request is checked against the signers
  for:
  - evidence-1
  - what
- id: verify
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 155
  has: _verifySigners(MessageHashUtils.toEthSignedMessageHash(operationHash), signatures);
  says: a cross-chain withdrawal request is checked the same way
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa1
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 691
  has: address first = ECDSA.recover(ethSignedHash, signatures[0]);
  says: the first signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa2
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 692
  has: address second = ECDSA.recover(ethSignedHash, signatures[1]);
  says: the second signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: status1
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 694
  has: if (!signerStatus[first]) revert SignerNotAuthorized(first);
  says: the first recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: status2
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 695
  has: if (!signerStatus[second]) revert SignerNotAuthorized(second);
  says: the second recovered address must be a stored signer
  for:
  - evidence-1
  - what
- id: fin-ecdsa
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  lines:
  - 179
  - 181
  has: address signer = ECDSA.recover(
  says: finalize recovers the releaser's signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: fin-releaser
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 182
  has: if (!isReleaser[signer]) revert NotReleaser(signer);
  says: the recovered address must be a releaser
  for:
  - evidence-1
  - justification
  - what
- id: fin-plain
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  fn: finalize(bytes32[],bytes)()
  args:
  - []
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x0ec40bb9'
  says: finalize without a releaser's signature is refused (NotReleaser)
  for:
  - what
- id: ozzero
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: lib/openzeppelin-contracts-v5/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  for:
  - what
- id: ozrevert
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: lib/openzeppelin-contracts-v5/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature, so the request reverts
  for:
  - what
- id: setsigners
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  lines:
  - 271
  - 273
  has: function setSigners(address[] calldata newSigners) external override onlyOwner {
  says: the owner replaces the two signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setreleaser
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  lines:
  - 264
  - 268
  has: function setReleaser(address releaser, bool allowed) external override onlyOwner {
  says: the owner adds or removes a releaser
  for:
  - action
  - evidence-2
  - justification
- id: setsigners-owner
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  data: '0xa37726620000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  is: 0x
  says: setSigners sent by the owner Safe succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigners-plain
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  data: '0xa37726620000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused (OwnableUnauthorizedAccount)
  for:
  - action
  - evidence-2
- id: setreleaser-owner
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  data: '0xeeffa637000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  is: 0x
  says: setReleaser sent by the owner Safe succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: setreleaser-plain
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  data: '0xeeffa637000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: release-owner
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  data: '0xb195eaf900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  is: 0x
  says: the owner Safe can call releaseBatch, which pays queued withdrawals without a releaser signature
  for:
  - justification
- id: owner
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  fn: owner()(address)
  is: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  says: the bridge's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  is: contract
  says: the owner is a contract (a Safe)
  for:
  - notes
- id: safe-threshold
  call: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs 3 signatures
  for:
  - evidence-2
  - justification
- id: safe-owners
  call: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  fn: getOwners()(address[])
  is:
  - '0xe07e357707aad1bf9899b8f62cec9a5cfd4a1c60'
  - '0xc5fe459f0fb363fa7f4b3d3d14074392df9bbb8c'
  - '0x5cd19ee520010460411e2c2967343a3cfb67c5c6'
  - '0x85fb8130dcbfb308d99d7bf8547e1e0241734475'
  - '0xe69bb81c29d44a7877ad5768d63033b4089d2c35'
  says: the owner Safe has 5 owners
  for:
  - evidence-2
- id: safe-nonce
  call: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  fn: nonce()(uint256)
  is: '10'
  says: the owner Safe has run 10 transactions, so it is live
  for:
  - evidence-2
  - justification
- id: signer0
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  fn: signers(uint256)(address)
  args:
  - '0'
  is: '0x3213c89d1dc06389010af5f0691854c48b0cd182'
  says: the first stored signer
  for:
  - justification
  - what
- id: signer1
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  fn: signers(uint256)(address)
  args:
  - '1'
  is: '0xa6caacff361f7aad226a4dea5e3cf28af07d773e'
  says: the second stored signer
  for:
  - justification
  - what
- id: s0-code
  code: '0x3213c89d1dc06389010af5f0691854c48b0cd182'
  is: empty
  says: the first signer has no code today
  for:
  - justification
- id: s1-code
  code: '0xa6caacff361f7aad226a4dea5e3cf28af07d773e'
  is: empty
  says: the second signer has no code today
  for:
  - justification
- id: rel
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  fn: isReleaser(address)(bool)
  args:
  - '0x0ba509fc8ab5cf19f98036d7720249caa4619ae5'
  is: true
  says: 0x0ba5...9ae5 is a releaser
  for:
  - justification
  - what
- id: rel-code
  code: '0x0ba509fc8ab5cf19f98036d7720249caa4619ae5'
  is: empty
  says: the releaser has no code today
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  is: '1889995640615460744162'
  says: the bridge holds 1,889.99 ETH
  for:
  - evidence-3
  - whose
- id: msca
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  fn: mscaWallet()(address)
  is: '0xc64e528c6439a204da1b519e78aa43f9e4b32f00'
  says: the bridge's USDC wallet
  for:
  - evidence-3
- id: msca-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc64e528c6439a204da1b519e78aa43f9e4b32f00'
  is: '1076762097074'
  says: the USDC wallet holds 1,076,762.10 USDC
  for:
  - evidence-3
- id: impl-owner
  call: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation is not initialized on its own
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-61a7ebc6, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EdgexBridge (EIP-1967 proxy of verified 0x918c...d023; users'' deposits: 1,889.99 ETH here and
    1,076,762 USDC in its USDC wallet 0xc64e...2f00, which has approved the bridge). withdraw and withdrawCrossChain
    queue a withdrawal only with two different ECDSA signatures from the stored signers 0x3213...d182 and 0xa6ca...773e;
    finalize needs one from a releaser (0x0ba5...9ae5); none has code; OZ recover reverts on a zero recovery. Re-rated
    LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness: new withdrawals (or finalize, for a releaser) stop
    only if a key holder moves its own account to code; queued withdrawals are not re-checked. The owner, a live
    3-of-5 Safe 0x07e4...cb63 (nonce 10, no guard), can call setSigners and setReleaser (both succeed from it at
    the block) and can pay queued withdrawals with releaseBatch, so nothing locks. Not PQ-19: no key holder can
    do the same act without a signature (releaseBatch is owner-only). Implementation uninitialised, so this proxy
    is the row. Refuter agreed with no objection; its note that What happens omits the releaser case is covered
    by the title and action.'
related: []
---

## What happens

edgeX's bridge queues a withdrawal only with ECDSA signatures of both stored signers, and pays it once a releaser signs finalize. If a signer's account takes real code, new withdrawals revert until the owner Safe sets new signers; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x918cc48e8bef0683af58aa501bdabccfea9bd023#code) needs ECDSA signatures of both stored signers; finalize needs one of a releaser.
- [setSigners and setReleaser](https://etherscan.io/address/0x918cc48e8bef0683af58aa501bdabccfea9bd023#code) are owner-only; the owner is a 3-of-5 Safe that has run 10 transactions.
- The [bridge](https://etherscan.io/address/0x61a7ebc69a34e72005a195b42b5d5577c20032ad) holds 1,890 ETH and its USDC wallet about 1.08 million USDC, both users' deposits.

## Reviewer notes

### Mechanism

withdraw (EdgexBridge.sol 115-127) and withdrawCrossChain (132-165) take no caller check; they hash the request and call _verifySigners (686-697), which needs exactly two signatures, recovers each with OpenZeppelin v5 ECDSA.recover (691-692) and requires both recovered addresses to be in signerStatus and distinct (694-696). The request is then queued; finalize (173-190) recovers one ECDSA signature over the batch and requires isReleaser (179-182) before paying matured entries. ECDSA.recover reverts ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol 148-150, 173), so under EIP-8151 a signer with real code makes every new withdrawal revert, and a releaser with real code makes its finalize revert. setSigners (271-273, 626-645) replaces both signers and setReleaser (264-268) adds or removes a releaser; both are onlyOwner. owner() is the Safe 0x07e4...cb63 (v1.4.1, threshold 3 of 5, nonce 10); calls of setSigners, setReleaser and releaseBatch from it succeed at the block. releaseBatch (195-201) lets the owner pay queued withdrawals without a releaser signature; emergencyWithdraw (295-322) sends funds to the owner. At the block the signers are 0x3213...d182 and 0xa6ca...773e and 0x0ba5...9ae5 is a releaser; all three have no code and are the three addresses the study saw this code recover 1,383 times in two weeks.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer or releaser with code: _verifySigners and finalize use only ECDSA.recover (lines 179-182, 691-696).
- Ruled out: a direct, signature-free withdrawal for a user: withdraw and withdrawCrossChain always verify the two signatures; only the owner can pay without them (releaseBatch for queued requests, emergencyWithdraw to itself), so funds are not locked.
- Ruled out: keys already affected: both signers and the releaser seen recovering have empty code at the block.
- Ruled out: other releasers: isReleaser is a mapping and cannot be listed without ReleaserUpdated logs; more releasers would only keep finalize working, and do not change the notice.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls ecrecover with all remaining gas (ECDSA.sol 148); no fixed gas. The 21,000 gas sent with an ETH payout (NATIVE_TRANSFER_GAS) reaches no recovery.
- Ruled out: depositToWithPermit: the permit is checked by the token, not here, and deposit takes the same tokens without a signature.
- Ruled out: the implementation 0x918c...d023 used on its own: its owner() is zero at the block; this proxy is the row.
- Ruled out: the older card for this row rated LOW; under the rulings a key holder that must move its own account to code first is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
