---
id: contract-65550a87-signature-rechecked
format: 2
title: Reports against a producer fail once its signing account takes real code
status: confirmed
severity: LOW
justification: A producer whose account takes real code escapes reports; the admin's key can announce an upgrade.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x65550a871bb02420ac9c820f98dda53e91d55be4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x65550a871bb02420ac9c820f98dda53e91d55be4#code
  proxy_of: "0x2d5b173704cc1884ad22555d99e9962f3e7390bd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the contract to accept a producer's signature through ERC-1271 when its account has code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002d5b173704cc1884ad22555d99e9962f3e7390bd'
  says: the proxy's EIP-1967 slot names the implementation 0x2d5b1737
  for: [what, notes]
- id: recover
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '82805260015afa156104dc575f5190610e7b6001600160a01b0383161515610c5b56'
  says: the code calls the precompile at address 1 and then tests that the 160-bit word it returned is non-zero
  for: [what, evidence-1, justification, notes]
- id: require
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '5b15610c6257565b60405162461bcd60e51b815260206004820152601560248201527450726f6f66733a20626164207369676e617475726560581b6044820152606490fd'
  says: "that requirement reverts with the text \"Proofs: bad signature\""
  for: [what, evidence-1, notes]
- id: no-1271
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '1626ba7e'
  absent: true
  says: no ERC-1271 selector appears in the code
  for: [what, evidence-2, justification]
- id: no-1271-shift
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '630b135d3f60e11b'
  absent: true
  says: nor is that selector built by a shift
  for: [what, evidence-2]
- id: opening-eq
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '6001600160a01b0389161491826107af575b50501561075f'
  says: the caller of the recovery compares the recovered address with an address read from the opening, and reverts if they differ
  for: [notes]
- id: opening-text
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '50726f6f66733a206e6f74207468652070726f64756365722773206f70656e69'
  says: "that revert's text begins \"Proofs: not the producer's openi\""
  for: [notes]
- id: one-producer
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '6001600160a01b03868116911603610a5a57'
  says: on the other path the two recovered addresses are compared with each other and must be equal
  for: [notes]
- id: one-producer-text
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '50726f6f66733a206e6f74206f6e652070726f6475636572'
  says: "that revert's text is \"Proofs: not one producer\""
  for: [notes]
- id: two-outputs-text
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '50726f6f66733a206e6f742074776f206f757470757473206f66206f6e652069'
  says: "a further revert's text begins \"Proofs: not two outputs of one i\""
  for: [notes]
- id: report-call
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '63e57d605160e01b855260018060a01b03169c8d60048601521660248401523360448401525af1'
  says: the code calls selector e57d6051 with an address as first argument, a uint64 as second and CALLER as third
  for: [what, notes]
- id: paybook-open
  call: '0xbf330faab9904e3edc6af3e6df68abe0b1d5437b'
  data: '0xe57d6051000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  is: '0x'
  says: the pay book accepts that call from this contract
  for: [what, evidence-3]
- id: paybook-closed
  call: '0xbf330faab9904e3edc6af3e6df68abe0b1d5437b'
  data: '0xe57d6051000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'PayBook: not the two-faced book'
  says: the pay book refuses the same call from 0x…dead
  for: [evidence-3, notes]
- id: admin-slot
  storage: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: the proxy's EIP-1967 admin slot names 0x42166ee1
  for: [justification, action]
- id: proxy-upgrade
  bytecode: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  has: '63278f794360e11b'
  says: the proxy builds the upgradeToAndCall selector (0x278f7943 shifted left by one bit) for its admin
  for: [justification, action]
- id: key
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: the admin contract's key is 0x594aa03b
  for: [justification, action]
- id: key-eoa
  code: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: empty
  says: that key has no code
  for: [justification]
- id: key-nonce
  nonce: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: 0
  says: the key has sent no transaction
  for: [justification]
- id: announce-key
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000065550a871bb02420ac9c820f98dda53e91d55be400000000000000000000000000000000000000000000000000000000000000010000000000000000000000002d5b173704cc1884ad22555d99e9962f3e7390bd000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: '0xd3cd4fa36ae11a2c2d8a19941dc6ee653f104419063b06510a4ea94909f472b5'
  says: the key can announce an upgrade of this proxy (announce, 0xecec5a55)
  for: [justification, action]
