---
id: diamond-3853ec57-rotate-signer-before-migrating
format: 2
title: Copium Wars Slayers mint signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mint is dormant at its cap; it breaks only if the signer takes real code, and the owner can
  replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  name: Diamond
  code: verified
  code_url: https://etherscan.io/address/0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4#code
  copies: 1
  upgradeable: 'yes'
  admin: '0x1f913e440c9e61ce15b1361761fc1eee1578075f'
value:
  usd: 1933
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setTheExecutor before the current signer's account moves to real code.
evidence_level: source
checks:
- id: name
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: name()(string)
  is: Copium Wars Slayers
  says: the diamond's token is named Copium Wars Slayers
  for:
  - what
- id: route-mint
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x4b09c262'
  is: '0xe3d9ab8fa11755db747a3dee86d78fd99e73a042'
  says: mintWithToken is delegated to facet 0xe3d9ab8f
  for:
  - evidence-1
  - what
- id: route-set
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x5f94b4fd'
  is: '0xe3d9ab8fa11755db747a3dee86d78fd99e73a042'
  says: setTheExecutor is delegated to facet 0xe3d9ab8f
  for:
  - evidence-2
- id: route-cut
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x429dbde7913c0ed51e4b21163760b92ee66ff5f5'
  says: diamondCut is installed, on facet 0x429dbde7
  for:
  - upgradeable
  - what
- id: mint
  source: '0xe3d9ab8fa11755db747a3dee86d78fd99e73a042'
  file: src/slayers/CopiumWarsSlayersERC721FacetV2.sol
  lines:
  - 125
  - 136
  has: if (totalSupply() + amount > MAX_TOTAL_SUPPLY) revert MaxTotalSupplyBreached(); _validateMintToken(mintTokenId,
    recipient, amount, signature); CopiumWarsSlayersStorage.layout().lockedBalance[recipient] += amount; _mint(recipient,
    amount);
  says: mintWithToken checks the cap, then the mint token's signature, then mints
  for:
  - what
- id: validate
  source: '0xe3d9ab8fa11755db747a3dee86d78fd99e73a042'
  file: src/slayers/MintTokenVerifier.sol
  line: 63
  has: if (!_verifySigner(mintTokenHash, signature)) revert MintTokenVerifier__InvalidSigner();
  says: a mint token whose signature does not match is refused
  for:
  - what
- id: ecdsa
  source: '0xe3d9ab8fa11755db747a3dee86d78fd99e73a042'
  file: src/slayers/MintTokenVerifier.sol
  line: 74
  has: return CopiumWarsSlayersStorage.layout().theExecutor == ECDSA.recover(digest, signature);
  says: the stored signer is compared with the ECDSA recovery, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: cap
  source: '0xe3d9ab8fa11755db747a3dee86d78fd99e73a042'
  file: src/slayers/CopiumWarsSlayersERC721FacetV2.sol
  line: 54
  has: uint256 constant MAX_TOTAL_SUPPLY = 6666;
  says: the supply cap is 6,666, fixed in the code
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: totalSupply()(uint256)
  is: 6666
  says: all 6,666 tokens are minted at the block
  for:
  - justification
  - what
- id: paused
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: paused()(bool)
  is: false
  says: the mint is not paused at the block
  for:
  - what
- id: capped
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: mintWithToken(uint256,address,uint256,bytes)()
  args:
  - 999999999
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 0x
  reverts_with: '0x9bca8072'
  says: a signed mint of one token reverts with MaxTotalSupplyBreached at the block
  for:
  - justification
  - what
- id: no-burn
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x42966c68'
  is: '0x0000000000000000000000000000000000000000'
  says: no facet routes burn(uint256)
  for:
  - what
- id: executor
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: theExecutor()(address)
  is: '0x41ac5460c11fca2b681712f4988537bc4d794079'
  says: the stored mint signer
  for:
  - what
