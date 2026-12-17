---
id: swmint-4ed3068c-rotate-signer-before-migrating
format: 2
title: Stored signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner can replace the stored signer with setSigner before its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  name: SWMint
  code: verified
  code_url: https://etherscan.io/address/0x4ed3068c8d319f1227690d89890318a24aec4c62#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf34f2dd6fa5f52ebd9bfa7e7fa57498ad9f209c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSigner to replace the signer before the signer's account takes real code.
evidence_level: source
checks:
- id: name-line
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: contract SWMint is ReentrancyGuard, Ownable {
  says: the contract declaration
  line: 12
  for:
  - name
- id: decl-signer
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: address public signer;
  says: the signer is a stored address
  line: 20
  for:
  - justification
  - what
- id: hdr-verify
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: function _verify(
  says: the signature check function
  line: 96
  for:
  - evidence-1
  - what
- id: cmp-verify
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: .recover(_signature) == _signer;
  says: the address recovered from the signature is compared with the signer passed in
  line: 101
  for:
  - evidence-1
  - what
- id: whole-verify
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: return keccak256(_encoded).toEthSignedMessageHash().recover(_signature) == _signer;
  says: the whole function body is one recovery and comparison
  lines:
  - 96
  - 102
  for:
  - what
- id: hdr-mint
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: function mint(
  says: a signed entry
  line: 104
  for:
  - what
- id: use-mint
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: require(_verify(_encoded, _signature, signer), "invalid signature");
  says: mint passes the stored signer to _verify
  line: 117
  for:
  - what
- id: hdr-claim
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: function claim(
  says: a signed entry
  line: 148
  for:
  - what
- id: use-claim
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: require(_verify(_encoded, _signature, signer), "invalid signature");
  says: claim passes the stored signer to _verify
  line: 158
  for:
  - what
- id: hdr-setsigner
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner is an onlyOwner function
  line: 68
  for:
  - action
  - evidence-2
  - justification
- id: set-write
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: signer = _signer;
  says: setSigner assigns the stored signer
  line: 69
  for:
  - action
  - evidence-2
  - justification
- id: decl-mint-flag
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: bool public MINT_ENABLED = false;
  says: the mint flag declaration
  line: 26
  for:
  - what
- id: decl-claim-flag
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: bool public CLAIM_ENABLED = false;
  says: the claim flag declaration
  line: 27
  for:
  - what
- id: guard-mint
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: require(MINT_ENABLED, "mint is not open");
  says: mint requires the flag
  line: 106
  for:
  - what
- id: guard-claim
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  has: require(CLAIM_ENABLED, "claim is not open");
  says: claim requires the flag
  line: 150
  for:
  - what
- id: mint-flag-read
  call: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  fn: MINT_ENABLED()(bool)
  is: false
  says: the mint flag reads false
  for:
  - what
- id: claim-flag-read
  call: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  fn: CLAIM_ENABLED()(bool)
  is: true
  says: the claim flag reads true
  for:
  - what
- id: signer-read
  call: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  fn: signer()(address)
  is: '0x527592377a9f68906b180e6d2d3716dec7a57263'
  says: the stored signer
  for:
  - what
- id: signer-code
  code: '0x527592377a9f68906b180e6d2d3716dec7a57263'
  is: empty
  says: the stored signer's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x527592377a9f68906b180e6d2d3716dec7a57263'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: owner-read
  call: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  fn: owner()(address)
  is: '0xf34f2dd6fa5f52ebd9bfa7e7fa57498ad9f209c9'
  says: the owner
  for:
  - action
  - justification
- id: owner-code
  code: '0xf34f2dd6fa5f52ebd9bfa7e7fa57498ad9f209c9'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - justification
- id: no1271
  selector: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: guard-bale
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  line: 160
  has: require(baleNFT.totalSupply() + amountBales <= BALE_SUPPLY, "all bales have been claimed");
  says: claim compares a supply with BALE_SUPPLY
  for:
  - notes
- id: guard-trunk
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  line: 162
  has: require(trunkNFT.totalSupply() + amountTrunks <= TRUNK_CLAIM_SUPPLY, "all trunks have been claimed");
  says: claim compares a supply with TRUNK_CLAIM_SUPPLY
  for:
  - notes
- id: hdr-getsupply
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  line: 92
  has: function getSupply() public view returns (uint256, uint256) {
  says: the supply getter
  for:
  - notes
- id: getsupply-body
  source: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  file: contracts/SWMint.sol
  line: 93
  has: return (baleNFT.totalSupply(), trunkNFT.totalSupply());
  says: the two totals it returns
  for:
  - notes
- id: bale-cap
  call: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  fn: BALE_SUPPLY()(uint256)
  is: 100
  says: BALE_SUPPLY reads 100
  for:
  - notes
- id: trunk-cap
  call: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  fn: TRUNK_CLAIM_SUPPLY()(uint256)
  is: 3100
  says: TRUNK_CLAIM_SUPPLY reads 3100
  for:
  - notes
- id: supply-read
  call: '0x4ed3068c8d319f1227690d89890318a24aec4c62'
  fn: getSupply()(uint256,uint256)
  is:
  - 93
  - 1777
  says: getSupply returns 93 and 1777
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
- who: r-0x4ed3068c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The owner can replace the stored signer with setSigner before its account
    takes real code. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim is backed: _verify is one recovery vs the passed signer, no 1271 selector, signer has no code and nonce 0, flags read, setSigner onlyOwner with owner read."
  claims: "7a40ccabb71affb6637bf8f04de565f92eadae6d1638d840659ea0e5c1339c69"
related: []
---

## What happens

claim and mint pass the stored signer to _verify. _verify compares the recovered address with it and makes no ERC-1271 call. The signer is an address with no code that has sent no transaction. CLAIM_ENABLED reads true; MINT_ENABLED reads false.

## Evidence

- [_verify](https://etherscan.io/address/0x4ed3068c8d319f1227690d89890318a24aec4c62#code) compares the address recovered from the signature with the signer it is given.
- [setSigner](https://etherscan.io/address/0x4ed3068c8d319f1227690d89890318a24aec4c62#code) is an onlyOwner function that assigns the stored signer.

## Reviewer notes

### Mechanism

use-mint and use-claim pass the stored signer (decl-signer) to _verify; cmp-verify compares the recovered address with it; hdr-setsigner and set-write show setSigner assigns it under onlyOwner (owner-read); no1271 shows no ERC-1271 selector in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause or flag on the claim path: guard-claim and claim-flag-read read the flag true; mint is behind guard-mint, which reads false (mint-flag-read).
- Ruled out: claim's supply guards: guard-bale and guard-trunk compare getsupply-body's totals plus the amounts with the caps; bale-cap, trunk-cap and supply-read read 100, 3100, and 93 and 1777.

### Questions

- claim also depends on values the caller supplies (wallet, token ids, amounts, the per-token claimed mapping); none of these were read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
