---
id: edgexbridge-61a7ebc6-signer-quorum
format: 2
title: edgeX bridge pays withdrawals on two signer and one releaser ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forging three operator keys lets anyone withdraw users' deposits; the fix is an upgrade by the owner Safe.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x61a7ebc69a34e72005a195b42b5d5577c20032ad"
  name: "EdgexBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x61a7ebc69a34e72005a195b42b5d5577c20032ad#code
  proxy_of: "0x918cc48e8bef0683af58aa501bdabccfea9bd023"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x07e4909e46f60fe7368f0a16210fe781176ecb63"
value:
  usd: 2830351
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check withdrawals and finalize with post-quantum signatures.
evidence_level: source
checks:
- id: holds-edge
  call: "0xb0076de78dc50581770bba1d211ddc0ad4f2a241"
  fn: "balanceOf(address)(uint256)"
  args: ["0x61a7ebc69a34e72005a195b42b5d5577c20032ad"]
  is: "72984666101625557995422722"
  says: "the contract holds 73.0 million EDGE"
  for: [evidence-3, notes]
- id: sends-edge
  call: "0xb0076de78dc50581770bba1d211ddc0ad4f2a241"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000003c5f1aad61eeae8d930402"
  from: "0x61a7ebc69a34e72005a195b42b5d5577c20032ad"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its EDGE to anyone"
  for: [evidence-3, notes]
- id: holds-native
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x61a7ebc69a34e72005a195b42b5d5577c20032ad"]
  is: "1903773463321391486939"
  says: "the contract holds 1,904 ETH"
  for: [evidence-3, notes]
- id: users-doc
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  lines:
  - 23
  - 25
  has: /// @notice User-fund entrypoint on non-Edge chains
  says: the bridge holds users' ETH and tokens; their USDC sits in a bound MSCA wallet
  for:
  - what
  - whose
- id: validate
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 670
  has: _verifySigners(ethSignedHash, signatures);
  says: every withdrawal request is checked against the signers
  for:
  - what
  - evidence-1
- id: verify
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 155
  has: _verifySigners(MessageHashUtils.toEthSignedMessageHash(operationHash), signatures);
  says: a cross-chain withdrawal request is checked the same way
  for:
  - what
- id: ecdsa1
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 691
  has: address first = ECDSA.recover(ethSignedHash, signatures[0]);
  says: the first signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: ecdsa2
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 692
  has: address second = ECDSA.recover(ethSignedHash, signatures[1]);
  says: the second signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: status1
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 694
  has: if (!signerStatus[first]) revert SignerNotAuthorized(first);
  says: the first recovered address must be a stored signer
  for:
  - what
  - evidence-1
- id: status2
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 695
  has: if (!signerStatus[second]) revert SignerNotAuthorized(second);
  says: the second recovered address must be a stored signer
  for:
  - what
  - evidence-1
