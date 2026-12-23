---
id: custodian-7dbe8c89-fixed-signer
format: 2
title: Test token custodian stops for good if either signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the two signers are fixed and nothing is
  held.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  name: Custodian
  code: verified
  code_url: https://etherscan.io/address/0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547#code
  copies: 6
  family: 08aee99a6fc90c1a9d8aa410f9272d00
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep both signer accounts free of real code while these contracts matter; the signer pair cannot be replaced.
evidence_level: source
checks:
- id: ecr1
  source: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  file: Custodian.sol
  lines:
  - 117
  - 118
  has: address signer1 = ecrecover(_requestMsgHash, _recoveryByte1, _ecdsaR1, _ecdsaS1);
  says: the first signature is recovered with ECDSA and must be in the signer set
  for:
  - evidence-1
  - justification
  - what
- id: ecr2
  source: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  file: Custodian.sol
  lines:
  - 119
  - 120
  has: require(signerSet[signer2]);
  says: the second signature is recovered and must be in the signer set
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  file: Custodian.sol
  line: 121
  has: require(signer1 != signer2);
  says: the two signers must differ
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  file: Custodian.sol
  lines:
  - 62
  - 65
  has: signerSet[_signers[i]] = true;
  says: the constructor is where the signer set is written
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deploy
  tx: '0x12051a0513de985599bf55e48541bfa69c1e1ccd6bcadb033e0e9ebb294423a5'
  ok: true
  says: the deployment transaction of the custodian, whose arguments name two signers
  for:
  - evidence-2
- id: sig1
  call: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  fn: signerSet(address)(bool)
  args:
  - '0xd92ff34621b1ef6a6cd09874824d3710347a06cf'
  is: true
  says: the primary is a signer
  for:
  - action
  - evidence-2
  - what
- id: sig2
  call: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  fn: signerSet(address)(bool)
  args:
  - '0x7ba5c961fcebca266080c269036bb7c87761df6c'
  is: true
  says: the second signer is a member
  for:
  - action
  - evidence-2
  - what
- id: code1
  code: '0xd92ff34621b1ef6a6cd09874824d3710347a06cf'
  is: empty
  says: the first signer has no code
  for:
  - what
- id: code2
  code: '0x7ba5c961fcebca266080c269036bb7c87761df6c'
  is: empty
  says: the second signer has no code
  for:
  - what
- id: dep1
  call: '0x4b8dc96b49afcd867004cade2441165808b6a0b5'
  fn: custodian()(address)
  is: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  says: the first dependent names this custodian
  for:
  - notes
- id: dep2
  call: '0xc4c2102c3cefd8974042afa83a535d7e99af679e'
  fn: custodian()(address)
  is: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  says: the second dependent names this custodian
  for:
  - notes
- id: impl1
  call: '0x4b8dc96b49afcd867004cade2441165808b6a0b5'
  fn: erc20Impl()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the first dependent has no implementation set
  for:
  - notes
- id: impl2
  call: '0xc4c2102c3cefd8974042afa83a535d7e99af679e'
  fn: erc20Impl()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the second dependent has no implementation set
  for:
  - notes
- id: tname
  call: '0xc4c2102c3cefd8974042afa83a535d7e99af679e'
  fn: name()(string)
  is: TestCoin
  says: the second dependent is named TestCoin
  for:
  - notes
- id: count
  call: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  fn: requestCount()(uint256)
  is: 2
  says: two unlock requests were ever made
  for:
  - what
- id: reqlogs
  logs: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  topic: '0xdb7266ce4b13a685194a86c2cb74e34d93b88ba3a4966cf3efdf1abc8ad1cbec'
  from: 7240770
  to: 7240773
  count: 2
  says: the two Requested events, both on 2019-02-19
  for:
  - what
- id: done1
  call: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  fn: lastCompletedIdxs(address,bytes4)(uint256)
  args:
  - '0x4b8dc96b49afcd867004cade2441165808b6a0b5'
  - '0x8181b029'
  is: 0
  says: the request for the first dependent never completed
  for:
  - what
- id: done2
  call: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  fn: lastCompletedIdxs(address,bytes4)(uint256)
  args:
  - '0xc4c2102c3cefd8974042afa83a535d7e99af679e'
  - '0x8181b029'
  is: 0
  says: the request for the second dependent never completed
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  is: 0
  says: the custodian holds no ETH
  for:
  - justification
- id: d1-noname
  selector: '0x4b8dc96b49afcd867004cade2441165808b6a0b5'
  fn: name()
  absent: true
  says: 'the first dependent has no name() function: it is not a TestCoin token front'
  for:
  - what
