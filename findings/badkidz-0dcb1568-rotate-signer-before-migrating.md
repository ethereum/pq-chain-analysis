---
id: badkidz-0dcb1568-rotate-signer-before-migrating
format: 2
title: Whitelist mint key must be rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Whitelist mints compare the recovered address with one stored key; the owner's setter can replace
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dcb15683842184925091101cd696e1d58c0d871'
  name: BadKidz
  code: verified
  code_url: https://etherscan.io/address/0x0dcb15683842184925091101cd696e1d58c0d871#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad8849181dcf9997f3551216459aef8a3f4ed4d6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist key with the setter before its account moves to real code.
evidence_level: source
checks:
- id: mw-hdr
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/EIP712Whitelisting.sol
  says: the modifier that guards the whitelist mint is declared here
  has: modifier requiresWhitelist(bytes calldata signature)
  line: 51
  for:
  - evidence-1
- id: recover
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/EIP712Whitelisting.sol
  says: the modifier recovers an address from the signature
  has: address recoveredAddress = digest.recover(signature);
  line: 67
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/EIP712Whitelisting.sol
  says: the recovered address must equal the stored whitelist key
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  line: 68
  for:
  - evidence-1
  - justification
  - what
- id: mw-whole
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/EIP712Whitelisting.sol
  says: the whole modifier body
  has: modifier requiresWhitelist(
  lines:
  - 51
  - 70
  for:
  - notes
- id: setter
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/EIP712Whitelisting.sol
  says: the setter is declared with an owner-only modifier
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {
  line: 47
  for:
  - action
  - justification
  - what
- id: setter-body
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/EIP712Whitelisting.sol
  says: the setter writes the stored whitelist key
  has: whitelistSigningKey = newSigningKey;
  line: 48
  for:
  - action
  - justification
  - what
- id: mint-uses
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/BadKidz.sol
  says: mintWhitelist is declared with the whitelist modifier
  has: requiresWhitelist(signature)
  lines:
  - 106
  - 110
  for:
  - what
- id: mint-whole
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/BadKidz.sol
  says: 'the whole mintWhitelist body: its guards are the modifiers and requires listed'
  has: function mintWhitelist(
  lines:
  - 106
  - 125
  for:
  - notes
- id: mint-flag
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/BadKidz.sol
  says: mintWhitelist requires the whitelist sale flag
  has: require(whitelistSaleIsActive, "Sale not active");
  line: 112
  for:
  - what
- id: name-src
  source: '0x0dcb15683842184925091101cd696e1d58c0d871'
  file: contracts/BadKidz.sol
  says: the contract declaration
  has: contract BadKidz is ERC721A
  line: 19
  for:
  - name
- id: owner
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: owner()(address)
  is: '0xad8849181dcf9997f3551216459aef8a3f4ed4d6'
  says: the owner reads this address
  for:
  - action
  - justification
  - what
- id: slot9
  storage: '0x0dcb15683842184925091101cd696e1d58c0d871'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000009'
  is: '0x000000000000000000000000ad8849181dcf9997f3551216459aef8a3f4ed4d6'
  says: storage slot 9 reads the owner's address
  for:
  - action
  - what
- id: key-code
  code: '0xad8849181dcf9997f3551216459aef8a3f4ed4d6'
  is: empty
  says: that address has no code
  for:
  - what
- id: key-nonce
  nonce: '0xad8849181dcf9997f3551216459aef8a3f4ed4d6'
  min: 1
  says: that address has sent transactions
  for:
  - what
- id: wl-flag
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: whitelistSaleIsActive()(bool)
  is: true
  says: the whitelist sale flag reads true
  for:
  - what
- id: wl-mints
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: totalWhitelistMints()(uint256)
  is: 58
  says: 58 whitelist mints so far
  for:
  - notes
- id: wl-cap
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: maxWhitelistSupply()(uint256)
  is: 2500
  says: the whitelist supply limit reads 2500
  for:
  - notes
- id: supply
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: totalTokenSupply()(uint256)
  is: 83
  says: the supply counter reads 83
  for:
  - notes
- id: max-supply
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: maxSupply()(uint256)
  is: 8999
  says: the supply limit reads 8999
  for:
  - notes
- id: max-reserve
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: maxReserveSupply()(uint256)
  is: 250
  says: the reserve limit reads 250
  for:
  - notes
- id: diff-ok
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: checkWhitelist(bytes)(bool)
  args:
  - '0x99e3ff52398ce713991d1c40d8096eacfa7ed964fdfc1c719ccbc18f92ce914111883608228d1813775fd356a0be84ae82300785745a2afc7c284c13bba8d3af1b'
  from: '0x1111111111111111111111111111111111111111'
  says: with slot 9 set to a throwaway key's address, a signature by that key for the caller passes
  override:
    '0x0dcb15683842184925091101cd696e1d58c0d871':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000007030521e2b140d198dd8f59618e3f7c593b279f5'
  is: true
  for:
  - action
  - what
- id: diff-wrong-caller
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: checkWhitelist(bytes)(bool)
  args:
  - '0x99e3ff52398ce713991d1c40d8096eacfa7ed964fdfc1c719ccbc18f92ce914111883608228d1813775fd356a0be84ae82300785745a2afc7c284c13bba8d3af1b'
  from: '0x2222222222222222222222222222222222222222'
  says: the same call from a different caller reverts
  override:
    '0x0dcb15683842184925091101cd696e1d58c0d871':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000007030521e2b140d198dd8f59618e3f7c593b279f5'
  reverts_with: Invalid Signature
  for:
  - what
- id: diff-no-override
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: checkWhitelist(bytes)(bool)
  args:
  - '0x99e3ff52398ce713991d1c40d8096eacfa7ed964fdfc1c719ccbc18f92ce914111883608228d1813775fd356a0be84ae82300785745a2afc7c284c13bba8d3af1b'
  from: '0x1111111111111111111111111111111111111111'
  says: without the override the same call reverts
  reverts_with: Invalid Signature
  for:
  - notes
- id: diff-stub
  call: '0x0dcb15683842184925091101cd696e1d58c0d871'
  fn: checkWhitelist(bytes)(bool)
  args:
  - '0x99e3ff52398ce713991d1c40d8096eacfa7ed964fdfc1c719ccbc18f92ce914111883608228d1813775fd356a0be84ae82300785745a2afc7c284c13bba8d3af1b'
  from: '0x1111111111111111111111111111111111111111'
  says: with slot 9 set to an address whose code answers 0x1626ba7e, the call reverts
  override:
    '0x0dcb15683842184925091101cd696e1d58c0d871':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Invalid Signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0dcb1568, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Whitelist mints compare the recovered address with one stored key; the owner''s
    setter can replace that key. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: modifier recovers and compares to stored key (source lines 67-68), slot 9 is that key (differential changes only slot 9), owner-only setter writes it, key address has no code and nonce 28, sale flag true; the unread count and payment guards are stated as an open question of a candidate."
  claims: "d59d97551fd5f309f87123c153ec64f8889be61f1eed0074d12a5abde8266401"
related: []
---

## What happens

The whitelist mint recovers an ECDSA signature and requires the recovered address to equal the stored whitelist key. That key reads as an address with no code that has sent transactions, and the whitelist sale flag reads true. The owner's setter can replace the key.

## Evidence

- [the modifier](https://etherscan.io/address/0x0dcb15683842184925091101cd696e1d58c0d871#code) compares the recovered address with the stored whitelist key.

## Reviewer notes

### Mechanism

mw-hdr, recover and cmp show the modifier recovering an address and comparing it with the stored key; mint-uses shows mintWhitelist declared with it. diff-ok and diff-wrong-caller show slot 9 is the compared key: a signature by the key written there passes only for the caller it signed. setter and setter-body show how the key is written, guarded by the owner modifier; owner reads the key's address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 answer for a key with code: diff-stub reverts with the stub at the key slot, the same call passes in diff-ok with a key address.
- Ruled out: Guards of the signed path: mint-whole lists them; wl-flag, wl-mints, wl-cap, supply, max-supply and max-reserve read the values; the count and payment requirements depend on caller inputs and are not read.

### Questions

- mintWhitelist also requires the caller's count and payment to meet its requires; those depend on the caller's inputs and are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
