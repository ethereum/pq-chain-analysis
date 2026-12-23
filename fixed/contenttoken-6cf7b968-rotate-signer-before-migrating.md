---
id: contenttoken-6cf7b968-rotate-signer-before-migrating
format: 2
title: ContentToken minting stops if its relayer signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  name: ContentToken
  code: verified
  code_url: https://etherscan.io/address/0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0#code
  copies: 2
  family: ab0352587e1de4351caacda0f114a4a0
  upgradeable: 'no'
  admin: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the relayer signer with setRelayerSigner before moving the owner account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  file: ContentToken.sol
  line: 4223
  has: address recoveredSigner = ethSignedMessageHash.recover(signature);
  says: mintReward recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  file: ContentToken.sol
  line: 4224
  has: require(recoveredSigner == relayerSigner, "Invalid server signature");
  says: the recovered address must equal the stored relayer signer
  for:
  - evidence-1
  - what
- id: hash
  source: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  file: ContentToken.sol
  line: 4219
  has: bytes32 messageHash = keccak256(abi.encodePacked(to, amount, fileHash, fileStats));
  says: the signed message covers the recipient, amount, file hash and stats
  for:
  - evidence-1
  - what
- id: mint
  source: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  file: ContentToken.sol
  line: 4234
  has: _mint(to, amount);
  says: a valid signature mints the tokens to the named recipient
  for:
  - what
- id: empty
  source: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  file: ContentToken.sol
  lines:
  - 907
  - 910
  has: if (signer == address(0)) {
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  file: ContentToken.sol
  line: 994
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts the mint call
  for:
  - what
- id: rotate
  source: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  file: ContentToken.sol
  lines:
  - 4200
  - 4202
  has: function setRelayerSigner(address _newSigner) external onlyOwner { relayerSigner = _newSigner; }
  says: only the owner can call setRelayerSigner, which replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  fn: relayerSigner()(address)
  is: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
  says: the stored relayer signer is set to this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  fn: owner()(address)
  is: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
  says: the owner that can replace the signer is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegation
  code: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer account holds an EIP-7702 delegation at the block
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
  is: 15
  says: the owner and signer account has sent transactions, so it is live
  for:
  - what
- id: supply
  call: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block
  for:
  - evidence-3
- id: no-1271
  selector: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 path for signers with code
  for:
  - notes
- id: proxy
  storage: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: code
  code: '0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0'
  is: contract
  bytes: 3994
  says: the address runs contract code itself, not an empty account or a delegation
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
- who: r-6cf7b968, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: ContentToken.mintReward recovers the signer with ECDSA and requires relayerSigner
    (ContentToken.sol 4223-4224); setRelayerSigner is onlyOwner (4200-4202) and the owner is the same account, which
    holds an EIP-7702 delegation at the block. The token has no supply and the contract holds no ETH at the block.
    Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintReward recovers with ECDSA and requires relayerSigner (ContentToken.sol:4223-4224); setRelayerSigner is onlyOwner (4200-4202); node: signer=owner=0xce54\u2026, 7702 delegation, supply 0."
  claims: "95b75a60d99c4b1e976dfb17c60cb127de5b368dfc3e553ddcf7c94607edfc23"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintReward recovers with ECDSA and requires relayerSigner (ContentToken.sol:4223-4224); setRelayerSigner is onlyOwner (4200-4202); node: signer=owner=0xce54\u2026, 7702 delegation, supply 0."
  claims: "95b75a60d99c4b1e976dfb17c60cb127de5b368dfc3e553ddcf7c94607edfc23"
related: []
---

## What happens

ContentToken mints tokens when its relayer signer signs the recipient, amount, file hash and stats. If that signer's account takes real code, EIP-8151 makes recovery return nothing and minting stops; an EIP-7702 delegation keeps working. The owner, the same account, can replace the signer first.

## Evidence

- [Verified source](https://etherscan.io/address/0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0#code) recovers the signer with ECDSA and requires it to equal the stored relayer signer.
- [setRelayerSigner](https://etherscan.io/address/0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0#code) lets the owner replace the signer; the [owner](https://etherscan.io/address/0xce547b1090c004be2e5f45e0908eff01745f9d3d) is the same account and holds an EIP-7702 delegation.
- The token's [total supply](https://etherscan.io/address/0x6cf7b9682c305b6b95f21cb44cd6f42c08394eb0#code) is zero.

## Reviewer notes

### Mechanism

`mintReward` (ContentToken.sol, lines 4207-4238) hashes `(to, amount, fileHash, fileStats)` with keccak256 (line 4219), applies the Ethereum signed-message prefix (line 4220), recovers the signer with OpenZeppelin `ECDSA.recover` (line 4223) and requires it to equal the stored `relayerSigner` (line 4224). A matching signature records the file hash in `ledger` and mints `amount` to `to` with `_mint` (line 4234). `relayerSigner` is a storage variable (line 4174), replaced only by `setRelayerSigner`, which is `onlyOwner` (lines 4200-4202). At block 26,438,999, `relayerSigner()` and `owner()` both return 0xce547b1090c004be2e5f45e0908eff01745f9d3d (storage slots 6 and 5); that account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b (23 bytes) and has nonce 15. Under EIP-8151 the recovery returns nothing once the recovered address has real code; OpenZeppelin reads address(0) (lines 907-910) and reverts with `ECDSAInvalidSignature` (line 994), so minting stops.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 or second signature path: ContentToken has only setRelayerSigner and mintReward (lines 4170-4239), and the ERC-1271 selector isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: Not a fixed-gas call: the recovery is the Solidity ecrecover builtin inside OpenZeppelin ECDSA (line 907), which forwards all gas; no constant gas amount is passed to the precompile.
- Ruled out: Not a signature re-checked later: mintReward recovers the signature and mints in the same call (lines 4223-4234), with no earlier step another party relies on.
- Ruled out: Not a user's own signature: the recovered address is compared with the stored relayerSigner, not with the caller or the recipient (lines 4223-4224).
- Ruled out: The key is set and the setter is live: relayerSigner() returns 0xce547b1090c004be2e5f45e0908eff01745f9d3d, owner() returns the same account, that account holds an EIP-7702 delegation and has nonce 15, and setRelayerSigner writes relayerSigner under onlyOwner (lines 4200-4202).
- Ruled out: Not an unused implementation or clone: this is the deployed ContentToken itself (verified source, contract code 3,994 bytes, EIP-1967 implementation slot empty) with owner and signer set.
- Ruled out: An EIP-7702 delegation at the signer still recovers under EIP-8151; the signer holds one at the block, so the path works today and after activation while the delegation stays; the notice applies only if the account takes real code.
- Ruled out: The dossier has no scan, use, signer or replay leads for this address; the finding rests on verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