- id: announce-other
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000065550a871bb02420ac9c820f98dda53e91d55be400000000000000000000000000000000000000000000000000000000000000010000000000000000000000002d5b173704cc1884ad22555d99e9962f3e7390bd000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1e629b72'
  says: the same call from 0x…dead reverts with 0x1e629b72
  for: [justification]
- id: delay
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: DELAY()(uint256)
  is: 43200
  says: the admin contract's DELAY() is 43200 seconds (12 hours)
  for: [notes]
- id: upgrade-call
  bytecode: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  has: '278f7943'
  says: the admin contract builds the proxy's upgradeToAndCall selector (0x278f7943 shifted left by one bit)
  for: [justification, notes]
- id: not-ended
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: ended()(bool)
  is: false
  says: the admin contract's ended() returns false
  for: [justification]
- id: settings-wired
  call: '0xffd198169fc28a24ede6f82e004377f1a0270946'
  data: '0xdaddb179'
  is: '0x000000000000000000000000656b9c47e896a4b615b6a766e317fa72c6396b10'
  says: the settings contract returns 0x656b9c47 for 0xdaddb179
  for: [what, notes]
- id: settings-registry
  call: '0xffd198169fc28a24ede6f82e004377f1a0270946'
  data: '0x47dd63f5'
  is: '0x00000000000000000000000077ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  says: it returns 0x77ecf412 for 0x47dd63f5
  for: [what, notes]
- id: registry-paybook
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  data: '0x1bf784ec'
  is: '0x000000000000000000000000bf330faab9904e3edc6af3e6df68abe0b1d5437b'
  says: 0x77ecf412 returns the pay book 0xbf330faa for 0x1bf784ec
  for: [what, evidence-3, notes]
- id: registry-call
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: '06fde13b60e21b'
  says: the proof code builds selector 0x1bf784ec (0x06fde13b shifted left by two bits)
  for: [notes]
- id: paybook-impl
  storage: '0xbf330faab9904e3edc6af3e6df68abe0b1d5437b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f3b8574085eaf941becaad0a1687fc196210155e'
  says: the pay book is a proxy of 0xf3b85740
  for: [notes]
- id: book-of
  call: '0xd733931e59b97db8aabaf40e335e9dd3b87c19a7'
  data: '0x5f7a04ae'
  is: '0x00000000000000000000000065550a871bb02420ac9c820f98dda53e91d55be4'
  says: 0xd733931e returns this contract for 0x5f7a04ae
  for: [notes]
- id: paybook-caller
  bytecode: '0xf3b8574085eaf941becaad0a1687fc196210155e'
  has: '604051632fbd025760e11b815290602090829060049082906001600160a01b03165afa9081156107c7575f91610b7d575b506001600160a01b03163303610b385761045b926147d956'
  says: the pay book calls 0x5f7a04ae, requires CALLER to equal the address returned, then jumps on to pc 0x47d9
  for: [evidence-3, notes]
- id: paybook-convict
  bytecode: '0xf3b8574085eaf941becaad0a1687fc196210155e'
  has: '60025460405163cc829c4560e01b'
  says: the pay book's code loads slot 2 and builds a call with selector 0xcc829c45
  for: [notes]
- id: paybook-forfeit
  bytecode: '0xf3b8574085eaf941becaad0a1687fc196210155e'
  has: '604051633b825e4960e21b'
  says: the pay book builds the call forfeit(address,address) (0xee097924, 0x3b825e49 shifted left by two bits)
  for: [what, evidence-3]
- id: paybook-boost
  bytecode: '0xf3b8574085eaf941becaad0a1687fc196210155e'
  has: '600854604051630299bd0b60e61b815290602090829060049082906001600160a01b03165afa9081156107c7575f916148bf575b506001600160a01b0316918261487957505050565b823b1561030f57604051633b825e4960e21b'
  says: the pay book loads slot 8, calls boost() (0xa66f42c0) there, and builds forfeit to a returned non-zero address with code
  for: [what, evidence-3, notes]