- id: executor-code
  code: '0x41ac5460c11fca2b681712f4988537bc4d794079'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: setter
  source: '0xe3d9ab8fa11755db747a3dee86d78fd99e73a042'
  file: src/slayers/CopiumWarsSlayersERC721FacetV2.sol
  lines:
  - 81
  - 83
  has: function setTheExecutor(address theExecutor_) external onlyOwner { CopiumWarsSlayersStorage.layout().theExecutor
    = theExecutor_;
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  fn: owner()(address)
  is: '0x1f913e440c9e61ce15b1361761fc1eee1578075f'
  says: the diamond's owner
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x1f913e440c9e61ce15b1361761fc1eee1578075f'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x1f913e440c9e61ce15b1361761fc1eee1578075f'
  min: 49
  says: the owner has sent 49 transactions
  for:
  - justification
- id: set-ok
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  data: '0x5f94b4fd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1f913e440c9e61ce15b1361761fc1eee1578075f'
  is: ''
  says: setTheExecutor called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: set-denied
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  data: '0x5f94b4fd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x41ac5460c11fca2b681712f4988537bc4d794079'
  reverts_with: 'LibDiamond: Must be contract owner'
  says: setTheExecutor called by anyone else, the signer included, reverts
  for:
  - evidence-2
- id: cut-ok
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  data: '0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1f913e440c9e61ce15b1361761fc1eee1578075f'
  is: ''
  says: a diamondCut called by the owner succeeds at the block
  for:
  - evidence-2
  - upgradeable
  - what
- id: cut-denied
  call: '0x3853ec5742df47a6d7bafeb19c4716a9eedf8fc4'
  data: '0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x41ac5460c11fca2b681712f4988537bc4d794079'
  reverts_with: 'LibDiamond: Must be contract owner'
  says: a diamondCut called by anyone else reverts
  for:
  - upgradeable
- id: unlock
  source: '0xe3d9ab8fa11755db747a3dee86d78fd99e73a042'
  file: src/slayers/CopiumWarsSlayersERC721FacetV2.sol
  lines:
  - 139
  - 146
  has: uint256 requiredPayment = _lockedBalance * unlockPrice(account); if (requiredPayment != msg.value) revert
    WrongUnlockPayment(requiredPayment, msg.value);
  says: the ETH the diamond receives is the price minters pay to unlock their tokens
  for:
  - whose
- id: withdraw
  source: '0xe3d9ab8fa11755db747a3dee86d78fd99e73a042'
  file: src/slayers/CopiumWarsSlayersERC721FacetV2.sol
  lines:
  - 92
  - 94
  has: function withdrawFunds() external onlyOwner { CopiumWarsSlayersStorage.layout().copiumBank.sendValue(address(this).balance);
  says: the whole ETH balance goes to the project's bank address, the operator's proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3853ec57, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Copium Wars Slayers diamond mint checks the stored executor signer; supply is at
    its cap (dormant); the live owner can setTheExecutor and diamondCut. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer check, the fix path, the dormancy stated and the rating rest on passing checks of the code and the node at the block."
  claims: "4e6df6b7cb91f7e6a457698bcee8efeb4806f34284406ef91e30508f49a6684f"
related: []
---

## What happens

This Copium Wars Slayers diamond mints to holders of mint tokens its stored signer signed with ECDSA. All 6,666 tokens of the code's cap are minted and no facet burns, so the mint reverts now. If the owner reopens it, a signer that moves to real code stops counting; EIP-7702 delegations work.

## Evidence

- The [verified facet](https://etherscan.io/address/0xe3d9ab8fa11755db747a3dee86d78fd99e73a042#code) compares the stored signer with the ECDSA recovery and caps the supply at 6,666.
- The [owner](https://etherscan.io/address/0x1f913e440c9e61ce15b1361761fc1eee1578075f) can replace the signer with setTheExecutor and change the diamond's code.

## Reviewer notes

### Mechanism

The diamond's fallback delegates mintWithToken (0x4b09c262) and setTheExecutor (0x5f94b4fd) to facet 0xe3d9ab8f (CopiumWarsSlayersERC721FacetV2/V3). mintWithToken (lines 125-136) is whenNotPaused, reverts MaxTotalSupplyBreached when totalSupply()+amount exceeds MAX_TOTAL_SUPPLY = 6666, then _validateMintToken (MintTokenVerifier lines 103-113) rejects a used mint token id and requires theExecutor == ECDSA.recover(EIP-712 digest of mintTokenId, recipient, amount); then it locks and mints amount to recipient. At block 26,438,999: paused() is false, totalSupply() is 6666, theExecutor is 0x41ac...4079 (no code, nonce 0, presumed live), owner is 0x1f91...075f (no code, nonce 49). An eth_call of mintWithToken with amount 1 reverts with MaxTotalSupplyBreached before the signature is read; amount 0 would pass the cap check but ERC721A refuses a zero mint. setTheExecutor is onlyOwner (LibDiamond.enforceIsContractOwner): an eth_call from the owner succeeds, one from the signer reverts. diamondCut (facet 0x429dbde7) is owner-only too: an empty cut from the owner succeeds. So the owner can reopen the mint only by cutting new code (for example a burn) into the diamond, and can rotate the signer at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySigner compares only the ECDSA recovery (MintTokenVerifier line 74).
- Ruled out: a burn that frees supply: facetAddress(burn(uint256)) is the zero address; the facets route no burn function. The fourth facet 0x944d1b22 has one owner-only selector, 0x787b6959, whose bytecode calls transferFrom (read from the disassembly, not verified source); ERC721A refuses a transfer to the zero address, so it does not lower totalSupply.
- Ruled out: a pause guarding the path: paused() is false at the block; the cap is what stops it.
- Ruled out: the facet 0xe3d9ab8f is its own row and is judged there; this card covers the diamond's own state (owner, signer, supply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
