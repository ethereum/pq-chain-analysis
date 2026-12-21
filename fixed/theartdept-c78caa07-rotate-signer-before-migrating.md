---
id: theartdept-c78caa07-rotate-signer-before-migrating
format: 2
title: Presale mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A stored signer address is compared with an ECDSA recovery; a setter can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  name: TheARTDept
  code: verified
  code_url: https://etherscan.io/address/0xc78caa0790b425b777f5be1928f222bd28248f2f#code
  copies: 2
  family: 72acc5edb7b0da9da6404ec8fa3ff2b9
  upgradeable: 'no'
  admin: '0xc7f354b172e53c0dffa8db17b028f634cd2efcbf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  file: TheARTDept.sol
  says: the contract declaration line
  line: 14
  has: contract TheARTDept is
  for:
  - name
- id: ecdsa
  source: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  file: TheARTDept.sol
  says: the whole signer check is one comparison of the stored signer with the ECDSA recovery of the signature
  lines:
  - 516
  - 523
  has: _messageHash.toEthSignedMessageHash().recover(_signature);
  for:
  - evidence-1
  - justification
  - what
- id: pm
  source: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  file: TheARTDept.sol
  says: the presale mint function header
  lines:
  - 528
  - 534
  has: function presaleMint(
  for:
  - notes
- id: pm-sig
  source: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  file: TheARTDept.sol
  says: the presale mint requires that signer check to pass
  lines:
  - 571
  - 574
  has: verifySignerAddress(_messageHash, _signature)
  for:
  - evidence-1
  - what
- id: pm-flag
  source: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  file: TheARTDept.sol
  says: the presale mint requires the token's presale flag
  line: 535
  has: require(tokenPresaleSaleActive[_tokenId], "PRESALE_IS_NOT_ACTIVE");
  for:
  - what
- id: setter
  source: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  file: TheARTDept.sol
  says: the setter header
  lines:
  - 402
  - 404
  has: function setPresaleSignerAddress(
  for:
  - justification
- id: setter-guard
  source: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  file: TheARTDept.sol
  says: the setter carries the owner modifier
  lines:
  - 402
  - 404
  has: onlyOwner
  for:
  - notes
- id: setter-stranger
  call: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  fn: setPresaleSignerAddress(address)
  args:
  - '0x7311FE19b7Ed992E285B5C2490ADb105398Bb129'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a call from an account other than the owner reverts with the owner check
  for:
  - notes
- id: slot8
  storage: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  slot: '0x8'
  is: '0x0000000000000000000000007311fe19b7ed992e285b5c2490adb105398bb129'
  says: storage slot 8 holds the address the source sets as the presale signer
  for:
  - justification
  - what
- id: signer-code
  code: '0x7311fe19b7ed992e285b5c2490adb105398bb129'
  is: empty
  says: that signer address holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x7311fe19b7ed992e285b5c2490adb105398bb129'
  is: 0
  says: that signer address has sent no transactions at the block
  for:
  - what
- id: flag1
  call: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 1
  is: false
  says: the presale flag for token id 1 reads false
  for:
  - what
- id: diff-signer
  call: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  data: '0x8a78bdf69a846bd895daf4b7b4ab810b950d7d75af2c1d7851df232c37a0bec3ca166d2300000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004110c80e6e3f1dd2669c1b8d31ac3554632a52cfd5c8df1e1d51fe5c2b4c440e19356d672740e81dc8a6823314bec9fc142f133c197ac07ab183de9e1402015b7f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc78caa0790b425b777f5be1928f222bd28248f2f':
      stateDiff:
        '0x17bc176d2408558f6e4111feebc3cab4e16b63e967be91cde721f4c8a488b552': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with the flag set and storage slot 8 set to the address of a test key, a presale mint signed by that key
    succeeds
  for:
  - justification
  - what
- id: diff-base
  call: '0xc78caa0790b425b777f5be1928f222bd28248f2f'
  data: '0x8a78bdf69a846bd895daf4b7b4ab810b950d7d75af2c1d7851df232c37a0bec3ca166d2300000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004110c80e6e3f1dd2669c1b8d31ac3554632a52cfd5c8df1e1d51fe5c2b4c440e19356d672740e81dc8a6823314bec9fc142f133c197ac07ab183de9e1402015b7f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc78caa0790b425b777f5be1928f222bd28248f2f':
      stateDiff:
        '0x17bc176d2408558f6e4111feebc3cab4e16b63e967be91cde721f4c8a488b552': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: SIGNATURE_VALIDATION_FAILED
  says: the same call with the flag set and slot 8 unchanged reverts on the signature check
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc78caa07, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A stored signer address is compared with an ECDSA recovery; a setter can
    replace it. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 516-523 and 571-574 read, slot 8 holds the signer, signer has no code and nonce 0, flag for token 1 false, differential changes only slot 8."
  claims: "043cea2be18aded83097ff718dc2e43010ec5a46b268845462b444c6d24551f3"
related: []
---

## What happens

The presale mint recovers its signature with ECDSA and compares the result with a stored signer address. The signer account holds no code and has sent no transactions; a signer that takes real code stops matching. The presale flag for token id 1 reads false.

## Evidence

- [the signer check](https://etherscan.io/address/0xc78caa0790b425b777f5be1928f222bd28248f2f#code) recovers with ECDSA and compares with the stored signer.

## Reviewer notes

### Mechanism

ecdsa shows the signer check; pm-sig shows presale minting requires it; diff-signer and diff-base differ only in storage slot 8 and show that slot is the compared signer; setter and setter-guard show the setter header and owner modifier; setter-stranger shows a stranger reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: ecdsa covers the whole signer check, a single comparison with the recovery.
- Ruled out: presale flag for token ids other than 1 and the sale times are not read here.

### Questions

- Who can call the owner-guarded setter: the owner account reads delegated code and how it reaches the setter is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
