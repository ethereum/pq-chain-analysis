---
id: nftkey-818449bb-fixed-signer
format: 2
title: NFTKey's minter keys cannot be replaced and must stay free of real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  name: NFTKey
  code: verified
  code_url: https://etherscan.io/address/0x818449bbc144be266463a53ca4036d9039eb1cc8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b28e6c28e820ed9beec76e54206eb56b8df132e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a replacement contract with new minters before a minter's account takes real code, or keep the minter
  accounts free of real code.
evidence_level: source
checks:
- id: mint
  source: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  file: contracts/NFTKey.sol
  line: 65
  has: function mint(NFTVoucher calldata voucher) external payable nonReentrant returns (uint256)
  says: mint is the entry point that takes the signed voucher
  for:
  - what
- id: recover
  source: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  file: contracts/NFTKey.sol
  line: 117
  has: return ECDSA.recover(digest, voucher.signature);
  says: _verifyVoucher recovers the voucher signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
- id: match
  source: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  file: contracts/NFTKey.sol
  line: 78
  has: require(minters[_verifyVoucher(voucher)], "Permission denied");
  says: the recovered address must be on the minter list
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  file: contracts/NFTKey.sol
  lines:
  - 43
  - 50
  has: minters[minterAddresses[i]] = true;
  says: the constructor sets the minter list; no function writes it afterwards
  for:
  - action
  - evidence-2
  - justification
  - what
- id: m0
  call: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  fn: minters(address)(bool)
  args:
  - '0xcf498e38e00f363aa0113e05e7cc0847801e4963'
  is: true
  says: 0xcf498e38e00f363aa0113e05e7cc0847801e4963 is a minter at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: m1
  call: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  fn: minters(address)(bool)
  args:
  - '0xdb69a4efe76d2fce8e1650571497410541c1d299'
  is: true
  says: 0xdb69a4efe76d2fce8e1650571497410541c1d299 is a minter at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: m2
  call: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  fn: minters(address)(bool)
  args:
  - '0x0e3bfb9755e60cb0bfe95447527a60509852d5d4'
  is: true
  says: 0x0e3bfb9755e60cb0bfe95447527a60509852d5d4 is a minter at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: m3
  call: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  fn: minters(address)(bool)
  args:
  - '0xcab04a9054a37719c2ed1aa8b65e963e54d4f156'
  is: true
  says: 0xcab04a9054a37719c2ed1aa8b65e963e54d4f156 is a minter at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: m4
  call: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  fn: minters(address)(bool)
  args:
  - '0x87754839852ea751ec396b001e24b52553aa7438'
  is: true
  says: 0x87754839852ea751ec396b001e24b52553aa7438 is a minter at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: c0
  code: '0xcf498e38e00f363aa0113e05e7cc0847801e4963'
  is: empty
  says: minter 0xcf498e38e00f363aa0113e05e7cc0847801e4963 has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: c1
  code: '0xdb69a4efe76d2fce8e1650571497410541c1d299'
  is: empty
  says: minter 0xdb69a4efe76d2fce8e1650571497410541c1d299 has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: c2
  code: '0x0e3bfb9755e60cb0bfe95447527a60509852d5d4'
  is: empty
  says: minter 0x0e3bfb9755e60cb0bfe95447527a60509852d5d4 has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: c3
  code: '0xcab04a9054a37719c2ed1aa8b65e963e54d4f156'
  is: empty
  says: minter 0xcab04a9054a37719c2ed1aa8b65e963e54d4f156 has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: c4
  code: '0x87754839852ea751ec396b001e24b52553aa7438'
  is: empty
  says: minter 0x87754839852ea751ec396b001e24b52553aa7438 has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: minted
  call: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x1b28e6c28e820ed9beec76e54206eb56b8df132e'
  says: token 1 exists, so mint has run
  for:
  - what
- id: owner
  call: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  fn: owner()(address)
  is: '0x1b28e6c28e820ed9beec76e54206eb56b8df132e'
  says: the owner at the block is 0x1b28e6c28e820ed9beec76e54206eb56b8df132e
  for:
  - notes
- id: owner-code
  code: '0x1b28e6c28e820ed9beec76e54206eb56b8df132e'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: ownable
  source: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 61
  - 73
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: Ownable's public setters only transfer or renounce ownership
  for:
  - notes
