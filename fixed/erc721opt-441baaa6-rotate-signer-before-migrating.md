---
id: erc721opt-441baaa6-rotate-signer-before-migrating
format: 2
title: Whitelist mints stop if this NFT's owner moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x441baaa658a2d24217ed518f846a73bc276a181f'
  name: ERC721Opt
  code: verified
  code_url: https://etherscan.io/address/0x9ccb027385619f18171d3cd94420e24a19d38e0e#code
  proxy_of: '0x9ccb027385619f18171d3cd94420e24a19d38e0e'
  copies: 6
  family: 453c1b06a2e580dabc21cfa7c4e1ebee
  upgradeable: 'no'
  admin: '0x9b9bcf78e2dc1916aa7fd63afe13c824d52c7620'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: wl
  source: '0x441baaa658a2d24217ed518f846a73bc276a181f'
  file: ERC721Opt.sol
  line: 1128
  has: onlyValidAddress(numMint | (compensation << 128), r, s, v)
  says: whitelistMint runs the signature check of onlyValidAddress
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x441baaa658a2d24217ed518f846a73bc276a181f'
  file: ERC721Opt.sol
  line: 1003
  has: address sig = ecrecover(message, _v, _r, _s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x441baaa658a2d24217ed518f846a73bc276a181f'
  file: ERC721Opt.sol
  line: 1005
  has: require(owner() == sig, ERR);
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: once
  source: '0x441baaa658a2d24217ed518f846a73bc276a181f'
  file: ERC721Opt.sol
  line: 1131
  has: require(_wlMinted[_msgSender()] == 0, ERR);
  says: each caller can whitelist mint once
  for:
  - what
- id: rotate
  source: '0x441baaa658a2d24217ed518f846a73bc276a181f'
  file: ERC721Opt.sol
  lines:
  - 410
  - 413
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new key by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x441baaa658a2d24217ed518f846a73bc276a181f'
  fn: owner()(address)
  is: '0x9b9bcf78e2dc1916aa7fd63afe13c824d52c7620'
  says: the owner whose signature whitelistMint accepts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x9b9bcf78e2dc1916aa7fd63afe13c824d52c7620'
  is: empty
  says: the owner has no code at the block, so its signatures count today
  for:
  - evidence-2
  - justification
  - what
- id: minted
  call: '0x441baaa658a2d24217ed518f846a73bc276a181f'
  fn: tokenMinted()(uint256)
  is: '4'
  says: four tokens minted
  for:
  - what
- id: running
  call: '0x441baaa658a2d24217ed518f846a73bc276a181f'
  fn: mintRunning()(uint256)
  is: '1'
  says: the public mint is switched on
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
- who: r-441baaa6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: ERC721Opt (Lazy Doodles) whitelistMint needs the owner''s ECDSA signature; owner
    can transferOwnership. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "44990a17d8f5884ced37df7cc440d50123263d6b25a7ef70a39c279419a62de1"
related: []
---

## What happens

This NFT collection lets a caller mint once through whitelistMint when the owner's ECDSA signature names that caller. If the owner's account takes real code, its signatures stop matching and whitelist mints fail; an EIP-7702 delegation keeps working. Four tokens are minted; the public sale is on.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x441baaa658a2d24217ed518f846a73bc276a181f#code) recovers the signature with ecrecover and requires it to equal owner().
- The [owner](https://etherscan.io/address/0x9b9bcf78e2dc1916aa7fd63afe13c824d52c7620) is an account without code and can hand ownership to another key with transferOwnership.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of ERC721Opt. whitelistMint (lines 1119-1144) runs the onlyValidAddress modifier (lines 993-1007): it hashes this address, a salt packing numMint and compensation, and the caller, wraps it in the Ethereum signed-message prefix, recovers it with ecrecover and requires owner() to equal the result. The caller then mints numMint tokens once, and is paid compensation from the contract's ETH if it holds enough. owner() is the stored Ownable owner, set by initialize and replaceable by transferOwnership (lines 410-413, onlyOwner, which checks msg.sender, not a signature). Under EIP-8151, once the owner's account has real code ecrecover returns nothing for its signatures, so whitelistMint reverts for every voucher; the owner can still call transferOwnership directly to a new key, which then signs new vouchers, but vouchers signed by the old key stay void.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 path for an owner with code: onlyValidAddress has none (lines 993-1007).
- Ruled out: A fixed gas amount: the source calls ecrecover as a Solidity builtin, which forwards the gas it needs.
- Ruled out: A signature others already relied on: the voucher is checked in the same call that uses it and the holder gives nothing for it beforehand, so this is a notice, not a rated finding.
- Ruled out: A direct path for the same act: the owner's gift mint(address[],uint256[],uint256[]) only emits Transfer events for ids from 100,000 and pays no compensation, so it is not the same act as whitelistMint.
- Ruled out: Other copies of this code (the dossier lists the implementation 0x9ccb027385619f18171d3cd94420e24a19d38e0e with its own owner) are out of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
