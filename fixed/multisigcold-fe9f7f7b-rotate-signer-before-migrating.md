---
id: multisigcold-fe9f7f7b-rotate-signer-before-migrating
format: 2
title: Merchant cold multisig refuses managers who move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless managers move to real code; three of the four can first replace a manager's
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  name: MultiSigCold
  code: verified
  code_url: https://etherscan.io/address/0x660b75616e5af74eddb579f3a146b37139289756#code
  proxy_of: '0x660b75616e5af74eddb579f3a146b37139289756'
  copies: 3
  family: 83c5abf14b2ba3cff804754c8b5e81dd
  upgradeable: 'no'
  admin: '0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Replace a manager's key with addManager and rmManager, signed by three managers, before that manager moves
  its account to real code.
evidence_level: source
checks:
- id: name
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSigCold.sol
  line: 20
  has: contract MultiSigCold is IMultiSigCold, MultiSig {
  says: the verified contract is MultiSigCold
  for:
  - name
- id: recover
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  line: 264
  has: currentOwner = ecrecover(getHashWithTimestamp(dataHash, t), v, r, s);
  says: each manager signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  line: 266
  has: if (currentOwner != managers[j]) revert InvalidSignature();
  says: the recovered address must be the stored manager at index j
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  line: 260
  has: for (uint i; i < managerNumber; ++i) {
  says: managerNumber signatures are required
  for:
  - evidence-1
  - what
- id: quorum
  storage: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: managerNumber, the signatures required, is 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: count
  storage: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: the manager list has 4 entries
  for:
  - action
  - justification
  - what
- id: addm
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  line: 166
  has: function addManager(address _target, uint256 _index, bytes memory signatures)
  says: addManager inserts a new manager
  for:
  - action
  - evidence-2
  - justification
- id: addm-sig
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  line: 169
  has: _consumeMultisig(signatures, abi.encodeWithSelector(this.addManager.selector
  says: addManager needs the managers' signatures
  for:
  - action
  - evidence-2
  - what
- id: rmm
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  line: 191
  has: _consumeMultisig(signatures, abi.encodeWithSelector(this.rmManager.selector
  says: rmManager removes a manager with the managers' signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rmm-min
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  line: 193
  has: if (length <= 3) revert InvalidManagerNumber();
  says: rmManager works while there are more than three managers
  for:
  - action
- id: status
  storage: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  slot: '0x4'
  is: '0x000000000000000000000000000000000000000000000000000000000000000a'
  says: 'status is 10: the managers are initialized'
  for:
  - what
- id: initonce
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSigCold.sol
  line: 98
  has: if (status == 10) revert AlreadyInitialized();
  says: the owner's initManagers cannot run again once status is 10
  for:
  - what
- id: tx
  tx: '0x0b64894d40dfd8b99dbeccc216154ee15687d0a33a4b325cce06a89bee3cf802'
  to: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  ok: true
  says: an addManager call with manager signatures succeeded at block 26,424,570
  for:
  - evidence-2
- id: setop
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  line: 91
  has: _requireManagerAt(_index);
  says: setOperator needs only one manager as caller
  for:
  - evidence-3
- id: mgrat
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  line: 67
  has: if (msg.sender != managers[_index]) revert NotManager();
  says: the manager check is on msg.sender, not a signature
  for:
  - evidence-3
- id: balop
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSigCold.sol
  line: 322
  has: _checkOperator(msg.sender);
  says: balFundsToProHot checks only the operator list
  for:
  - evidence-3
- id: nooperator
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  lines:
  - 76
  - 78
  has: if (operatorCount == 0) {
  says: with no operators the operator check passes
  for:
  - evidence-3
- id: opcount
  call: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  fn: operatorCount()(uint256)
  is: '0'
  says: no operators are set
  for:
  - evidence-3
- id: coldpool
  call: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  fn: getColdPool()(address)
  is: '0x427cb5571383399c7bb3ab3c92d1ab2a374fbd0d'
  says: the merchant's cold pool
  for:
  - whose
- id: coldowner
  call: '0x427cb5571383399c7bb3ab3c92d1ab2a374fbd0d'
  fn: owner()(address)
  is: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  says: this multisig owns the cold pool
  for:
  - whose
- id: sendeths
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: Asset.sol
  line: 81
  has: function sendEths(bytes memory transactions) external payable onlyOwner nonReentrant {
  says: only the pool's owner moves its ETH
  for:
  - whose
- id: stdhot
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSigCold.sol
  line: 557
  has: stdHotPool = stdHotPoolAddr;
  says: the managers choose the merchant's standard hot pool
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe9f7f7b-r, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Merchant cold-pool multisig: 3 of 4 managers sign with ECDSA; only the managers can rotate a
    key (addManager, rmManager); owner cannot reinitialize, clone not upgradeable. Live. PQ-17 INFORMATIONAL; whose
    operator. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSigCold clone: managers and settings change only with 3 of 4 manager ECDSA signatures; no 1271; live (status 10, no pause on _consumeMultisig); two migrated managers stop the signed functions. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "69a2c43029a173a2c840930474c5898ba4668d80502f5a1b69b317daa48ababc"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three stored managers must each recover by ecrecover (recover, match, quorum), addManager and rmManager are the only key setters and initManagers is spent (addm, rmm, status); an addManager succeeded at the block (tx)"
  claims: "69a2c43029a173a2c840930474c5898ba4668d80502f5a1b69b317daa48ababc"
related: []
---

## What happens

This merchant cold-pool multisig changes its managers and most settings only when three of its four managers sign with ECDSA. If two managers move their accounts to real code unprepared, those changes stop for good; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x660b75616e5af74eddb579f3a146b37139289756#code) recovers each manager signature with ECDSA and requires the stored manager at its index.
- Three managers can replace a manager with addManager and rmManager; the [latest such change](https://etherscan.io/tx/0x0b64894d40dfd8b99dbeccc216154ee15687d0a33a4b325cce06a89bee3cf802) succeeded.
- One manager sets operators by a [direct call](https://etherscan.io/address/0x660b75616e5af74eddb579f3a146b37139289756#code), and moving cold-pool funds to the hot pool needs no signature.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of MultiSigCold (0x660b...9756). verifyMultiSigSignature (MultiSig.sol 248-269) loops managerNumber times, recovers each timestamped signature with ecrecover (line 264), requires ascending recovered addresses and equality with managers[j] (line 266); there is no ERC-1271 branch. At the block managerNumber is 3 (slot 1), the manager list has 4 entries (slot 3), ratio 60, expiration 259,200 s, lazyTime 0. Every settings setter, sweepToken, setColdPool, setHotPool, setStdHotPool, addManager and rmManager go through _consumeMultisig. addManager (166-187) and rmManager (189-202, refuses below 4 managers) are the only ways to change the managers; initManagers (owner-only) is spent because status is 10 (slot 4). With one manager migrated the other three still reach the quorum and can replace it; with two migrated only two can sign and the signed functions stop for good. setOperator, setAssetPausedOperator and aggregatedHelperSetTokens check msg.sender against one manager, so a manager with real code still uses them. The balancing functions need no signature: operatorCount is 0, so _checkOperator returns, and assetPaused is false. The cold pool 0x427c...fbd0d has this contract as owner; Asset.sendEths and sendErc20 are owner-only, so cold funds move only on this contract's calls to merchant pools. No flag or phase guards _consumeMultisig, so the signed path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for managers with code: verifyMultiSigSignature has none (MultiSig.sol 248-269).
- Ruled out: an owner reset of the managers: initManagers reverts once status is 10, and status is 10 at the block; the owner 0xa4cc...d1e8 has no other manager setter.
- Ruled out: an upgrade: the address is an EIP-1167 clone of a fixed implementation with no upgrade function.
- Ruled out: the managers already having real code: the four managers 0x0158...3fdc, 0x3c31...0c8a, 0x76ba...4fa99 and 0x9f5d...08dc hold no code at the block.
- Ruled out: keys of the UTC multisig 0xbb85...664f: they co-sign setPrimAgentProfitPercAndFeeRate and alone set the agent address, but cannot change this contract's managers; they belong to that contract's own review.
- Ruled out: a break by itself: the sender-gas-limits issue of this address is a separate rated card and is not folded into this notice.
- Ruled out: the cold pool 0x427c...fbd0d holds 0 ETH, 0 USDT and 0 USDC at the block; other tokens were not enumerated, and the card's value is this address's own (0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053), re-read: signatures gate settings only; an operator moves funds by direct call: covered.
