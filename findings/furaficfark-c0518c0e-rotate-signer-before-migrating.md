---
id: furaficfark-c0518c0e-rotate-signer-before-migrating
format: 2
title: Presale mint signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A presale signer that takes real code stops verifying; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  name: FuraficFark
  code: verified
  code_url: https://etherscan.io/address/0xc0518c0e4d63ce69a96155e5c773c78c05f0e345#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2060d27cdc209930eab10143ec543664542ad31c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  line: 16
  has: contract FuraficFark is
  says: the contract's declaration names it FuraficFark
  for:
  - name
- id: recover
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  lines:
  - 346
  - 347
  has: presaleSignerAddress ==
  says: the stored presale signer is compared with the recovered address
  for:
  - justification
  - what
- id: recover2
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  line: 347
  has: messageHash.toEthSignedMessageHash().recover(signature)
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  line: 385
  has: verifySignerAddress(messageHash, signature)
  says: presaleMint requires that comparison to hold
  for:
  - evidence-1
  - what
- id: fn
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  line: 353
  has: function presaleMint(
  says: the signed entry is presaleMint
  for:
  - evidence-1
  - what
- id: flag
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  line: 359
  has: require(isPresaleActive, "PRESALE_IS_NOT_ACTIVE");
  says: presaleMint requires the isPresaleActive flag
  for:
  - what
- id: setter
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  lines:
  - 329
  - 331
  has: function setPresaleSignerAddress(
  says: the setter has an onlyOwner guard line
  for:
  - action
  - evidence-2
- id: onlyowner
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  line: 331
  has: onlyOwner
  says: the setter's modifier is onlyOwner
  for:
  - action
  - evidence-2
- id: active
  call: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  fn: isPresaleActive()(bool)
  is: false
  says: isPresaleActive reads false at the block
  for:
  - what
- id: mintfn
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  line: 261
  has: function mint(uint256 numTokens)
  says: mint(uint256) is a public function
  for:
  - what
- id: pubflag
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  line: 267
  has: require(isPublicSaleActive, "PUBLIC_SALE_IS_NOT_ACTIVE");
  says: mint requires the isPublicSaleActive flag
  for:
  - what
- id: setstate
  source: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  file: FuraficFark.sol
  line: 291
  has: function setPresaleState(bool _saleActiveState) external onlyOwner {
  says: setPresaleState has the onlyOwner guard
  for:
  - what
- id: pubactive
  call: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  fn: isPublicSaleActive()(bool)
  is: false
  says: isPublicSaleActive reads false at the block
  for:
  - what
- id: supply
  call: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  fn: totalSupply()(uint256)
  is: 7000
  says: totalSupply reads 7000
  for:
  - notes
- id: signer-slot
  storage: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  slot: '0xd'
  is: '0x0000000000000000000000001acf56ee8de0ecec2bd75c0678d7e1eb0648ecc4'
  says: storage slot 13 reads this account
  for:
  - what
- id: signer-code
  code: '0x1acf56ee8de0ecec2bd75c0678d7e1eb0648ecc4'
  is: empty
  says: the account in slot 13 holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x1acf56ee8de0ecec2bd75c0678d7e1eb0648ecc4'
  is: 0
  says: the account in slot 13 has nonce 0
  for:
  - what
- id: owner
  call: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  fn: owner()(address)
  is: '0x2060d27cdc209930eab10143ec543664542ad31c'
  says: owner() reads this account
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x2060d27cdc209930eab10143ec543664542ad31c'
  is: empty
  says: the owner account holds no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x2060d27cdc209930eab10143ec543664542ad31c'
  min: 1
  says: the owner's nonce reads at least 1
  for:
  - notes
- id: rotate-guard
  call: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  data: '0xf47749fc00000000000000000000000074f6573fac32af1b9a5d5518200ae2557e8e313e'
  from: '0x0000000000000000000000000000000000000b0b'
  reverts_with: 'Ownable: caller is not the owner'
  says: setPresaleSignerAddress reverts for a caller that is not the owner
  for:
  - action
  - justification
- id: rotate-ok
  call: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  data: '0xf47749fc00000000000000000000000074f6573fac32af1b9a5d5518200ae2557e8e313e'
  from: '0x2060d27cdc209930eab10143ec543664542ad31c'
  reverts: false
  is: ''
  says: the same call from the owner passes
  for:
  - action
  - justification
- id: slot-pos
  call: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  data: '0x759990fb5ceccb967c39fa632eed252c318c8da46cc20163a98737eeca7ec2ed5ffd36c200000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000232800000000000000000000000000000000000000000000000000000000000000411f1d4485846ad974d8f5bb18aa4bfb83a9084814410217dbe9799f663ef357845fd4a179f3cb99ff0c169e9f2e178cd47458342b5840409b1ebefd5591640e701b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000b0b'
  reverts: false
  is: ''
  override:
    '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000074f6573fac32af1b9a5d5518200ae2557e8e313e'
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000100000100'
        '0x000000000000000000000000000000000000000000000000000000000000001c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with the presale flag on, the price zero and slot 13 set to a throwaway key, presaleMint accepts that key's
    signature
  for:
  - what
- id: slot-neg
  call: '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345'
  data: '0x759990fb5ceccb967c39fa632eed252c318c8da46cc20163a98737eeca7ec2ed5ffd36c200000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000232800000000000000000000000000000000000000000000000000000000000000411f1d4485846ad974d8f5bb18aa4bfb83a9084814410217dbe9799f663ef357845fd4a179f3cb99ff0c169e9f2e178cd47458342b5840409b1ebefd5591640e701b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000b0b'
  reverts_with: SIGNATURE_VALIDATION_FAILED
  override:
    '0xc0518c0e4d63ce69a96155e5c773c78c05f0e345':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000100000100'
        '0x000000000000000000000000000000000000000000000000000000000000001c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call with slot 13 left as read reverts with the signature failure
  for:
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
- who: r-0xc0518c0e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A presale signer that takes real code stops verifying; the owner can replace
    the key first. (candidate); the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: presaleMint (FuraficFark.sol:353-387) requires the ECDSA-recovered address to equal the signer; both sale flags read false; setter is onlyOwner."
  claims: "bc4733c7749e813692b26104c693610860ebb575aeb93a86a187853b3602ad1c"
related: []
---

## What happens

presaleMint requires the recovered signature to equal the stored presale signer. That signer account holds no code and its nonce reads 0. mint(uint256) is a public mint beside it. isPresaleActive and isPublicSaleActive read false at the block; setPresaleState is onlyOwner.

## Evidence

- [presaleMint](https://etherscan.io/address/0xc0518c0e4d63ce69a96155e5c773c78c05f0e345#code) requires verifySignerAddress, which recovers the signature with ECDSA.
- [setPresaleSignerAddress](https://etherscan.io/address/0xc0518c0e4d63ce69a96155e5c773c78c05f0e345#code) is onlyOwner; owner() reads an account with no code.

## Reviewer notes

### Mechanism

presaleMint (fn, flag, gate) requires verifySignerAddress, which compares the stored presale signer with the recovered address (recover, recover2). slot-pos and slot-neg show slot 13 is that stored signer. setPresaleSignerAddress is guarded by onlyowner (rotate-guard, rotate-ok).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: recover and recover2 show the comparison is with the ECDSA-recovered address; no other path in the function body was read.

### Questions

- mint(uint256) is a public mint beside presaleMint: is the signed presale path the only way in for minters? Not settled here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