- id: boost-of
  call: '0x03ffec700db6eab3207ea9d8382b37df5107e9fc'
  fn: boost()(address)
  is: '0x909b22c74fe5b9b1063929d58987aad10f08966b'
  says: 0x03ffec70's boost() returns 0x909b22c7
  for: [notes]
- id: boost-impl
  storage: '0x909b22c74fe5b9b1063929d58987aad10f08966b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009a6153fe042addd64eada9358b9abc4de57e7928'
  says: 0x909b22c7 is a proxy of 0x9a6153fe
  for: [notes]
- id: boost-gate
  call: '0x909b22c74fe5b9b1063929d58987aad10f08966b'
  data: '0xee097924000000000000000000000000000000000000000000000000000000000000aaaa000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Boost: not the pay book'
  says: '0x909b22c7''s 0xee097924 reverts "Boost: not the pay book" when 0x…dead calls it'
  for: [notes]
- id: boost-split
  bytecode: '0x9a6153fe042addd64eada9358b9abc4de57e7928'
  has: '5b9061232883029280840461232803610374576117986060936127107f0442f04792766e07062ce8326d55602839c8446474241c3142c422143d63b877'
  says: 0x9a6153fe's code multiplies by 9,000 and divides by 10,000 before it logs an event
  for: [notes]
- id: boost-token
  call: '0x909b22c74fe5b9b1063929d58987aad10f08966b'
  fn: token()(address)
  is: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  says: 0x909b22c7's token() returns 0xe1ee4f0b
  for: [notes]
- id: dine-symbol
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: symbol()(string)
  is: DINE
  says: that token's symbol is DINE
  for: [notes]
- id: dine-supply
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: totalSupply()(uint256)
  is: 0
  says: DINE's totalSupply() is 0 at the block
  for: [notes]
- id: born
  code: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  at: 26581791
  is: empty
  says: the proxy had no code before block 26,581,792
  for: [notes]
- id: no-report-1
  logs: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  topic: '0xe5445d968efd7dfc8285ab9bfd9fefa002868d689a83563a3c1bcd8ab2e4c1d1'
  from: 26581792
  to: 26583791
  count: 0
  says: no log with topic 0xe5445d96 in blocks 26,581,792 to 26,583,791
  for: [notes]
- id: no-report-2
  logs: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  topic: '0xe5445d968efd7dfc8285ab9bfd9fefa002868d689a83563a3c1bcd8ab2e4c1d1'
  from: 26583792
  to: 26585791
  count: 0
  says: no log with topic 0xe5445d96 in blocks 26,583,792 to 26,585,791
  for: [notes]
- id: no-report-3
  logs: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  topic: '0xe5445d968efd7dfc8285ab9bfd9fefa002868d689a83563a3c1bcd8ab2e4c1d1'
  from: 26585792
  to: 26587791
  count: 0
  says: no log with topic 0xe5445d96 in blocks 26,585,792 to 26,587,791
  for: [notes]
- id: no-report-4
  logs: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  topic: '0xe5445d968efd7dfc8285ab9bfd9fefa002868d689a83563a3c1bcd8ab2e4c1d1'
  from: 26587792
  to: 26589791
  count: 0
  says: no log with topic 0xe5445d96 in blocks 26,587,792 to 26,589,791
  for: [notes]
- id: no-report-5
  logs: '0x65550a871bb02420ac9c820f98dda53e91d55be4'
  topic: '0xe5445d968efd7dfc8285ab9bfd9fefa002868d689a83563a3c1bcd8ab2e4c1d1'
  from: 26589792
  to: 26590000
  count: 0
  says: no log with topic 0xe5445d96 in blocks 26,589,792 to 26,590,000
  for: [notes]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - evidence-2
- id: settings-in-code
  bytecode: '0x2d5b173704cc1884ad22555d99e9962f3e7390bd'
  has: 7f000000000000000000000000ffd198169fc28a24ede6f82e004377f1a0270946
  says: the implementation pushes the settings address 0xffd19816 as a constant
  for:
  - notes
