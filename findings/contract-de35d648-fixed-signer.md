---
id: contract-de35d648-fixed-signer
format: 2
title: Primary-sale mint stops if the collection's issuer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: The issuer key is fixed per collection; if its account takes real code, every signed primary-sale
  mint reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  code: bytecode
  code_url: https://etherscan.io/address/0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy new sale logic with another issuer key, or keep issuer 0xe9ef...43c4 free of real code, before that
  key migrates.
evidence_level: bytecode
checks:
- id: code
  code: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  is: contract
  bytes: 23185
  says: the contract runs 23,185 bytes of unverified code
  for:
  - notes
- id: proxy-slot
  storage: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero
  for:
  - notes
- id: map12
  bytecode: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  has: 6001600160a01b03828116808b52600c60205260408b2054
  says: the settle function reads the issuer from the slot 12 mapping keyed by the collection
  for:
  - evidence-1
  - justification
  - what
- id: ec
  bytecode: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  has: 82805260015afa15
  says: the settle function calls ecrecover with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  has: 88516001600160a01b031680156108c057036108b157
  says: the recovered address is compared with the stored issuer and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter-call
  bytecode: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  has: 50336001600160a01b039091160361467457
  says: the issuer setter requires the caller to be the collection's issuer()
  for:
  - notes
- id: issuer-slot
  storage: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  slot: '0xf5ec445a7f8b26a66d8030c3abf53eef1a0a1b9a569682fd13f2c6c42be77866'
  is: '0x000000000000000000000000e9efb61880afa276f1e4aa8b7cb245673fca43c4'
  says: slot 12 for collection 0xd4adb555 holds issuer 0xe9ef...43c4
  for:
  - notes
- id: issuer-code
  code: '0xe9efb61880afa276f1e4aa8b7cb245673fca43c4'
  is: empty
  says: the issuer has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: issuer-nonce
  nonce: '0xe9efb61880afa276f1e4aa8b7cb245673fca43c4'
  is: 0
  says: the issuer has never sent a transaction
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-3
- id: tx
  tx: '0x1a523415b3f70ac8a634f3a3cba920e155e7997f358f2282e1c2946bcf67893a'
  to: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  ok: true
  says: the collector's real transaction called this contract and succeeded
  for:
  - evidence-2
  - what
- id: sale-log
  logs: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  topic: '0xcf9cf893ddbee4657b560cefd1602e7cd8b8520b4916e2b0b186f8771755f7eb'
  topics:
  - '0x000000000000000000000000d4adb555b62dd50eb74be7650129f5c7e010e83e'
  - '0x0000000000000000000000000000000000000000000000000000000000000330'
  from: 26520410
  to: 26520410
  min: 1
  says: the market emitted PrimarySale for collection 0xd4adb555 and token 816
  for:
  - evidence-2
  - what
