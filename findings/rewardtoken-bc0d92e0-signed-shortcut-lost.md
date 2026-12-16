---
id: rewardtoken-bc0d92e0-signed-shortcut-lost
format: 2
title: Vote delegation by signature recovers the signer with ecrecover
status: candidate
severity: INFORMATIONAL
justification: The signed delegation recovers with ecrecover; delegate(address) delegates for the caller.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  name: RewardToken
  code: verified
  code_url: https://etherscan.io/address/0xbc0d92e003971dc3f411a59ecb4033f9d43e251c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83f0775a151aa8c3769bb53337d2cf3a7708bab9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  file: RewardToken.sol
  line: 1203
  has: contract RewardToken is BEP20(
  says: the contract declaration line
  for:
  - name
- id: sig-fn
  source: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  file: RewardToken.sol
  line: 1301
  has: function delegateBySig(
  says: header of delegateBySig
  for:
  - justification
  - what
- id: sig-body
  source: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  file: RewardToken.sol
  lines:
  - 1301
  - 1342
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole delegateBySig body recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: act-sig
  source: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  file: RewardToken.sol
  line: 1341
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates for the recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: nonce-line
  source: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  file: RewardToken.sol
  line: 1339
  has: require(nonce == nonces[signatory]++
  says: the nonce guard
  for:
  - notes
- id: expiry-line
  source: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  file: RewardToken.sol
  line: 1340
  has: require(now <= expiry
  says: the expiry guard
  for:
  - notes
- id: direct-hdr
  source: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  file: RewardToken.sol
  line: 1288
  has: function delegate(address delegatee) external {
  says: header of delegate
  for:
  - justification
  - what
- id: direct-act
  source: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  file: RewardToken.sol
  line: 1289
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates for the caller
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - justification
- id: permit-absent
  selector: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the permit selector is absent
  for:
  - notes
- id: valid
  call: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 4102444800
  - 27
  - '0x7cdf24682dd3429761f7e512c80c17c44bb6d18541e62a431d4ec42fb0f393e2'
  - '0x65f023a116ef665e485eab2956753209f31b16d3421be4ea73500a2c984b0ef9'
  is: []
  says: a signature from a throwaway key at nonce 0 passes the call at the block
  for:
  - what
- id: changed
  call: '0xbc0d92e003971dc3f411a59ecb4033f9d43e251c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 4102444800
  - 27
  - '0x7cdf24682dd3429761f7e512c80c17c44bb6d18541e62a431d4ec42fb0f393e2'
  - '0x65f023a116ef665e485eab2956753209f31b16d3421be4ea73500a2c984b0ef9'
  reverts_with: invalid nonce
  says: the same call with nonce 1 reverts with an invalid nonce message
  for:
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
- who: r-0xbc0d92e0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed delegation recovers with ecrecover; delegate(address) delegates
    for the caller. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (RewardToken.sol:1301-1342) recovers with ecrecover and calls _delegate(signatory,...); delegate (1288-1289) does _delegate(msg.sender,...); ERC-1271 selector absent; valid/changed calls read the guards."
  claims: "4388e944cf64d893d66ff2f47677d99150611bf90c5a51abc129187b3375bd2a"
related: []
---

## What happens

delegateBySig recovers the signer with ecrecover and delegates that signer's votes; delegate(address) delegates for the caller. A throwaway key's signature at nonce 0 passes a call at the block; the same call with nonce 1 reverts.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xbc0d92e003971dc3f411a59ecb4033f9d43e251c#code) calls ecrecover and then _delegate with the recovered signer.

## Reviewer notes

### Mechanism

sig-body: the whole delegateBySig reads the recovered signer with ecrecover. act-sig: it passes that signer to _delegate. direct-hdr and direct-act: delegate(address) passes msg.sender to _delegate. no1271: selector 1626ba7e is absent from the runtime code. valid and changed: one call with the same arguments but nonce 1 reverts where nonce 0 passes. guards read: expiry line (expiry) against the block timestamp (ts), nonce (nonce-line).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permit-absent: the selector of permit(address,address,uint256,uint256,uint8,bytes32,bytes32) is absent from the runtime code.

### Questions

- The expiry, nonce and signature are caller inputs; a real holder's signature was not built here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