sources:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26390-8a69-7278-8f05-5758cc02d373, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/require/no-1271 pin an ecrecover-only check; book-of, paybook-forfeit and boost-split show the pay book forfeiting the stake, 90% to the reporter; settings-wired shows it live"
  claims: "8cb5442b7801363791109cad677ce0a58398849d51b48de66bc7c3278bacc39e"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and require show the producer's recovery given all gas, report-call passes CALLER (the reporter) beside it, eip-amended backs the vouch clause, and settings-in-code ties 0xffd19816"
  claims: "3a0a3eb434c75e86e9acfcbfec7d661f063fe275a0f6b5ec20534a72045bc67c"
related: []
---

## What happens

A report recovers a producer's outputs with ecrecover, and a pay book builds a forfeit call. If the producer takes real code, reports revert. Neither amended rule helps: only the producer's own code could vouch, which the reporter cannot force; warming changes only the price.

## Evidence

- [The contract](https://etherscan.io/address/0x2d5b173704cc1884ad22555d99e9962f3e7390bd#code) recovers a producer's signature with ecrecover and reverts with "Proofs: bad signature" unless a non-zero address comes back.
- [The same code](https://etherscan.io/address/0x2d5b173704cc1884ad22555d99e9962f3e7390bd#code) has no ERC-1271 selector. Under the amended text a producer with real code can still vouch, but only its own code can; the reporter holding its outputs cannot make it.
- [The pay book](https://etherscan.io/address/0xbf330faab9904e3edc6af3e6df68abe0b1d5437b#code) accepts the report call from this contract, refuses it from 0x…dead, and builds a forfeit call to the address a boost() call returns.

## Reviewer notes

### Mechanism

The proxy 0x65550a87's EIP-1967 slots name the implementation 0x2d5b1737 and the admin 0x42166ee1; the proxy's code builds the upgradeToAndCall selector. The implementation calls the precompile at address 1 and tests that the 160-bit word it returns is non-zero, else it reverts with "Proofs: bad signature"; no ERC-1271 selector appears in it, plain or built by a shift. On one path the recovered address is compared with an address read from the opening ("Proofs: not the producer's openi…"); on the other two recovered addresses must be equal ("Proofs: not one producer"), and a further revert reads "Proofs: not two outputs of one i…". The code calls selector 0xe57d6051 with an address, a uint64 and CALLER, and builds selector 0x1bf784ec.

### Checks

- Admin contract 0x42166ee1: key 0x594aa03b (no code, nonce 0); announce (0xecec5a55) from the key returns a value and from 0x…dead reverts; DELAY() is 43200 seconds; ended() is false; its code holds the upgradeToAndCall selector.
- Pay book 0xbf330faa: 0x77ecf412 returns it for 0x1bf784ec; its 0xe57d6051 succeeds from this contract and reverts "PayBook: not the two-faced book" from 0x…dead. It is a proxy of 0xf3b85740, whose code calls 0x5f7a04ae, requires CALLER to equal the answer, loads slot 2 and builds a call with selector 0xcc829c45; it also loads slot 8, calls boost() (0xa66f42c0) there and builds forfeit(address,address) to a non-zero answer with code. 0xd733931e returns this contract for 0x5f7a04ae. 0x03ffec70's boost() returns 0x909b22c7, a proxy of 0x9a6153fe; its 0xee097924 reverts "Boost: not the pay book" from 0x…dead, its code multiplies by 9,000 and divides by 10,000 before it logs an event, its token() is DINE, and DINE's supply is 0. The pay book's slot 8 was not read, so 0x909b22c7 is not shown to be what its forfeit call reaches.
- Path state: live. The settings contract 0xffd19816 returns 0x656b9c47 for 0xdaddb179 and 0x77ecf412 for 0x47dd63f5; the pay book accepts the call from this contract at the block. No log with topic 0xe5445d96 from block 26,581,792, before which the proxy had no code, to the block, read in five windows.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000 (task #561, row 469).
- 2026-12-11: reviewed by parithosh:01a257b2-5f1e; stays a candidate.
- 2026-12-11: second reading by skylenet:T-01a26390-8a69-7278-8f05-5758cc02d373 (task #1706); confirmed.
- 2026-12-18: #3537: added the amended-text sentence.
