---
id: erc721randomizedcollectionv2-a8e7092e-rotate-signer-before-migrating
format: 2
title: Deadly Ducks mint signers must rotate their keys before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signing account takes real code; the owner can replace the mint signer, but not the
  upgrade's key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  name: ERC721RandomizedCollectionV2
  code: verified
  code_url: https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code
  proxy_of: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Replace the alternate signer before it takes real code, and keep that key code-free: the proxy''s upgrade
  needs its signature.'
evidence_level: source
checks:
- id: proxy-code
  code: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  is: contract
  bytes: 1608
  says: this address is a 1,608-byte contract, the collection's proxy
  for:
  - notes
- id: name
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: name()(string)
  is: Deadly Ducks
  says: the collection answers the name Deadly Ducks
  for:
  - what
- id: recover-mint
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 2376
  - 2377
  has: hash.recover(signature);
  says: mint recovers the signer from the signature and passes it to _checkValidSigner
  for:
  - evidence-1
  - what
- id: recover-allow
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 2302
  - 2303
  has: hash.recover(signature);
  says: mintAllow recovers the signer the same way before minting
  for:
  - evidence-1
- id: valid-signer
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 1974
  - 1978
  has: signer == owner() || signer == alternateSignerAddress
  says: a recovered signer counts only as the owner or the stored alternate signer
  for:
  - evidence-1
  - justification
  - what
- id: zero-reverts
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 1528
  - 1531
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an invalid signature
  for:
  - what
- id: throws
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 1540
  - 1549
  has: _throwError(error);
  says: recover reverts on that error, so the mint call reverts
  for:
  - what
- id: set-alt
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 1747
  - 1750
  has: alternateSignerAddress = alt;
  says: setAltSigner, owner only, replaces the stored alternate signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: owner()(address)
  is: '0x1445050598d6aeb9737787459daa704e78a8869e'
  says: the collection's owner at the block
  for:
  - evidence-2
- id: owner-code
  code: '0x1445050598d6aeb9737787459daa704e78a8869e'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x1445050598d6aeb9737787459daa704e78a8869e'
  is: 4
  says: the owner has sent four transactions, so its key is in use
  for:
  - evidence-2
- id: alt
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: alternateSignerAddress()(address)
  is: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  says: the stored alternate signer at the block is 0x1BAA…6c52
  for:
  - action
  - evidence-3
  - what
- id: alt-code
  code: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: empty
  says: the alternate signer's account holds no code at the block
  for:
  - evidence-3
- id: alt-nonce
  nonce: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: 0
  says: the alternate signer has never sent a transaction, so its key is presumed live
  for:
  - notes
- id: minted
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: totalMinted()(uint256)
  is: 19
  says: 19 tokens are minted at the block
  for:
  - what
- id: cap
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: maxSupply()(uint256)
  is: 3333
  says: the supply cap is 3,333 tokens
  for:
  - what
- id: revealed
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: isRevealed()(bool)
  is: false
  says: the collection is not revealed, so minting still runs in sequence
  for:
  - what
- id: version
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: getActiveVersion(address)(uint256)
  args:
  - '0x1445050598d6aeb9737787459daa704e78a8869e'
  is: 0
  says: the owner's active signature version is 0, which a mint signature carries
  for:
  - what
- id: mint-live
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: mint(uint256,uint256,uint256,uint256[4],bytes)
  args:
  - 0
  - 0
  - 1
  - - 0
    - 0
    - 1
    - 2
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x25b54d8fc7a9bd3c3f11a974981add1aee2611f8'
  reverts_with: 'ECDSA: invalid signature ''v'' value'
  says: a mint with version 0 passes the supply, limit and price gates and fails only at the signature
  for:
  - what
- id: init-locked
  call: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  fn: init(bool[2],address[3],uint256[6],string[3])
  args:
  - - false
    - false
  - - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
  - - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - - ''
    - ''
    - ''
  from: '0x25b54d8fc7a9bd3c3f11a974981add1aee2611f8'
  reverts_with: Already has be initiated
  says: init cannot run again, so owner and alternate signer change only through their setters
  for:
  - notes
- id: upgrade
  source: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  file: DeadlyDucks.sol
  lines:
  - 426
  - 445
  has: StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
  says: upgradeTo writes the implementation slot, so the proxy can be upgraded
  for:
  - upgradeable
- id: upgrade-key
  source: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  file: DeadlyDucks.sol
  lines:
  - 433
  - 438
  has: require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);
  says: the upgrade needs a signature by the alternate signer's address, a literal in the code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade-sender
  source: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  file: DeadlyDucks.sol
  line: 434
  has: require(msg.sender == 0x1445050598d6Aeb9737787459DaA704e78A8869e);
  says: the upgrade must come from the owner's address, a literal in the code
  for:
  - notes
