---
id: erc721randomizedcollectionv2-8d18efd4-rotate-signer-before-migrating
format: 2
title: Collection loses its upgrades if the alternate signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the alternate signer's account takes real code; the owner can replace it for mints
  but not for upgrades.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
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
action: 'Keep the alternate signer''s account free of real code: the proxy''s upgrade needs its signature and nothing
  can replace it.'
evidence_level: source
checks:
- id: recover-mint
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 2376
  - 2377
  has: address signer = hash.recover(signature); _checkValidSigner(signer);
  says: mint recovers the signer with ECDSA and checks it against the owner or the alternate signer
  for:
  - evidence-1
  - what
- id: recover-allow
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 2302
  - 2303
  has: address signer = hash.recover(signature); _checkValidSigner(signer);
  says: mintAllow recovers the signer with ECDSA and checks it the same way
  for:
  - evidence-1
  - what
- id: valid-signer
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 1974
  - 1978
  has: signer == owner() || signer == alternateSignerAddress
  says: only the owner or the stored alternate signer is accepted
  for:
  - evidence-1
  - what
- id: zero-reverts
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 1528
  - 1530
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error
  for:
  - justification
  - what
- id: throw-error
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  line: 1368
  has: 'revert("ECDSA: invalid signature");'
  says: that error reverts the call, so a signer the precompile skips cannot mint
  for:
  - what
