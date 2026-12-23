---
id: swap-44abaca5-fixed-signer
format: 2
title: NFT Lootbox swaps stop if the house key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the house account takes real code; its key is fixed, so the team must deploy a new
  contract first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44abaca589a3c90342f4dce6556b592f59aed773'
  name: SWAP
  project: nftlootbox
  code: verified
  code_url: https://etherscan.io/address/0x44abaca589a3c90342f4dce6556b592f59aed773#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a swap contract whose signer can be replaced, and move users to it, before moving the house account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x44abaca589a3c90342f4dce6556b592f59aed773'
  file: SWAP.sol
  lines:
  - 36
  - 38
  has: address signer = ecrecover(hash, v, r, s);
  says: swapWithHouse recovers the signer with ecrecover and requires it to equal authAddress
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x44abaca589a3c90342f4dce6556b592f59aed773'
  file: SWAP.sol
  lines:
  - 15
  - 18
  has: authAddress = _houseAddress;
  says: authAddress is written in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: caller
  source: '0x44abaca589a3c90342f4dce6556b592f59aed773'
  file: SWAP.sol
  line: 32
  has: function swapWithHouse(uint256 sigId, uint256[] memory idArr, uint256[] memory quantArr, uint256 prizeID,
    uint8 v, bytes32 r, bytes32 s ) public {
  says: 'swapWithHouse is public with no caller check: the user sends it'
  for:
  - what
- id: burn
  source: '0x44abaca589a3c90342f4dce6556b592f59aed773'
  file: SWAP.sol
  lines:
  - 42
  - 45
  has: NFTInstance.burnBatch(idArr, quantArr);
  says: the caller's cards are pulled into the contract and burned
  for:
  - what
  - whose
- id: prize
  source: '0x44abaca589a3c90342f4dce6556b592f59aed773'
  file: SWAP.sol
  line: 48
  has: NFTInstance.safeTransferFrom(authAddress, _msgSender(), prizeID, 1, "");
  says: the prize comes from the house's own balance
  for:
  - what
  - whose
- id: signer
  call: '0x44abaca589a3c90342f4dce6556b592f59aed773'
  fn: authAddress()(address)
  is: '0x0633e36952d2f85675a340984baa532949793c7d'
  says: the house key the contract trusts
  for:
  - evidence-2
- id: house-eoa
  code: '0x0633e36952d2f85675a340984baa532949793c7d'
  is: empty
  says: the house account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: nft
  storage: '0x44abaca589a3c90342f4dce6556b592f59aed773'
  slot: '0x2'
  is: '0x0000000000000000000000009f75a77966ade660782f73f822c836c32be6784a'
  says: the NFT contract this swap uses
  for:
  - project
- id: approval
  call: '0x9f75a77966ade660782f73f822c836c32be6784a'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x0633e36952d2f85675a340984baa532949793c7d'
  - '0x44abaca589a3c90342f4dce6556b592f59aed773'
  is: 'true'
  says: the house still lets this contract move its prizes
  for:
  - evidence-2
- id: nft-owner
  call: '0x9f75a77966ade660782f73f822c836c32be6784a'
  fn: owner()(address)
  is: '0x0633e36952d2f85675a340984baa532949793c7d'
  says: 'the house key also owns the NFT contract: the team holds it'
  for:
  - action
- id: team
  call: '0x9f75a77966ade660782f73f822c836c32be6784a'
  fn: uri(uint256)(string)
  args:
  - '1'
  is: https://app.nftlootbox.com/api/card/{id}
  says: the NFT contract this swap uses names NFT Lootbox's site
  for:
  - project
- id: live
  call: '0x44abaca589a3c90342f4dce6556b592f59aed773'
  data: '0x906ba379000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: 'a swap with a wrong signature reaches the house-key check and is refused: the path is open'
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44abaca5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTLootBox SWAP: swapWithHouse accepts a swap only when the signature recovers to authAddress, the
    house key set in the constructor with no setter (SWAP.sol line 16; no ERC-1271); users send the swap and cannot
    make the house key vouch, and a refused swap costs them nothing because their cards are burned after the check;
    the house, a live account without code, still approves the contract. PQ-17 INFORMATIONAL with unfixed: third-party
    under the owner''s PQ-17 ruling of 2026-12-19. Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. NFTLootBox SWAP: swapWithHouse accepts a swap only when the signature recovers to authAddress, the house key set in the constructor with no setter (SWAP.sol line 16; no ERC-1271); users send the swap and cannot make the house key vouch, and a refused swap costs them nothing because their cards are burned after the check; the house, a live account without code, still approves the contract. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Refuter agrees; no corrections."
  claims: "df98a1e2b460e18e554f008e207afcc53e2268a80e7af5ce660f1565ae01e940"
related: []
---

## What happens

Users burn NFT Lootbox cards for a prize from the house when they submit a signature that ECDSA recovers to the house key, fixed at deployment. If that account takes real code, swaps fail; users send the call, so they cannot make the house vouch.

## Evidence

- [swapWithHouse](https://etherscan.io/address/0x44abaca589a3c90342f4dce6556b592f59aed773#code) recovers the signer with ecrecover and requires it to equal authAddress.
- [authAddress](https://etherscan.io/address/0x44abaca589a3c90342f4dce6556b592f59aed773#code) is set only in the constructor; the house account still has no code and still approves the contract.

## Reviewer notes

### Mechanism

swapWithHouse (SWAP.sol, lines 32-49) is public and has no caller check: any user calls it. It hashes (sigId, idArr, quantArr, prizeID), recovers the signer with ecrecover (line 37) and requires it to equal authAddress (line 38). It then pulls the caller's cards into the contract (line 42), burns them (line 45), and sends prize prizeID from authAddress to the caller (line 48), which needs the house's ERC-1155 approval of this contract (true at the block). authAddress is written only in the constructor (line 16); the contract has no setter, no owner and no proxy. The house address 0x0633e369... has no code at the block and is also owner() of the NFT contract 0x9f75a779..., whose uri names app.nftlootbox.com. If the house account takes real code, ecrecover returns nothing under EIP-8151 and every swap reverts with Invalid signature; under the amended text only the house's own code can vouch, and the user who sends the call cannot make it do so. An EIP-7702 delegation keeps recovering.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for the house: SWAP.sol has only swapWithHouse, the ERC-1155 receiver hooks and supportsInterface (lines 32-78).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin with all gas (line 37), so nothing fails under EIP-8151 unless the house migrates.
- Ruled out: a closed path: the house still approves this contract on the NFT contract, and a call with a wrong signature reaches the signature check and reverts with Invalid signature.
- Ruled out: activity: the dossier has no use data; how often swaps are called at the block is not established.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
