---
id: crvusdautomator-8a712205-rotate-signer-before-migrating
format: 2
title: Automator stops minting products if a maker account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Dormant at the block: totalSupply is 0, so mintProducts reverts; the owner can enable vaults and
  maker keys.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  name: CrvUSDAutomator
  code: verified
  code_url: https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404#code
  copies: 4
  family: 575c76393a4e19b19bc937f01b9bcfdb
  upgradeable: 'no'
  admin: '0xcc19e60c86c396929e76a6a488848c9596de22bd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Enable a replacement maker key and disable the old one with enableMakers and disableMakers before that maker's
  account takes real code.
evidence_level: source
checks:
- id: digest
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  line: 168
  has: signatures = signatures ^ keccak256(abi.encodePacked(products[i].mintParams.maker, products[i].mintParams.makerSignature));
  says: the signed digest is the XOR of each product's maker and maker signature hashes
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  lines:
  - 171
  - 172
  has: '(address signer, ) = signatures.toEthSignedMessageHash().tryRecover(signature); require(makers[signer],
    "Automator: invalid maker");'
  says: the batch signature is recovered with ECDSA and the recovered address must be an enabled maker
  for:
  - evidence-1
  - justification
  - what
- id: vault
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  line: 160
  has: 'require(vaults[products[i].vault], "Automator: invalid vault");'
  says: every product's vault must be owner-enabled
  for:
  - what
