---
id: pendlecrosschainswaphub-d41c9976-rotate-signer-before-migrating
format: 2
title: Replace the swap hub's proposer key before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Messages stop only if the proposer's account takes real code without ERC-1271; the owner can set
  a new proposer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd41c99760f4a7e27e736ed25cd6915110948ea8a'
  name: PendleCrossChainSwapHub
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4#code
  proxy_of: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new proposer with setProposer before the current proposer's account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/cross-chain/swap-hub/SwapHubBase.sol
  line: 172
  has: require(SignatureChecker.isValidSignatureNow(proposer, messageHash, signature), InvalidSignature());
  says: each message must carry the stored proposer's signature
  for:
  - evidence-1
  - what
- id: checker
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 24
  - 28
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: OpenZeppelin 4.9 recovers with ECDSA first and asks ERC-1271 second
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 43
  - 48
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: the fallback calls the signer's account with isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is returned as an invalid signature
  for:
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
- id: exec
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/cross-chain/swap-hub/SwapHubBase.sol
  lines:
  - 96
  - 99
  has: require(msg.sender == executor, Unauthorized());
  says: only the stored executor may call the message functions
  for:
  - what
- id: executor
  call: '0xd41c99760f4a7e27e736ed25cd6915110948ea8a'
  fn: executor()(address)
  is: '0x154681713a7fa1ff5557977fd7d69a3764c58540'
  says: the executor is set at the block
  for:
  - what
