---
id: tokendistributormonthlyv2-7e3ebd4a-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  name: TokenDistributorMonthlyV2
  code: verified
  code_url: https://etherscan.io/address/0x7e3ebd4a03c657ea276caae889d28124cc3cf21a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x207b2decea5620bc1b811e8b9f6dfd3d66b4545e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setNewSignerValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  file: contracts/TokenDistributorMonthlyV2.sol
  line: 96
  has: address signer = ecrecover(_getEthSignedMessageHash(_message), v,r,s);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  file: contracts/TokenDistributorMonthlyV2.sol
  line: 97
  has: return  (signer == signerValidator,_isPartial);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  file: contracts/TokenDistributorMonthlyV2.sol
  line: 118
  has: function setNewSignerValidator
  says: setNewSignerValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  fn: signerValidator()(address)
  is: '0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b'
  says: The signer it keeps in storage is 0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: refundable-condition
  source: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  file: contracts/TokenDistributorMonthlyV2.sol
  lines:
  - 196
  - 197
  has: if(_distrib.isRefundable){ (_signingOk,_isPartial) = _verify(_sender,_poolId,_message, _signature);
  says: initClaim checks the signature only for a pool whose distribution is refundable
  for:
  - what
  - evidence-1
  - notes
- id: no-pool-claim
  source: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  file: contracts/TokenDistributorMonthlyV2.sol
  line: 208
  has: require(_distrib.unlockDates.length != 0, "Pool is not set");
  says: initClaim reverts for a pool with no distribution set
  for:
  - what
  - notes
- id: no-distribution
  logs: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  topic: '0x66edab81f2b2dbeef0de6e0c3aab91226ff651eae529528a95b9e9417f23713d'
  from: 23138332
  count: 0
  says: from its deployment to the block it never emitted TokenDistributionSet, so no pool, refundable or not, has been set
  for:
  - what
  - evidence-3
  - notes
- id: distribution-setter
  source: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  file: contracts/TokenDistributorMonthlyV2.sol
  lines:
  - 137
  - 143
  has: function setTokenDistribution( address _tokenAddress, uint256 _fromPoolId, uint256[] calldata _unlockPercentages, uint256[] calldata _unlockDates, bool _isRefundable ) external onlyAdmin{
  says: an admin or the owner can set a pool's distribution, refundable or not
  for:
  - what
  - evidence-2
  - notes
- id: distribution-event
  source: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  file: contracts/TokenDistributorMonthlyV2.sol
  line: 169
  has: emit TokenDistributionSet(_tokenAddress, _unlockPercentages,_unlockDates);
  says: every distribution it sets emits TokenDistributionSet
  for:
  - what
  - notes
- id: admin-modifier
  source: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  file: contracts/TokenDistributorMonthlyV2.sol
  line: 54
  has: require(isAdmin[_msgSender()] || _msgSender() == owner(), "Only admin authorized");
  says: onlyAdmin lets an admin or the owner call
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x7e3ebd4a03c657ea276caae889d28124cc3cf21a'
  fn: owner()(address)
  is: '0x207b2decea5620bc1b811e8b9f6dfd3d66b4545e'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x207b2decea5620bc1b811e8b9f6dfd3d66b4545e'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x207b2decea5620bc1b811e8b9f6dfd3d66b4545e'
  min: 1
  says: the owner's account has sent transactions, so it can set a pool
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (lines 96-97) accepts only the stored signerValidator, with no 1271 path; setNewSignerValidator (line 118, onlyAdmin) replaces it; the owner and signer both have no code."
  claims: "c77a74f40f618fec8e32843610452ead5f31ecdd81447bc9b6b1144aa2543dc5"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (lines 96-97) accepts only the stored code-less signerValidator, no 1271 path; setNewSignerValidator (line 118, onlyAdmin) replaces it; no TokenDistributionSet since deploy"
  claims: "819fe99a42065116bbb00265c6a76c41ba7230e84be1b8f91b160bea994aed72"
related: []
---

## What happens

TokenDistributorMonthlyV2 checks the stored signer's ECDSA signature when a user starts a claim from a refundable pool, but no pool is set at the block. The owner or an admin can set a refundable pool; then a signer that takes real code breaks claims. EIP-7702 delegations still work.

## Evidence

- [initClaim](https://etherscan.io/address/0x7e3ebd4a03c657ea276caae889d28124cc3cf21a#code) recovers a signature with ECDSA against the stored signer only for a refundable pool.
- [setTokenDistribution and setNewSignerValidator](https://etherscan.io/address/0x7e3ebd4a03c657ea276caae889d28124cc3cf21a#code) set a pool and replace the signer; only an admin or the owner can call them.
- No pool was set up to the block; the owner is [0x207b…545e](https://etherscan.io/address/0x207b2decea5620bc1b811e8b9f6dfd3d66b4545e), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/TokenDistributorMonthlyV2.sol, line 92) recovers a signer on line 96 and tests it on line 97 against the signer it keeps in storage (signerValidator() returns 0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b). Neither isValidSignature selector is in the code, so that account is never asked. setNewSignerValidator (contracts/TokenDistributorMonthlyV2.sol, line 118) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: initClaim calls _verify only when the pool's distribution is refundable (lines 196 to 197), and reverts for a pool not set (line 208). It emitted no TokenDistributionSet from its deployment (block 23,138,332) to the block, and setTokenDistribution emits it for every pool it sets (line 169), so no pool exists. The owner, an account without code that has sent transactions, or an admin it names can set a refundable pool with setTokenDistribution (lines 137 to 143); the path is not closed for good. No signature recovery by this address is on record.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states that no pool has been set and the owner's or an admin's way to set a refundable one; migration notice and rating stand.