- id: fin-ecdsa
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  lines:
  - 179
  - 181
  has: address signer = ECDSA.recover(
  says: finalize recovers the releaser's signature with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: fin-releaser
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 182
  has: if (!isReleaser[signer]) revert NotReleaser(signer);
  says: the recovered address must be a releaser
  for:
  - what
  - evidence-2
- id: setsigners
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  lines:
  - 271
  - 273
  has: function setSigners(address[] calldata newSigners) external override onlyOwner {
  says: the owner replaces the two signers
  for:
  - evidence-3
  - action
- id: owner
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  fn: owner()(address)
  is: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  says: the bridge's owner
  for:
  - evidence-3
  - justification
- id: safe-threshold
  call: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs 3 signatures
  for:
  - evidence-3
  - notes
- id: safe-nonce
  call: '0x07e4909e46f60fe7368f0a16210fe781176ecb63'
  fn: nonce()(uint256)
  is: '10'
  says: the owner Safe has run 10 transactions, so it is live
  for:
  - evidence-3
  - notes
- id: maturity
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 187
  has: if (block.timestamp < uint256(p.availableAt)) continue;
  says: finalize pays only requests whose delay has passed
  for:
  - what
  - notes
- id: base-delay
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  fn: baseDelay()(uint64)
  is: 60
  says: a request within the rate limit matures after 60 seconds
  for:
  - notes
- id: not-paused
  call: '0x61a7ebc69a34e72005a195b42b5d5577c20032ad'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: token-payout
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 613
  has: IERC20(token).safeTransfer(to, amount);
  says: a payout sends the requested tokens to the request's recipient
  for:
  - what
  - evidence-2
- id: upgrade-auth
  source: '0x918cc48e8bef0683af58aa501bdabccfea9bd023'
  file: src/new/EdgexBridge.sol
  line: 478
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: the owner can upgrade the bridge
  for:
  - evidence-3
  - justification
  - action
sources:
- who: "skylenet:T-01a261d8-b8b4-74c5-a8e3-d886df663b62"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires both stored signers' ECDSA signatures and finalize a releaser's; owner Safe can upgrade the proxy"
  claims: "67c3f76a2531d0a62e1c7e83de95d50d0816a30a3a4862c0c7db36d8a823e879"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node balances match: 72,984,666 EDGE and 1,903.77 ETH at block 26,600,000; EDGE is the largest holding and outside value.usd (unpriced); price sourced and flagged as not sellable; rest unchanged."
  claims: "0aad24747ff30730c331d3c86a15cef7d5c319a52ff1aafcfdfae96ef1b93f14"
related: [safe-07e4909e-admin-owner-keys]
---

## What happens

edgeX's bridge holds users' deposits. A withdrawal is queued only with ECDSA signatures of both stored signers and paid after a short delay once a releaser signs finalize. A quantum attacker who derives the two signer keys and one releaser key can withdraw the bridge's funds to any address.

## Evidence

- [withdraw](https://etherscan.io/address/0x918cc48e8bef0683af58aa501bdabccfea9bd023#code) recovers two ECDSA signatures and requires both to be stored signers.
- [finalize](https://etherscan.io/address/0x918cc48e8bef0683af58aa501bdabccfea9bd023#code) recovers one ECDSA signature of a releaser and pays each matured request to its recipient.
- The [bridge](https://etherscan.io/address/0x61a7ebc69a34e72005a195b42b5d5577c20032ad) is upgradeable by its owner, a 3-of-5 Safe that has run 10 transactions. The bridge holds 73.0 million EDGE and 1,904 ETH.

## Reviewer notes

### Mechanism

withdraw (EdgexBridge.sol 115-127) and withdrawCrossChain (132-165) take no caller check; _verifySigners (686-697) needs exactly two signatures, recovers each with ECDSA.recover and requires two distinct addresses in signerStatus. The request is queued with availableAt from _reserveDelay (541-557): baseDelay (60 s at the block), plus penalty (86,400 s) when the token's rate limit is enabled and the amount goes over it; the limit only adds delay, it never refuses. finalize (173-190) recovers one ECDSA signature over the batch, requires isReleaser, and pays each matured request through _payout (561-) to its recipient. The owner Safe can cancel a queued request (cancelBatch, 204-215) or pause the bridge before it matures, which needs it to watch the queue; it can also upgrade (_authorizeUpgrade, 478, onlyOwner). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by a live owner; rotating the ECDSA signers does not help.

### Checks

- eth_getCode at block 26,600,000: 122 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x918cc48e8bef0683af58aa501bdabccfea9bd023
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: 0x07e4909e46f60fe7368f0a16210fe781176ecb63
- the verified source of 0x918cc48e8bef0683af58aa501bdabccfea9bd023 can upgrade: _authorizeUpgrade in EdgexBridge does not always revert
- Sourcify/Blockscout for 0x61a7ebc69a34e72005a195b42b5d5577c20032ad: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x918cc48e8bef0683af58aa501bdabccfea9bd023: verified, name EdgexBridge
- value at block 26,600,000: 1,903.77 ETH + 3 priced tokens = $2,830,351
- Guards on the signed path read at block 26,600,000: paused() false; baseDelay() 60. The per-token rate-limit settings were not read; they can only add the 86,400-second penalty.
- Ruled out: a withdrawal without signatures. Only the owner pays without them (releaseBatch, emergencyWithdraw).
- Project left empty: no check names the team.
- Not in `value.usd`, at DefiLlama's prices of block 26,738,500, which no check re-runs: EDGE $15.6M. So large a holding may not sell at that price.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-31: its largest holdings named (#209).
