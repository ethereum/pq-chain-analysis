---
id: primordiakey-876338f9-rotate-signer-before-migrating
format: 2
title: Paused Primordia Key mint needs a new signer before its key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the signer's account takes real code; an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x876338f9e5643a44487d411ef464db17915b5a86'
  name: PrimordiaKey
  code: verified
  code_url: https://etherscan.io/address/0x876338f9e5643a44487d411ef464db17915b5a86#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98229a914d556728f9350d5a2401b0f8192456ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with setSigner before that key's account takes real code, or keep the mint paused.
evidence_level: source
checks:
- id: ecdsa
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  line: 259
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, signature_);
  says: the mint request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  line: 260
  has: require(recoveredSigner == signer, "Unauthorized mint request");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: wlmatch
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  lines:
  - 270
  - 273
  has: recoveredSigner == signer
  says: whitelist mints check the same stored signer
  for:
  - what
- id: soulbound
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  line: 234
  has: require(from_ == address(0) || to_ == address(0), "Soul bound token");
  says: 'keys move only on mint or burn: they are soulbound'
  for:
  - what
- id: paper
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  lines:
  - 131
  - 137
  has: require(_isPaperMinter(), "Only callable from paper");
  says: paperMint mints without a signature for the paper minters
  for:
  - what
- id: paperaddr
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  lines:
  - 207
  - 211
  has: msg.sender == 0xD98eA98A4aCC0eAcF180c75600e365867D13b51c
  says: the paper minters are three addresses fixed in the code
  for:
  - what
- id: paused
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - action
  - evidence-2
  - what
- id: pausedmint
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  fn: paperMint(address,uint256)()
  args:
  - '0xd447B0221b29aBb7f61cD4D6Ce15909dc7E6239b'
  - 1
  from: '0xd447B0221b29aBb7f61cD4D6Ce15909dc7E6239b'
  reverts_with: 'Pausable: paused'
  says: a mint attempt by a paper minter reverts because the contract is paused
  for:
  - what
- id: supply
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 1
  says: one key has been minted
  for:
  - what
- id: maxsupply
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  fn: maxSupply()(uint256)
  is: 8088
  says: the supply cap is 8,088 keys
  for:
  - what
