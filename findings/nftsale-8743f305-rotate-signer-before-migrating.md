---
id: nftsale-8743f305-rotate-signer-before-migrating
format: 2
title: NFTSale never initialized; signer key must rotate before it takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code after setup; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8743f305d61afe7611dd029c75896eec99e11629'
  name: NFTSale
  code: verified
  code_url: https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer account takes real code, set a new signer with setSigner; initialize the sale with a signer
  that can be replaced.
evidence_level: source
checks:
- id: code
  code: '0x8743f305d61afe7611dd029c75896eec99e11629'
  is: contract
  bytes: 22233
  says: the address holds 22,233 bytes of contract code
  for:
  - notes
- id: init-slot
  storage: '0x8743f305d61afe7611dd029c75896eec99e11629'
  slot: '0x0'
  is: 0
  says: 'OpenZeppelin''s initializer version slot reads 0: initialize was never called'
  for:
  - notes
- id: erc721a-slot
  storage: '0x8743f305d61afe7611dd029c75896eec99e11629'
  slot: '0xee151c8401928dc223602bb187aff91b9a56c7cae5476ef1b3287b085a16c85f'
  is: 0
  says: 'the ERC-721A initializer slot is zero: the token side was never initialized'
  for:
  - notes
- id: owner
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'owner() is the zero address: no owner exists to call setSigner'
  for:
  - notes
- id: signer
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the stored signer is the zero address: no signing key is set'
  for:
  - notes
- id: name
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: name()(string)
  is: ''
  says: 'name() is empty: the token was never initialized'
  for:
  - notes
- id: max-supply
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: maxSupply()(uint256)
  is: 0
  says: 'maxSupply() is 0: no supply was configured'
  for:
  - evidence-3
  - what
- id: total-supply
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: totalSupply()(uint256)
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: 'totalSupply() underflows to 2^256-1: the mint counter was never initialized'
  for:
  - what
- id: paused
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: paused()(bool)
  is: false
  says: paused() is false, not the paused state that initialize sets
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8743f305d61afe7611dd029c75896eec99e11629'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: compare-presale
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: contracts/NFTSale.sol
  line: 626
  has: require(recoveredSigner == signer, "Unauthorized request");
  says: presale requires the recovered signer to equal the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: compare-phase
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: contracts/NFTSale.sol
  line: 639
  has: require(recoveredSigner == signer, "Unauthorized request");
  says: adminSetTokensPhase requires the recovered signer to equal the stored signer
  for:
  - evidence-2
  - what
- id: ecdsa-zero
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: ecrecover returning the zero address is an error, never an accepted signer
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: the ECDSA library reverts on an invalid signature
  for:
  - evidence-2
  - what
- id: setter
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: contracts/NFTSale.sol
  lines:
  - 315
  - 317
  has: function setSigner(address signer_) external onlyOwner
  says: setSigner replaces the signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-source
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: contracts/NFTSale.sol
  lines:
  - 121
  - 139
  has: public initializerERC721A initializer
  says: initialize is guarded only by the initializerERC721A and initializer modifiers
  for:
  - evidence-1
  - what
- id: init-open
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  data: '0x5bf6846e00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000045465737400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000354535400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017300000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: initialize with valid arguments from an arbitrary caller succeeds at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-reverts
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: adminSetTokensPhase((uint256[],uint8[]),bytes)
  args:
  - - []
    - []
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: 'adminSetTokensPhase reverts on a zero signature: no signature is accepted while signer is zero'
  for:
  - what
- id: slot0
  storage: '0x8743f305d61afe7611dd029c75896eec99e11629'
  slot: '0x0'
  is: 0
  says: 'Initializable version slot 0 is zero: initialize was never called'
  for:
  - what
- id: owner-zero
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'owner() is the zero address: no owner exists at the block'
  for:
  - evidence-3
  - what
- id: signer-zero
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'signer() is the zero address: no signing key is set at the block'
  for:
  - evidence-3
  - what
- id: name-empty
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: name()(string)
  is: ''
  says: 'name() is empty: the token was never initialized'
  for:
  - evidence-3
  - what
- id: paused-false
  call: '0x8743f305d61afe7611dd029c75896eec99e11629'
  fn: paused()(bool)
  is: false
  says: paused() is false, not the paused state initialize sets
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8743f305d61afe7611dd029c75896eec99e11629'
  is: 0
  says: the address holds no ETH at the block
  for:
  - what
- id: init-sets-signer
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: contracts/NFTSale.sol
  line: 139
  has: signer = signer_;
  says: initialize writes its signer_ argument into the signer slot
  for:
  - action
  - evidence-1
  - what
- id: owner-init
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 33
  - 35
  has: _transferOwnership(_msgSender());
  says: __Ownable_init gives ownership to the caller of initialize
  for:
  - evidence-1
  - what
