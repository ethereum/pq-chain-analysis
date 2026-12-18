---
id: scholarz-69212e76-rotate-signer-before-migrating
format: 2
title: Scholarz mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mint path not active at the block; a signer with real code is refused until the owner replaces
  its key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  name: Scholarz
  code: verified
  code_url: https://etherscan.io/address/0x69212e7688656db7e11f7f851ef2eec37f79fea6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Choose a signer key the owner can replace with setSignerAddress before its account takes real code.
evidence_level: source
checks:
- id: mint
  source: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  file: contracts/Scholarz.sol
  line: 138
  has: keccak256(abi.encode(msg.sender, "EXP", amount, timestamp, key)).toEthSignedMessageHash().recover(signature)
    == _signer
  says: mintWithExp recovers the mint signature with ECDSA and compares it with the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-loop
  source: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  file: contracts/Scholarz.sol
  lines:
  - 139
  - 141
  has: _mintScholarz(msg.sender, 0, false);
  says: a valid signature mints the requested tokens to the caller
  for:
  - what
- id: recover
  source: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 170
  - 173
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0))
  says: the signature is recovered by the ecrecover precompile and an empty result is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: recover-throw
  source: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 99
  - 102
  has: _throwError(error);
  says: recover reverts on the error tryRecover returns
  for:
  - what
- id: throw
  source: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 24
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the call
  for:
  - what
- id: setter
  source: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  file: contracts/Scholarz.sol
  lines:
  - 55
  - 57
  has: function setSignerAddress(address adr) public onlyOwner { _signer = adr; }
  says: the owner can replace the stored signer with setSignerAddress
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 47
  - 50
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the contract owner
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  file: contracts/Scholarz.sol
  lines:
  - 59
  - 64
  has: function togglePublicSale() public onlyOwner
  says: the owner can switch the public sale on and off
  for:
  - notes
- id: earlymint
  source: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  file: contracts/Scholarz.sol
  lines:
  - 120
  - 130
  has: function earlyMint(uint amount, uint[] calldata inputIds, uint[9][] calldata genes) public onlyOwner
  says: earlyMint is owner-only and mints to the owner
  for:
  - notes
- id: sale
  call: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  fn: publicSaleActive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() is 0 at the block
  for:
  - evidence-2
  - what
- id: mint-closed
  call: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  fn: mintWithExp(bytes32,bytes,uint256,uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  - 1
  - 9999999999
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Public sale has not started.
  says: mintWithExp reverts while the public sale is off
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xbc9eebf48b2b8b54f57d6c56f41882424d632ea7'
  is: empty
  says: the default signer account has no code at the block
  for:
  - action
  - justification
- id: erc1271
  selector: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: self-code
  code: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  is: contract
  bytes: 13383
  says: this address holds the 13,383-byte Scholarz code at the block
  for:
  - notes
- id: impl-slot
  storage: '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x69212e7688656db7e11f7f851ef2eec37f79fea6'
  is: 0
  says: this address holds 0 ETH at the block
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns the address for empty code or an EIP-7702 delegation, empty for real code
  for:
  - action
  - evidence-3
  - justification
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
- who: r-69212e76, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Scholarz 0x69212e76: the public mint recovers an ECDSA signature against a stored signer, replaceable
    by setSignerAddress (onlyOwner); the path is not active at the block (sale off, totalSupply 0). A signer with
    real code is refused; INFORMATIONAL PQ-17 migration notice. Correction: removed the setup-state, owner and signer-slot
    wording and framed the path as not active; refuter agreed with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithExp recovers ECDSA against stored _signer (Scholarz.sol:138), setSignerAddress is onlyOwner (:55); sale off, totalSupply 0, mint reverts at block"
  claims: "a730e87bfc40220c858b1ad11291b4106cfdf4f43676d77e5e813ae53305636f"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithExp recovers ECDSA against stored _signer (Scholarz.sol:138), setSignerAddress is onlyOwner (:55); sale off, totalSupply 0, mint reverts at block"
  claims: "a730e87bfc40220c858b1ad11291b4106cfdf4f43676d77e5e813ae53305636f"
related: []
---

## What happens

Scholarz's public mint takes an ECDSA signature from a stored signer. The path is not active at the block: the sale is off; the owner can set a signer with setSignerAddress (onlyOwner). A signer with real code is refused until replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0x69212e7688656db7e11f7f851ef2eec37f79fea6#code) recovers the mint signature with ECDSA against a stored signer; setSignerAddress lets the owner replace it.
- At the [contract](https://etherscan.io/address/0x69212e7688656db7e11f7f851ef2eec37f79fea6), the public sale is off and totalSupply is 0 at the block, so mintWithExp reverts; the owner can set a signer with setSignerAddress.
- Under [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md), a recovery returns the address for empty code or an EIP-7702 delegation, and empty output for real code.

## Reviewer notes

### Mechanism

Scholarz inherits OpenZeppelin's upgradeable ERC721 and Ownable. mintWithExp (lines 132-144) requires the active sale, the supply cap, an unused key and an unexpired timestamp, and keccak256(abi.encode(msg.sender, "EXP", amount, timestamp, key)).toEthSignedMessageHash().recover(signature) == _signer, then mints. ECDSAUpgradeable.recover (lines 99-103) calls tryRecover and reverts through _throwError; tryRecover (lines 147-176) calls ecrecover at line 170 and returns (address(0), InvalidSignature) on address(0) (lines 171-173); _throwError reverts "ECDSA: invalid signature" (line 24). setSignerAddress (lines 55-57) is onlyOwner and writes _signer; togglePublicSale (lines 59-64) is onlyOwner. At the block publicSaleActive is false and totalSupply is 0, so mintWithExp reverts and the signed path is not active. Under EIP-8151 ecrecover returns empty output for real code, so recover reverts and mintWithExp rejects the signer until the owner calls setSignerAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature selector in the runtime code and the only recovery in the source is mintWithExp line 138.
- Ruled out: a closed path: no; the signed path is not active at the block, and the owner can set a signer with setSignerAddress and switch the sale on with togglePublicSale (Scholarz.sol lines 59-64).
- Ruled out: a closed sale: publicSaleActive is false and totalSupply is 0, but the owner can call togglePublicSale (Scholarz.sol lines 59-64).
- Ruled out: a proxy, clone or other copy: the EIP-1967 slot is empty, no DELEGATECALL or upgrade function, and the dossier lists no copy, proxy, clone or 7702 account; this address alone.
- Ruled out: a direct call for the same act: earlyMint is onlyOwner and mints to the owner; mintWithExp requires the signature.
- Ruled out: a signature checked again later: mintWithExp checks the signature in the same call that mints.
- Ruled out: fixed gas or a tight sender limit: ecrecover is called directly at line 170 with no gas limit, and the dossier's scan and use blocks are empty.
- Ruled out: the signer is a contract: 0xbc9eebf48b2b8b54f57d6c56f41882424d632ea7 has empty code at the block, so it can take real code later; an EIP-7702 delegation would keep recovering.
- Ruled out: value at stake: 0 ETH held, header value $0, totalSupply 0, no calls in 90 days; impact is liveness of the signed mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
