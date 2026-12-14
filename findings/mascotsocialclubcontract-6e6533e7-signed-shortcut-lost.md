---
id: mascotsocialclubcontract-6e6533e7-signed-shortcut-lost
format: 2
title: Signed relay requests stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops for an account moved to real code; the holder's direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e6533e7d76edc49fcfb29315585e36a88d82c0f'
  name: MascotSocialClubContract
  code: verified
  code_url: https://etherscan.io/address/0x6e6533e7d76edc49fcfb29315585e36a88d82c0f#code
  copies: 1
  admin: '0x205a59b8e84705cb4dd26bfdea24bdc8ee77865c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use direct calls such as setApprovalForAll from the holder's own account instead of signed relay requests
  before moving it to real code.
evidence_level: source
checks:
- id: nm
  call: '0x6e6533e7d76edc49fcfb29315585e36a88d82c0f'
  fn: name()(string)
  is: Mascot Social Club
  says: the contract's name() answers Mascot Social Club
  for:
  - what
- id: exec
  source: '0x6e6533e7d76edc49fcfb29315585e36a88d82c0f'
  file: MascotSocialClubContract.sol
  lines:
  - 382
  - 396
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires verify to pass before the signed call runs
  for:
  - evidence-1
  - what
- id: rec
  source: '0x6e6533e7d76edc49fcfb29315585e36a88d82c0f'
  file: MascotSocialClubContract.sol
  lines:
  - 438
  - 454
  has: ecrecover(
  says: verify returns whether the signer equals the ecrecover result, with no other signature check in its body
  for:
  - evidence-1
  - justification
  - what
- id: srcdirect
  source: '0x6e6533e7d76edc49fcfb29315585e36a88d82c0f'
  file: MascotSocialClubContract.sol
  lines:
  - 1278
  - 1282
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the message sender, which a signed relay request sets to the signer
  for:
  - action
  - what
- id: good
  call: '0x6e6533e7d76edc49fcfb29315585e36a88d82c0f'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x3fab17313c1011f03984cac20fee11b945e60fd9e42eb2adcc24ffd937e046cb'
  - '0x4ede761329b081139c72f5bb305c80020e88e13e3f0957529dee51748b849756'
  - 28
  is: 0x
  says: a signature of a fresh key over a setApprovalForAll request is accepted and the call runs
  for:
  - what
- id: bad
  call: '0x6e6533e7d76edc49fcfb29315585e36a88d82c0f'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x3fab17313c1011f03984cac20fee11b945e60fd9e42eb2adcc24ffd937e046cb'
  - '0x4ede761329b081139c72f5bb305c80020e88e13e3f0957529dee51748b849756'
  - 27
  reverts_with: Signer and signature do not match
  says: the same request with a wrong signature byte reverts
  for:
  - what
- id: stubbad
  call: '0x6e6533e7d76edc49fcfb29315585e36a88d82c0f'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x3fab17313c1011f03984cac20fee11b945e60fd9e42eb2adcc24ffd937e046cb'
  - '0x4ede761329b081139c72f5bb305c80020e88e13e3f0957529dee51748b849756'
  - 27
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: 'the same wrong-signature call still reverts with ERC-1271-answering code at the signer: the signer is not
    asked'
  for:
  - justification
  - what
- id: direct
  call: '0x6e6533e7d76edc49fcfb29315585e36a88d82c0f'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: []
  says: the same function called directly from that account succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6e6533e7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires verify (MascotSocialClubContract.sol:382-396), whose body is only signer == ecrecover (438-454); stubbad reverts, direct setApprovalForAll succeeds."
  claims: "f819c820833850db57cd2877271b06e8078ec7f80495d7c1a1b461e41182ccca"
related: []
---

## What happens

Mascot Social Club accepts a holder's action through a signed relay request or a direct call. The signature counts only if ecrecover returns the holder; an account with real code that answers ERC-1271 is not asked.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x6e6533e7d76edc49fcfb29315585e36a88d82c0f#code) requires verify to pass, and verify compares the signer with ecrecover.

## Reviewer notes

### Mechanism

exec requires verify to pass before it runs the signed call; rec shows verify compares the signer with the ecrecover result. good shows a valid signature of a fresh key is accepted at the block; bad and stubbad show a wrong signature reverts the same way without and with ERC-1271-answering code at the signer. direct shows the same function from the holder itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stubbad reverts like bad although the signer has code that answers the magic value (rec shows the whole verify body).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