- id: owner-write
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 83
  - 86
  has: _owner = newOwner;
  says: the ownership transfer stores the new owner in the owner slot
  for:
  - what
- id: total-supply-src
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: erc721a-upgradeable/contracts/ERC721AUpgradeable.sol
  lines:
  - 150
  - 170
  has: _currentIndex - _startTokenId();
  says: totalSupply subtracts the start token id from the never-written mint counter
  for:
  - notes
- id: start-token-id
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: contracts/NFTSale.sol
  lines:
  - 602
  - 604
  has: return 1;
  says: the start token id is 1, so an unset counter of 0 underflows totalSupply
  for:
  - notes
- id: withdraw-onlyowner
  source: '0x8743f305d61afe7611dd029c75896eec99e11629'
  file: contracts/NFTSale.sol
  lines:
  - 418
  - 420
  has: function withdraw(address recipient_) external onlyOwner
  says: the only arbitrary-target call is withdraw's recipient_.call, guarded by onlyOwner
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
- who: r-8743f305, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the path is dormant, not closed for good: initialize is public and both initializer
    guards are unset (slot 0 and the ERC-721A slot read 0), so anyone can call it, become owner and set signer;
    presale and adminSetTokensPhase then compare recoveries with that signer and setSigner can replace it; keep
    the row as an INFORMATIONAL PQ-17 notice saying the contract was never initialized (no owner, no signer, holds
    nothing) and that whoever initializes it must replace the signer with setSigner (the card was edited after this
    answer)'
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTSale 0x8743f305: the author read it as not affected (uninitialized, owner and signer zero, no
    proxy or copy runs it), and the refuter objected that the path is dormant, not closed: initialize (NFTSale.sol
    lines 121-139) is public with both initializer slots 0, so anyone can set up the sale, become owner and choose
    the signer; presale (line 626) and adminSetTokensPhase (line 639) then require ECDSA.recover == signer, and
    setSigner (lines 315-317) is onlyOwner. Reader rewrote the draft as a PQ-17 INFORMATIONAL dormant notice (candidate,
    source). Refuter answer kept as refute-before-edit.json; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the sale is uninitialized (both initializer slots 0, owner and signer zero, empty name, maxSupply 0, no ETH); initialize is public and sets the caller owner and signer; presale and adminSetTokensPhase recover with ECDSA and compare with signer, reverting on zero; setSigner is onlyOwner; checks all re-ran green at block 26,438,999. Dormant PQ-17 INFORMATIONAL notice for an uninitialized standalone contract anyone can set up."
  claims: "665c2c82c8bd77e1c02c8dff0e176fb6b5eea559e86394431ae6d978983b9af8"
related: []
---

## What happens

This NFTSale is uninitialized: no owner or signer, no name or supply, no ETH. Anyone can initialize it and become owner with a signer they choose. Presale and token-phase requests then need that signer's ECDSA signature; the owner can set a new signer before it takes real code.

## Evidence

- [initialize](https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#code) is public with its initializer guards unset, so anyone can set up the sale with an owner and signer.
- [presale](https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#code) requires a signature recovering with ECDSA to the stored signer; setSigner is owner-only.
- [The sale](https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#readContract) reports owner() and signer() zero, empty name and maxSupply 0.

## Reviewer notes

### Mechanism

NFTSale is a standalone contract with its own 22,233 bytes of code (no proxy, clone or copy in the study's inventory). initialize (NFTSale.sol lines 121-139) is public with the initializerERC721A and initializer modifiers; both slots read 0 at the block, so it can run once from any caller: __Ownable_init makes the caller owner, __ERC721A_init sets the name, _pause() sets paused, and signer is set to the argument (line 140). At the block owner() and signer() are zero, name() is empty, maxSupply() is 0 and totalSupply() underflows to 2^256-1. The presale modifier whenPresaleAuthorized (lines 615-628) and adminSetTokensPhase's whenSetTokenPhaseAuthorized (lines 632-642) recover with ECDSAUpgradeable.recover and require recoveredSigner == signer (lines 626, 639); OZ ECDSAUpgradeable reverts when ecrecover returns address(0) (lines 139-142, 26-27). setSigner (lines 315-317) is onlyOwner. Under EIP-8151 ecrecover returns nothing for an account with real code, so a signer account with real code stops counting until the owner sets a new signer; a 7702 delegation still recovers. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a live path at the block: both initializer slots read 0, owner and signer are zero, name is empty and maxSupply is 0; adminSetTokensPhase reverts on the zero signer.
- Ruled out: an implementation or proxy: the address is a standalone NFTSale with its own code; the study's inventory lists no proxy, clone or copy running it.
- Ruled out: a direct path without signature: the presale and token-phase setters require the signer signature (lines 626, 639).
- Ruled out: an ERC-1271 path for a signer with code: the code compares ECDSAUpgradeable.recover directly with signer (lines 626, 639).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
