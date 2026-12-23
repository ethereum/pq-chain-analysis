---
id: custodian-5270d151-fixed-signer
format: 2
title: R314 custodian's fixed signers stop counting once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their accounts to real code; the custodian role can be handed on first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5270d1512725c916b0fbda5592440f43285738da'
  name: Custodian
  code: verified
  code_url: https://etherscan.io/address/0x5270d1512725c916b0fbda5592440f43285738da#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand the R314 custodian role to a new custodian before fewer than two of the six signers keep accounts without
  real code.
evidence_level: source
checks:
- id: rec1
  source: '0x5270d1512725c916b0fbda5592440f43285738da'
  file: Custodian.sol
  lines:
  - 176
  - 177
  has: require(signerSet[signer1]);
  says: the first signature is recovered with ecrecover and must be a member of the signer set
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0x5270d1512725c916b0fbda5592440f43285738da'
  file: Custodian.sol
  lines:
  - 179
  - 181
  has: require(signer1 != signer2);
  says: the second signature is recovered the same way and must come from a different signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x5270d1512725c916b0fbda5592440f43285738da'
  file: Custodian.sol
  lines:
  - 98
  - 102
  has: signerSet[_signers[i]] = true;
  says: the constructor writes the signer set
  for:
  - action
  - evidence-1
  - what
- id: s1
  call: '0x5270d1512725c916b0fbda5592440f43285738da'
  fn: signerSet(address)(bool)
  args:
  - '0xc27a72e63e2e9a0065563e0f96fc653169b371c0'
  is: true
  says: 0xc27a...71c0 is a signer
  for:
  - action
  - what
- id: s2
  call: '0x5270d1512725c916b0fbda5592440f43285738da'
  fn: signerSet(address)(bool)
  args:
  - '0xd00c803e019c6653370efc1fdde456ec8125c3c3'
  is: true
  says: 0xd00c...c3c3 is a signer
  for:
  - action
  - what
- id: s3
  call: '0x5270d1512725c916b0fbda5592440f43285738da'
  fn: signerSet(address)(bool)
  args:
  - '0xe4c7bc002465121fce2594d407fdaf847721f31e'
  is: true
  says: 0xe4c7...f31e is a signer
  for:
  - action
  - what
- id: s4
  call: '0x5270d1512725c916b0fbda5592440f43285738da'
  fn: signerSet(address)(bool)
  args:
  - '0x44429fbdb18055a65b274cbb982579ebfd226d84'
  is: true
  says: 0x4442...6d84 is a signer
  for:
  - action
  - what
- id: s5
  call: '0x5270d1512725c916b0fbda5592440f43285738da'
  fn: signerSet(address)(bool)
  args:
  - '0x0e1f4cec9ab1d1c5a8bcde6ed36a0f8def1de285'
  is: true
  says: 0x0e1f...e285 is a signer
  for:
  - action
  - what
- id: s6
  call: '0x5270d1512725c916b0fbda5592440f43285738da'
  fn: signerSet(address)(bool)
  args:
  - '0xaf9a664d701c8b49addac5f1b5747e0f2db07f21'
  is: true
  says: 0xaf9a...7f21 is a signer
  for:
  - action
  - what
- id: c1
  code: '0xc27a72e63e2e9a0065563e0f96fc653169b371c0'
  is: empty
  says: signer 0xc27a...71c0 has no code
  for:
  - action
- id: c2
  code: '0xd00c803e019c6653370efc1fdde456ec8125c3c3'
  is: empty
  says: signer 0xd00c...c3c3 has no code
  for:
  - action
- id: c3
  code: '0xe4c7bc002465121fce2594d407fdaf847721f31e'
  is: empty
  says: signer 0xe4c7...f31e has no code
  for:
  - action
- id: c4
  code: '0x44429fbdb18055a65b274cbb982579ebfd226d84'
  is: empty
  says: signer 0x4442...6d84 has no code
  for:
  - action
- id: c5
  code: '0x0e1f4cec9ab1d1c5a8bcde6ed36a0f8def1de285'
  is: empty
  says: signer 0x0e1f...e285 has no code
  for:
  - action
- id: c6
  code: '0xaf9a664d701c8b49addac5f1b5747e0f2db07f21'
  is: empty
  says: signer 0xaf9a...7f21 has no code
  for:
  - action
- id: proxy-cust
  call: '0xa50d578361824012dec8412a6d1a3347c1f68e6e'
  fn: custodian()(address)
  is: '0x5270d1512725c916b0fbda5592440f43285738da'
  says: the R314 token proxy names this contract as its custodian
  for:
  - action
  - evidence-2
  - what
