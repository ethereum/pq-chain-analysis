---
id: parallabsmintpass-297f031e-rotate-signer-before-migrating
format: 2
title: Allowlist mints stop if the designated signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x297f031ec595523245c4ef22890e74e766cbad5c'
  name: ParallabsMintPass
  code: verified
  code_url: https://etherscan.io/address/0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9#code
  proxy_of: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  copies: 3
  family: 6571ad6841162d505b2aad29ae7ec291
  upgradeable: 'yes'
  admin: '0xf75be353c78c10b9cb6df613d1c88873717cad50'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the designated signer with setDesignatedSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  file: contracts/ParallabsMintPassSigner.sol
  line: 43
  has: return ECDSAUpgradeable.recover(digest, _buyer.signature);
  says: getSigner recovers the allowlist signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 169
  - 172
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: recovery calls the ecrecover precompile and treats an empty answer as invalid
  for:
  - evidence-1
  - what
- id: reverts
  source: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the whole call
  for:
  - what
- id: compare
  source: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  file: contracts/ParallabsMintPass.sol
  line: 54
  has: getSigner(_buyer) == designatedSigner,
  says: the recovered address must equal the stored designated signer
  for:
  - evidence-1
  - justification
  - what
- id: mints
  source: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  file: contracts/ParallabsMintPass.sol
  lines:
  - 105
  - 111
  has: function mint_silverList(listed memory _buyer, uint256 _amount) external nonReentrant onlyEOA whenNotPaused
    supplyController(_amount) listController(_buyer, 1)
  says: mint_silverList checks the allowlist signature through listController
  for:
  - what
- id: mints-gold
  source: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  file: contracts/ParallabsMintPass.sol
  lines:
  - 131
  - 137
  has: function mint_goldList(listed memory _buyer, uint256 _amount) external nonReentrant onlyEOA whenNotPaused
    supplyController(_amount) listController(_buyer, 2)
  says: mint_goldList checks the allowlist signature through listController
  for:
  - what
- id: rotate
  source: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  file: contracts/ParallabsMintPass.sol
  lines:
  - 166
  - 168
  has: function setDesignatedSigner(address _designatedSigner) external onlyOwner { designatedSigner = _designatedSigner;
    }
  says: setDesignatedSigner replaces the stored signer and is onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-selector
  selector: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  fn: setDesignatedSigner(address)
  says: the deployed implementation carries the setDesignatedSigner selector
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode holds no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode holds no legacy ERC-1271 selector
  for:
  - notes
- id: signer
  call: '0x297f031ec595523245c4ef22890e74e766cbad5c'
  fn: designatedSigner()(address)
  is: '0xDd2bEE154b7C0ef2CAaD1Bb617B99691592327F0'
  says: the stored designated signer at the block is 0xDd2bEE154b7C0ef2CAaD1Bb617B99691592327F0
  for:
  - action
  - evidence-3
  - what
- id: signer-eoa
  code: '0xdd2bee154b7c0ef2caad1bb617b99691592327f0'
  is: empty
  says: the designated signer account has no code
  for:
  - action
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0xdd2bee154b7c0ef2caad1bb617b99691592327f0'
  min: 1
  says: the designated signer account has sent transactions (nonce 5)
  for:
  - evidence-3
- id: owner
  call: '0x297f031ec595523245c4ef22890e74e766cbad5c'
  fn: owner()(address)
  is: '0x87B9933fb85B33d51b80E1bFeD6910bb86676C39'
  says: the owner that can call setDesignatedSigner is 0x87B9933fb85B33d51b80E1bFeD6910bb86676C39
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x87b9933fb85b33d51b80e1bfed6910bb86676c39'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x87b9933fb85b33d51b80e1bfed6910bb86676c39'
  min: 1
  says: the owner account has sent transactions (nonce 107)
  for:
  - evidence-2
  - what
- id: paused
  call: '0x297f031ec595523245c4ef22890e74e766cbad5c'
  fn: paused()(bool)
  is: false
  says: the mint is not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x297f031ec595523245c4ef22890e74e766cbad5c'
  fn: totalSupply()(uint256)
  is: 18
  says: 18 passes are minted at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0x297f031ec595523245c4ef22890e74e766cbad5c'
  fn: maxSupply()(uint256)
  is: 4500
  says: the maximum supply is 4,500
  for:
  - evidence-3
  - what
- id: silver-list
  call: '0x297f031ec595523245c4ef22890e74e766cbad5c'
  fn: silverList()(uint256,uint256,uint256)
  is:
  - 1
  - 4000
  - 9
  says: the silver list has buy limit 1, cap 4,000 and 9 minted
  for:
  - what
