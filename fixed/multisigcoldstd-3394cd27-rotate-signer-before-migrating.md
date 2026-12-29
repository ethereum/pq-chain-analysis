---
id: multisigcoldstd-3394cd27-rotate-signer-before-migrating
format: 2
title: Cold-pool multisig managers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a manager moves to real code; two other managers can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  name: MultiSigColdStd
  code: verified
  code_url: https://etherscan.io/address/0xc36a9e5fc574addd47ff92c338b19f4dc7200ff2#code
  proxy_of: '0xc36a9e5fc574addd47ff92c338b19f4dc7200ff2'
  copies: 4
  family: c7b938951b936290820e862e9ed3f3fb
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
  source: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  file: MultiSig.sol
  line: 197
  has: currentOwner = ecrecover(getHashWithTimestamp(dataHash,t), v, r, s);
  says: rmManager recovers each manager signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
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
  source: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  file: MultiSig.sol
  line: 193
  has: for (uint i;i<managerNumber;++i) {
  says: managerNumber signatures are required
  for:
  - what
- id: hotpool
  source: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  file: MultiSigColdStd.sol
  lines:
  - 355
  - 360
  has: merchant.hotPool = hotPool;
  says: setHotPool changes the hot pool after the same manager signature check
  for:
  - what
- id: add
  source: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  file: MultiSig.sol
  lines:
  - 111
  - 167
  has: managers[_index]=_target;
  says: addManager inserts a new manager under the managers' signatures
  for:
  - action
  - justification
- id: rm
  source: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  file: MultiSig.sol
  lines:
  - 172
  - 214
  has: managerInfo.managers.pop();
  says: rmManager removes a manager under the managers' signatures
  for:
  - action
  - justification
- id: info
  call: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  fn: getManagerInfo()(uint256,uint256,address[])
  is:
  - '2'
  - '86400'
  - - '0x63bB8D2653828De8eC14b2686675a47954c3D208'
    - '0xA9B9562717768B75cdc86a71Df1E5C01830F9317'
    - '0xFa02F805a94e56F3C0227a7f45b1026b92348e77'
  says: two signatures of three stored managers are required at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: m1
  code: '0x63bb8d2653828de8ec14b2686675a47954c3d208'
  is: empty
  says: the first manager has no code
  for:
  - evidence-2
- id: m2
  code: '0xa9b9562717768b75cdc86a71df1e5c01830f9317'
  is: empty
  says: the second manager has no code
  for:
  - evidence-2
- id: m3
  code: '0xfa02f805a94e56f3c0227a7f45b1026b92348e77'
  is: empty
  says: the third manager has no code
  for:
  - evidence-2
- id: utc-agent
  source: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  file: MultiSigColdStd.sol
  lines:
  - 416
  - 429
  has: require(currentOwner==utcManagers[j]);
  says: agent address signed by Web3Pay managers
  for:
  - what
- id: utc-fee
  source: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  file: MultiSigColdStd.sol
  lines:
  - 403
  - 408
  has: Web3 Pay Manager Error
  says: fee change needs a Web3Pay manager
  for:
  - what
- id: utc-addr
  call: '0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9'
  fn: multiSigUtc()(address)
  is: '0xBb85702c27420F21400aB42623A5033bcC8C664F'
  says: Web3Pay multisig
  for:
  - action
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
  - action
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
- who: r-3394cd27, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the agent address (setMultiSigAgentAddr) is set by the Web3Pay managers read from multiSigUtc,
    and fees need one of them too; the card should name that second key set, which must also rotate before migrating
    (the card was edited after this answer)'
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigColdStd clone, initialized and used alone: its settings (hot pool, manager list) change
    only with ECDSA signatures from two of its three stored managers, with no ERC-1271 path. A manager whose account
    takes real code stops counting, so it is a PQ-17 migration notice, INFORMATIONAL, re-rated from LOW: the other
    managers swap that key with addManager and rmManager first. Correction for the refuter''s one objection: the
    agent address and fee rate also need signatures from the separate Web3Pay multisig''s managers (multiSigUtc,
    2 of 3); the card now says so, with the checks the refuter read. The refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: 2-of-3 stored managers recovered by ECDSA with no ERC-1271, add/rmManager rotate keys, agent settings also need the Web3Pay multisig's managers. INFORMATIONAL PQ-17 fits."
  claims: "aa9e07ccb303e83aeedbba532c3cc4c78b8fd938cdd777af648fac0af9dd1781"
related: []
---

## What happens

This cold-pool multisig changes its settings, such as the hot pool and manager list, when two of its three managers sign with ECDSA. A manager whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Agent settings also need a separate Web3Pay multisig's managers.

## Evidence

- [rmManager](https://etherscan.io/address/0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9#code) recovers each signature with ECDSA and requires it to equal a stored manager.
- [getManagerInfo](https://etherscan.io/address/0x3394cd27d13d9ccfd9ae3cd8a19b6519b57778e9#readContract) returns three managers and a threshold of two; none of the three accounts has code.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of MultiSigColdStd, initialized (status and ownerStatus 10). Every signed setter (setManagerRatio, setManagerExpTime, addManager, rmManager in MultiSig.sol; setHotCoinMaxRatio, setBalancedTime, setHotPool, setHotCoinMaxNum, setEmergencyWithdrawAddr in MultiSigColdStd.sol) loops managerNumber times, recovers each signature with ecrecover over an EIP-191 hash of the EIP-712 transaction hash and a signer-chosen timestamp, and requires the recovered address to be strictly increasing and equal to managers[j]. At the block managerNumber is 2, ratio 60, expiry 86400 s, and the three managers are accounts without code. addManager and rmManager (MultiSig.sol lines 111-215) insert or remove a manager under the same quorum and recompute the threshold, so two managers can replace a third before it moves to real code. setPrimAgentProfitPercAndFeeRate and setMultiSigAgentAddr also require signatures of the managers stored in the separate multiSigUtc contract; those keys are that contract's to rotate.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path or code-size branch for managers with code: none in any signed setter (MultiSig.sol lines 59-67, 193-201; MultiSigColdStd.sol lines 352-359).
- Ruled out: a direct-call path: EmergencyCall, withdrawByAave, depositByAave and the Lido and Ethena functions check msg.sender against the managers without a signature and keep working for a manager with real code; the signed setters have no direct-call alternative.
- Ruled out: an unused implementation: this address is a clone initialized itself (status 10, three managers stored); runs.tsv shows no proxy runs it, and the three other copies of the code are other rows.
- Ruled out: a break under EIP-8151 alone: ecrecover is called through Solidity with all gas forwarded, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its managers' own signatures change the set.
- 2026-12-28: re-read: the managers' signatures change only settings; balFundsToHot moves funds to the hot pool with no signature and EmergencyCall is a manager's direct call, so only the managers, whose own accounts can vouch, lose: covered, and it returns to fixed/.
