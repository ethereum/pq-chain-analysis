---
id: pepe-9a91bac4-rotate-signer-before-migrating
format: 2
title: Pepe NFT signed mints stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code; it can pass ownership to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  name: Pepe
  code: verified
  code_url: https://etherscan.io/address/0x9a91bac44ecffce274478eca86650e5e08643ab2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pass ownership to a key that stays without real code, with transferPepeship, before the owner's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  line: 159
  has: if(pepepepepepepepe.toEthSignedMessageHash().recover(pe)
  says: pepeP recovers the signer of the hash of the caller and its limit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  line: 161
  has: '!= pepe())'
  says: the recovered address must equal pepe(), the owner
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  line: 158
  has: keccak256(abi.encodePacked(msg.sender, e))
  says: the signed message is the caller and its mint limit e
  for:
  - notes
- id: getter
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Ownable.sol
  lines:
  - 42
  - 43
  has: return _pepe;
  says: pepe() returns the stored owner
  for:
  - what
- id: rotate
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Ownable.sol
  lines:
  - 68
  - 70
  has: function transferPepeship(address newpepe) public virtual onlyPepe {
  says: the owner can hand ownership to another address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  fn: pepe()(address)
  is: '0xbd33bc15828864194337e04cdd3f4174b4123bf0'
  says: the owner whose key signs mints
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xbd33bc15828864194337e04cdd3f4174b4123bf0'
  is: empty
  says: the owner holds no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xbd33bc15828864194337e04cdd3f4174b4123bf0'
  is: 12
  says: the owner has sent 12 transactions
  for:
  - notes
- id: flag
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  line: 146
  has: if(!pepe_P)
  says: the signed mint reverts unless pepe_P is true
  for:
  - what
- id: flagon
  call: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  fn: pepe_P()(bool)
  is: true
  says: the signed mint is on
  for:
  - what
- id: setflag
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  lines:
  - 140
  - 141
  has: function setPepeP(bool _pepe_P) public onlyPepe {
  says: the owner sets the signed-mint flag
  for:
  - what
- id: cap
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  line: 165
  has: '> PEPE) _revert(PPEPe.selector);'
  says: a mint may not take the total past PEPE
  for:
  - what
- id: capconst
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  line: 312
  has: uint256 private constant PEPE = 4269;
  says: the cap is 4,269 tokens
  for:
  - what
- id: supply
  call: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  fn: totalSupply()(uint256)
  is: 388
  says: 388 tokens exist
  for:
  - what
- id: pubguard
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  lines:
  - 98
  - 103
  has: function pepepepepepe(uint256 amount) external payable {
  says: the public mint reverts unless PEPe equals pEpe
  for:
  - what
- id: pubconst
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  line: 122
  has: uint256 private constant pEpe = 2;
  says: the public mint is on when PEPe is 2
  for:
  - what
- id: pubon
  call: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  fn: PEPe()(uint256)
  is: 2
  says: the public mint is on
  for:
  - what
- id: publimit
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  line: 117
  has: amount > PEpe) _revert(PPEpe.selector);
  says: the public mint limits each address to PEpe mints
  for:
  - what
- id: publimitval
  call: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  fn: PEpe()(uint256)
  is: 11
  says: the public limit is 11 per address
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: pepetoken
  call: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  is: 0
  says: the contract holds none of the PEPE token it accepts
  for:
  - notes
- id: erc1155
  call: '0xab0f76ec11aa7a67c53d4fdafec383eb10fd3ca8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  - '0'
  is: 1
  says: the contract holds 1 unit of id 0 of this ERC-1155 contract
  for:
  - notes
- id: sweepeth
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  line: 282
  has: function PEPEPE() public onlyPepe {
  says: the owner can withdraw the contract's ETH
  for:
  - notes
- id: sweepgold
  source: '0x9a91bac44ecffce274478eca86650e5e08643ab2'
  file: src/Pepe.sol
  lines:
  - 296
  - 298
  has: DIGITAL_GOLD.transfer(msg.sender, megold);
  says: the owner can withdraw the contract's PEPE tokens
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
- who: r-9a91bac4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; signed mint lifts the 11-per-address public cap, so not PQ-19; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pepeP (Pepe.sol 146-161) needs pepe_P (true) and an ECDSA signature equal to pepe(), a codeless owner; transferPepeship rotates it; 388 of 4,269 minted, so the path is live"
  claims: "90c62ff0e31ce442a19de132f8dc48441c92ea9b20d50a832afcf7cac44e5524"
related: []
---

## What happens

Signed mints need an ECDSA signature by the owner's key over the buyer and its limit. The signed mint is on and 388 of 4,269 tokens exist; the owner can switch it off. If the owner's account takes real code, signed mints stop; the public mint, 11 per address, stays open.

## Evidence

- [pepeP](https://etherscan.io/address/0x9a91bac44ecffce274478eca86650e5e08643ab2#code) recovers the signature with ECDSA and compares it with the owner; it has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xbd33bc15828864194337e04cdd3f4174b4123bf0) holds no code; it can hand ownership on with transferPepeship.

## Reviewer notes

### Mechanism

pepeP (Pepe.sol lines 144-169) reverts unless pepe_P is true (line 146), hashes the caller and its limit e (line 158), recovers the signature with OpenZeppelin ECDSA after the eth-signed prefix (line 159) and requires the result to equal pepe(), the owner (line 161, Ownable.sol line 42). It then checks the 4,269 cap (lines 165, 312), the caller's mint count against e and the price, and mints. setPepeP (line 140) is owner-only. transferPepeship (Ownable.sol line 68) lets the owner hand ownership, and so the signing role, to another address. At the block pepe_P is true, the public mint flag PEPe is 2 (on), the per-address public limit PEpe is 11, totalSupply is 388 and the owner is an address with no code and nonce 12.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: pepeP compares only the ECDSA result with pepe() (lines 159-161).
- Ruled out: a closed path: pepe_P is true at the block and 388 tokens exist against a 4,269 cap.
- Ruled out: a key with code: the owner holds no code at the block.
- Ruled out: holdings: the contract holds 0 ETH and 0 of the PEPE token it accepts; the owner can sweep both with PEPEPE (line 282) and gibGold (line 296). It holds 1 unit of id 0 of ERC-1155 contract 0xab0f76ec11aa7a67c53d4fdafec383eb10fd3ca8.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