- id: upgrade-const
  bytecode: '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  has: 1baad9bfa20eb279d2e3f3e859e3ae9dde666c52
  says: the upgrade key's address is a constant in the proxy's own runtime code
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  has: 1626ba7e
  absent: true
  says: the implementation holds no final ERC-1271 selector, so a signer with real code has no other path
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector either
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa8e7092e48de253077f4b0adcff102523551ad3a'
  is: 0
  says: the collection holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a8e7092e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Deadly Ducks runs the Easely collection code and is open (19 of 3,333 minted, not revealed): its
    mints need an ECDSA signature from the owner or the stored alternate signer 0x1BAA...6c52 (no code), and that
    same key is a literal in the proxy''s own upgradeTo, which also requires the owner as sender. INFORMATIONAL,
    PQ-17: nothing fails unless a key takes real code, and the owner can set another alternate signer or keep the
    fixed key code-free. The fixed upgrade key is folded into this card''s action rather than a second row, as the
    settled sibling card did; the seller-signed resale path is a different issue and is named in the notes. Refuter
    agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mints accept only the owner or the stored alternate signer, recovered with ECDSA, and 19 of 3,333 are minted so the mint is open; the same key is a literal in the proxy's upgradeTo. PQ-17 and INFORMATIONAL fit."
  claims: "e71b87d4a207d05767de2fa923c58d587dc9e11669618af81f6a649c165e0ac6"
related: []
---

## What happens

Deadly Ducks mints against an ECDSA signature from its owner or a stored alternate signer the owner can replace; 19 of 3,333 minted, none revealed. A signer with real code is refused; an EIP-7702 delegation keeps working. That key also signs the proxy's upgrades, its address fixed in code.

## Evidence

- [mint and mintAllow](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) recover the signer with ECDSA and accept only the owner or the stored alternate signer.
- [setAltSigner](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) replaces the alternate signer; only the owner, an account without code that has sent transactions, can call it.
- The alternate signer at the block is [0x1BAA…6c52](https://etherscan.io/address/0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52), an account without code, and the proxy's upgrade needs its signature.

## Reviewer notes

### Mechanism

This proxy delegates every call to ERC721RandomizedCollectionV2 at 0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489 and keeps its own state. mint (ERC721RandomizedCollectionV2.sol lines 2348-2383) and mintAllow (lines 2267-2309) recover the signer with OpenZeppelin ECDSA (lines 2376, 2302), which treats a zero recovery as an error (lines 1528-1531) and reverts (lines 1540-1549); _checkValidSigner (lines 1974-1978) accepts only owner() or alternateSignerAddress. setAltSigner (lines 1747-1750, onlyOwner) replaces the alternate signer; transferOwnership (line 358) replaces the owner. At the block the owner is 0x1445050598d6aeb9737787459daa704e78a8869e (no code, nonce 4) and the alternate signer is 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52 (no code, nonce 0). The mint is open: totalMinted 19, maxSupply 3,333, not revealed, active version 0, and a zero-signature call passes every earlier gate and reverts at the recovery. The proxy's own code (DeadlyDucks.sol lines 426-445) writes the implementation slot only in upgradeTo, which requires msg.sender 0x1445… and a signature by 0x1baa…, both literals in that code and a bytecode constant, so no function here can replace that key. Under EIP-8151 a signer whose account has real code recovers no address, so mints signed by it revert; the other signer still works and the owner can name a new alternate signer by a direct call. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a mint without a signature: mint and mintAllow are the only functions that reach _mintRandom, and both require a recovered signer.
- Ruled out: a fixed gas amount on the way to the recovery: the mint calls Solidity's ecrecover, which forwards all gas, so nothing fails on activation day.
- Ruled out: a sale that has ended or is paused: 19 of 3,333 minted, unrevealed, no pause or closed flag in the code, and a call with a zero signature reaches the recovery.
- Ruled out: init being run again to change the owner or the signer: it reverts with 'Already has be initiated'.
- Ruled out: the upgrade key as a separate root issue: the proxy's upgradeTo needs a signature by 0x1baa…, a literal in the proxy's code that setAltSigner cannot change; it is part of this card's action instead of a second card.
- Ruled out: the secondary-sale path: buyToken (line 1822) checks the seller's own signature for a resale, which the seller can also do by transferring the token directly; a different root issue, not this card.
- Ruled out: a balance at stake: the address holds no ETH at the block (getEthBalance 0); what a migrating signer costs here is the mint and the upgrades, not funds held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
