---
id: dustsale-60229760-rotate-signer-before-migrating
format: 2
title: Approved-sale signatures rely on a stored signer key
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is replaced through a setter; replace it before its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  name: dustSale
  code: verified
  code_url: https://etherscan.io/address/0x6022976072af9fa444be007110bcbe7d4b94bb57#code
  copies: 2
  family: 32b4b751c44a26035435d5242bc767b4
  upgradeable: 'no'
  admin: '0xd25f03bdc4727b43bf09ace9cf25c5dea21d1532'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call the configuration setter with a new signer before the stored signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/grd/dustSale.sol
  has: contract dustSale is GRDDustSaleContract
  says: the contract is named dustSale
  line: 6
  for:
  - name
- id: mint-def
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: function mint_approved(
  says: the approved-sale mint takes a signed payload
  line: 312
  for:
  - what
- id: rules-call
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: verify_payload_rules(_payload, msg.value, _numberOfCards, TRANSFER_TYPE_ETH);
  says: the approved-sale mint runs the payload rules
  line: 317
  for:
  - what
- id: rules-def
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: function verify_payload_rules(
  says: the payload rules function
  line: 258
  for:
  - notes
- id: rules-whole
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: require(verify(_payload)
  says: the whole payload-rules body, which calls verify
  lines:
  - 258
  - 306
  for:
  - what
- id: verify-def
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: function verify(SaleSignedPayload memory info)
  says: verify takes the signed payload
  line: 334
  for:
  - notes
- id: verify-whole
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: address recovered = ecrecover(data, sigV, sigR, sigS);
  says: the whole verify body recovers an address with ecrecover and returns the comparison
  lines:
  - 334
  - 366
  for:
  - evidence-1
  - what
- id: verify-cmp
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: return recovered == _projectSigner;
  says: the recovered address is compared with the stored signer
  line: 365
  for:
  - evidence-1
  - justification
  - what
- id: window-def
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: function checkApprovedSaleIsActive()
  says: the approved-sale window check
  line: 371
  for:
  - what
- id: window-req
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: 'require(checkApprovedSaleIsActive(), "APSale: ApprovedSale is not active");'
  says: the payload rules require the window check to return true
  line: 264
  for:
  - what
- id: set-def
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: function UpdateSaleConfiguration(SaleConfiguration memory config) public onlyAllowed
  says: the configuration setter
  line: 83
  for:
  - action
  - evidence-2
  - justification
- id: set-signer
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: _projectSigner = config.signer;
  says: the setter writes the stored signer
  line: 118
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: require(token.isAllowed(msg.sender) || msg.sender == owner(),
  says: the setter guard lets the owner or an account the token allows call it
  lines:
  - 423
  - 426
  for:
  - action
  - evidence-2
- id: signer-raw
  call: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  data: '0x2f151b76'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000002580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000847d1fb2adc3d1c19b233afb7d01a631728a415000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000258000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000063876ff00000000000000000000000000000000000000000000000000000000063877e000000000000000000000000000000000000000000000000000000000063877e000000000000000000000000000000000000000000000000000000000063878c10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021fc0000000000000000000000006661bdd737ba647db01c73222584073f802ca37f00000000000000000000000000000000000000000000014542ba12a337c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e2e109f1b4eaa8915655fe8fdefc112a34acc5f0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000096b84cd0121f875175e13cc1f2679d674f9e505b000000000000000000000000a91a899ec4b66c1973ee143f50feb0d91f373e54000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000007d00000000000000000000000000000000000000000000000000000000000001f40'
  says: the sale info read at the block holds the stored signer 0x6661bdd737ba647db01c73222584073f802ca37f at its
    signer position
  for:
  - what
- id: info-def
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: function tellEverything() external view returns (SaleInfo memory)
  says: the sale info function
  line: 428
  for:
  - what
- id: info-signer
  source: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  file: contracts/ssp/sale/GRDDustSaleContract.sol
  has: _projectSigner,
  says: the sale info returns the stored signer
  line: 446
  for:
  - what
- id: signer-code
  code: '0x6661bdd737ba647db01c73222584073f802ca37f'
  is: empty
  says: the stored signer is an account with no code
  for:
  - what
- id: signer-nonce
  nonce: '0x6661bdd737ba647db01c73222584073f802ca37f'
  is: 61
  says: the stored signer has sent 61 transactions
  for:
  - what
- id: window
  call: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  fn: checkApprovedSaleIsActive()(bool)
  is: false
  says: the approved-sale window check returns false at the block
  for:
  - what
- id: owner
  call: '0x6022976072af9fa444be007110bcbe7d4b94bb57'
  fn: owner()(address)
  is: '0xd25F03bdC4727B43bf09Ace9CF25C5DEA21D1532'
  says: the owner reads 0xd25F03bdC4727B43bf09Ace9CF25C5DEA21D1532
  for:
  - notes
- id: owner-code
  code: '0xd25f03bdc4727b43bf09ace9cf25c5dea21d1532'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xd25f03bdc4727b43bf09ace9cf25c5dea21d1532'
  is: 217
  says: the owner has sent 217 transactions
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
- who: r-0x60229760, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is replaced through a setter; replace it before its account
    takes real code.; the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (GRDDustSaleContract.sol:365) returns recovered == _projectSigner; UpdateSaleConfiguration:118 sets it under onlyAllowed; no ERC-1271 fallback; window check read false."
  claims: "4d5fd97f9303caedccfb598bbf58b1e31c7eacb5d39a3db2fac253cf6726feda"
related: []
---

## What happens

The approved-sale mint compares a signed payload's recovered address with a stored signer. The stored signer is 0x6661bdd737ba647db01c73222584073f802ca37f, an account with no code that has sent 61 transactions. The approved-sale window check returns false.

## Evidence

- [The comparison](https://etherscan.io/address/0x6022976072af9fa444be007110bcbe7d4b94bb57#code) checks the recovered address against the stored signer.
- [The setter](https://etherscan.io/address/0x6022976072af9fa444be007110bcbe7d4b94bb57#code) writes the stored signer and is guarded by the owner or the token's allowed accounts.

## Reviewer notes

### Mechanism

mint-def, rules-call and rules-whole show the payload rules call verify; verify-whole and verify-cmp show it recovers an address and compares it with the stored signer; set-signer and guard show the setter that writes it and who may call; owner, owner-code and owner-nonce read the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: window shows the approved-sale window check returns false at the block; verify-whole shows the body of verify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