- id: d1-setbalance
  selector: '0x4b8dc96b49afcd867004cade2441165808b6a0b5'
  fn: setBalance(address,uint256)
  says: the first dependent is a balance ledger (store)
  for:
  - what
- id: d1-supply
  call: '0x4b8dc96b49afcd867004cade2441165808b6a0b5'
  fn: totalSupply()(uint256)
  is: 0
  says: the ledger records no supply
  for:
  - notes
- id: d2-name
  call: '0xc4c2102c3cefd8974042afa83a535d7e99af679e'
  fn: name()(string)
  is: TestCoin
  says: the second dependent is TestCoin
  for:
  - what
- id: d1-cust
  call: '0x4b8dc96b49afcd867004cade2441165808b6a0b5'
  fn: custodian()(address)
  is: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  says: the first dependent names this custodian
  for:
  - what
- id: d2-cust
  call: '0xc4c2102c3cefd8974042afa83a535d7e99af679e'
  fn: custodian()(address)
  is: '0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547'
  says: the second dependent names this custodian
  for:
  - what
- id: d1-impl
  call: '0x4b8dc96b49afcd867004cade2441165808b6a0b5'
  fn: erc20Impl()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the first dependent has no implementation set
  for:
  - what
- id: d2-impl
  call: '0xc4c2102c3cefd8974042afa83a535d7e99af679e'
  fn: erc20Impl()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the second dependent has no implementation set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-7dbe8c89, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: only one dependent is a TestCoin; the other (0x4b8d…) has no name() and is the token''s
    balance ledger (setBalance, setTotalSupply); the card should say it approves changes to a TestCoin and its ledger
    contract, neither with token logic set (the card was edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Custodian (verified): completeUnlock requires ECDSA signatures of two distinct members of a signer
    set written only in the constructor (lines 62-65, 117-121), here exactly two signers. Migration notice (PQ-17),
    re-rated from MEDIUM to INFORMATIONAL. It guards a TestCoin token and its ledger (neither has token logic set);
    two 2019 requests never completed; holds no ETH. Correction from the refuter: what-1 said two TestCoin contracts;
    one is the ledger (no name(), has setBalance), now stated with its checks.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All checks ok: completeUnlock recovers two distinct signerSet members (Custodian.sol:117-121), signerSet written only in ctor (62-65), both signers code-less, no other completion path."
  claims: "b719ed5becc529cd50ebc329de1fe0bf3c8fe32e6a7bd9daa2037a0365d6e810"
related: []
---

## What happens

It approves changes to a TestCoin token and its ledger, neither with token logic set, only when both its signers sign with ECDSA. The pair is fixed at deployment. If either account takes real code, no request completes again; an EIP-7702 delegation still works. Its two 2019 requests never completed.

## Evidence

- [completeUnlock](https://etherscan.io/address/0x7dbe8c89255ef2cb0d5573ce93fa11de52f73547#code) recovers two signatures with ECDSA and needs two different members of the signer set.
- The [deployment](https://etherscan.io/tx/0x12051a0513de985599bf55e48541bfa69c1e1ccd6bcadb033e0e9ebb294423a5) set exactly two signers; only the constructor writes the set.

## Reviewer notes

### Mechanism

completeUnlock (lines 103-141) looks up a request made by requestUnlock, recovers two signatures over its hash with ecrecover (lines 117-120), requires both recovered addresses to be in signerSet and to differ (line 121), and after the time lock calls the request's callback (line 134). signerSet is written only in the constructor (lines 62-65); no function adds or removes a signer and the contract is not a proxy. The deployment transaction (block 7,239,369, sent by the primary) passes two signers: the primary 0xd92f...06cf and 0x7ba5...df6c, both members at the block, both without code; the second has never sent a transaction. With two signers and two distinct signatures required, one signer moving to real code stops every unlock. The two dependent contracts 0x4b8d...a0b5 and 0xc4c2...679e (TestCoin) name this address as custodian and have no implementation set; the two requests (blocks 7,240,770 and 7,240,773) asked to confirm an implementation change (selector 0x8181b029) on each and never completed.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: completeUnlock has none (lines 103-141).
- Ruled out: a function that replaces the signers: none; signerSet is written only at lines 62-65.
- Ruled out: an upgrade path: not a proxy, no admin read by the tool.
- Ruled out: a gas amount fixed in the code: ecrecover is called through Solidity with all gas forwarded, so nothing fails under the change with nobody migrating.
- Ruled out: a signature another party already holds: the signatures only approve the operator's own change requests.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
