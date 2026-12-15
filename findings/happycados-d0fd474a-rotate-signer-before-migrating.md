---
id: happycados-d0fd474a-rotate-signer-before-migrating
format: 2
title: Happycados signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A signer account that takes real code no longer recovers; setSigner replaces the stored key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  name: Happycados
  code: verified
  code_url: https://etherscan.io/address/0xd0fd474a97c88438049a6b69d387d30bb78ea6d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff0f98b90692672da0a2ab53fd169f1eb0d8f7b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: cname
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  line: 1584
  has: contract Happycados is
  says: the contract is named Happycados
  for:
  - name
- id: raffle
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  lines:
  - 1682
  - 1686
  has: require(_isValidSignature(msg.sender, signature)
  says: raffleMint requires a valid signature from the caller's check
  for:
  - evidence-1
  - what
- id: valid
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  line: 1716
  has: return signer == ECDSA.recover(hash, signature);
  says: the stored signer is compared with the ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: signerdecl
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  line: 1590
  has: address private signer
  says: the signer is a stored address
  for:
  - what
- id: signerslot
  storage: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  slot: '0xc'
  is: '0x0000000000000000000000d1ad1c99a4f0ccd81092817e7b2bf3e75bd5c6a200'
  says: storage slot 12 holds the signer address d1ad1c99a4f0ccd81092817e7b2bf3e75bd5c6a2 followed by the sale byte
    0
  for:
  - what
- id: scode
  code: '0xd1ad1c99a4f0ccd81092817e7b2bf3e75bd5c6a2'
  is: empty
  says: the signer account holds no code
  for:
  - justification
  - what
- id: snonce
  nonce: '0xd1ad1c99a4f0ccd81092817e7b2bf3e75bd5c6a2'
  is: 0
  says: the signer account's nonce reads 0
  for:
  - what
- id: setter
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  lines:
  - 1642
  - 1644
  has: function setSigner(address signer_) external onlyOwner {
  says: setSigner replaces the signer and is owner-only
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  fn: owner()(address)
  is: '0xfF0F98B90692672da0a2ab53fd169f1eB0d8f7B1'
  says: the owner reads this address
  for:
  - action
  - what
- id: ocode
  code: '0xff0f98b90692672da0a2ab53fd169f1eb0d8f7b1'
  is: empty
  says: the owner holds no code
  for:
  - action
  - what
- id: enum
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  lines:
  - 1598
  - 1602
  has: DEGEN_COMMUNITY,
  says: DEGEN_COMMUNITY is the first sale value, then RAFFLE, then PUBLIC
  for:
  - what
- id: sale
  call: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  fn: sale()(uint8)
  is: 0
  says: the sale reads 0
  for:
  - what
- id: modifier
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  line: 1605
  has: require(sale == sale_, "SALE_NOT_OPEN");
  says: a mint needs the sale to equal the one the function names
  for:
  - what
- id: pub
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  lines:
  - 1688
  - 1690
  has: function publicMint(uint256 quantity) external payable whenNotPaused mintCompliance(quantity, Sale.PUBLIC)
  says: publicMint takes no signature and needs the PUBLIC sale
  for:
  - what
- id: rheader
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  lines:
  - 1682
  - 1686
  has: whenNotPaused mintCompliance(quantity, Sale.RAFFLE)
  says: raffleMint requires not paused and the RAFFLE sale
  for:
  - what
- id: paused
  call: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - what
- id: pausedsrc
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  line: 358
  has: function paused()
  says: paused is a public read function
  for:
  - what
- id: setsale
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  lines:
  - 1638
  - 1640
  has: function setSale(Sale sale_) external onlyOwner {
  says: setSale changes the sale and is owner-only
  for:
  - what
- id: minted
  call: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  fn: totalMinted()(uint256)
  is: 1
  says: one token minted
  for:
  - what
- id: mintedfn
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  line: 1660
  has: function totalMinted()
  says: totalMinted is a read function
  for:
  - what
- id: cap
  call: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  fn: maxSupply()(uint256)
  is: 888
  says: the cap reads 888
  for:
  - what
- id: capdecl
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  line: 1585
  has: uint256 public maxSupply
  says: maxSupply is the cap
  for:
  - what
- id: capguard
  source: '0xd0fd474a97c88438049a6b69d387d30bb78ea6d6'
  file: Happycados.sol
  line: 1608
  has: require(_totalMinted() + quantity <= maxSupply, "SALE_MAXED");
  says: a mint needs the minted total plus the quantity within the cap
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
- who: r-0xd0fd474a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer account that takes real code no longer recovers; setSigner replaces
    the stored key.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: raffleMint/_isValidSignature (Happycados.sol:1684,1716), owner-only setSigner/setSale (1638-1644), signer code empty, nonce 0, paused false, sale 0, 1 of 888."
  claims: "f1bc83b1005f4b7344f134ad623770fe11fbeaf35b7f63080a85464e9882cfdc"
related: []
---

## What happens

raffleMint compares an ECDSA recovery with the stored signer; the signer has no code and its nonce reads 0. setSigner, owner-only, replaces it. publicMint takes no signature. Guards read: paused false; sale DEGEN_COMMUNITY (raffleMint needs RAFFLE; setSale changes it); 1 minted, cap 888.

## Evidence

- [raffleMint](https://etherscan.io/address/0xd0fd474a97c88438049a6b69d387d30bb78ea6d6#code) requires the recovered address to equal the stored signer.

## Reviewer notes

### Mechanism

raffleMint (check raffle) requires _isValidSignature, which compares the stored signer with the ECDSA recovery (valid); setSigner replaces it (setter).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: publicMint (check pub) mints without a signature when the sale reads the PUBLIC value; the signed path is not the only mint path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
