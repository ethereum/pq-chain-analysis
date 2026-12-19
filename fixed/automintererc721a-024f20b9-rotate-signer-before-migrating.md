---
id: automintererc721a-024f20b9-rotate-signer-before-migrating
format: 2
title: Apple NFT mint passes stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint passes need the owner's or a set signer's key; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x024f20b902f447940cd4970cacc44b9bb14af0f9'
  name: AutoMinterERC721A
  label: 'Apple: Token'
  code: verified
  code_url: https://etherscan.io/address/0x2d01aea161ecd5b41fd956ea67b5a04cc057bb46#code
  proxy_of: '0x2d01aea161ecd5b41fd956ea67b5a04cc057bb46'
  copies: 77
  family: 88f00d736664629a86f7e7366fe10d5f
  upgradeable: 'no'
  admin: '0xad1088c3bcce5203a72f11f641d09c17fbdbfb2e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2d01aea161ecd5b41fd956ea67b5a04cc057bb46'
  file: contracts/AutoMinterERC721A.sol
  lines:
  - 95
  - 99
  has: require(signer == owner() || signer == whiteListSignerAddress
  says: the pass signer is recovered with ECDSA and must be the owner or the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0x2d01aea161ecd5b41fd956ea67b5a04cc057bb46'
  file: contracts/AutoMinterERC721A.sol
  line: 56
  has: whiteListSignerAddress = whiteListSignerAddress_;
  says: the second signer is set by initialize
  for:
  - what
- id: rotate
  source: '0x2d01aea161ecd5b41fd956ea67b5a04cc057bb46'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 68
  - 70
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership to another key
  for:
  - action
  - justification
- id: owner
  call: '0x024f20b902f447940cd4970cacc44b9bb14af0f9'
  fn: owner()(address)
  is: '0xad1088c3bcce5203a72f11f641d09c17fbdbfb2e'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0xad1088c3bcce5203a72f11f641d09c17fbdbfb2e'
  is: empty
  says: the owner is a key without code
  for:
  - action
- id: public
  source: '0x2d01aea161ecd5b41fd956ea67b5a04cc057bb46'
  file: contracts/AutoMinterERC721A.sol
  lines:
  - 71
  - 74
  has: require(publicMintEnabled == true
  says: mint needs no signature, only public minting enabled
  for:
  - what
- id: pubopen
  call: '0x024f20b902f447940cd4970cacc44b9bb14af0f9'
  fn: IS_PUBLIC_MINTING_OPEN()(bool)
  is: 'true'
  says: public minting is open at the block
  for:
  - what
- id: airdrop
  source: '0x2d01aea161ecd5b41fd956ea67b5a04cc057bb46'
  file: contracts/AutoMinterERC721A.sol
  line: 126
  has: function airdrop(address to, uint256 quantity) onlyOwner() public
  says: the owner mints to anyone without a signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-024f20b9-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The address is a clone of AutoMinterERC721A. mintWithSignature (lines 87-118) recovers an eth-signed
    hash of the pass fields with ECDSA and requires the signer to be owner() or whiteListSignerAddress, which initialize
    sets (line 56). owner() is an EOA at the block; transferOwnership (Ownable) lets it hand over. mint (lines 71-81)
    mints without a signature while public minting is enabled, which it is at the block; airdrop (owner only) mints
    without a signature. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by its checks: passes recover via ECDSA against owner() or the init-set signer, the owner is a codeless key that can transferOwnership, and public mint/airdrop need no signature; INFORMATIONAL PQ-17 migration notice with liveness impact fits the rules, and the title's name 'Apple' matches name() on chain."
  claims: "98732eeee8e36286fe26ca8bcd7f00e36e4558ee74e11561d5d20f66196ff9c6"
related: []
---

## What happens

This NFT collection mints with a pass signed by its owner or by a signer set when it was created. If the owner's account takes real code, its passes stop working; an EIP-7702 delegation keeps working. Public minting and owner airdrops need no signature.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x2d01aea161ecd5b41fd956ea67b5a04cc057bb46#code) recovers the pass signer and requires the owner or the stored signer.

## Reviewer notes

### Mechanism

The address is a clone of AutoMinterERC721A. mintWithSignature (lines 87-118) recovers an eth-signed hash of the pass fields with ECDSA and requires the signer to be owner() or whiteListSignerAddress, which initialize sets (line 56). owner() is an EOA at the block; transferOwnership (Ownable) lets it hand over. mint (lines 71-81) mints without a signature while public minting is enabled, which it is at the block; airdrop (owner only) mints without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 77 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the check compares the recovered address only (line 99).
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
