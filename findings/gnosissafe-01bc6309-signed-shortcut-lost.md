---
id: gnosissafe-01bc6309-signed-shortcut-lost
format: 2
title: Gnosis Safe owner signature stops counting once the account takes real code
status: candidate
severity: INFORMATIONAL
justification: Offline owner signatures stop counting; the owner can still send its transactions itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01bc630906beba0432c32b2595a379c7bbc29a3b'
  name: GnosisSafe
  code: verified
  code_url: https://etherscan.io/address/0xcb2e9fa32603cdc2740b82a9a67ed3e977c33416#code
  proxy_of: '0xcb2e9fa32603cdc2740b82a9a67ed3e977c33416'
  copies: 35
  family: f4582a3567afa8820ddabfbe3468d272
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send Safe transactions from the owner account itself, not as relayed signatures, before that account takes
  real code.
evidence_level: source
checks:
- id: name
  call: '0x01bc630906beba0432c32b2595a379c7bbc29a3b'
  fn: NAME()(string)
  is: Gnosis Safe
  says: the contract names itself Gnosis Safe
  for:
  - what
- id: owners
  call: '0x01bc630906beba0432c32b2595a379c7bbc29a3b'
  fn: getOwners()(address[])
  is:
  - '0xfee51d3ea7d4d57105f653403ff01a75bb1125b2'
  says: the Safe has one owner
  for:
  - what
- id: thr
  call: '0x01bc630906beba0432c32b2595a379c7bbc29a3b'
  fn: getThreshold()(uint256)
  is: 1
  says: one signature is enough
  for:
  - what
- id: ocode
  code: '0xfee51d3ea7d4d57105f653403ff01a75bb1125b2'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: onon
  nonce: '0xfee51d3ea7d4d57105f653403ff01a75bb1125b2'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: ecr
  source: '0xcb2e9fa32603cdc2740b82a9a67ed3e977c33416'
  file: GnosisSafe.sol
  line: 893
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ECDSA owner signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xcb2e9fa32603cdc2740b82a9a67ed3e977c33416'
  file: GnosisSafe.sol
  line: 883
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0
  says: an owner that is the message sender is accepted
  for:
  - action
  - evidence-2
  - justification
  - what
- id: v0
  source: '0xcb2e9fa32603cdc2740b82a9a67ed3e977c33416'
  file: GnosisSafe.sol
  line: 877
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)
  says: a v=0 signature is asked of the owner as a contract
  for:
  - notes
- id: own-call
  call: '0x01bc630906beba0432c32b2595a379c7bbc29a3b'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)(bool)
  args:
  - '0xfee51d3ea7d4d57105f653403ff01a75bb1125b2'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x000000000000000000000000fee51d3ea7d4d57105f653403ff01a75bb1125b2000000000000000000000000000000000000000000000000000000000000000001'
  from: '0xfee51d3ea7d4d57105f653403ff01a75bb1125b2'
  override:
    '0xfee51d3ea7d4d57105f653403ff01a75bb1125b2':
      code: '0x00'
  is: true
  says: the owner's own call executes while its account holds a stub of real code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: other-call
  call: '0x01bc630906beba0432c32b2595a379c7bbc29a3b'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)(bool)
  args:
  - '0xfee51d3ea7d4d57105f653403ff01a75bb1125b2'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x000000000000000000000000fee51d3ea7d4d57105f653403ff01a75bb1125b2000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Hash has not been approved
  says: another sender with the same signature is refused
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01bc6309, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled under the gate''s rule on confirmed cards (#2224): the draft keeps the same text and
    checks; value.whose stays empty because no check shows whose money is at stake, so the card carries that as
    a question and is a candidate; the author''s, refuter''s and reviewer''s earlier verdicts on the claims stand
    (a new reviewer verdict is recorded for the candidate).'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks read one owner, threshold 1, ecrecover at GnosisSafe.sol:893, msg.sender branch at :883; own-call with stub code executes, other sender reverts. No duplicate."
  claims: "13be9a2a5dbc9a255f6a7066eccf8d5c5946dba44a2ef6b83ffbc2f220f3dec8"
related: []
---

## What happens

This Gnosis Safe has one owner, an account with no code, and a threshold of one. The owner's offline signature is checked with ecrecover, so it stops counting once its account takes real code. Sending the transaction itself still executes, even if the owner's account has real code.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xcb2e9fa32603cdc2740b82a9a67ed3e977c33416#code) recovers an owner's ECDSA signature with ecrecover.
- [checkSignatures](https://etherscan.io/address/0xcb2e9fa32603cdc2740b82a9a67ed3e977c33416#code) also accepts the owner when the message sender is that owner.

## Reviewer notes

### Mechanism

ecr: the ECDSA branch of the signature check recovers the owner with ecrecover. direct: the approved-hash branch accepts an owner that is the message sender. own-call: a call from the owner, with its code replaced by a stub, executes. other-call: the same signature from another sender reverts. owners, thr: one owner, threshold one. ocode, onon: the owner has no code and has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: v0: a contract signature (v=0) is asked of the owner as a contract, but an ECDSA signature never goes through that branch.
- Ruled out: own-call, other-call: the owner's own call still executes with real code, so nothing is locked.

### Questions

- Whose money is at stake is not established: no check shows who holds the token or relies on the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
