---
id: erc2771forwarder-6a1de3d2-signed-shortcut-lost
format: 2
title: Forwarder senders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A sender loses only the relayed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a1de3d20b9e9dd7a97f03a22a1d709f527aebc6'
  name: ERC2771Forwarder
  code: verified
  code_url: https://etherscan.io/address/0x6a1de3d20b9e9dd7a97f03a22a1d709f527aebc6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell senders to call the distributor directly before moving their accounts to real code.
evidence_level: source
checks:
- id: rec
  source: '0x6a1de3d20b9e9dd7a97f03a22a1d709f527aebc6'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 234
  has: ).tryRecover(request.signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x6a1de3d20b9e9dd7a97f03a22a1d709f527aebc6'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 207
  has: isValid && recovered == request.from
  says: a request is valid only if the recovered signer equals its sender
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x6a1de3d20b9e9dd7a97f03a22a1d709f527aebc6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x6a1de3d20b9e9dd7a97f03a22a1d709f527aebc6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the forwarder never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0x6a1de3d20b9e9dd7a97f03a22a1d709f527aebc6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: trusted
  call: '0xe9a2bcf5af1bdace2c2dd6afe1820bc6eec18c77'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x6a1de3d20b9e9dd7a97f03a22a1d709f527aebc6'
  is: 'true'
  says: the distributor trusts this forwarder
  for:
  - action
  - evidence-2
  - what
- id: trusted2
  call: '0xe9a2bcf5af1bdace2c2dd6afe1820bc6eec18c77'
  fn: trustedForwarder()(address)
  is: '0x6a1dE3d20B9e9dD7a97f03a22A1d709f527aEbC6'
  says: the distributor names this forwarder as its trusted forwarder
  for:
  - what
- id: distname
  bytecode: '0xe9a2bcf5af1bdace2c2dd6afe1820bc6eec18c77'
  has: 4469737472696275746f7241413a20746f6b656e207472616e7366657246726f
  says: 'the distributor''s code holds the revert text ''DistributorAA: token transferFro(m)'', so it moves tokens
    with transferFrom'
  for:
  - what
- id: tx-direct
  tx: '0x2ce1645cbbde04492e66eaa23f791966ca4bf3d90d59e5322804f8deefec1414'
  to: '0xe9a2bcf5af1bdace2c2dd6afe1820bc6eec18c77'
  ok: true
  says: a direct call to the distributor, without the forwarder, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  logs: '0x0111e4d1c4f9f23133320820cb0729a268a97947'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000f87c42b0de4c3c54619e7bd95b6c85aa0b71aee9'
  from: 25319230
  to: 25319230
  min: 1
  says: in that direct call's block, tokens moved out of the caller's own account
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6a1de3d2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: ERC2771Forwarder accepts only a signer equal to request.from (line 207), no ERC-1271;
    trusted by DistributorAA 0xe9a2bcf5, which is also callable directly (tx 0x2ce1645c). PQ-19 INFORMATIONAL. Refuter
    agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC2771Forwarder.sol 207/234 require the ECDSA signer to equal request.from, no ERC-1271 selector; the distributor trusts it and a direct call moved the caller's tokens"
  claims: "7d696fee4a6260bec0029c6415e81dad0a988fbb2bbf380e26120e9681a92b0c"
related: []
---

## What happens

This forwarder relays a request only when its sender signed it with ECDSA; a token distributor trusts it. A sender whose account takes real code loses the relayed way but can still call the distributor directly; an EIP-7702 delegation keeps working.

## Evidence

- [The forwarder](https://etherscan.io/address/0x6a1de3d20b9e9dd7a97f03a22a1d709f527aebc6#code) requires the ECDSA-recovered signer to equal the request's sender; it never asks the sender's account.
- [A direct call](https://etherscan.io/tx/0x2ce1645cbbde04492e66eaa23f791966ca4bf3d90d59e5322804f8deefec1414) to the distributor, which names this forwarder as trusted, sends the caller's own tokens.

## Reviewer notes

### Mechanism

execute and executeBatch call _execute (ERC2771Forwarder.sol lines 258-297), which calls _validate (lines 199-210). _recoverForwardRequestSigner hashes the request with EIP-712 and recovers the signer with ECDSA tryRecover (line 234; ecrecover at ECDSA.sol line 142). The request runs only if the target trusts this forwarder, the deadline has not passed, and the recovered address equals request.from (line 207); there is no pause, owner or role. The forwarder then appends request.from to the call data and calls the target. Neither ERC-1271 selector is in its runtime code, so under EIP-8151 a sender with real code recovers no address and its requests fail. The only target found is the unverified distributor 0xe9a2bcf5af1bdace2c2dd6afe1820bc6eec18c77, created by the same deployer (nonce 4) right after this forwarder (nonce 3): its trustedForwarder() returns this address and isTrustedForwarder(this) is true. Its revert strings name it DistributorAA, and distribute(address,address[],uint256[],uint256[]) moves the caller's tokens with transferFrom: a direct call from the deployer on block 25,319,230 transferred the deployer's own tokens to a recipient. So the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for senders with code: neither 0x1626ba7e nor 0x20c13b0b is in the forwarder's runtime code, and _validate has no such branch (lines 199-210).
- Ruled out: a fixed gas amount for the recovery: ECDSA.tryRecover calls ecrecover with all remaining gas; request.gas goes only to the target call (line 289).
- Ruled out: a rated issue from a pause or a key: the forwarder has no owner, admin or pause; owner() gives no answer and the code is not a proxy.
- Ruled out: the older copy 0x7ee43cf37ad8173e78109ba751fe95d72a60dc14 by the same deployer: the distributor does not trust it (isTrustedForwarder false); it was removed separately.
- Ruled out: relayed requests in the windows read: no ExecutedForwardRequest log from this forwarder in blocks 25,237,068-25,239,067, 25,318,000-25,319,999 or 26,437,000-26,438,999; the deployer's forwarder nonce is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
