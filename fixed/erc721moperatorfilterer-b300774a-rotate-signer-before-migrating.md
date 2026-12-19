---
id: erc721moperatorfilterer-b300774a-rotate-signer-before-migrating
format: 2
title: NFT mint cosigner must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner sets a cosigner whose account then takes real code; the owner can
  replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  name: ERC721MOperatorFilterer
  code: verified
  code_url: https://etherscan.io/address/0xb300774aba0c9b7e281b9b2ecab6e72e460493bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19d38600e9912ffbbdc0007c7ed827b37bfef3ff'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Choose a cosigner whose account will not take real code, or whose code answers ERC-1271, before setting
  it with setCosigner.
evidence_level: source
checks:
- id: name
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721MOperatorFilterer.sol
  line: 8
  has: contract ERC721MOperatorFilterer is ERC721M, DefaultOperatorFilterer {
  says: the verified contract is ERC721MOperatorFilterer, an ERC721M subclass
  for:
  - notes
- id: nft
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  line: 24
  has: contract ERC721M is IERC721M, ERC721ABurnable, ERC721AQueryable, Ownable, ReentrancyGuard {
  says: the contract is an ERC721A NFT
  for:
  - what
- id: price
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  line: 441
  has: if (msg.value < stage.price * qty) revert NotEnoughValue();
  says: a mint is sold at the stage's price
  for:
  - what
- id: updatestage
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  lines:
  - 335
  - 343
  has: ) external onlyOwner {
  says: the owner can change a stage with updateStage
  for:
  - notes
- id: gate
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  lines:
  - 430
  - 431
  has: assertValidCosign(msg.sender, qty, timestamp, signature);
  says: a mint checks the cosign only while a cosigner is set
  for:
  - justification
  - what
- id: canmint
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  line: 88
  has: if (!_mintable) revert NotMintable();
  says: minting reverts while _mintable is false
  for:
  - what
- id: supplycap
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  line: 104
  has: if (totalSupply() + qty > _maxMintableSupply) revert NoSupplyLeft();
  says: a mint reverts above the supply cap
  for:
  - what
- id: cosign
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  lines:
  - 594
  - 600
  has: '!SignatureChecker.isValidSignatureNow('
  says: assertValidCosign checks the signature against the stored _cosigner with SignatureChecker and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: sigchk-version
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.7.1)
  says: the signature checker is OpenZeppelin 4.7.1
  for:
  - evidence-1
- id: sigchk-ecdsa
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: ECDSA.tryRecover(hash, signature)
  says: ECDSA recovery is tried first, with no code check, and accepted if it returns the signer
  for:
  - evidence-1
  - justification
  - what
- id: sigchk-1271
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: otherwise the signer is asked through ERC-1271 with the full signature
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 159
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover builtin with all gas, and a zero result is an invalid signature
  for:
  - what
- id: setter
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  lines:
  - 125
  - 128
  has: function setCosigner(address cosigner) external onlyOwner {
  says: the owner can set or replace the cosigner
  for:
  - action
  - evidence-2
  - justification
- id: setmintable
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  line: 235
  has: function setMintable(bool mintable) external onlyOwner {
  says: the owner can switch minting on again
  for:
  - notes
- id: setstages
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  line: 183
  has: function setStages(MintStageInfo[] calldata newStages) external onlyOwner {
  says: the owner can set new sale stages
  for:
  - notes
- id: capdown
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  lines:
  - 271
  - 273
  has: revert CannotIncreaseMaxMintableSupply();
  says: the supply cap can only be lowered
  for:
  - notes
- id: ownermint
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  lines:
  - 484
  - 489
  has: function ownerMint(uint32 qty, address to)
  says: ownerMint mints without a cosign, owner only
  for:
  - notes
- id: withdraw
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: contracts/ERC721M.sol
  lines:
  - 495
  - 498
  has: '(bool success, ) = msg.sender.call{value: value}("");'
  says: withdraw, owner only, sends the sale's ETH to the owner
  for:
  - whose
- id: mintable
  call: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  fn: getMintable()(bool)
  is: false
  says: minting is switched off at the block
  for:
  - what
- id: cosigner
  call: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  fn: getCosigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no cosigner is set at the block, so mints check no signature
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  fn: owner()(address)
  is: '0x19d38600e9912ffbbdc0007c7ed827b37bfef3ff'
  says: the owner who can call setCosigner, setMintable and setStages
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x19d38600e9912ffbbdc0007c7ed827b37bfef3ff'
  is: delegation
  says: the owner is a key account with an EIP-7702 delegation, so it can still act
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  for:
  - evidence-2
  - justification
- id: stages
  call: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  fn: getNumberStages()(uint256)
  is: 1
  says: the sale has one stage
  for:
  - what
- id: stage-last
  call: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  data: '0xa3759f600000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000d529ae9e86000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000656a11100000000000000000000000000000000000000000000000000000000065767b30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003b6'
  says: the only stage (index 0) ran from 1701450000 to 1702263600 (2023-12-01 to 2023-12-11 UTC) at 0.06 ETH; 950
    were minted in it
  for:
  - what
- id: supply
  call: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  fn: totalSupply()(uint256)
  is: 999
  says: 999 tokens exist at the block
  for:
  - what
- id: maxsupply
  call: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  fn: getMaxMintableSupply()(uint256)
  is: 999
  says: the supply cap is 999, so it is reached
  for:
  - what
- id: supplyfn
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: erc721a/contracts/ERC721A.sol
  line: 174
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply falls when tokens are burned
  for:
  - notes
- id: burn
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: erc721a/contracts/extensions/ERC721ABurnable.sol
  lines:
  - 23
  - 24
  has: _burn(tokenId, true);
  says: a holder or its approved operator can burn a token
  for:
  - notes
- id: burncount
  source: '0xb300774aba0c9b7e281b9b2ecab6e72e460493bb'
  file: erc721a/contracts/ERC721A.sol
  line: 981
  has: _burnCounter++;
  says: a burn increments the burn counter
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b300774a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC721M collection: mints need a cosigner signature, checked by OpenZeppelin 4.7.1 SignatureChecker
    (ECDSA first, then ERC-1271): PQ-17 INFORMATIONAL. Dormant at block 26438999: no cosigner set, minting off,
    the only stage ended, 999 of 999 minted; the owner (a key with an EIP-7702 delegation) can set a cosigner, stages
    and minting. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setCosigner (ERC721M.sol:125-128) and SignatureChecker 4.7.1 (30-40) back the notice; node reads show no cosigner, minting off, one stage ended 2023-12-11, 999/999 supply; owner is a live 7702 key"
  claims: "a9e2c9a4ed45c25c1a6924fb62cc7bba79e7d8f7a5ee82e7775531dc17d618b9"
related: []
---

## What happens

This NFT sale can require a cosigner's signature on mints, checked by ECDSA, then ERC-1271. It is dormant: no cosigner, minting off, its only stage ended December 2023, all 999 tokens of the cap exist. A cosigner with real code but no ERC-1271 would stop mints; an EIP-7702 delegation still works.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0xb300774aba0c9b7e281b9b2ecab6e72e460493bb#code) checks the cosigner's signature with OpenZeppelin 4.7.1 SignatureChecker: ECDSA first, then ERC-1271.
- [setCosigner](https://etherscan.io/address/0xb300774aba0c9b7e281b9b2ecab6e72e460493bb#code) lets the owner, a key account with an EIP-7702 delegation, set the cosigner; none is set at the block.

## Reviewer notes

### Mechanism

mint (ERC721M.sol 384-391) and crossmint (402-415) call _mintInternal (420-476), guarded by canMint (88) and hasSupply (104). Only while _cosigner is not zero (430-434) does it call assertValidCosign (588-601): OpenZeppelin 4.7.1 SignatureChecker.isValidSignatureNow, ECDSA.tryRecover first (30-33), else isValidSignature on the cosigner with the full signature (35-40). Under EIP-8151 a cosigner with real code recovers nothing (ECDSA.sol 157-159), so it counts only if its code answers ERC-1271. setCosigner (125-128, onlyOwner) sets or replaces it. At block 26,438,999: cosigner zero, so mints check no signature; getMintable false; one stage, 2023-12-01 to 2023-12-11; totalSupply 999 = getMaxMintableSupply 999. setMaxMintableSupply only lowers the cap (271-273); totalSupply falls by burns (ERC721A.sol 174, 981; ERC721ABurnable 23-24), so room returns only as holders burn. The owner 0x19d3...f3ff, a key account with an EIP-7702 delegation, can reopen with setMintable (235), setStages (183) or updateStage (335-343) and set a cosigner. withdraw (495-498) sends the contract's ETH to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for buyers: ownerMint (lines 484-490) mints without a cosign but only for the owner.
- Ruled out: a code-first check (not affected): SignatureChecker 4.7.1 tries ECDSA before ERC-1271 (lines 30-40), so a cosigner whose new code lacks ERC-1271 is refused.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol line 157), forwarding the gas available.
- Ruled out: a signature checked again later: the cosign is checked in the same call that mints.
- Ruled out: project: left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
