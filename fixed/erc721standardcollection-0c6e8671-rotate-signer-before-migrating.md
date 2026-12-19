---
id: erc721standardcollection-0c6e8671-rotate-signer-before-migrating
format: 2
title: Signed sales of new tokens stop if the alternate signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signing key's account takes real code; the owner can replace the alternate signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  name: ERC721StandardCollection
  code: verified
  code_url: https://etherscan.io/address/0xe45e2871206f722ffffabb958933b240cdff564e#code
  proxy_of: '0xe45e2871206f722ffffabb958933b240cdff564e'
  copies: 8
  family: ecaa35d7bfd939a1515c3687b36c5332
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the alternate signer with setAltSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe45e2871206f722ffffabb958933b240cdff564e'
  file: contracts/erc_standard.sol
  line: 1892
  has: address signer = hash.recover(signature);
  says: buyNewToken recovers the signer of the sale with ECDSA
  for:
  - evidence-1
  - what
- id: valid-signer
  source: '0xe45e2871206f722ffffabb958933b240cdff564e'
  file: contracts/erc_standard.sol
  line: 1648
  has: require(signer == owner() || signer == alternateSignerAddress, "Not valid signer.");
  says: only the owner or the stored alternate signer is accepted, compared by address
  for:
  - evidence-1
  - justification
  - what
- id: set-alt
  source: '0xe45e2871206f722ffffabb958933b240cdff564e'
  file: contracts/erc_standard.sol
  lines:
  - 1481
  - 1482
  has: function setAltSigner(address alt) external onlyOwner {
  says: the owner replaces the alternate signer
  for:
  - action
  - evidence-2
  - justification
- id: alt
  call: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  fn: alternateSignerAddress()(address)
  is: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  says: the alternate signer at the block
  for:
  - what
- id: alt-code
  code: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: empty
  says: the alternate signer's account has no code
  for:
  - what
- id: owner
  call: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  fn: owner()(address)
  is: '0x037de5d8124c47feacaa4165501b394d4ffaea93'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x037de5d8124c47feacaa4165501b394d4ffaea93'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x037de5d8124c47feacaa4165501b394d4ffaea93'
  min: 5
  says: the owner is a key that has sent transactions
  for:
  - action
  - justification
  - upgradeable
- id: supply
  call: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: minted
  call: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  fn: totalMinted()(uint256)
  is: 0
  says: no token was ever minted
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c6e86710c69feccecf99871834c987eed952ce6'
  is: 0
  says: the collection holds no ETH
  for:
  - what
- id: up-sender
  source: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  file: PDesignNFT.sol
  line: 434
  has: require(msg.sender == 0x037De5D8124C47FEaCAA4165501B394d4FFAea93);
  says: upgradeTo accepts only this sender
  for:
  - upgradeable
- id: up-sig
  source: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  file: PDesignNFT.sol
  line: 438
  has: require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);
  says: upgradeTo also needs a signature of this fixed key, then sets a new implementation
  for:
  - upgradeable
- id: alt-nonce
  nonce: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: 0
  says: the alternate signer key has never sent a transaction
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
- who: r-0c6e8671, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PDesign NFT proxy (verified): buyNewToken needs an ECDSA signature from the owner or the stored alternate
    signer; open (a dummy call fails only on the signer). The live owner (nonce 5) can replace the alternate signer
    with setAltSigner. Candidate: who holds that key stays a question. The proxy''s upgradeTo needs a signature
    from a key fixed in its code: a second issue, added as its own row. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PDesign NFT proxy (verified): buyNewToken needs an ECDSA signature from the owner or the stored alternate signer; open (a dummy call fails only on the signer). The live owner (nonce 5) can replace ..."
  claims: "61e1bbe74faf5b500fda6709d169d05df3e3c48582b8ae5787f3a6054cabe95e"
related:
- erc721standardcollection-0c6e8671-fixed-signer
---

## What happens

This NFT collection sells new tokens to buyers who send ETH with a signature of the owner or a stored alternate signer, recovered with ECDSA. If the signing key's account takes real code, its signatures fail; an EIP-7702 delegation keeps working. No token has been minted yet and it holds no ETH.

## Evidence

- [buyNewToken](https://etherscan.io/address/0xe45e2871206f722ffffabb958933b240cdff564e#code) recovers the signer and accepts only the owner or the alternate signer.
- [setAltSigner](https://etherscan.io/address/0xe45e2871206f722ffffabb958933b240cdff564e#code) lets the owner replace the alternate signer.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (PDesign NFT) whose constructor set the implementation ERC721StandardCollection and ran init with alternate signer 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52. buyNewToken (lines 1876-1901) checks the price window in the signed data (_currentPrice), that version equals the owner's active version (line 1887; the owner resets it with updateVersion, line 1506), that the hash is not cancelled, then recovers the signer with ECDSA (line 1892) and requires it to be owner() or alternateSignerAddress (line 1648). No pause or cap guards the path; it is open at the block. The owner (EOA 0x037de5d8124c47feacaa4165501b394d4ffaea93, nonce 5) can replace the alternate signer with setAltSigner (line 1481) and move ownership with transferOwnership (line 331), by direct call. The alternate signer is an EOA that has never sent a transaction. The owner can also mint directly with mint (line 1790), without a signature, but buyers paying ETH need a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _checkValidSigner compares the recovered address only (line 1648); the source has no isValidSignature call.
- Ruled out: an unused implementation: this proxy was initialized in its own storage (owner 0x037de5d8124c47feacaa4165501b394d4ffaea93, name PDesign NFT).
- Ruled out: a fixed gas amount: recovery goes through OpenZeppelin ECDSA's ecrecover, which forwards all gas.
- Ruled out: a separate issue on the proxy: upgradeTo (PDesignNFT.sol lines 426-445) requires the sender 0x037de5d8124c47feacaa4165501b394d4ffaea93 and an ECDSA signature of 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52, both fixed in the proxy's code; if that signer's account takes real code, upgrades stop. That is a fixed-signer issue for a card of its own.
- Ruled out: secondary sales (buyToken) check the selling holder's own signature; no token exists at the block, so that path has nothing to sell.

### Questions

- Who holds the alternate signer key 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52 (the source says the platform Easely powers lazy sales; nothing on chain names the holder), and which team runs this collection?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
