---
id: cyclicspace-2d8b986c-fixed-gas-recovery
format: 2
title: CyclicSpace lottery can never draw once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: 'A gas amount fixed in code with no update path: the randomness proof check fails for good under
  EIP-8151.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  name: CyclicSpace
  code: verified
  code_url: https://etherscan.io/address/0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246#code
  copies: 1
  upgradeable: 'no'
  admin: '0x27759253a02a82c948ceee6a7fa536643aac4fa9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner close new entries (isForbid) and take out any balance; a new deployment is the only fix.
evidence_level: source
checks:
- id: fixed-gas
  source: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  file: CyclicSpace.sol
  line: 1179
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the signature recovery gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-bytes
  bytecode: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  has: 6001610bb8f1
  says: the deployed code calls precompile 0x01 with 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  source: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  file: CyclicSpace.sol
  line: 1752
  has: require(oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0);
  says: the callback reverts unless the randomness proof passes
  for:
  - what
- id: next-round
  source: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  file: CyclicSpace.sol
  line: 1757
  has: _nextRound(randomNumber);
  says: only a passing callback moves the game to the next round
  for:
  - what
- id: round
  call: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  fn: currentRound()(uint256)
  args: []
  is: 1
  says: the game is still in its first round
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: no-upgrade
  selector: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-1
  - justification
- id: no-proxy
  storage: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: oraclize-1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known Oraclize callback sender's count at block 12,000,000
  for:
  - what
- id: oraclize-1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the pinned block
  for:
  - what
- id: oraclize-2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count in August 2021
  for:
  - what
- id: oraclize-2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oraclize-2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the pinned block
  for:
  - what
- id: owner
  call: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  fn: owner()(address)
  args: []
  is: '0x27759253a02a82c948ceee6a7fa536643aac4fa9'
  says: owner is set
  for:
  - action
- id: owner-eoa
  code: '0x27759253a02a82c948ceee6a7fa536643aac4fa9'
  is: empty
  says: owner is an EOA
  for:
  - action
- id: forbid-setter
  source: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  file: CyclicSpace.sol
  line: 1524
  has: isForbid = _isForbid;
  says: the owner's config sets isForbid, which blocks invest
  for:
  - action
- id: owner-transfer
  source: '0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246'
  file: CyclicSpace.sol
  line: 1868
  has: msg.sender.transfer(address(this).balance);
  says: owner takes the balance
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-2d8b986c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: PQ-14 with no update path is CRITICAL whatever the contract holds (AGENTS.md Severity);
    MEDIUM is wrong; action: left empty; it should say nothing in the contract fixes the draw, and the owner can
    set isForbid to stop new investments (transfer() takes any balance) (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: CyclicSpace (verified) lottery: a round ends only in the Oraclize callback after oraclize_randomDS_proofVerify,
    whose safer_ecrecover calls the precompile with a constant 3,000 gas (source line 1179, bytecode 6001610bb8f1);
    no proxy, no upgrade. The author rated MEDIUM because it holds no ETH and is still in round 1; the refuter objected
    and the reader agrees: AGENTS.md rates a fixed gas amount with no update path CRITICAL whatever it holds, so
    re-rated MEDIUM (author) -> CRITICAL PQ-14 (the study''s old rating was MEDIUM too). Reader corrections from
    the refuter: severity and justification; action added (the live owner can set isForbid to stop new entries and
    take out any balance; a new deployment is the fix), with the refuter''s owner, isForbid and transfer checks.
    Filed as a candidate under the lead''s ruling (option A): it waits for a reader of another model family (#662),
    listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: __callback (CyclicSpace.sol:1752) needs the randomDS proof, whose verifySig calls safer_ecrecover with call(3000,1,...) (:1179); _nextRound (:1757) is the only round advance; no upgrade"
  claims: "fead606b56523ed3141d6c98d516020619156c1c28ab151b65b0af729a40c195"
related: []
---

## What happens

The game ends a round only when an oracle callback passes a signed randomness proof. That proof's signature check gets a fixed 3,000 gas, so under EIP-8151 every proof fails. It is still in round 1, holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [verified code](https://etherscan.io/address/0x2d8b986c7a2e450e994f0c1d97442c69fe4a4246#code) calls the signature check with a constant 3,000 gas and has no upgrade function.

## Reviewer notes

### Mechanism

__callback (lines 1750-1758) requires the sender to be the Oraclize callback address and oraclize_randomDS_proofVerify__returnCode to return 0, then calls _nextRound, which is the only place currentRound advances. The proof check reaches verifySig (lines 997-1023), which calls safer_ecrecover; that calls precompile 0x01 with a constant 3,000 gas (line 1179; bytecode PUSH1 0x01 PUSH2 0x0bb8 CALL). Under EIP-8151 a recovery costs more than 3,000, the call fails, the recovered address never matches the session key, the proof fails and the callback reverts. withdrawDividend needs _offset < currentRound (line 1824), so with currentRound stuck at 1 no dividend can be withdrawn. Not a proxy, no upgrade function, no setter for the gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty and upgradeTo(address) is absent from the code.
- Ruled out: handled failure: verifySig ignores the call's success flag and compares the stale output with the session key, so a failed call means a failed proof, not a passed one.
- Ruled out: funds at stake: the address holds 0 ETH at the block, although its rebateAmount and newcomerAmount counters still read 12 and 2 ETH.
- Ruled out: liveness today: a simulated invest with 10 ETH from a funded address reverts at the block, so the game is already dormant; the owner 0x2775...4fa9 is an account with 11 transactions and could change settings with updateGlobalConfig, but not the gas amount.

### Questions

- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
