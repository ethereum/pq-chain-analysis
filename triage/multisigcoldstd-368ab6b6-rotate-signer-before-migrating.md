---
id: multisigcoldstd-368ab6b6-rotate-signer-before-migrating
format: 2
title: Cold-pool multisig managers must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a manager moves to real code; two other managers can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  name: MultiSigColdStd
  code: verified
  code_url: https://etherscan.io/address/0xeba5cf9c427eb7a6f14cec9611650a7a1293744f#code
  proxy_of: '0xeba5cf9c427eb7a6f14cec9611650a7a1293744f'
  copies: 4
  family: b040a4b258896b6a7547e4e2b740472a
  upgradeable: 'no'
  admin: '0x7cabb482d5f32a9cc86dcc2410a2345669cfecac'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Swap a manager's key with addManager and rmManager before that manager's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSig.sol
  line: 197
  has: currentOwner = ecrecover(getHashWithTimestamp(dataHash,t), v, r, s);
  says: rmManager recovers each manager signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSig.sol
  lines:
  - 198
  - 199
  has: require(currentOwner==managers[j]);
  says: the recovered address must be a stored manager, in increasing order
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSig.sol
  line: 193
  has: for (uint i;i<managerNumber;++i) {
  says: managerNumber signatures are required
  for:
  - what
- id: hotpool
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSigColdStd.sol
  lines:
  - 243
  - 260
  has: merchant.hotPool = hotPool;
  says: setHotPool changes the hot pool after the same manager signature check
  for:
  - what
- id: add
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSig.sol
  lines:
  - 111
  - 167
  has: managers[_index]=_target;
  says: addManager inserts a new manager under the managers' signatures
  for:
  - action
  - justification
  - what
- id: rm
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSig.sol
  lines:
  - 172
  - 214
  has: managerInfo.managers.pop();
  says: rmManager removes a manager under the managers' signatures
  for:
  - action
  - justification
  - what
- id: info
  call: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  fn: getManagerInfo()(uint256,uint256,address[])
  is:
  - '2'
  - '86400'
  - - '0x43D8C232a27D3dF112754B0EBE2165A0560A8598'
    - '0x81C97e05c310D65536ff9bA5f43581D9b6342aA0'
    - '0x94045498cBdF472D2De503543A45187Ec439E7d0'
  says: two signatures of three stored managers are required at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: m1
  code: '0x43d8c232a27d3df112754b0ebe2165a0560a8598'
  is: empty
  says: the first manager has no code
  for:
  - action
  - evidence-2
- id: m2
  code: '0x81c97e05c310d65536ff9ba5f43581d9b6342aa0'
  is: empty
  says: the second manager has no code
  for:
  - action
  - evidence-2
- id: m3
  code: '0x94045498cbdf472d2de503543a45187ec439e7d0'
  is: empty
  says: the third manager has no code
  for:
  - action
  - evidence-2
- id: status
  call: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  fn: status()(uint256)
  is: '10'
  says: the managers were initialized; initManagers cannot run again
  for:
  - notes
- id: initonce
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSigColdStd.sol
  line: 77
  has: require(status!=10,"only init once");
  says: initManagers runs only once
  for:
  - notes
- id: utc-agent
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSigColdStd.sol
  lines:
  - 314
  - 329
  has: require(currentOwner==utcManagers[j]);
  says: setMultiSigAgentAddr compares each recovered signer with the Web3Pay multisig's managers only
  for:
  - what
- id: utc-fee
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSigColdStd.sol
  lines:
  - 303
  - 308
  has: Web3 Pay Manager Error
  says: the one extra signature on a fee change must be a Web3Pay manager's
  for:
  - what
- id: utc-addr
  call: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  fn: multiSigUtc()(address)
  is: '0xBb85702c27420F21400aB42623A5033bcC8C664F'
  says: the Web3Pay multisig this contract reads
  for:
  - what
- id: utc-info
  call: '0xbb85702c27420f21400ab42623a5033bcc8c664f'
  fn: getManagerInfo()(uint256,uint256,address[])
  is:
  - '2'
  - '86400'
  - - '0x79951163776C8ce2f01C024942a0db821D0d2a58'
    - '0xe5072F7B88670f1079cBcB2128adA7741DA5aE43'
    - '0xF631Ed192B8355405a5F77C06e77232C535290A9'
  says: three Web3Pay managers, two needed
  for:
  - what
- id: utc-agent-loop
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSigColdStd.sol
  lines:
  - 316
  - 321
  has: for (uint i;i<utcManagerNumber;++i) {
  says: setMultiSigAgentAddr counts only the Web3Pay managers' signatures, none from this contract's managers
  for:
  - what
- id: utc-fee-own
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSigColdStd.sol
  lines:
  - 295
  - 300
  has: require(currentOwner==managers[j]);
  says: a fee change first needs this contract's managers' signatures
  for:
  - what
- id: utc-fee-one
  source: '0x368ab6b6412eef7ce459b122d9e126ecd3819c15'
  file: MultiSigColdStd.sol
  line: 304
  has: (t,j,v, r, s) = signatureSplit(signatures, managerNumber);
  says: then exactly one more signature, checked against the Web3Pay managers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-368ab6b6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the agent address is set by the Web3Pay multisig''s managers alone (no cold-manager signature);
    only the fee/profit split needs the cold managers plus one Web3Pay manager. Say: ''The agent address is set
    by a separate Web3Pay multisig''s managers, and fee changes also need one of them.'' (the card was edited after
    this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: MultiSigColdStd signed settings need 2 of 3 managers'' ECDSA signatures; managers
    can swap a key with addManager/rmManager. Corrected after a refuter: the agent address is set by the separate
    Web3Pay managers only. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "25647091e76d87146e0f8be9a71b4ac798ecaef676ed5e4641e722dae9e1e021"
related: []
---

## What happens

Two of its three managers must sign with ECDSA to change settings such as the hot pool or managers. A manager moving its account to real code stops counting; an EIP-7702 delegation still works. The agent address is set by a separate Web3Pay multisig's managers, and fee changes also need one of them.

## Evidence

- [rmManager](https://etherscan.io/address/0x368ab6b6412eef7ce459b122d9e126ecd3819c15#code) recovers each signature with ECDSA and requires it to equal a stored manager.
- [getManagerInfo](https://etherscan.io/address/0x368ab6b6412eef7ce459b122d9e126ecd3819c15#readContract) returns three managers and a threshold of two; none of the three accounts has code.

## Reviewer notes

### Mechanism

EIP-1167 clone of MultiSigColdStd, initialized itself (status and ownerStatus 10, owner set). Every signed setter (setManagerRatio, setManagerExpTime, addManager, rmManager in MultiSig.sol; setHotCoinMaxRatio, setBalancedTime, setHotPool, setHotCoinMaxNum, setEmergencyWithdrawAddr, flipStake in MultiSigColdStd.sol) loops managerNumber times, recovers each signature with ecrecover over an EIP-191 hash of the EIP-712 transaction hash and a signer-chosen timestamp, requires the timestamp within the expiry window, the recovered addresses strictly increasing, and each equal to managers[j]. At the block managerNumber is 2, ratio 60, expiry 86400 s, nonce 4, and the three managers are accounts without code. addManager and rmManager (MultiSig.sol lines 111-215) insert or remove a manager under the same quorum and recompute the threshold, so two managers can replace a third before it moves to real code. initManagers cannot reset the list: it requires status != 10 and status is 10, so the owner has no path to replace managers. setMultiSigAgentAddr (lines 314-330) takes signatures only from the managers stored in the separate multiSigUtc contract (2 of 3 at the block), none from this contract's managers; setPrimAgentProfitPercAndFeeRate (lines 284-313) needs this contract's managers plus one Web3Pay manager. Those Web3Pay keys are that contract's to rotate.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path or code-size branch for managers with real code: none in any signed setter (MultiSig.sol lines 59-67, 193-201; MultiSigColdStd.sol lines 211-218); the source has no isValidSignature.
- Ruled out: a direct-call path for the signed settings: none; depositByAave, withdrawByAave, the Ethena functions and EmergencyCall check msg.sender against the managers without a signature and keep working for a manager with real code.
- Ruled out: an owner reset of the managers: initManagers is guarded by status != 10 and status is 10 at the block.
- Ruled out: an unused implementation: this address is a clone initialized itself (status 10, three managers stored, nonce 4 so signed setters ran four times).
- Ruled out: a break under EIP-8151 alone: ecrecover is called through Solidity with all gas forwarded, no fixed gas amount.
- Ruled out: whose money: the address holds no ETH or priced tokens; the cold pool it drives (getColdPool) holds 0 ETH; its token holdings were not read, so whose is left empty.

### Questions

- Rating under the protocol-change table, after #6053: who loses if a signer migrates unprepared, and who can still change the signers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its managers' own signatures change the set.
