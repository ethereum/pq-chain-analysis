---
id: custodian-da61d667-fixed-signer
format: 2
title: Revain token custodian's fixed signers must not move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until signers move to real code; the token has no supply, so nothing is locked.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  name: Custodian
  code: verified
  code_url: https://etherscan.io/address/0xda61d66733aed3d203359fa76e30ecb1457c3af3#code
  copies: 10
  family: 0b2bd29f21ce8da3c58a55e64b7c56f5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move the Revain token to a new custodian before fewer than two of its signers still sign with plain keys.
evidence_level: source
checks:
- id: ecdsa
  source: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  file: Custodian.sol
  lines:
  - 343
  - 358
  has: require(signer1 != signer2, "signers are different");
  says: completeUnlock recovers two signatures with ecrecover and requires two different members of the signer set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  file: Custodian.sol
  lines:
  - 216
  - 219
  has: signerSet[_signers[i]] = true;
  says: the signer set is written only in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: callback
  source: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  file: Custodian.sol
  lines:
  - 373
  - 378
  has: (success,) = callbackAddress.call(abi.encodeWithSelector(callbackSelector, lockId));
  says: a completed unlock calls the requested callback
  for:
  - notes
- id: custchange
  source: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  file: Custodian.sol
  lines:
  - 507
  - 510
  has: custodian = getCustodianChangeReq(_lockId);
  says: a contract under this custodian replaces its custodian when the custodian confirms the change
  for:
  - action
