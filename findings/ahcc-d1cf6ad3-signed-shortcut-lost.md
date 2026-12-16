---
id: ahcc-d1cf6ad3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A token owner loses permit only by moving its account to real code; its direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a'
  name: AHCC
  code: verified
  code_url: https://etherscan.io/address/0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4b38ea2567944e4167940f4be4d879a0cec70581'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a'
  file: contracts/AshHoleCigarClubNFTv2.sol
  line: 74
  has: contract AHCC is ERC721A
  says: the contract is named AHCC
  for:
  - name
- id: permit-fn
  source: '0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a'
  file: contracts/AshHoleCigarClubNFTv2.sol
  lines:
  - 451
  - 474
  has: function permit(address spender, uint256 tokenId, uint256 deadline, bytes calldata signature) external {
  says: 'the whole permit function: it recovers with ECDSA and compares to the owner or an approved-for-all operator'
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a'
  file: contracts/AshHoleCigarClubNFTv2.sol
  line: 468
  has: address recovered = ECDSA.recover(digest, signature);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a'
  file: contracts/AshHoleCigarClubNFTv2.sol
  line: 469
  has: if (recovered != owner && !isApprovedForAll(owner, recovered)) revert PermitInvalidSig();
  says: permit reverts unless the recovered address is the owner or approved for all by the owner
  for:
  - notes
- id: approve
  source: '0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a'
  file: erc721a/contracts/ERC721A.sol
  lines:
  - 475
  - 477
  has: function approve(address to, uint256 tokenId) public payable virtual override {
  says: approve sets an approval with no signature
  for:
  - justification
  - what
- id: no-1271
  selector: '0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - notes
- id: supply
  call: '0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a'
  fn: totalSupply()(uint256)
  is: '251'
  says: 251 tokens exist at the block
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
- who: r-0xd1cf6ad3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A token owner loses permit only by moving its account to real code; its
    direct approve call still works.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (lines 451-474) has no pause or sale guard, only a deadline; line 468-469 recover with ECDSA and require owner or approved-for-all; ERC721A approve (475-477) is the direct path; no isValidSignature."
  claims: "7be62c2fb4df7ab0800ce095b2feaf9bd178e89c384e1bc6ec88b2d2364c016b"
related: []
---

## What happens

The permit function recovers a signature with ECDSA and requires the recovered address to be the token's owner or an operator the owner approved for all. An owner whose account takes real code can no longer sign for it. The owner's direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0xd1cf6ad39c984b54f142b3a2cd101fe519c4fd6a#code) recovers the signer with ECDSA and compares it to the token owner.

## Reviewer notes

### Mechanism

permit-fn reads the whole permit function; recover shows the ECDSA recovery and compare; approve shows the direct call. supply shows tokens exist at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the permit-fn check covers the whole function and the selector checks find no isValidSignature in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
