---
id: mozaikcollection-b15a836d-signed-shortcut-lost
format: 2
title: Signed relay requests stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed route; its direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  name: MozaikCollection
  code: verified
  code_url: https://etherscan.io/address/0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa3079f5157570f708c38811d126891d2d5282f38'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Send setApprovalForAll and other calls from your own account rather than through a signed relay before moving
  it to real code.
evidence_level: source
checks:
- id: name
  source: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  file: MozaikCollection.sol
  has: contract MozaikCollection is ERC721Tradable {
  says: the contract is named MozaikCollection
  line: 11
  for:
  - name
- id: exec
  source: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  file: NativeMetaTransaction.sol
  has: function executeMetaTransaction(
  says: executeMetaTransaction is the signed entry
  line: 33
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  file: NativeMetaTransaction.sol
  has: ecrecover(
  says: the signer is accepted only if ecrecover returns the stated account
  lines:
  - 97
  - 104
  for:
  - evidence-1
  - what
- id: self
  source: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  file: NativeMetaTransaction.sol
  has: address(this).call(
  says: the signed call runs as a call from the contract itself with the signer appended
  lines:
  - 61
  - 63
  for:
  - notes
- id: approve
  source: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  file: ERC721.sol
  has: function setApprovalForAll(address operator, bool approved)
  says: setApprovalForAll is a function a holder can call directly
  line: 136
  for:
  - action
- id: valid
  call: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  data: '0x0c53c51c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a03692d5f87e51fdda2c72050ae038c218355e1b6b2a3cd817ba92703380b5c97f0b3574f86f7d136a6e673b728a4f98d64110c77a8ddc068671ae0cf01f7490b9000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb46500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a validly signed request from a key whose account has no code runs
  for:
  - what
- id: bad
  call: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  data: '0x0c53c51c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a03692d5f87e51fdda2c72050ae038c218355e1b6b2a3cd817ba92703380b5c97f0b3574f86f7d136a6e673b728a4f98d64110c77a8ddc068671ae0cf01f7490b8000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb46500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: a request with a bad signature reverts
  for:
  - justification
  - what
- id: badstub
  call: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  data: '0x0c53c51c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a03692d5f87e51fdda2c72050ae038c218355e1b6b2a3cd817ba92703380b5c97f0b3574f86f7d136a6e673b728a4f98d64110c77a8ddc068671ae0cf01f7490b8000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb46500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: the same bad-signature request still reverts when the stated account holds code that answers the ERC-1271
    magic value
  for:
  - justification
  - what
- id: direct
  call: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  data: '0xa22cb46500000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: the same account calls setApprovalForAll itself and it succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411'
  fn: totalSupply()(uint256)
  is: 215
  says: total supply reads 215
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb15a836d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:33,97-104) accepts only an ecrecover match, no ERC-1271 or pause guard; valid/bad/badstub/direct checks settle live state and the direct path."
  claims: "209ac76686dc5f0aa90f2f71fa7b5e702449c920dfa5fef9a8b25b76e8054d0b"
related: []
---

## What happens

executeMetaTransaction runs a call for an account when ecrecover returns that account; it does not ask an account with code. A holder whose account takes real code loses the signed route; the holder's own direct call still works. A valid signature runs at the checked block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb15a836d2cc448ee2b26f8c0bb239f4f8515e411#code) accepts the signer only if ecrecover returns it.

## Reviewer notes

### Mechanism

exec and recover show the signed entry and the ecrecover compare; self shows the call runs from the contract with the signer appended; valid runs, bad and badstub revert identically; direct shows the account's own call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub reverts exactly as bad does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