- id: implchange
  source: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  file: Custodian.sol
  lines:
  - 610
  - 612
  has: function confirmImplChange(bytes32 _lockId) public onlyCustodian {
  says: the token's implementation changes only when the custodian confirms it
  for:
  - notes
- id: unused
  call: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  fn: requestCount()(uint256)
  is: '0'
  says: no change was ever requested from this custodian
  for:
  - justification
  - what
- id: primary
  call: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  fn: primary()(address)
  is: '0x971dcf4ebd933f13c890b6a8834c5fc8a30d92da'
  says: the primary requester is the first signer
  for:
  - notes
- id: proxy-cust
  call: '0xd7408d1a7cc2acbc4d3e8aebe8b294fc1d6b1197'
  fn: custodian()(address)
  is: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  says: the Revain token proxy names this custodian
  for:
  - what
- id: proxy-name
  call: '0xd7408d1a7cc2acbc4d3e8aebe8b294fc1d6b1197'
  fn: name()(string)
  is: Revain
  says: the token proxy is named Revain
  for:
  - notes
- id: proxy-supply
  call: '0xd7408d1a7cc2acbc4d3e8aebe8b294fc1d6b1197'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply
  for:
  - justification
  - what
- id: store-cust
  call: '0x7e465b63db8ab401ea14fc53906efec4ce5012ca'
  fn: custodian()(address)
  is: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  says: the token's store names this custodian
  for:
  - what
- id: store-supply
  call: '0x7e465b63db8ab401ea14fc53906efec4ce5012ca'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's store holds no supply
  for:
  - what
- id: s1
  call: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  fn: signerSet(address)(bool)
  args:
  - '0x971dcf4ebd933f13c890b6a8834c5fc8a30d92da'
  is: 'true'
  says: 0x971dcf4ebd933f13c890b6a8834c5fc8a30d92da is a signer
  for:
  - what
- id: s1-code
  code: '0x971dcf4ebd933f13c890b6a8834c5fc8a30d92da'
  is: empty
  says: signer 0x971dcf4ebd933f13c890b6a8834c5fc8a30d92da has no code
  for:
  - notes
- id: s2
  call: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  fn: signerSet(address)(bool)
  args:
  - '0x3ef88977706bdacb4d5a3246de5a77e7e68edcee'
  is: 'true'
  says: 0x3ef88977706bdacb4d5a3246de5a77e7e68edcee is a signer
  for:
  - what
- id: s2-code
  code: '0x3ef88977706bdacb4d5a3246de5a77e7e68edcee'
  is: empty
  says: signer 0x3ef88977706bdacb4d5a3246de5a77e7e68edcee has no code
  for:
  - notes
- id: s3
  call: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  fn: signerSet(address)(bool)
  args:
  - '0xef60573d25d614c7e2c0c923eee8464d73015dfc'
  is: 'true'
  says: 0xef60573d25d614c7e2c0c923eee8464d73015dfc is a signer
  for:
  - what
- id: s3-code
  code: '0xef60573d25d614c7e2c0c923eee8464d73015dfc'
  is: empty
  says: signer 0xef60573d25d614c7e2c0c923eee8464d73015dfc has no code
  for:
  - notes
- id: s4
  call: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  fn: signerSet(address)(bool)
  args:
  - '0x1900f60330abf7358591202e1d303709abe99ff1'
  is: 'true'
  says: 0x1900f60330abf7358591202e1d303709abe99ff1 is a signer
  for:
  - what
- id: s4-code
  code: '0x1900f60330abf7358591202e1d303709abe99ff1'
  is: empty
  says: signer 0x1900f60330abf7358591202e1d303709abe99ff1 has no code
  for:
  - notes
- id: s5
  call: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  fn: signerSet(address)(bool)
  args:
  - '0x3eb8bf38d5ebdbbd4ce3784216ecf28f1725316b'
  is: 'true'
  says: 0x3eb8bf38d5ebdbbd4ce3784216ecf28f1725316b is a signer
  for:
  - what
- id: s5-code
  code: '0x3eb8bf38d5ebdbbd4ce3784216ecf28f1725316b'
  is: empty
  says: signer 0x3eb8bf38d5ebdbbd4ce3784216ecf28f1725316b has no code
  for:
  - notes
- id: s6
  call: '0xda61d66733aed3d203359fa76e30ecb1457c3af3'
  fn: signerSet(address)(bool)
  args:
  - '0x486f1f2d6d011751e63cf959003cf4358f360d9a'
  is: 'true'
  says: 0x486f1f2d6d011751e63cf959003cf4358f360d9a is a signer
  for:
  - what
- id: s6-code
  code: '0x486f1f2d6d011751e63cf959003cf4358f360d9a'
  is: empty
  says: signer 0x486f1f2d6d011751e63cf959003cf4358f360d9a has no code
  for:
  - notes
- id: n3
  nonce: '0xef60573d25d614c7e2c0c923eee8464d73015dfc'
  is: 0
  says: this signer has never sent a transaction
  for:
  - notes
- id: n4
  nonce: '0x1900f60330abf7358591202e1d303709abe99ff1'
  is: 0
  says: this signer has never sent a transaction
  for:
  - notes
- id: n5
  nonce: '0x3eb8bf38d5ebdbbd4ce3784216ecf28f1725316b'
  is: 0
  says: this signer has never sent a transaction
  for:
  - notes
- id: n6
  nonce: '0x486f1f2d6d011751e63cf959003cf4358f360d9a'
  is: 0
  says: this signer has never sent a transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gemini-style Custodian: completeUnlock needs two distinct ECDSA signatures from signerSet, written
    only in the constructor (no setter). The reader found who uses it: the Revain (REV) ERC20Proxy 0xd7408d1a and
    its ERC20Store 0x7e465b63, created by the same deployer right after it, both return it from custodian(); the
    token''s totalSupply() is 0 and requestCount() is 0. Signers read with signerSet() from the creation transaction''s
    arguments: six accounts without code. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: signers must
    move their accounts to code; no supply, nothing locked). The first author left both points as questions; the
    reader answered them in feedback.md and a second author wrote the card. Reader corrections from the refuter
    (unsure): what-1 no longer says ''six'' (signerSet is not enumerable) and says it approves requests from the
    token''s proxy and store, not changes to the token as a whole; action reworded to match; whose cleared (no check
    shows whose).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: completeUnlock needs two distinct ecrecover signers in signerSet (Custodian.sol 343-358), set written only in constructor (216-219); Revain proxy/store name it"
  claims: "b6664bc8aa12b3b27286cd02dae46cce759d9b876da4ebef07442390ec9e0686"
related: []
---

## What happens

This custodian approves requests from the Revain token's proxy and store when two of its fixed signers sign with ECDSA. A signer whose account takes real code stops counting and cannot be replaced; an EIP-7702 delegation keeps working. The token has no supply and no change was ever requested.

## Evidence

- [completeUnlock](https://etherscan.io/address/0xda61d66733aed3d203359fa76e30ecb1457c3af3#code) recovers two signatures and requires two different members of a set written only at deployment.

## Reviewer notes

### Mechanism

requestUnlock (primary, or anyone paying 1 ether) records a request with a callback. completeUnlock (lines 320-385) recovers two signatures with ecrecover, requires both in signerSet and different, waits out the time lock, then calls the callback. Contracts under this custodian (the Revain ERC20Proxy and ERC20Store) confirm implementation and custodian changes only from the custodian (confirmImplChange, confirmCustodianChange). signerSet is written only in the constructor (lines 216-219). All six signers have no code at the block; four have never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: completeUnlock has none (lines 343-358).
- Ruled out: a setter for signerSet: it is written only in the constructor (lines 216-219).
- Ruled out: funds at stake: the token proxy and store report zero supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