- id: live-before
  call: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  data: '0xedc065b5000000000000000000000000d4adb555b62dd50eb74be7650129f5c7e010e83e000000000000000000000000000000000000000000000000000000000000033000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000005a0572a10be0d9c26fc441bfdba2e89ab46bcb0a8279cb6409a9627ed13380a5ddf000000000000000000000000000000000000000000000000000000006b0c03f400000000000000000000000000000000000000000000000000000000000006e0193f588e1cc783b31dbb78121665f9b9dee494142d5f37d5abff5611a403ccb700a3f6a62d5e95fd9605895089fa24daf2119a2cb86523b2ad31a68c29b67121193a1a9c87528ac10ec88f24ed35229b4ce588a01427fdd0e053a510caf921e2187278e18f290351f5cb1ca39eb2684df64d5339b17f730c4b73d36506aca0192328443d75c5e17cb394986b0b845d78b50ceab28d96e39f4c9bce75ded0a1bd26cca5606b1ec40f728f9ecd297bd6eb6700c76a15a4cecc06dd83bebb79a4481f64db51db470b3fa88cd2fbe9d64dc67feefcec1f2d129499c2ba7b1a64cc6a0fd3ebb4139bf29767a99e4ed0830aa90aaf7f8ab7c600014c089dd7ca6f679f105e173df3e45783bce66ec528eb018d772e704615a0e95238d4b9073e82a3ad1ee1aca487ad986fda8f7678e950ae383db566ac757b8ecccaa2362cd1861abaf3bedcfe21a08d380af619900edf956044a26312d1fa84cbd14d02679f3d9b0800000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000440b865ed38e1de388d3bb53c075c4ffa81eeb2ca425fb8603acaa23741ec12faaa00000000000000000000000000000000000000000000000000000000000002442174e50752e303cd7f9859805ca7307dd7c5fe1688edd668c5eef25f268a033866d42860433c8f0568914e5c86ffc9fac56b213b812375da8a45e5c494cc8d386d82ab9c2e4fd00170d4447a985f3ab8a9776162b54a6bfa85d6479fe88f04a639956102860de6ef153f937b296e329ea0758c632c52c46d2171954201292ac8f514232289d785fe6c953a90a855838e0770c4adcb696ac017522cd7612ab796ff031024ee6c710dc857d9b2fb5ca2a3a84c3899983f75c416af81b757689d0e1611eb7e4f674181c8577e86dc653b728cc6b17d519796056cb2c1c79fa026a0c36d2daae2ae0286b4f273bd321e34ec02a31fd949f4bd42353801de336e3a20e754d43c0fb4f7effddf162246bcd6f3a7eb0be9c6fabb49f643bd478c95a0f3f8d05bd40dcee6aaf3c251b7def081ce5ec44a27c86fd9e0feefd13305c9a10ce3b89297ff3b1a0e608ef2b7cd85bfee21ae374cbd10b9c1609643e694baab4cce17177ad5cc9547de3dac2da43840924018e9fe11bf223ac929a32e091eb67b3278a20ee455251195dba272930744a337be24a3254adb509171eec9286835777acba4ab6becaac7dcc050b39b267857669a1788669c315cbe53d527daceff9975d2b71d0734a4224df56451cf9ab65c1e0afc776b83879043ea2f81d41d4104c05603df3640b0af0e637617bf78b955d393f80e2967515f07073e40c32d746ed46ec6eafef342ead7b6536e3144e8f7fbf42a33cc3a8f9573525d5281cba03f81b45c32c2c97ed740c1ce8131de40848ba5cdb3b12c82310f5de628a09daa6ee4f521ab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050accdeea969d0ce9c9889a3eb62217f28710ed7455dfd6723a944d3a967a4a276f53abaacdef8a15176da0df2f12bdebd68ec982f595ddf5cff6345c078730d480440ed81862d46d8f0893ecd5343466d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418639b1080314124c64ad98cdb59c99f2d86b5fc73f5d33e9410757df32c538676637a9b61fc54ce2ff2a776428cab0a79c388cb7d4952112766c5bf615592ed71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x336e2b4883a0b101dc873bc8ca3c5a09448634fe'
  at: 26520409
  is: 0x
  says: the same signed call succeeds one block before the transaction
  for:
  - notes
- id: issuer-swapped
  call: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  data: '0xedc065b5000000000000000000000000d4adb555b62dd50eb74be7650129f5c7e010e83e000000000000000000000000000000000000000000000000000000000000033000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000005a0572a10be0d9c26fc441bfdba2e89ab46bcb0a8279cb6409a9627ed13380a5ddf000000000000000000000000000000000000000000000000000000006b0c03f400000000000000000000000000000000000000000000000000000000000006e0193f588e1cc783b31dbb78121665f9b9dee494142d5f37d5abff5611a403ccb700a3f6a62d5e95fd9605895089fa24daf2119a2cb86523b2ad31a68c29b67121193a1a9c87528ac10ec88f24ed35229b4ce588a01427fdd0e053a510caf921e2187278e18f290351f5cb1ca39eb2684df64d5339b17f730c4b73d36506aca0192328443d75c5e17cb394986b0b845d78b50ceab28d96e39f4c9bce75ded0a1bd26cca5606b1ec40f728f9ecd297bd6eb6700c76a15a4cecc06dd83bebb79a4481f64db51db470b3fa88cd2fbe9d64dc67feefcec1f2d129499c2ba7b1a64cc6a0fd3ebb4139bf29767a99e4ed0830aa90aaf7f8ab7c600014c089dd7ca6f679f105e173df3e45783bce66ec528eb018d772e704615a0e95238d4b9073e82a3ad1ee1aca487ad986fda8f7678e950ae383db566ac757b8ecccaa2362cd1861abaf3bedcfe21a08d380af619900edf956044a26312d1fa84cbd14d02679f3d9b0800000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000440b865ed38e1de388d3bb53c075c4ffa81eeb2ca425fb8603acaa23741ec12faaa00000000000000000000000000000000000000000000000000000000000002442174e50752e303cd7f9859805ca7307dd7c5fe1688edd668c5eef25f268a033866d42860433c8f0568914e5c86ffc9fac56b213b812375da8a45e5c494cc8d386d82ab9c2e4fd00170d4447a985f3ab8a9776162b54a6bfa85d6479fe88f04a639956102860de6ef153f937b296e329ea0758c632c52c46d2171954201292ac8f514232289d785fe6c953a90a855838e0770c4adcb696ac017522cd7612ab796ff031024ee6c710dc857d9b2fb5ca2a3a84c3899983f75c416af81b757689d0e1611eb7e4f674181c8577e86dc653b728cc6b17d519796056cb2c1c79fa026a0c36d2daae2ae0286b4f273bd321e34ec02a31fd949f4bd42353801de336e3a20e754d43c0fb4f7effddf162246bcd6f3a7eb0be9c6fabb49f643bd478c95a0f3f8d05bd40dcee6aaf3c251b7def081ce5ec44a27c86fd9e0feefd13305c9a10ce3b89297ff3b1a0e608ef2b7cd85bfee21ae374cbd10b9c1609643e694baab4cce17177ad5cc9547de3dac2da43840924018e9fe11bf223ac929a32e091eb67b3278a20ee455251195dba272930744a337be24a3254adb509171eec9286835777acba4ab6becaac7dcc050b39b267857669a1788669c315cbe53d527daceff9975d2b71d0734a4224df56451cf9ab65c1e0afc776b83879043ea2f81d41d4104c05603df3640b0af0e637617bf78b955d393f80e2967515f07073e40c32d746ed46ec6eafef342ead7b6536e3144e8f7fbf42a33cc3a8f9573525d5281cba03f81b45c32c2c97ed740c1ce8131de40848ba5cdb3b12c82310f5de628a09daa6ee4f521ab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050accdeea969d0ce9c9889a3eb62217f28710ed7455dfd6723a944d3a967a4a276f53abaacdef8a15176da0df2f12bdebd68ec982f595ddf5cff6345c078730d480440ed81862d46d8f0893ecd5343466d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418639b1080314124c64ad98cdb59c99f2d86b5fc73f5d33e9410757df32c538676637a9b61fc54ce2ff2a776428cab0a79c388cb7d4952112766c5bf615592ed71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x336e2b4883a0b101dc873bc8ca3c5a09448634fe'
  at: 26520409
  override:
    '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611':
      stateDiff:
        '0xf5ec445a7f8b26a66d8030c3abf53eef1a0a1b9a569682fd13f2c6c42be77866': '0x000000000000000000000000000000000000000000000000000000000000d00d'
  reverts_with: '0xedd2b25b'
  says: with the stored issuer replaced in storage, the same signed call reverts 0xedd2b25b
  for:
  - notes
