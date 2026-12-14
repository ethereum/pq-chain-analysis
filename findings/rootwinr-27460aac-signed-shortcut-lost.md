---
id: rootwinr-27460aac-signed-shortcut-lost
format: 2
title: WINR holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses signed relayed calls; the direct call still works, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27460aac4b005de72e2326bd8391c27fb41780f8'
  name: RootWINR
  code: verified
  code_url: https://etherscan.io/address/0x27460aac4b005de72e2326bd8391c27fb41780f8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders to use direct calls, not signed relays, once their account takes real code.
evidence_level: source
checks:
- id: sym
  call: '0x27460aac4b005de72e2326bd8391c27fb41780f8'
  fn: symbol()(string)
  is: WINR
  says: the token's symbol is WINR
  for:
  - notes
- id: recover
  source: '0x27460aac4b005de72e2326bd8391c27fb41780f8'
  file: contracts/utils/NativeMetaTransaction.sol
  lines:
  - 98
  - 104
  has: signer == ecrecover(
  says: the named holder must equal the ecrecover result
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: relay
  source: '0x27460aac4b005de72e2326bd8391c27fb41780f8'
  file: contracts/utils/NativeMetaTransaction.sol
  lines:
  - 31
  - 37
  has: function executeMetaTransaction( address userAddress, bytes memory functionSignature, bytes32 sigR, bytes32
    sigS, uint8 sigV ) public payable returns (bytes memory) {
  says: the relay function has no guard modifier
  for:
  - evidence-1
  - what
- id: selfcall
  source: '0x27460aac4b005de72e2326bd8391c27fb41780f8'
  file: contracts/utils/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call( abi.encodePacked(functionSignature, userAddress)
  says: the relay calls the token itself with the named holder appended
  for:
  - notes
- id: live
  call: '0x27460aac4b005de72e2326bd8391c27fb41780f8'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x095ea7b300000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0b6a148bdedd19a34b4708455ed1618bc38b4642bffa8a2789c9d9a27a260282'
  - '0x7615c130397e8e3a18c5607bc14c442ec1cc2402a4af99d09558cfcaf866d5ac'
  - 28
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a valid signature by a throwaway holder runs approve and returns true
  for:
  - what
- id: wrong
  call: '0x27460aac4b005de72e2326bd8391c27fb41780f8'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x095ea7b300000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0b6a148bdedd19a34b4708455ed1618bc38b4642bffa8a2789c9d9a27a260282'
  - '0x7615c130397e8e3a18c5607bc14c442ec1cc2402a4af99d09558cfcaf866d5ac'
  - 28
  reverts_with: Signer and signature do not match
  says: the same signature named for another holder reverts
  for:
  - notes
- id: stub
  call: '0x27460aac4b005de72e2326bd8391c27fb41780f8'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x095ea7b300000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0b6a148bdedd19a34b4708455ed1618bc38b4642bffa8a2789c9d9a27a260282'
  - '0x7615c130397e8e3a18c5607bc14c442ec1cc2402a4af99d09558cfcaf866d5ac'
  - 28
  reverts_with: Signer and signature do not match
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a signer with code that answers the ERC-1271 magic value is refused, not asked
  for:
  - what
- id: direct
  call: '0x27460aac4b005de72e2326bd8391c27fb41780f8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x5555555555555555555555555555555555555555'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x6000'
  is: true
  says: an account with real code calls approve directly and it returns true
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
- who: r-27460aac, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the signed relay accepts only an ecrecover match
    and an ERC-1271 stub is refused; live as read (no guard); a direct approve from an account with code still works.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: live executes approve via ecrecover with no guard (relay/live), stub/wrong rule out ERC-1271 and wrong-signer paths, direct confirms the direct call still works"
  claims: "1769be8ab5949881a2b64b61be857c73f0c597ab8577af8805d91985941fc6d4"
related: []
---

## What happens

WINR relays a signed call such as approve when the ECDSA signature recovers to the named holder. A holder whose account takes real code loses that path but still calls approve directly. A signer contract is not asked.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x27460aac4b005de72e2326bd8391c27fb41780f8#code) runs the call only when ecrecover returns the named holder's address.

## Reviewer notes

### Mechanism

relay: executeMetaTransaction has no modifier and compares ecrecover to the named holder (recover). The call is made on the token itself (selfcall). live: a throwaway holder's valid signature executes approve; wrong: the same signature for another holder reverts. stub: a signer that answers the ERC-1271 magic value is not accepted. direct: approve from an account with real code works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A pause or deadline guard on the relay: relay shows none and live executes.
- Ruled out: A signer-contract path: recover compares only ecrecover and stub reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
