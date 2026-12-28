---
id: metafanscollection-6250b989-fixed-signer
format: 2
title: 'MetafansCollection: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  name: MetafansCollection
  code: verified
  code_url: https://etherscan.io/address/0x6250b989ecf7cb82c7892e1cea604ed813423635#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd496bca1cd6b6545e7aa23e7b741eb016a172ea9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 71
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  file: contracts/Authorized.sol
  line: 38
  has: return _authority == ecrecover(keccak256(abi.encodePacked("\x19\x01", _domainSeparator, hash)), v, r, s);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  file: contracts/MetafansCollection.sol
  line: 39
  has: _authority = msg.sender;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4557d4e0ac9536dbd0125ef25c20d8ae6e16f9a1'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  file: 'contracts/MetafansCollection.sol'
  line: 122
  has: 'require(block.timestamp < _launchAt, "presale has ended");'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  fn: 'launchAt()(uint256)'
  is: 1638219600
  says: 'At the block launchAt() is 1638219600, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  file: 'contracts/MetafansCollection.sol'
  lines:
  - 90
  - 91
  has: 'function changeLaunchAt(uint256 value) external onlyAdmin {'
  says: 'The owner can move the launch later with changeLaunchAt'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  fn: 'owner()(address)'
  is: '0xd496bca1cd6b6545e7aa23e7b741eb016a172ea9'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-admin
  call: '0x6250b989ecf7cb82c7892e1cea604ed813423635'
  data: '0x8f283970000000000000000000000000d496bca1cd6b6545e7aa23e7b741eb016a172ea9'
  from: '0xd496bca1cd6b6545e7aa23e7b741eb016a172ea9'
  is: '0x'
  says: 'The owner can make itself admin with changeAdmin'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x6250b989ecf7cb82c7892e1cea604ed813423635"
  file: "contracts/MetafansCollection.sol"
  line: 125
  has: "require((_presaleClaimed[msg.sender] += quantity) <= _presaleLimit, \"over limit\");"
  says: "presaleMint acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires block.timestamp < _launchAt (line 122) and launchAt is November 2021; changeLaunchAt is onlyAdmin, and changeAdmin succeeds from the owner. Every claim is backed."
  claims: "12f3d1d29d6051a82886b583e57cc2ea3c21522697759a08589c953a7b78d387"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale buyers bring the key's signature and lose the presale mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "f0b7f36284a8d748c492acaa13f0adc35c1c2031d6e7032f2b4d6538af43e10e"
related: []
---

## What happens

MetafansCollection checks the signer's ECDSA signature for presale mints, but the presale ended in November 2021. The owner can make itself admin and move the launch later; then a signer that takes real code breaks presale mints. Presale buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [verify](https://etherscan.io/address/0x6250b989ecf7cb82c7892e1cea604ed813423635#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6250b989ecf7cb82c7892e1cea604ed813423635#code) and nothing rewrites it; the presale has ended, and the owner can make itself admin and move the launch later.
- The address recovered in its latest signature check on record is [0x4557…f9a1](https://etherscan.io/address/0x4557d4e0ac9536dbd0125ef25c20d8ae6e16f9a1), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/Authorized.sol, line 32) recovers a signer on line 38 and tests it on line 38 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _authority is written on line 39 of contracts/MetafansCollection.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the launch time 1638219600, in November 2021, has passed, so presaleMint, the signed entry, reverts at line 122. changeLaunchAt (line 90) needs the admin, and the owner, an account without code that has sent transactions, can make itself admin with changeAdmin; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