- id: setter
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  lines:
  - 1747
  - 1748
  has: function setAltSigner(address alt) external onlyOwner {
  says: setAltSigner, callable by the owner only, replaces the stored alternate signer
  for:
  - evidence-2
  - justification
  - what
- id: owner-transfer
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  line: 358
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner's own key can be replaced too, by the owner
  for:
  - justification
  - what
- id: only-owner
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  line: 339
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares the caller with owner()
  for:
  - evidence-2
- id: owner
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: owner()(address)
  is: '0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-code
  code: '0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3'
  is: empty
  says: the owner's account has no code, so it can sign and send
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3'
  min: 321
  says: the owner has sent at least 321 transactions
  for:
  - evidence-2
- id: owner-can-set
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  data: '0x17b0ba720000000000000000000000000000000000000000000000000000000000000002'
  from: '0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3'
  is: 0x
  says: a setAltSigner call sent by the owner succeeds
  for:
  - evidence-2
- id: only-owner-reverts
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  data: '0x17b0ba720000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner cannot replace the alternate signer
  for:
  - evidence-2
- id: alt
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: alternateSignerAddress()(address)
  is: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  says: the alternate signer at the block
  for:
  - action
- id: alt-code
  code: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: empty
  says: the alternate signer's account has no code
  for:
  - action
- id: alt-nonce
  nonce: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: 0
  says: 'the alternate signer has sent no transaction: presumed live'
  for:
  - action
- id: minted
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: totalMinted()(uint256)
  is: 2556
  says: every token the collection can hold has been minted
  for:
  - evidence-3
  - what
- id: supply
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: maxSupply()(uint256)
  is: 2556
  says: the cap is 2,556 tokens
  for:
  - evidence-3
  - what
- id: revealed
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: isRevealed()(bool)
  is: true
  says: the collection is revealed
  for:
  - what
- id: mint-closed
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: mint(uint256,uint256,uint256,uint256[4],bytes)
  args:
  - 0
  - 1
  - 1
  - - 0
    - 0
    - 0
    - 0
  - 0x
  reverts_with: Over token supply limit
  says: a mint of one token reverts at the supply check
  for:
  - what
- id: mintallow-closed
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: mintAllow(address,uint256,uint256,uint256,uint256,uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 0
  - 0
  - 1
  - 1
  - 0x
  reverts_with: Over token supply limit
  says: an allow-list mint of one token reverts at the supply check
  for:
  - what
- id: init-once
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  line: 2130
  has: require(!hasInit, "Already has be initiated");
  says: init refuses a second call, so the cap is set only once
  for:
  - what
- id: cap-set
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  line: 2142
  has: maxSupply = uints[3];
  says: the cap is set in init
  for:
  - what
- id: lock-guard
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  line: 2187
  has: require(!_notSequentialMint, "The token URI has already been set");
  says: the only other write of the cap runs before the reveal only
  for:
  - what
- id: lock-reverts
  call: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: lockTokenURI(string,bool)
  args:
  - x
  - false
  reverts_with: The token URI has already been set
  says: the reveal call cannot run again, even from the owner
  from: '0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3'
  for:
  - what
- id: upgrade-fn
  selector: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  fn: upgradeTo(address,bytes,bool,uint8,bytes32,bytes32)
  says: the proxy has its own upgrade function
  for:
  - evidence-3
  - upgradeable
  - what
- id: upgrade-sender
  source: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  file: PugzNotDrugzEpilogue.sol
  line: 510
  has: require(msg.sender == 0xa2eBc24F7B49E9Feeba0716a9a4B0B0B402411b3);
  says: an upgrade must be sent by the owner's account
  for:
  - action
  - upgradeable
  - what
- id: upgrade-key
  source: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  file: PugzNotDrugzEpilogue.sol
  line: 514
  has: require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);
  says: an upgrade also needs a signature by the alternate signer, a key fixed in the proxy's code
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: upgrade-writes
  source: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  file: PugzNotDrugzEpilogue.sol
  line: 516
  has: StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
  says: upgradeTo is what replaces the implementation
  for:
  - upgradeable
  - what
- id: impl-slot
  storage: '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  says: the proxy runs the implementation's code
  for:
  - upgradeable
  - what
- id: no-1271
  bytecode: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector either
  for:
  - notes
- id: seller-sig
  source: '0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489'
  file: ERC721RandomizedCollectionV2.sol
  line: 2004
  has: hash.recover(signature) == seller,
  says: the resale path checks the seller's own signature, not the stored signer
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d18efd4f816ec82a649ceef2ada94d5f45114a9'
  is: '0'
  says: the address holds no ETH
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
- who: r-8d18efd4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pugz not Drugz Epilogue runs the Easely collection code and is fully minted (2,556 of 2,556; a one-token
    mint reverts Over token supply limit), so its signed mint is shut. The live path is the proxy''s own upgradeTo,
    which requires the owner as sender and a signature from the fixed key 0x1BAAd9BF...6c52, an account with no
    code; setAltSigner is owner-only for the mint path. INFORMATIONAL, PQ-17: the notice is that this fixed key
    must stay free of real code. The same key is carded in the settled sibling card on this code family, so it is
    named here rather than filed twice. Refuter agreed; the card was resubmitted unchanged under the lane holder,
    which kept its answer as refute-before-edit.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mints accept only the owner or the stored alternate signer, recovered with ECDSA; all 2,556 tokens are minted so minting reverts today, and the same key signs the proxy's upgrades, where the address is fixed in code. PQ-17 and INFORMATIONAL fit, and the card states both the closed mint and the fixed upgrade key."
  claims: "2aa4cc6df33f11588586394d0ad7130e1f97a0cc41bbfcd16e0bde34792a0dbe"
related: []
---

## What happens

Mints need an ECDSA signature from the owner or a stored alternate signer the owner can replace; a signer with real code is refused, an EIP-7702 delegation still signs. All 2,556 tokens are minted, so minting reverts today. The same key also signs the proxy's upgrades, where nothing can replace it.

## Evidence

- [mint and mintAllow](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) accept only the owner or the stored alternate signer, recovered with ECDSA.
- [setAltSigner](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) replaces the alternate signer; only the owner 0xa2eB…11b3, an account without code, can call it.
- All 2,556 tokens are minted. [The proxy](https://etherscan.io/address/0x8d18efd4f816ec82a649ceef2ada94d5f45114a9#code) needs the same signer's signature to upgrade and cannot replace it.

## Reviewer notes

### Mechanism

The proxy delegates every call to the implementation, so owner() and alternateSignerAddress() are the proxy's own storage. mint (line 2376) and mintAllow (line 2302) recover the signer with OpenZeppelin ECDSA, which reverts with "ECDSA: invalid signature" when ecrecover returns no address (lines 1368, 1528-1530), and _checkValidSigner (lines 1974-1978) accepts only owner() or alternateSignerAddress. setAltSigner (line 1747, onlyOwner) replaces the alternate signer and transferOwnership (line 358) replaces the owner; at the block the owner is 0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3 (no code, nonce 321) and the alternate signer is 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52 (no code, nonce 0, presumed live). totalMinted and maxSupply are both 2,556, so both mints revert "Over token supply limit" for any amount above zero; maxSupply is written only in init (line 2142, once: line 2130) and in lockTokenURI (line 2194), which runs only before the reveal and only lowers it, and the collection is revealed. Minting again needs another implementation, and the proxy's own upgradeTo (lines 502-516) needs msg.sender == the owner (line 510) and an ECDSA signature by 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52, a key fixed in the proxy's code (line 514). The other _checkValidSigner calls (lines 2236, 2250, 2320, 2334) compare msg.sender, not a recovery, so the change does not touch them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: a mint without a signature: _mintRandom is called only from mint and mintAllow.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all gas.
- Ruled out: the resale path: buyToken checks the seller's own signature (line 2004), not the stored signer.
- Ruled out: closing this row as not affected because the collection is fully minted: the signed mint is shut, but the same key is the only signature the proxy's upgrade accepts.
- Ruled out: a separate card for the proxy's fixed upgrade key: it is the same 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52, named here because the action depends on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
