---
id: contract-1d781046-fixed-signer
format: 2
title: Price feed stops taking signed prices if a RedStone signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Five RedStone keys fixed in code must all sign; one that takes real code stops signed prices. Fixed
  prices still work.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  code: bytecode
  code_url: https://etherscan.io/address/0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0df2da2a54af3a47ba8859d1bd64690ba69f1dd1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep RedStone's five signer accounts free of real code while this feed needs signed prices, or deploy a
  new feed with other signers.
evidence_level: bytecode
checks:
- id: signers-code
  bytecode: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  has: 738bb8f32df04c8b654987daaed53d6b6091e3b774
  says: the first RedStone signer address is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: idx0
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  fn: getAuthorisedSignerIndex(address)(uint256)
  args:
  - '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: '0'
  says: 0x8bb8…b774 is authorised signer 0
  for:
  - action
  - what
- id: idx4
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  fn: getAuthorisedSignerIndex(address)(uint256)
  args:
  - '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: '4'
  says: 0x9c5a…b6de is authorised signer 4, the fifth
  for:
  - what
- id: not-signer
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  fn: getAuthorisedSignerIndex(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xec459bc0'
  says: any other address is refused with SignerNotAuthorised
  for:
  - what
- id: threshold
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  fn: getUniqueSignersThreshold()(uint8)
  is: '5'
  says: the feed asks for five unique signers
  for:
  - evidence-1
  - justification
  - what
- id: service
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  fn: getDataServiceId()(string)
  is: redstone-primary-prod
  says: the feed names RedStone's primary-prod data service
  for:
  - what
- id: redstone-ref
  ref: https://github.com/redstone-finance/redstone-oracles-monorepo/blob/9c2c04e6b129e1b9ac45cee6f9432f5c2a29133d/packages/evm-connector/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol#L16-L32
  says: RedStone's own consumer base lists the same five addresses, in the same order, as its primary-prod signers
  for:
  - action
  - evidence-1
  - what
- id: recover-all-gas
  bytecode: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  has: 60015afa
  says: the recovery calls precompile 1 with all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - what
- id: no-proxy
  code: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  is: contract
  bytes: 5735
  says: the address runs its own code of 5,735 bytes, which holds the signer constants
  for:
  - action
- id: price1-empty
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xbc31c1c1b113a994b5024a16719f69139328eb759596c38a25f59028b146fecdc3621dfe'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: no signed price is stored for the first asset
  for:
  - what
- id: fixed1
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xf8605e38b113a994b5024a16719f69139328eb759596c38a25f59028b146fecdc3621dfe'
  is: '0x0000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000000696ed2db'
  says: the first asset has a fixed price of 1.00 (8 decimals)
  for:
  - what
- id: getprice1
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xe7572230b113a994b5024a16719f69139328eb759596c38a25f59028b146fecdc3621dfe'
  is: '0x0000000000000000000000000000000000000000204fce5e3e25026110000000'
  says: getPrice returns a price for the first asset although no signed price is stored
  for:
  - notes
- id: fixed-tx
  tx: '0xb713ea6f24feee42f7f13e77bf0aef9508c55bc9ef8c8ff63c05178fb1a3417a'
  to: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  ok: true
  says: the owner's setFixedPrice transaction for the first asset succeeded
  for:
  - evidence-2
- id: fixed-owner-only
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0x9bd7bb680e76b7d2bfc9a7a3107770696a2e0d9ae33e2a9294296ceb523cc2309ed150360000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: setFixedPrice from anyone else reverts OwnableUnauthorizedAccount
  for:
  - evidence-2
  - justification
  - what
- id: fixed-owner-ok
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0x9bd7bb680e76b7d2bfc9a7a3107770696a2e0d9ae33e2a9294296ceb523cc2309ed150360000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0df2da2a54af3a47ba8859d1bd64690ba69f1dd1'
  is: 0x
  says: the owner can still set a fixed price at the block
  for:
  - evidence-2
  - justification
  - what
- id: price2-empty
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xbc31c1c12ef5d4d95165678a7ab4494591fcee5e3d45c63973210f0b911c5b12a2160b7e'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: no signed price is stored for listed asset 2
  for:
  - what
- id: fixed2
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xf8605e382ef5d4d95165678a7ab4494591fcee5e3d45c63973210f0b911c5b12a2160b7e'
  is: '0x00000000000000000000000000000000000000000000000000000000060127b800000000000000000000000000000000000000000000000000000000696ed2ff'
  says: listed asset 2 has a fixed price set
  for:
  - what
- id: price3-empty
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xbc31c1c17af1fddb01011ca3778c5845c444178927a213d0bdb51bfdd504fbff9f36e1aa'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: no signed price is stored for listed asset 3
  for:
  - what
- id: fixed3
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xf8605e387af1fddb01011ca3778c5845c444178927a213d0bdb51bfdd504fbff9f36e1aa'
  is: '0x0000000000000000000000000000000000000000000000000000000005faeccc00000000000000000000000000000000000000000000000000000000696ed30b'
  says: listed asset 3 has a fixed price set
  for:
  - what
- id: price4-empty
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xbc31c1c10e76b7d2bfc9a7a3107770696a2e0d9ae33e2a9294296ceb523cc2309ed15036'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: no signed price is stored for listed asset 4
  for:
  - what
- id: fixed4
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xf8605e380e76b7d2bfc9a7a3107770696a2e0d9ae33e2a9294296ceb523cc2309ed15036'
  is: '0x000000000000000000000000000000000000000000000000000000000be9dd3c00000000000000000000000000000000000000000000000000000000696ed323'
  says: listed asset 4 has a fixed price set
  for:
  - what
- id: list4
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xbf3038300000000000000000000000000000000000000000000000000000000000000004'
  is: '0x0e76b7d2bfc9a7a3107770696a2e0d9ae33e2a9294296ceb523cc2309ed15036'
  says: the fourth listed asset is 0x0e76…5036
  for:
  - what
- id: list5-empty
  call: '0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672'
  data: '0xbf3038300000000000000000000000000000000000000000000000000000000000000005'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no fifth asset is listed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1d781046, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified price feed: signed prices need all five RedStone primary-prod signers, fixed in the
    code (threshold 5), recovered by the precompile with all gas, no ERC-1271. Dormant: no signed price stored for
    the four assets (the owner set fixed prices), but anyone can call the signed update. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17 (a migration notice). Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified price feed: signed prices need all five RedStone primary-prod signers, fixed in the code (threshold 5), recovered by the precompile with all gas, no ERC-1271. Dormant: no signed price st..."
  claims: "5a5a20332a5cbbb1dbe1a565bed415b394ab8acd79f804cf9466e83d6f1d0ea8"
related: []
---

## What happens

This price feed accepts signed prices only from five RedStone keys fixed in its code, and asks for all five. If one of those accounts takes real code, signed prices stop; an EIP-7702 delegation keeps working. No signed price is stored for its four assets; the owner set fixed prices for them instead.

## Evidence

- The [code](https://etherscan.io/address/0x1d781046cc7a4aad5f0be5b900a436cfb2fa8672#code) holds RedStone's five signer addresses as constants and reports a threshold of five.
- The owner [set a fixed price](https://etherscan.io/tx/0xb713ea6f24feee42f7f13e77bf0aef9508c55bc9ef8c8ff63c05178fb1a3417a) with setFixedPrice, which only the owner can call.

## Reviewer notes

### Mechanism

Unverified code built on RedStone's primary-prod consumer base. getAuthorisedSignerIndex compares a recovered address with five constants (indexes 0 to 4) and reverts SignerNotAuthorised otherwise; getUniqueSignersThreshold returns 5 here (RedStone's own base returns 3), so a signed payload needs all five keys. The one recovery is a STATICCALL to the ecrecover precompile that forwards all remaining gas (PUSH1 1, GAS, STATICCALL), so no gas amount is fixed. Nothing writes the signer list: it is in the code and the address is no proxy. The owner (an account with no code) added four assets and set a fixed price for each with setFixedPrice; prices() is empty for all four at the block and getPrice returns a non-zero value, so the fixed prices serve reads. The signed update function (selector 0x0683584d) is unused for these assets at the block; a call from an unrelated address reverts CalldataMustHaveValidPayload, at the payload check, not an ownership check. If one signer account takes real code, ecrecover returns nothing for it under EIP-8151 and no signed update can reach five signers; the owner can still set fixed prices.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed-gas-recovery issue: the only call to the precompile forwards all remaining gas, and no other row for this address exists.
- Ruled out: an ERC-1271 path for signers with code: the code has one recovery and compares its result with constants only.
- Ruled out: a key already gone: all five signer accounts have no code and have never sent a transaction at the block, so they are presumed live.
- Ruled out: a setter or upgrade for the signer list: the signers are constants in the code and the address is not a proxy.

### Questions

- Which contracts or applications read this feed's prices, if any? None are known; no dependent was found and nobody called it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