- id: gold-list
  call: '0x297f031ec595523245c4ef22890e74e766cbad5c'
  fn: goldList()(uint256,uint256,uint256)
  is:
  - 1
  - 500
  - 9
  says: the gold list has buy limit 1, cap 500 and 9 minted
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
- who: r-297f031e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ParallabsMintPass checks allowlist signatures against a stored designated signer that its owner
    can replace with setDesignatedSigner. The study filed the row LOW; a notice that breaks only when that key holder
    moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part: the signed
    path is open at the block, the owner is a live account with no code, and there is no ERC-1271 fallback. No correction
    to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the allowlist mints recover the signature with ECDSA and require the designated signer, the owner replaces it, and minting is open at the block."
  claims: "ddd1373bb40edca5c59ad67ba5d3b7b940f23c46014ae0acdaa106e6e5db58d4"
related: []
---

## What happens

Mints need an allowlist entry signed with ECDSA by the stored designated signer. Minting is open: unpaused, 18 passes minted of 4,500, and the owner is a live account. If the signer's account takes real code, its signatures fail and every mint reverts until the signer is replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9#code) recovers the allowlist signature with ECDSA and requires the stored designated signer.
- The [owner](https://etherscan.io/address/0x87B9933fb85B33d51b80E1bFeD6910bb86676C39) can replace the signer with setDesignatedSigner; the owner is a live account.
- The signer is a live EOA at [0xDd2bEE154b7C0ef2CAaD1Bb617B99691592327F0](https://etherscan.io/address/0xDd2bEE154b7C0ef2CAaD1Bb617B99691592327F0), and minting is unpaused with 18 passes minted of 4,500.

## Reviewer notes

### Mechanism

Both mint functions run listController (ParallabsMintPass.sol lines 105-111, 131-137; modifier lines 52-75), which requires getSigner(_buyer) == designatedSigner (line 54). getSigner (ParallabsMintPassSigner.sol lines 21-23) calls _verify (lines 41-44) -> ECDSAUpgradeable.recover (line 43) -> ecrecover (ECDSAUpgradeable.sol line 169); an empty answer gives InvalidSignature (lines 170-171) and _throwError reverts with "ECDSA: invalid signature" (line 27). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a designatedSigner with real code makes both mints revert; an EIP-7702 delegation still recovers. setDesignatedSigner (ParallabsMintPass.sol lines 166-168) is onlyOwner and writes designatedSigner. At block 26,438,999 through the proxy: owner 0x87B9933fb85B33d51b80E1bFeD6910bb86676C39 (EOA, nonce 107), designatedSigner 0xDd2bEE154b7C0ef2CAaD1Bb617B99691592327F0 (EOA, nonce 5), paused false, totalSupply 18 of maxSupply 4,500, silverList (1, 4000, 9), goldList (1, 500, 9). The EIP-1967 implementation slot holds 0xd68c39ea8f4ed6658375aad0cd4c7cb6a1de95d9, verified as ParallabsMintPass.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: Fixed gas ruled out: the implementation pushes precompile 0x01 and GAS before STATICCALL (offsets 0x26ea-0x2700); ecrecover gets all gas, no fixed stipend.
- Ruled out: Later re-check ruled out: the signature is passed with the mint and checked in the same call (listController, line 54); no other party acts on it first.
- Ruled out: Direct path ruled out: both mint functions require listController; _mint is internal and called only in them; the compared address is the stored designatedSigner.
- Ruled out: ERC-1271 ruled out: getSigner calls ECDSAUpgradeable.recover directly (ParallabsMintPassSigner.sol line 43); the implementation bytecode holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: Signer key is set and live: designatedSigner() is 0xDd2bEE154b7C0ef2CAaD1Bb617B99691592327F0 at the block, an EOA (empty code, nonce 5); not unset and not a contract.
- Ruled out: Signed path is open: paused() false, totalSupply 18 of maxSupply 4,500, list trackers 9 against caps 4,000 and 500, buyLimit 1; the owner can also change caps and max supply.
- Ruled out: Setter is live: owner() is 0x87B9933fb85B33d51b80E1bFeD6910bb86676C39 at the block, an EOA with nonce 107. ProxyAdmin 0xf75be353c78c10b9cb6df613d1c88873717cad50 (owner EOA 0xb9c470a28b7500a32f604B365155539153a0f57b, nonce 136) can also upgrade.
- Ruled out: Address in use: this proxy has 18 minted passes, an owner and a signer set at the block; other addresses running this code are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