- id: set-once
  call: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  data: '0xc55a59f6000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000d00d'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x73000000000000000000000000000000000000cafe60005260206000f3'
    '0x7c8dbc472c34fb367a7bbfe23ec3140bcbac30eb':
      code: '0x600160005260206000f3'
    '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611':
      stateDiff:
        '0x4ccdb7a877599cb37437f049f53870dc505c0b4ef2561eef423091e12fd40e94': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with the collection's slot 12 empty and its flag clear, the issuer setter succeeds
  for:
  - what
- id: set-once-rejects
  call: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  data: '0xc55a59f6000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000d00d'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x73000000000000000000000000000000000000cafe60005260206000f3'
    '0x7c8dbc472c34fb367a7bbfe23ec3140bcbac30eb':
      code: '0x600160005260206000f3'
    '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611':
      stateDiff:
        '0x4ccdb7a877599cb37437f049f53870dc505c0b4ef2561eef423091e12fd40e94': '0x0000000000000000000000000000000000000000000000000000000000000abc'
  reverts_with: '0x32da8005'
  says: with an issuer already stored for that collection, the setter reverts 0x32da8005
  for:
  - action
  - what
- id: setter-reverts
  call: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  data: '0xc55a59f6000000000000000000000000d4adb555b62dd50eb74be7650129f5c7e010e83e000000000000000000000000000000000000000000000000000000000000d00d'
  from: '0x06831d479025952119852276346644d07749ddd7'
  override:
    '0x7c8dbc472c34fb367a7bbfe23ec3140bcbac30eb':
      code: '0x600160005260206000f3'
  reverts_with: '0x32da8005'
  says: the setter reverts 0x32da8005 for collection 0xd4adb555 with the registry check satisfied
  for:
  - action
  - what
- id: re-register
  call: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  data: '0xf4240da9000000000000000000000000d4adb555b62dd50eb74be7650129f5c7e010e83e'
  from: '0x06831d479025952119852276346644d07749ddd7'
  reverts_with: '0xb57b5d7b'
  says: the registration function reverts 0xb57b5d7b for collection 0xd4adb555
  for:
  - action
  - what
- id: lock
  storage: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  slot: '0x0b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the slot 0x0b reentrancy lock is clear
  for:
  - notes
- id: config
  storage: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  slot: '0x03da30a3520755f45f8ef5f5e630174457d54f0bdba39bfea166bfe7bd89022f'
  is: '0x000000000000000000000101fc8bf8b613cae37db53003ec6a306a62d5a0b7c5'
  says: the collection's slot 6 config has flags 0xa0 and 0xa8 set
  for:
  - notes