- id: deploy
  tx: '0xdb573bfe15fafe701eedfca29e3afa0afb99e977a9c8afaed34b7bf5c3a2c0cf'
  ok: true
  says: the deployment transaction that created this contract succeeded
  for:
  - notes
- id: who-sends
  source: '0x818449bbc144be266463a53ca4036d9039eb1cc8'
  file: 'contracts/NFTKey.sol'
  line: 79
  has: 'require(minters[msg.sender] || msg.value >= voucher.minPrice, "Insufficient funds");'
  says: 'a buyer sends the mint and pays the price in the voucher'
  for:
  - what
  - justification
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
- who: r-818449bb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NFTKey 0x818449bb: mint checks ECDSA voucher signatures from five minter EOAs fixed in the constructor
    (NFTKey.sol line 48) with no setter or upgrade; no ERC-1271 path. The author moved the row from rotate-signer-before-migrating
    to fixed-signer because the minters cannot be replaced. INFORMATIONAL PQ-17 migration notice: all five minters
    have no code at the block; token 1 exists and the contract holds 0 ETH. Refuter agreed with no objection; no
    corrections.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers ECDSA directly against five constructor-set minters with no setter and no ERC-1271 path; all five minters have no code at the block."
  claims: "ee6eb5852acb0f91d5f540a835a1345808a6c283b61e2e94dc2530d88b4296e2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "4461b974d1163616973ed430994cb080798eb915f10a390b26cf38d719b0db93"
related: []
---

## What happens

NFTKey's mint accepts a voucher only when its ECDSA signature recovers to one of five minters set at deployment. No function replaces them. If a minter's account takes real code, its vouchers fail and buyers can't make it vouch; the other four still work. Tokens have been minted.

## Evidence

- [mint](https://etherscan.io/address/0x818449bbc144be266463a53ca4036d9039eb1cc8#code) recovers the voucher signature with ECDSA and accepts only a minter address; the code never asks that account.
- [The constructor](https://etherscan.io/address/0x818449bbc144be266463a53ca4036d9039eb1cc8#code) sets the minter list once; the verified source has no function that writes it afterwards.
- Five minter addresses are on the list at the block, all accounts without code; one is [0xcf49…4963](https://etherscan.io/address/0xcf498e38e00f363aa0113e05e7cc0847801e4963).

## Reviewer notes

### Mechanism

mint (contracts/NFTKey.sol, line 65) checks the voucher's expiry and limits, then requires minters[_verifyVoucher(voucher)] on line 78, so any one minter's signature suffices. _verifyVoucher (lines 104-118) builds the EIP-712 digest and returns ECDSA.recover(digest, voucher.signature) on line 117; ECDSA.recover calls ecrecover (ECDSA.sol line 139). The minters mapping (line 25) is written only in the constructor (line 48) from minterAddresses; a search of every source file finds no other write, and the contract is not upgradeable. Neither isValidSignature selector is in the code, so a minter account with code is never asked. The deployment transaction 0xdb573bfe15fafe701eedfca29e3afa0afb99e977a9c8afaed34b7bf5c3a2c0cf sets five minters; all five are true in minters() at the block and all have no code. Token 1 exists (ownerOf(1) returns the owner), so mint has run. Under EIP-8151 the recovery returns no address for an account with real code, so that minter's signatures are refused while the other minters keep working; an EIP-7702 delegation still recovers. Minters can't make the key vouch and the contract never calls it: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a minter with code: neither isValidSignature selector is in the code, and no function that recovers has such a branch.
- Ruled out: a setter or upgrade: the minter list is written only in the constructor; the source has no other write, the contract is not a proxy and has no upgrade function (tool facts).
- Ruled out: a closed path: mint has no pause, sale flag or cap; the five minters are set and any one can sign a new voucher with expire 0.
- Ruled out: a direct path without a signature: mint always requires minters[_verifyVoucher(voucher)], whatever the caller.
- Ruled out: a second signature path: mint is the only function in the source that recovers a signature, and it recovers once.
- Ruled out: a signature another party already relies on: the voucher is checked in the same call that mints, and no earlier party acts on it.
- Ruled out: the address is not in use: token 1 exists at the block (ownerOf(1) returns the owner), so mint has run.
- Ruled out: the owner cannot change the minter list: the owner is an EOA and Ownable's functions only change the owner; NFTKey.sol has no onlyOwner function.
- Ruled out: The dossier has no study leads for this row (added in review): no 90-day call count or recovery history was read; the header's 0 transactions in 90 days is the old row's count.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
