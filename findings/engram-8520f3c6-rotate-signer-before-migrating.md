---
id: engram-8520f3c6-rotate-signer-before-migrating
format: 2
title: Engram minting stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the stored signer moves its account to real code, and the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a'
  name: Engram
  code: verified
  code_url: https://etherscan.io/address/0xae91d99b99ea686897676c6fe10b15f73e848f8f#code
  proxy_of: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  copies: 2
  family: cd5c64c65128a058f564ab0512a320cf
  upgradeable: 'yes'
  admin: '0xee14107e368df062d2111f7e819a61646359d2f0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signature verifier key with setSignatureVerifier before the signer's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: contracts/Engram.sol
  lines:
  - 35
  - 40
  has: if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizableHash();
  says: hasValidSignature recovers with ECDSA and compares with the stored signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: contracts/Engram.sol
  lines:
  - 43
  - 46
  has: hasValidSignature(_signature, abi.encodePacked(msg.sender))
  says: mint requires a signature over the caller's address
  for:
  - evidence-1
  - what
- id: mint-token
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: contracts/Engram.sol
  line: 57
  has: _mint(msg.sender, tokenCount);
  says: mint creates an ERC-721 token for the caller
  for:
  - what
- id: soulbound-transfer
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: contracts/ERC721NonTransferrableUpgradeable.sol
  lines:
  - 14
  - 20
  has: revert TokenTransferDisabled();
  says: transferFrom always reverts with TokenTransferDisabled
  for:
  - what
- id: soulbound-safe
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: contracts/ERC721NonTransferrableUpgradeable.sol
  lines:
  - 25
  - 31
  has: revert TokenTransferDisabled();
  says: safeTransferFrom always reverts with TokenTransferDisabled
  for:
  - what
- id: soulbound-safe-data
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: contracts/ERC721NonTransferrableUpgradeable.sol
  lines:
  - 33
  - 40
  has: revert TokenTransferDisabled();
  says: safeTransferFrom with data always reverts with TokenTransferDisabled
  for:
  - what
- id: claim
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: contracts/Engram.sol
  lines:
  - 62
  - 65
  has: hasValidSignature(_signature, abi.encodePacked(msg.sender, _tokenId, _username))
  says: claimUsername requires a signature over the caller, token and username
  for:
  - evidence-1
  - what
- id: setter
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: contracts/Engram.sol
  lines:
  - 84
  - 89
  has: function setSignatureVerifier(address _signatureVerifier) external onlyOwner
  says: setSignatureVerifier replaces the stored key and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: contracts/Engram.sol
  line: 99
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can also upgrade the implementation
  for:
  - notes
- id: zero
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a zero ecrecover result is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0xae91d99b99ea686897676c6fe10b15f73e848f8f'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 90
  - 94
  has: _throwError(error);
  says: recover reverts when tryRecover reports an error
  for:
  - what
- id: owner
  call: '0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a'
  fn: owner()(address)
  is: '0xee14107e368df062d2111f7e819a61646359d2f0'
  says: the owner at the block is 0xee14107e368df062d2111f7e819a61646359d2f0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xee14107e368df062d2111f7e819a61646359d2f0'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xee14107e368df062d2111f7e819a61646359d2f0'
  min: 1
  says: the owner has sent transactions and is a live key at the block
  for:
  - action
  - what
- id: paused
  call: '0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: tokens
  storage: '0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a'
  slot: '0x103'
  is: '0x5'
  says: tokenCount is 5, so five tokens have been minted
  for:
  - evidence-3
  - what
- id: signer
  storage: '0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a'
  slot: '0x102'
  is: '0x000000000000000000000000a17271ea81c8362cbf5061aa86106fb747eca779'
  says: the stored signatureVerifier is 0xa17271ea81c8362cbf5061aa86106fb747eca779
  for:
  - evidence-3
  - what