- id: withdraw
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/cross-chain/swap-hub/PendleCrossChainSwapHub.sol
  lines:
  - 17
  - 18
  has: function withdrawToken(WithdrawTokenMessage memory ms, bytes memory sig) external onlyExecutor {
  says: withdrawToken takes a message and a signature from the executor
  for:
  - evidence-1
  - what
- id: bridge
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/cross-chain/swap-hub/PendleCrossChainSwapHub.sol
  lines:
  - 33
  - 34
  has: function bridgeToken(BridgeTokenMessage memory ms, bytes memory sig) external payable onlyExecutor {
  says: bridgeToken takes a message and a signature from the executor
  for:
  - evidence-1
  - what
- id: swap
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/cross-chain/swap-hub/PendleCrossChainSwapHub.sol
  lines:
  - 50
  - 51
  has: function swapToken(SwapTokenMessage memory ms, bytes memory sig) external onlyExecutor {
  says: swapToken takes a message and a signature from the executor
  for:
  - evidence-1
  - what
- id: proposer
  call: '0xd41c99760f4a7e27e736ed25cd6915110948ea8a'
  fn: proposer()(address)
  is: '0xa190aff71f06956b0292b1caefce115403dbcdca'
  says: the stored proposer is 0xa190aff7...dbcdca
  for:
  - evidence-2
- id: proposer-code
  code: '0xa190aff71f06956b0292b1caefce115403dbcdca'
  is: empty
  says: the proposer has no code at the block
  for:
  - evidence-2
- id: proposer-nonce
  nonce: '0xa190aff71f06956b0292b1caefce115403dbcdca'
  is: 0
  says: the proposer has never sent a transaction
  for:
  - notes
- id: owner
  call: '0xd41c99760f4a7e27e736ed25cd6915110948ea8a'
  fn: owner()(address)
  is: '0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1'
  says: the owner is the Safe 0x8119ec16...456ee1
  for:
  - action
  - evidence-2
  - what
- id: setproposer
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/cross-chain/swap-hub/SwapHubBase.sol
  lines:
  - 106
  - 109
  has: function setProposer(address proposer_) external onlyOwner {
  says: setProposer replaces the stored proposer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/core/libraries/BoringOwnableUpgradeableV2.sol
  lines:
  - 53
  - 55
  has: 'require(msg.sender == owner, "Ownable: caller is not the owner");'
  says: only the stored owner passes the owner check
  for:
  - action
  - justification
  - what
- id: owner-set
  call: '0xd41c99760f4a7e27e736ed25cd6915110948ea8a'
  fn: setProposer(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1'
  is: ''
  says: the owner's setProposer call goes through at the block
  for:
  - action
  - justification
  - what
- id: stranger-set
  call: '0xd41c99760f4a7e27e736ed25cd6915110948ea8a'
  fn: setProposer(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - notes
- id: safe-thr
  call: '0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs three signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1'
  fn: getOwners()(address[])
  is:
  - '0x231fc5b039d66ba234cb90357082bf16be79b17c'
  - '0x7bd456937104ca5efffbd895ccbba52421021c29'
  - '0x9ce6de7ec862e25a515aa0d8ecfbbbb2daa8e0fb'
  - '0x38ab4a7dea2753757f29fe6d10280df2c42abe27'
  - '0xf517364727fcc764d58ddf4e53280874a4d0c476'
  says: the owner Safe has five owners
  for:
  - evidence-2
- id: admin-owner
  call: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
  fn: owner()(address)
  is: '0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1'
  says: the same Safe owns the proxy admin
  for:
  - notes
- id: box
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/cross-chain/swap-hub/PendleCrossChainSwapHub.sol
  lines:
  - 73
  - 75
  has: box.withdrawTo(ms.permit.owner, ms.token, ms.amountWithdraw);
  says: a withdrawal pays the user named in the message
  for:
  - whose
- id: boxdep
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/cross-chain/swap-hub/SwapHubBase.sol
  lines:
  - 181
  - 183
  has: return DEPOSIT_BOX_FACTORY.deployDepositBox(permit.owner, permit.boxId);
  says: the deposit box is deployed for the user named in the permit
  for:
  - whose
- id: domain
  source: '0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4'
  file: lib/pendle-core-v2/contracts/cross-chain/swap-hub/PendleCrossChainSwapHub.sol
  line: 13
  has: __EIP712_init("Pendle Cross Chain Swap Hub", "1");
  says: the verified source names Pendle in the hub's signing domain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d41c9976, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The live PendleCrossChainSwapHub proxy 0xd41c9976 (its implementation 0xbe9cc5cd was removed as never
    initialized). Through the proxy: owner is a live 3-of-5 Safe 1.4.1 at 0x8119ec16… (threshold 3, five owners;
    its setProposer call returns while a stranger''s reverts), and the stored proposer is 0xa190aff7… with no code
    and nonce 0. Signed withdraw, bridge and swap messages are checked with OpenZeppelin SignatureChecker 4.9.0,
    which tries ecrecover first and the proposer''s ERC-1271 second, so a proposer whose account takes real code
    keeps the path only if its code answers ERC-1271; otherwise the signed messages stop until the owner replaces
    it. PQ-17, INFORMATIONAL, liveness. The card states that fallback. The refuter re-read the version''s lines
    and agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureChecker 4.9.0 tries ecrecover then the proposer's ERC-1271 (lines 2, 25, 28), the stored proposer is a codeless EOA, and the live 3-of-5 Safe owner can call setProposer at the block; the card states the fallback."
  claims: "c8621b867b37dfd29159c43c51567b080ee867238e8799b819c4d4e815b21da8"
related: []
---

## What happens

Only the hub's executor can submit a withdraw, bridge or swap; each needs the proposer's signature. It tries ecrecover, then the proposer's ERC-1271; a proposer with real code is refused unless its code answers. Messages stop until the owner names a new proposer; EIP-7702 delegations still work.

## Evidence

- [SwapHubBase](https://etherscan.io/address/0xbe9cc5cdbb6ae6a4378e2795099c5e951d3ec5e4#code) checks every message with SignatureChecker: ecrecover first, then the proposer's ERC-1271.
- [The proxy](https://etherscan.io/address/0xd41c99760f4a7e27e736ed25cd6915110948ea8a#readContract) stores proposer 0xa190aff71f06956b0292b1caefce115403dbcdca, an account with no code; the owner that can replace it is a 3-of-5 Safe.
- Under [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md), ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

withdrawToken, bridgeToken and swapToken (PendleCrossChainSwapHub.sol 17, 33, 50) are onlyExecutor (SwapHubBase.sol 96-99) and call _checkBoxPermit, which calls _verifyProposerSig (164-175): it requires expiry > block.timestamp, then SignatureChecker.isValidSignatureNow(proposer, messageHash, signature) (172), then bumps requestNonce. OpenZeppelin 4.9's SignatureChecker (24-28) runs ECDSA.tryRecover first and only then isValidERC1271SignatureNow (43-48), which calls the signer with isValidSignature(bytes32,bytes); ECDSA.tryRecover returns InvalidSignature when ecrecover gives address(0) (ECDSA.sol 139-141). EIP-8151 makes ecrecover return empty output for a recovered account with real code, so a proposer that takes real code falls through to the ERC-1271 call and is accepted only if that code answers; a 7702 delegation still recovers. setProposer (106-109) is onlyOwner (BoringOwnableUpgradeableV2.sol 53-55). At the block the proposer is 0xa190aff7...dbcdca (no code, nonce 0) and the owner is the Safe 0x8119ec16...456ee1, 3 of 5, which also owns the ProxyAdmin 0xa28c08f1...5c5e64, so a replacement or an upgrade is available.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not-affected by an ERC-1271 path: the source recovers with ECDSA first and asks ERC-1271 only after that fails (SignatureChecker 24-28), so an account that takes real code without answering ERC-1271 loses the ECDSA path; the fallback is not a replacement.
- Ruled out: a fixed gas amount: the check uses Solidity's ecrecover builtin (ECDSA.sol 139), which forwards all gas, so no message fails on activation day by itself.
- Ruled out: a signature relied on before the check: the executor sends the message and its signature in one call (withdrawToken 17-18), so this is not a later re-check.
- Ruled out: an own-signature exit: the recovered address must be the stored proposer, not the user named in the message (SwapHubBase 172); users never sign here.
- Ruled out: a second signed path: executor and owner are msg.sender checks (96-99, 53-55), not recoveries.
- Ruled out: the implementation 0xbe9cc5cd as the address in use: it was never initialized; this card is the proxy's own, with its owner, executor and proposer read through the proxy.
- Ruled out: a replay of a real call: the dossier holds none for this code, so the card rests on source and state.
- Ruled out: the money being the hub's: a message moves the funds of the user named in it, held in that user's deposit box (73-75, 181-183).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