- id: store-cust
  call: '0x244ea72a9ae16971e8c503d932861a0e9125c5e8'
  fn: custodian()(address)
  is: '0x5270d1512725c916b0fbda5592440f43285738da'
  says: the R314 balance store names this contract as its custodian
  for:
  - evidence-2
  - what
- id: proxy-sel-impl
  selector: '0xa50d578361824012dec8412a6d1a3347c1f68e6e'
  fn: confirmImplChange(bytes32)
  says: the token proxy has a custodian-confirmed logic change
  for:
  - what
- id: proxy-sel-cust
  selector: '0xa50d578361824012dec8412a6d1a3347c1f68e6e'
  fn: confirmCustodianChange(bytes32)
  says: the token proxy has a custodian-confirmed custodian change
  for:
  - action
  - justification
  - what
- id: proxy-sel-req
  selector: '0xa50d578361824012dec8412a6d1a3347c1f68e6e'
  fn: requestCustodianChange(address)
  says: a new custodian can be proposed on the token proxy
  for:
  - action
  - justification
- id: reqs
  call: '0x5270d1512725c916b0fbda5592440f43285738da'
  fn: requestCount()(uint256)
  is: 14
  says: 14 unlock requests have been made
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-5270d151, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The R314 token''s custodian, added in this review (the token''s old implementation row 0x4517c311
    was removed): completeUnlock needs ECDSA signatures from two different signers of six fixed at deployment, with
    no setter and no ERC-1271 path; none has code at the block. INFORMATIONAL PQ-17 (migration notice), from the
    HIGH the added row carried: the token can name a new custodian through requestCustodianChange and confirmCustodianChange.
    The token implementation 0xd519 names a different custodian, not covered here. The refuter agrees; no correction
    to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the two-signer ECDSA recovery in completeUnlock, the six constructor signers read through signerSet and their lack of code, the token proxy naming this custodian, and the token's custodian-change selectors. PQ-17 INFORMATIONAL fits as a migration notice."
  claims: "a77e930dd1d8441197272ff24cfa6f2954f66e6045cca3404ed2c230f51a2302"
related: []
---

## What happens

This custodian approves changes to the R314 token's logic and custodian once two of its six signers sign with ECDSA. The signers are set at deployment. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [completeUnlock](https://etherscan.io/address/0x5270d1512725c916b0fbda5592440f43285738da#code) recovers two ECDSA signatures and requires two different signers from the set written at deployment.
- [The R314 token](https://etherscan.io/address/0xa50d578361824012dec8412a6d1a3347c1f68e6e#code) and its balance store both name this contract as their custodian.

## Reviewer notes

### Mechanism

requestUnlock (lines 112-153) records a request with a callback address and selector; the primary pays nothing and waits defaultTimeLock (600 s), anyone else pays 1 ether and waits extendedTimeLock (1,200 s). completeUnlock (lines 156-209) recovers two ECDSA signatures over the request hash (lines 176-181), requires both recovered addresses in signerSet and distinct, and after the time lock calls the callback with the lock id. signerSet is written only in the constructor (lines 98-102); no function adds or removes a signer. The constructor gave six signers, all still in signerSet at the block and none with code: 0xc27a...71c0 (also primary), 0xd00c...c3c3, 0xe4c7...f31e, 0x4442...6d84, 0x0e1f...e285, 0xaf9a...7f21. The R314 proxy 0xa50d...6e6e and its store 0x244e...c5e8 both name this contract as custodian; their confirmCustodianChange and confirmImplChange are custodian-only, so this contract is the only way to change the token's logic or custodian. Under EIP-8151 a signer whose account has real code recovers to nothing and fails signerSet. Once fewer than two signers can sign, no unlock completes and the token's logic and custodian are frozen; holders still transfer directly. While two can sign, requestCustodianChange on the proxy and store plus completeUnlock hands the role to a new custodian. requestCount is 14 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recoveries are Solidity 0.5 ecrecover calls (lines 176, 179), which forward the remaining gas.
- Ruled out: an ERC-1271 path for signers with code: completeUnlock has none (lines 156-209).
- Ruled out: a key already unusable: all six constructor signers are in signerSet and have no code at the block.
- Ruled out: a signature another party relies on later: both signatures are checked in the same call that acts.
- Ruled out: the token logic 0xd519...9ef3 has its own custodian 0x037e...668c, a different contract; this card covers only 0x5270...38da.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