- id: config-time
  storage: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  slot: '0x03da30a3520755f45f8ef5f5e630174457d54f0bdba39bfea166bfe7bd89022e'
  is: '0x000000000000000000000000000000000000000000000000000000006ae06edb'
  says: the collection's slot 6 time field is 0x6ae06edb
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under EIP-8151 ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de35d648, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Unverified primary-sale contract 0xde35d648 (23,185 bytes): selector 0xedc065b5 reads the issuer
    from slot 12 keyed by the collection, recovers the EIP-712 signer with ecrecover (all gas) and reverts 0xedd2b25b
    unless the recovered address equals the stored issuer; a match mints the collection token (real tx at block
    26520410 emitted PrimarySale for collection 0xd4adb555 and token 816). The issuer 0xe9ef...43c4 has no code
    and nonce 0; the setter 0xc55a59f6 and registration 0xf4240da9 revert for the collection, so the issuer cannot
    be changed. PQ-17 INFORMATIONAL migration notice, unfixed third-party, liveness (contract holds no ETH), bytecode
    candidate. Filed at block 26,671,451 per #3803 ruling. Refuter agreed.'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: selector 0xedc065b5 reads the issuer from slot 12 keyed by the collection, calls ecrecover and compares the recovered address with it (swapping the stored issuer makes the real signed call revert 0xedd2b25b); the issuer setter reverts 0x32da8005 and registration reverts 0xb57b5d7b for the collection, so the issuer cannot be changed; the issuer has no code and nonce 0, the contract holds no ETH, and the path is open at the block (lock clear, config flags set, time past). PQ-17 INFORMATIONAL with unfixed third-party is supported."
  claims: "e240fdaee46b267533757adfd967889df07375bc062c26de82a57a01f5212a48"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the real sale passes one block earlier and is refused with another issuer stored; the setter refuses a second write, so the issuer can't be replaced."
  claims: "c0a69ea13b906e11c2a4cf4b72887502d7e3644397dfb13f0071c063c6d4768d"
related: []
---

## What happens

This unverified primary-sale contract mints a collection's token when the caller supplies the stored issuer's signature. The issuer is set once per collection and the setter refuses to change it. If that key takes real code, the caller no longer recovers it and the mint reverts.

## Evidence

- [Bytecode](https://etherscan.io/address/0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611#code) reads the issuer from slot 12 keyed by the collection, calls ecrecover and compares the result with it.
- [Transaction 0x1a52…](https://etherscan.io/tx/0x1a523415b3f70ac8a634f3a3cba920e155e7997f358f2282e1c2946bcf67893a) called 0xedc065b5 and emitted PrimarySale for collection 0xd4adb555… and token 816.
- Issuer [0xe9ef…43c4](https://etherscan.io/address/0xe9efb61880afa276f1e4aa8b7cb245673fca43c4) has no code and nonce 0; the contract holds no ETH.

## Reviewer notes

### Mechanism

Selector 0xedc065b5 reads the collection, token id, nonce, deadline and signature from calldata. It reads the issuer from slot 12 at keccak256(collection, 12), checks the deadline, recovers the EIP-712 signer with a STATICCALL to ecrecover (all remaining gas), and reverts 0xedd2b25b unless the recovered address equals the stored issuer. It marks the nonce used in slot 13, checks the collection's slot 6 config (flags at bits 0xa0 and 0xa8, time 0x6ae06edb), calls the collection with selector 0x6597aac3 to mint, emits PrimarySale, and clears the slot 0x0b lock. The issuer setter 0xc55a59f6 requires caller == collection.issuer() and reverts 0x32da8005 once the collection is configured; the registration function 0xf4240da9(collection) also reverts 0xb57b5d7b, so the issuer cannot be changed.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: Not a proxy: the EIP-1967 implementation slot is zero and no upgrade selector exists.
- Ruled out: The issuer cannot be changed: the setter 0xc55a59f6 reverts 0x32da8005 for collection 0xd4adb555 with the registry check satisfied, and 0xf4240da9(collection) reverts 0xb57b5d7b from the collection's issuer.
- Ruled out: The path is open at the block: the collection's slot 6 config has bits 0xa0 and 0xa8 set and its time field 0x6ae06edb is past; slot 0x0b is 0; the issuer has no code and nonce 0.
- Ruled out: The same signed call succeeds at block 26520409 and reverts 0xedd2b25b at the card's block because its nonce is already spent; with the stored issuer replaced in storage it reverts 0xedd2b25b one block before the transaction, showing the stored issuer is the compared key.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