- id: verifier-slot
  call: '0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a'
  fn: mint(bytes,bytes,string)()
  args:
  - '0xb6a29ea281e5a1d968c9864d342c219913fd25250a7b855a478d7b70a0162c2f11c33b531b0c57f2c2ffb445e9b4d06ad9ef7240bd88c848c3961da2d666d7e11c'
  - 0x
  - ''
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000102': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: replacing slot 258 with a fresh signer lets its signature mint; the same call reverts UnrecognizableHash
    without it
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xa17271ea81c8362cbf5061aa86106fb747eca779'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xa17271ea81c8362cbf5061aa86106fb747eca779'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - notes
- id: initialized
  call: '0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a'
  fn: initialize()
  reverts_with: 'Initializable: contract is already initialized'
  says: the proxy is already initialized and in use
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
- who: r-8520f3c6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Engram proxy 0x8520f3c6 (implementation 0xae91d99b): hasValidSignature (Engram.sol lines 35-40) recovers
    with ECDSA and compares with the stored signatureVerifier; mint (lines 43-60) and claimUsername (lines 62-65)
    require it; setSignatureVerifier is onlyOwner and the owner 0xee14107e is a live EOA (nonce 13). PQ-17 INFORMATIONAL
    migration notice (candidate, source): unpaused, five tokens minted; the stored signer 0xa17271ea has no code
    and nonce 0; breaks only if that account takes real code. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: hasValidSignature recovers with ECDSA and compares with the stored signatureVerifier; mint and claimUsername are gated by it; setSignatureVerifier is onlyOwner and the owner is a live EOA; the proxy is unpaused with five tokens minted and the stored signer has no code; checks all re-ran green at block 26,438,999."
  claims: "041f323b81f36c8a73130734ac467e99310a004ebdaadd5e36609728cf1af58c"
related: []
---

## What happens

Engram mints soulbound tokens; minting or claiming a username needs a stored key's signature. It is unpaused with five tokens minted, and its owner can replace the key. If the key's account takes real code, recovery fails and both calls revert until rotated; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xae91d99b99ea686897676c6fe10b15f73e848f8f#code) checks mint and claimUsername with ECDSA, comparing the recovered address with the stored signature verifier.
- [setSignatureVerifier](https://etherscan.io/address/0xae91d99b99ea686897676c6fe10b15f73e848f8f#code) replaces the stored key and is restricted to the [owner](https://etherscan.io/address/0xee14107e368df062d2111f7e819a61646359d2f0#code).
- The contract is unpaused with five tokens minted, and the stored signer [0xa172...a779](https://etherscan.io/address/0xa17271ea81c8362cbf5061aa86106fb747eca779) has no code.

## Reviewer notes

### Mechanism

At 0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a the ERC-1967 proxy delegates to Engram at 0xae91d99b99ea686897676c6fe10b15f73e848f8f. The hasValidSignature modifier (Engram.sol lines 35-40) hashes keccak256(message) with toEthSignedMessageHash and calls recover(_signature); it reverts UnrecognizableHash unless the recovered address equals the stored signatureVerifier. mint (lines 43-60) signs over abi.encodePacked(msg.sender) and claimUsername (lines 62-69) over abi.encodePacked(msg.sender, _tokenId, _username). setSignatureVerifier (lines 84-89) is onlyOwner; the owner at the block is 0xEe14107e368DF062D2111f7E819a61646359D2f0, an EOA with nonce 13. At the block paused() is false, tokenCount (storage slot 259) is 5, and signatureVerifier (storage slot 258) is 0xa17271ea81c8362cbf5061aa86106fb747eca779, an account with no code and nonce 0. ECDSAUpgradeable.recover reverts on a zero ecrecover result (lines 90-94 and 157-160), so if that account takes real code both signed functions revert for every caller until the owner replaces the key; an EIP-7702 delegation still recovers. The owner can also upgrade the implementation through UUPS (_authorizeUpgrade, onlyOwner, line 99).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or a signer-code branch: hasValidSignature only calls ECDSAUpgradeable.recover and compares with signatureVerifier (Engram.sol lines 35-40); no other recovery exists in the source.
- Ruled out: Signer unset or already a contract: slot 258 holds 0xa17271ea81c8362cbf5061aa86106fb747eca779, an account with no code and nonce 0 at the block, so it signs normally today.
- Ruled out: Slot 258 is the key the code checks: overriding it with a fresh signer lets that signer's signature mint, and without the override the same call reverts UnrecognizableHash.
- Ruled out: Path closed or dormant: paused() is false at the block, initialize() already reverts, and owner 0xEe14107e368DF062D2111f7E819a61646359D2f0 is an EOA with nonce 13 that can call setSignatureVerifier.
- Ruled out: Recheck later (PQ-15): the signature is presented and checked in the same call (mint, claimUsername); no party relies on it before a later on-chain check.
- Ruled out: Direct path: no function mints or sets a username without the signature; mint and claimUsername both carry hasValidSignature.
- Ruled out: Fixed gas (PQ-14): the recovery is Solidity's builtin ecrecover inside ECDSAUpgradeable.tryRecover; no call forwards a constant gas amount.
- Ruled out: Other addresses with this code: the row counts 2; this card covers this address only, which is initialized, unpaused and has five minted tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