- id: mintcall
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  lines:
  - 161
  - 165
  has: IVault(products[i].vault).mint(
  says: mintProducts calls mint on each product's vault
  for:
  - what
- id: ozzero
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: a recovery that returns nothing gives the zero address in OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: makers0
  call: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  fn: makers(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not an enabled maker at the block
  for:
  - what
- id: setter
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  lines:
  - 246
  - 251
  has: function enableMakers(address[] calldata makers_) external onlyOwner
  says: enableMakers is owner-only
  for:
  - action
  - justification
  - what
- id: settrue
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  line: 248
  has: makers[makers_[i]] = true;
  says: enableMakers adds a maker key
  for:
  - action
  - what
- id: unsetter
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  lines:
  - 253
  - 258
  has: function disableMakers(address[] calldata makers_) external onlyOwner
  says: disableMakers is owner-only
  for:
  - action
  - what
- id: setfalse
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  line: 255
  has: makers[makers_[i]] = false;
  says: disableMakers removes a maker key
  for:
  - action
  - what
- id: onlyowner
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner passes the onlyOwner check
  for:
  - action
  - what
- id: owner
  call: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  fn: owner()(address)
  is: '0xcc19e60c86c396929e76a6a488848c9596de22bd'
  says: the owner at the block is 0xCc19...22bd
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xcc19e60c86c396929e76a6a488848c9596de22bd'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: ownernonce
  nonce: '0xcc19e60c86c396929e76a6a488848c9596de22bd'
  is: 2593
  says: the owner has sent 2,593 transactions
  for:
  - notes
- id: supply
  call: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  fn: totalSupply()(uint256)
  is: 0
  says: the automator has no shares outstanding at the block
  for:
  - evidence-3
  - justification
  - what
- id: collateral
  call: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  fn: totalCollateral()(uint256)
  is: 0
  says: totalCollateral is zero at the block
  for:
  - notes
- id: crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  is: 0
  says: the automator holds no crvUSD at the block
  for:
  - evidence-3
- id: scrvusd
  call: '0x0655977feb2f289a4ab78af67bab0d17aab84367'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  is: 0
  says: the automator holds no scrvUSD at the block
  for:
  - evidence-3
- id: no1271a
  selector: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no1271b
  selector: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: divzero
  call: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  data: '0x1149ac030000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e82ed51b2b3964a6779171ee6589b1b2f5b5ebb77c1555626205d4619cb8df271a3f5c43f6b0ea3c76d852252d8a19539aa3ca2cb9fb66af3ac4dee7e846b4321c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x8a712205fd82df0a5d3ec42be8150d0f127b3404':
      stateDiff:
        '0x97de1e47b72f3681cfabddddef3e13a8b59ce5dd6ae1a2ee4cb8c1c9f590855c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4e487b71'
  says: with a maker enabled by state override and a valid batch signature, mintProducts still reverts division
    by zero at the block
  for:
  - evidence-3
  - justification
  - what
- id: depositopen
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  line: 108
  has: function deposit(uint256 amount) external nonReentrant
  says: anyone can call deposit to create shares
  for:
  - notes
- id: creation
  tx: '0x4792a5ba6b0ea1a421ca61f96f94f0db025cbc21254aac0bdf0217c225079e22'
  ok: true
  says: the owner's contract-creation transaction succeeded at block 21,462,602
  for:
  - notes
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  is: 0
  says: the automator holds no ETH at the block
  for:
  - notes
- id: divzero-src
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  line: 173
  has: totalPendingRedemptions * totalCollateral / totalSupply()
  says: mintProducts divides by totalSupply at line 173, which reverts when totalSupply is zero
  for:
  - what
- id: deposit-open
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  line: 108
  has: function deposit(uint256 amount) external nonReentrant
  says: deposit is open to any caller and creates shares
  for:
  - evidence-3
  - what
- id: no1271
  selector: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - notes
- id: no1271-legacy
  selector: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - notes
- id: enable-src
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  lines:
  - 246
  - 251
  has: function enableMakers(address[] calldata makers_) external onlyOwner
  says: enableMakers is owner-only and adds maker keys
  for:
  - evidence-2
- id: disable-src
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  lines:
  - 253
  - 258
  has: function disableMakers(address[] calldata makers_) external onlyOwner
  says: disableMakers is owner-only and removes maker keys
  for:
  - evidence-2
- id: enable-vaults
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: contracts/vaults/CrvUSDAutomator.sol
  lines:
  - 230
  - 236
  has: function enableVaults(address[] calldata vaults_) external onlyOwner
  says: enableVaults is owner-only and enables product vaults
  for:
  - what
- id: onlyowner-src
  source: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner passes the onlyOwner check
  for:
  - evidence-2
- id: owner-code
  code: '0xcc19e60c86c396929e76a6a488848c9596de22bd'
  is: delegation
  bytes: 23
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xcc19e60c86c396929e76a6a488848c9596de22bd'
  is: 2593
  says: the owner has nonce 2593 at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-enable
  call: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  data: '0x7222d0b200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xcc19e60c86c396929e76a6a488848c9596de22bd'
  is: 0x
  says: an enableMakers call from the owner succeeds at the block
  for:
  - notes
- id: owner-disable
  call: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  data: '0xd8d462f900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xcc19e60c86c396929e76a6a488848c9596de22bd'
  is: 0x
  says: a disableMakers call from the owner succeeds at the block
  for:
  - notes
- id: nonowner-enable
  call: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  data: '0x7222d0b200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call to enableMakers reverts with the Ownable reason
  for:
  - notes
- id: code
  code: '0x8a712205fd82df0a5d3ec42be8150d0f127b3404'
  is: contract
  bytes: 14471
  says: the address runs a 14,471-byte contract, not a proxy or clone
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
- who: r-8a712205, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: minting is dormant at the block, not live: totalSupply() is 0 and mintProducts divides
    by totalSupply at line 173, so every call reverts with division by zero (Panic 0x12) even with an enabled maker
    and a valid signature; the card should say minting reverts today and that a deposit (open to anyone) creates
    shares and the live owner can enable vaults and makers.; justification: ''Works until a maker moves its account
    to real code'' is false at the block for the same reason; the card should  (the card was edited after this answer)'
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CrvUSDAutomator 0x8a712205: mintProducts (CrvUSDAutomator.sol lines 150-180) recovers the batch signature
    with ECDSA.tryRecover (lines 171-172) and requires makers[signer]; enableMakers/disableMakers (lines 246-258)
    and enableVaults (lines 230-236) are onlyOwner, and the owner 0xCc19e60c is live (7702 delegation, nonce 2,593).
    PQ-17 INFORMATIONAL candidate (source). Corrections after the refuter: the card now says the path is dormant
    at the block (totalSupply is 0, so line 173 divides by zero and mintProducts reverts), deposit is open and creates
    shares, and the enabled maker keys are an open question (makers mapping not enumerable without logs). Refuter
    answer kept as refute-before-edit.json; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: mintProducts recovers the batch signature with ECDSA and requires makers[signer]; at the block totalSupply is 0 so line 173 divides by zero and mintProducts reverts; deposit is open; enableVaults/enableMakers/disableMakers are onlyOwner and the live owner with a 7702 delegation can call them; no ERC-1271 path; checks all re-ran green at block 26,438,999. Candidate PQ-17 dormant notice with the maker list as an open question."
  claims: "10681d69c90cbafd5d0a091604476268223b2defab32fe674420069b53f1f108"
related: []
---

## What happens

The automator mints products on a batch signature recovering to an owner-enabled maker. It is dormant: totalSupply is 0, so mintProducts reverts. A maker with real code stops recovering; a 7702 delegation still works. The owner can enable vaults and new maker keys; anyone can deposit for shares.

## Evidence

- The [source](https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404#code) recovers the batch signature with ECDSA and requires the recovered address in the makers mapping.
- [enableMakers and disableMakers](https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404#code) let the owner replace a maker key; the owner is a live account with a 7702 delegation.
- [The automator](https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404) is dormant: totalSupply is 0 and mintProducts divides by it; deposit is open and it holds no crvUSD or scrvUSD.

## Reviewer notes

### Mechanism

CrvUSDAutomator.mintProducts (contracts/vaults/CrvUSDAutomator.sol lines 150-180) XORs the hashes of each maker and makerSignature (line 168), recovers the batch signature with OpenZeppelin ECDSA.tryRecover (lines 171-172) and requires the recovered address in the makers mapping; a zero recovery is an error (ozzero). It requires every product's vault enabled (line 160) and calls IVault.mint (lines 161-165). At the block totalSupply() is 0 and line 173 computes totalPendingRedemptions * totalCollateral / totalSupply(), so mintProducts reverts with division by zero (Panic 0x12) even with an enabled maker and a valid signature. deposit (line 108) is open to anyone and creates shares; enableVaults (lines 230-236) and enableMakers/disableMakers (lines 246-258) are onlyOwner; the owner 0xCc19e60c is a live account with an EIP-7702 delegation and nonce 2,593, and calls from it to enableMakers and disableMakers succeed. Under EIP-8151 an account with real code recovers nothing, so a maker whose account takes real code stops recovering and mintProducts reverts until the owner enables a replacement; an EIP-7702 delegation still recovers. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a live mint at the block: totalSupply is 0, so line 173 divides by zero and mintProducts reverts (Panic 0x12) even with a maker enabled and a valid signature; deposit (line 108) is open and creates shares; enableVaults (lines 230-236) and enableMakers/disableMakers (lines 246-258) are onlyOwner and calls from the live owner succeed, so the path is dormant and can be reopened.
- Ruled out: an ERC-1271 path for a maker with code: the code only calls ECDSA.tryRecover and requires makers[signer]; no isValidSignature selector is present.
- Ruled out: a direct path without signature: mintProducts is the mint entry point and requires the maker signature.
- Ruled out: which maker keys are enabled: the makers mapping cannot be enumerated without logs; the card names no maker and the question stays open.

### Questions

- Which maker keys are enabled at block 26,438,999, and does any have code? The makers mapping is not enumerable without event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
