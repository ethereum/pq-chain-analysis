---
id: contract-370e5150-fixed-signer
format: 2
title: Credit scores stop updating if the oracle key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the oracle's account takes real code; no function replaces the key and senders cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  code: bytecode
  code_url: https://etherscan.io/address/0x370e5150711c076d02e1efa84fb8e516ed74ab42#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the oracle key's account takes real code, deploy a new contract with another key and publish scores
  there.
evidence_level: bytecode
checks:
- id: publish
  source: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  file: src/CreditScoreOracle.sol
  lines:
  - 35
  - 43
  has: ) external {
  says: publishScore is external with no caller check
  for:
  - what
- id: compare
  source: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  file: src/CreditScoreOracle.sol
  line: 54
  has: require(ethHash.recover(oracleSig) == oracle, "Invalid oracle sig");
  says: the recovered address must equal the oracle
  for:
  - evidence-1
  - justification
  - what
- id: write
  source: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  file: src/CreditScoreOracle.sol
  lines:
  - 56
  - 58
  has: currentScores[user] = ScoreRecord(score, block.timestamp, dataHash, riskTier);
  says: a passing call writes the user's score and history
  for:
  - what
  - whose
- id: ctor
  source: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  file: src/CreditScoreOracle.sol
  lines:
  - 31
  - 33
  has: oracle = _oracle;
  says: the oracle is set in the constructor
  for:
  - action
  - justification
  - what
- id: immut
  source: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  file: src/CreditScoreOracle.sol
  line: 11
  has: address public immutable oracle;
  says: the oracle is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immbytes
  bytecode: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  has: 4198af016f5d14b701396cf1f9f13492f0096525
  says: the runtime code holds the oracle address as a constant
  for:
  - evidence-1
- id: publishsel
  selector: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  fn: publishScore(address,uint256,bytes32,uint8,uint256,uint256,bytes)
  says: the code at this address has publishScore
  for:
  - evidence-1
- id: nosetter
  selector: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  fn: setOracle(address)
  absent: true
  says: the code has no setOracle
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - justification
- id: oraclekey
  call: '0x370e5150711c076d02e1efa84fb8e516ed74ab42'
  fn: oracle()(address)
  is: '0x4198af016F5D14b701396cf1f9F13492F0096525'
  says: the oracle at the block
  for:
  - what
- id: oraclecode
  code: '0x4198af016f5d14b701396cf1f9f13492f0096525'
  is: empty
  says: the oracle's account has no code at the block
  for:
  - what
- id: oraclenonce
  nonce: '0x4198af016f5d14b701396cf1f9f13492f0096525'
  min: 26
  says: 'the oracle''s account has sent transactions: a live key'
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-370e5150, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Author and refuter agree: a candidate from bytecode; the one publishScore call is tx 0x65da25bf in
    block 25,092,112.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publishScore requires the signature to recover to the immutable oracle, whose address is in the runtime code; the function has no caller check and no setter exists"
  claims: "d0b11e7f4736c8c8e88f01694a57e05f62f98603ea7a47ad0f3c96981b5294be"
related: []
---

## What happens

This contract records a user's credit score when someone submits a score signed by one oracle key fixed at deployment. Anyone may send it; the key's account has no code today. If that account takes real code, new scores revert: senders cannot make the key vouch, and no function replaces it.

## Evidence

- [publishScore](https://etherscan.io/address/0x370e5150711c076d02e1efa84fb8e516ed74ab42#code) reverts unless the signature recovers to the oracle address built into the code.

## Reviewer notes

### Mechanism

publishScore (CreditScoreOracle.sol 35-61, the source verified for an identical copy) checks a deadline, the user's nonce and the score range, hashes the attestation, and requires ECDSA.recover of the oracle's signature to equal the immutable oracle (line 54). It then bumps the nonce and writes the user's current score and history (56-58). oracle is set only in the constructor (31-33). The runtime code holds the oracle address 0x4198af01...6525 as an immutable, has the publishScore and oracle() selectors, and no setOracle; there is no proxy and no owner. publishScore has no caller check, so users or a relayer send the oracle's signature and cannot make the oracle's account vouch: third-party. At the block the oracle is an account with no code and 26 transactions sent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: the code compares the recovered address only (line 54) and has no isValidSignature selector.
- Ruled out: a setter or upgrade for the key: oracle is an immutable written in the constructor; no setOracle selector, no proxy, no owner.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover (ECDSA.sol line 190), which forwards all gas.
- Ruled out: a signature another party relied on and that is rechecked later: the score signature is checked in the call that records it.
- Ruled out: the copies 0x98152fdd29eda1a9019b87e05f6276c4381bfdda and 0x9753ca9472d2d35318881cb7973ddc80682bfd3f run the same runtime code (same code hash) with the same oracle at the block; each is its own row.
- Ruled out: funds at stake: the address holds no ETH and none of the priced tokens, and has no payable path that moves value.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