- id: setmax
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: SupplyUpgradable.sol
  line: 23
  has: function setMaxSupply(uint256 maxSupply_) external onlyAdmin {
  says: an admin can change the supply cap
  for:
  - notes
- id: unpause
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  lines:
  - 151
  - 153
  has: function unpause() external onlyAdmin { _unpause();
  says: an admin can unpause the mint
  for:
  - evidence-2
  - what
- id: unpausecall
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  data: '0x3f4ba83a'
  from: '0x98229a914d556728f9350d5a2401b0f8192456ba'
  is: 0x
  says: unpause() called by the owner succeeds at the block
  for:
  - what
- id: notadmin
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  data: '0x3f4ba83a'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Not an admin
  says: unpause() from a non-admin reverts with Not an admin
  for:
  - notes
- id: setsigner
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  lines:
  - 139
  - 141
  has: function setSigner(address signer_) external onlyAdmin { signer = signer_;
  says: setSigner lets an admin replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsignercall
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x98229a914d556728f9350d5a2401b0f8192456ba'
  is: 0x
  says: setSigner called by the owner succeeds at the block
  for:
  - action
  - justification
  - what
- id: isadmin
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  fn: isAdmin(address)(bool)
  args:
  - '0x98229a914d556728f9350d5a2401b0f8192456ba'
  is: true
  says: the owner is an admin
  for:
  - what
- id: owner
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  fn: owner()(address)
  is: '0x98229a914d556728f9350d5a2401b0f8192456ba'
  says: the owner at the block
  for:
  - what
- id: ownercode
  code: '0x98229a914d556728f9350d5a2401b0f8192456ba'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x98229a914d556728f9350d5a2401b0f8192456ba'
  is: 45
  says: the owner has sent 45 transactions
  for:
  - notes
- id: signer
  call: '0x876338f9e5643a44487d411ef464db17915b5a86'
  fn: signer()(address)
  is: '0x8d19e591a701fe26977f0723504ea70dd0ee2d70'
  says: the stored mint signer at the block
  for:
  - notes
- id: signercode
  code: '0x8d19e591a701fe26977f0723504ea70dd0ee2d70'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
- id: onlyeoa
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  lines:
  - 103
  - 115
  has: onlyAuthorizedMint(request_, signature_) whenNotPaused
  says: signed mints run the signature check and whenNotPaused
  for:
  - notes
- id: insupply
  source: '0x876338f9e5643a44487d411ef464db17915b5a86'
  file: contracts/PrimordiaKey.sol
  lines:
  - 186
  - 193
  has: internal onlyInSupply(amount_) { _handlePayment(price_);
  says: each signed mint checks the cap and takes the signed price
  for:
  - notes
- id: no1271
  selector: '0x876338f9e5643a44487d411ef464db17915b5a86'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature call
  for:
  - justification
  - what
- id: allgas
  bytecode: '0x876338f9e5643a44487d411ef464db17915b5a86'
  has: 6020604051602081039080840390855afa
  says: the recovery STATICCALL is given all remaining gas (GAS opcode)
  for:
  - notes
- id: proxythen
  call: '0x143fc65c6fd89d738e7a6c15ab0db58ff4724b8c'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x0b4dccabf3c011b168574c70d395d6133a14ddc2'
  at: 17895478
  is: '0x876338f9e5643a44487d411ef464db17915b5a86'
  says: the proxy ran this code at block 17,895,478
  for:
  - notes
- id: proxynow
  call: '0x143fc65c6fd89d738e7a6c15ab0db58ff4724b8c'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x0b4dccabf3c011b168574c70d395d6133a14ddc2'
  is: '0xc91736585bf0869ba685452cf5cbe7b7f5091b3e'
  says: the proxy runs other code at the block
  for:
  - notes
- id: init
  storage: '0x876338f9e5643a44487d411ef464db17915b5a86'
  slot: 0
  is: 1
  says: this address was initialized on its own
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
- who: r-876338f9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: initialized on its own with the real signer, dormant while paused, and the live owner
    can unpause and replace the signer (LESSONS.md 2026-12-11); PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed mints require ECDSA recover == stored signer (PrimordiaKey.sol:259-260, 270-273); paused() true and paperMint reverts; owner admin's unpause and setSigner calls succeed."
  claims: "aa4a5e23392475bb74a552fa777cf3931fff0af0b8ff22df04dbadfeb9b90c91"
related: []
---

## What happens

It mints a soulbound key on a request signed by one stored ECDSA key; three fixed paper addresses mint without one. It is dormant: paused, 1 of 8,088 keys minted; an admin, the owner among them, can unpause it and swap the key. Signed mints fail once that key's account takes real code.

## Evidence

- [onlyAuthorizedMint](https://etherscan.io/address/0x876338f9e5643a44487d411ef464db17915b5a86#code) recovers the request's signer with ECDSA and requires the stored signer.
- [setSigner and unpause](https://etherscan.io/address/0x876338f9e5643a44487d411ef464db17915b5a86#code) are admin functions; the contract is paused at this block.

## Reviewer notes

### Mechanism

The four signed mints run onlyAuthorizedMint or onlyAuthorizedWhitelistMint, which recover the EIP-712 request's signer with ECDSAUpgradeable.recover and require it to equal the stored signer (lines 253-276). Each mint also runs onlyEOA and whenNotPaused, a holder, stake or whitelist check, and onlyInSupply with payment of the signed price (lines 75-129, 186-220). At the block paused() is true and a paperMint attempt reverts with Pausable: paused. totalSupply(1) is 1 of a maxSupply of 8,088, a cap setMaxSupply (onlyAdmin) can change. unpause and setSigner are onlyAdmin; the owner is an admin and both calls from it succeed, while another caller gets Not an admin. The owner and the signer are accounts without code; the owner has sent 45 transactions. paperMint mints without a signature for three fixed addresses (lines 131-137, 207-211).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a removal as a retired implementation: proxy 0x0b4dccabf3c011b168574c70d395d6133a14ddc2 ran this code until block 17,895,478 and runs 0xc91736585bf0869ba685452cf5cbe7b7f5091b3e at the block, but this address holds its own initialized state with a signer, and its admin can unpause it, so it is a dormant notice here; the proxy has its own row.
- Ruled out: an ERC-1271 path for a signer with real code: the selector of isValidSignature(bytes32,bytes) is absent.
- Ruled out: a fixed gas amount: the recovery's STATICCALL takes all remaining gas (GAS before STATICCALL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
