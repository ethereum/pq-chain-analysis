---
id: easelyfixedcollection-29ab41e4-rotate-signer-before-migrating
format: 2
title: NFT mint signatures stop working if the owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account moves to real code; the owner can first set another signer with
  setAltSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29ab41e4890e7f460bc4a427143c75da29508219'
  name: EaselyFixedCollection
  code: verified
  code_url: https://etherscan.io/address/0x29ab41e4890e7f460bc4a427143c75da29508219#code
  copies: 3
  family: 25ef45358542c9e2dbda6a64b81c9da9
  upgradeable: 'no'
  admin: '0x364360e81ff5568e8ff6cef8426bd2f4056d71d2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a signer key with setAltSigner, from the owner account, before that account moves to real code.
evidence_level: source
checks:
- id: mint-recover
  source: '0x29ab41e4890e7f460bc4a427143c75da29508219'
  file: contracts/FixedCollection.sol
  lines:
  - 2259
  - 2260
  has: address signer = hash.recover(signature);
  says: mint recovers the signer of the order and checks it with _checkValidSigner
  for:
  - evidence-1
  - justification
  - what
- id: allow-recover
  source: '0x29ab41e4890e7f460bc4a427143c75da29508219'
  file: contracts/FixedCollection.sol
  lines:
  - 2205
  - 2206
  has: _checkValidSigner(signer);
  says: mintAllow recovers the signer of the allow-list order and checks it with _checkValidSigner
  for:
  - evidence-1
  - what
- id: valid-signer
  source: '0x29ab41e4890e7f460bc4a427143c75da29508219'
  file: contracts/FixedCollection.sol
  line: 1921
  has: require(signer == owner() || signer == alternateSignerAddress, "Not valid signer.");
  says: the recovered address must be the owner or the alternate signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: alt-setter
  source: '0x29ab41e4890e7f460bc4a427143c75da29508219'
  file: contracts/FixedCollection.sol
  lines:
  - 1570
  - 1571
  has: function setAltSigner(address alt) external onlyOwner {
  says: the owner can store a new alternate signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x29ab41e4890e7f460bc4a427143c75da29508219'
  fn: owner()(address)
  is: '0x364360e81ff5568e8ff6cef8426bd2f4056d71d2'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x364360e81ff5568e8ff6cef8426bd2f4056d71d2'
  is: empty
  says: the owner has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: alt-unset
  call: '0x29ab41e4890e7f460bc4a427143c75da29508219'
  fn: alternateSignerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no alternate signer is set at the block
  for:
  - what
- id: supply
  call: '0x29ab41e4890e7f460bc4a427143c75da29508219'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: not-burnable
  call: '0x29ab41e4890e7f460bc4a427143c75da29508219'
  fn: burnable()(bool)
  is: false
  says: tokens cannot be burned, so a supply of 0 means none was ever minted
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
- who: r-29ab41e4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: EaselyFixedCollection mint and mintAllow accept only the owner''s or the alt signer''s
    ECDSA signature; alt signer unset; the live owner can setAltSigner before migrating. LOW -> INFORMATIONAL. Refuter
    agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "b278b5ff3f88f7509dde65354b70bc6955a32313753a4389f9059f6c87dc901a"
related: []
---

## What happens

This NFT collection mints to buyers only with a signature that ECDSA recovers to its owner or to an alternate signer, which is unset. If the owner's account moves to real code, minting stops; an EIP-7702 delegation keeps working. Nothing has been minted yet.

## Evidence

- [mint and mintAllow](https://etherscan.io/address/0x29ab41e4890e7f460bc4a427143c75da29508219#code) accept a signature only when it recovers to the owner or the alternate signer.
- [setAltSigner](https://etherscan.io/address/0x29ab41e4890e7f460bc4a427143c75da29508219#code) lets the owner, an account without code, set a new signer at any time.

## Reviewer notes

### Mechanism

mint (lines 2242-2268) and mintAllow (lines 2184-2215) hash the order with this address, the chain id and owner() (lines 2295, 2318), recover the signer with OpenZeppelin ECDSA.recover (line 2205, 2259), which calls the ecrecover built-in (line 1365) and reverts on a zero result, and then _checkValidSigner (line 1921) requires the recovered address to equal owner() or alternateSignerAddress. Under EIP-8151 a signer whose account has real code recovers nothing, so both mint paths revert for its signatures. setAltSigner (lines 1570-1573) is onlyOwner and stores any address as the alternate signer; it is called directly, not by signature, so the owner can still call it after migrating. transferOwnership (lines 326-329) also replaces the signer, but changes owner() in the hash, which voids earlier signatures. At the block the owner 0x364360e81ff5568e8ff6cef8426bd2f4056d71d2 has no code and nonce 49, the alternate signer is zero, totalSupply is 0 of maxSupply 100, the collection is not burnable (so no token was ever minted), and the active version of the owner is 0, so a mint with version 0 passes the version check.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _checkValidSigner (line 1921) compares the recovered address only.
- Ruled out: a fixed gas amount: the source calls the ecrecover built-in (line 1365) with no gas argument, so nothing breaks with nobody migrating.
- Ruled out: path closed: there is no pause flag on mint; the owner is an account without code at the block, and 100 tokens remain to mint.
- Ruled out: the resale path buyToken (line 1949) checks a token holder's own signature, a separate signed-shortcut issue; no token exists at the block (totalSupply 0, not burnable).
- Ruled out: init (lines 2042-2049) cannot re-set the signer: the constructor ran _init, which requires hasInit unset (line 2057) and then sets it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
