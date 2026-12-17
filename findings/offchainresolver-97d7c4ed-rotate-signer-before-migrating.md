---
id: offchainresolver-97d7c4ed-rotate-signer-before-migrating
format: 2
title: Offchain resolver refuses a signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a stored signer's account takes real code; the owner Safe can replace that
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a#code
  copies: 2
  family: 3ded2321cf2f505e501e181fb3fbc60d
  upgradeable: 'no'
  admin: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any stored signer with setSigners and removeSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: ens-src
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: contracts/OffChainResolver.sol
  line: 17
  has: Implements an ENS resolver that directs all queries to a CCIP read gateway.
  says: the contract describes itself as an ENS resolver that directs queries to a CCIP read gateway
  for:
  - what
- id: lookup-src
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: contracts/OffChainResolver.sol
  lines:
  - 81
  - 92
  has: revert OffchainLookup(
  says: resolve reverts with OffchainLookup, sending clients to the stored url and naming resolveWithProof as the
    callback
  for:
  - what
- id: callback-src
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: contracts/OffChainResolver.sol
  line: 98
  has: (address signer, bytes memory result) = SignatureVerifier.verify(extraData, response);
  says: resolveWithProof obtains the signer and result from SignatureVerifier.verify
  for:
  - evidence-1
  - what
- id: require-signer
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: contracts/OffChainResolver.sol
  lines:
  - 99
  - 101
  has: 'require( signers[signer], "SignatureVerifier: Invalid sigature");'
  says: resolveWithProof requires the recovered signer to be in the stored signers mapping
  for:
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: contracts/SignatureVerifier.sol
  line: 27
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway response signature is recovered with OpenZeppelin ECDSA over a hash bound to this address, expiry,
    request and result
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-src
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: recovery uses the ecrecover precompile and a zero result is treated as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: an invalid or zero recovery reverts, so resolveWithProof returns nothing for it
  for:
  - evidence-1
  - justification
  - what
- id: setsigners-src
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: contracts/OffChainResolver.sol
  lines:
  - 128
  - 133
  has: function setSigners(address[] calldata _signers) external onlyOwner {
  says: setSigners adds signer addresses and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removesigner-src
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: contracts/OffChainResolver.sol
  lines:
  - 140
  - 143
  has: function removeSigner(address _signer) external onlyOwner {
  says: removeSigner unmarks a signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner-src
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 66
  has: if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender()); }
  says: onlyOwner compares the caller with owner() and reverts for any other account
  for:
  - action
  - evidence-2
  - what
- id: env-src
  source: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  file: contracts/OffChainResolver.sol
  lines:
  - 31
  - 32
  has: The environment of the resolver. 0 for production - 1 for development.
  says: the source defines ENV 1 as development
  for:
  - what
- id: owner
  call: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  fn: owner()(address)
  is: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
  says: the owner that can call setSigners and removeSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-threshold
  call: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 of its owners' signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-owners
  call: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
  fn: getOwners()(address[])
  is:
  - '0xa13EFDd0d500cB9DA8140842cf624f1D5e273E10'
  - '0xB9e7de28c2e6C8F3C29Fc0e061485A34C5864614'
  - '0x5a655820821bf7af7B23566b34ce0CcBd9c9a37f'
  - '0x74C19105f358BAb85f8E9FDA9202A1326A714d89'
  - '0xFE972D3976F7cc5ba1C9b471D48362B82C6c5fDd'
  says: the owner Safe has five owner keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  call: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
  fn: nonce()(uint256)
  is: 14
  says: the owner Safe has executed 14 transactions
  for:
  - notes
- id: owner-version
  call: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe version 1.3.0
  for:
  - notes
- id: set-by-owner
  call: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  data: '0xa377266200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d0e06f86f772262f957f5c89bdaff419461d2115'
  from: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
  is: 0x
  says: setSigners simulated from the owner passes, so the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-by-other
  call: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  data: '0xa377266200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d0e06f86f772262f957f5c89bdaff419461d2115'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: the same setSigners call reverts OwnableUnauthorizedAccount for a non-owner
  for:
  - action
- id: signer-listed
  call: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  fn: signers(address)(bool)
  args:
  - '0xd0e06f86f772262f957f5c89bdaff419461d2115'
  is: true
  says: 0xd0e06f86f772262f957f5c89bdaff419461d2115 is in the stored signer set at the block
  for:
  - evidence-3
  - what
- id: signer-eoa
  code: '0xd0e06f86f772262f957f5c89bdaff419461d2115'
  is: empty
  says: that signer account holds no code at the block
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0xd0e06f86f772262f957f5c89bdaff419461d2115'
  is: 0
  says: the signer account has sent no transaction; it signs answers off chain
  for:
  - notes
- id: signer-added
  logs: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 19061951
  to: 19061951
  has: d0e06f86f772262f957f5c89bdaff419461d2115
  says: NewSigners at block 19,061,951 added 0xd0e06f86f772262f957f5c89bdaff419461d2115
  for:
  - evidence-3
- id: deploy-signers
  logs: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 19061708
  to: 19061708
  has: 2748bdb378aae458f322d17e0a0851c921d466e3
  says: NewSigners at deployment, block 19,061,708, names 0x2748bdb378aae458f322d17e0a0851c921d466e3
  for:
  - notes
- id: signer-removed
  logs: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  topic: '0xb0073c14ccc2332b5b461c0d2fb94366f38d3954a82745e74827aa0811c9f981'
  from: 19061952
  to: 19061952
  has: 2748bdb378aae458f322d17e0a0851c921d466e3
  says: RemovedSigner at block 19,061,952 removes 0x2748bdb378aae458f322d17e0a0851c921d466e3
  for:
  - notes
- id: owner-transfer
  logs: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 19325970
  to: 19325970
  has: dcc34c0da55cef7aed38bb749ad97dac12a9936c
  says: OwnershipTransferred at block 19,325,970 moves the owner to the Safe 0xdcc34c0da55cef7aed38bb749ad97dac12a9936c
  for:
  - notes
- id: no-1271
  bytecode: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: env
  call: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  fn: ENV()(uint256)
  is: 1
  says: the resolver is set to the development environment
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  is: 0
  says: the resolver holds no ETH at the block
  for:
  - notes
- id: code-here
  code: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  is: contract
  bytes: 4387
  says: this address runs the deployed contract code itself, not a proxy
  for:
  - notes
- id: impl-slot
  storage: '0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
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
- who: r-97d7c4ed-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OffchainResolver 0x97d7c4ed: resolve (OffChainResolver.sol 81-92) reverts OffchainLookup to urls[0]
    with resolveWithProof as callback; resolveWithProof (97-103) calls SignatureVerifier.verify (SignatureVerifier.sol
    25-32), which hashes the 0x1900/address(this)/expires/keccak(request)/keccak(result) tuple (13-15) and recovers
    with ECDSA.recover (27; ecrecover with all remaining gas 142, zero recovery reverts InvalidSignature 143-145,
    ECDSAInvalidSignature 167), then requires signers[signer] (99-101). setSigners (128-133) and removeSigner (140-143)
    are onlyOwner (Ownable.sol 63-66); owner() is Safe 0xdcc34c0da55cef7aed38bb749ad97dac12a9936c (1.3.0, threshold
    3, five codeless owners, nonce 14); setSigners simulated from the owner succeeds, from another address reverts.
    Signer 0xd0e06f86f772262f957f5c89bdaff419461d2115 is listed (added in a log) and holds no code. No ERC-1271
    selector in runtime code; standalone contract (no proxy, no initializer), configured (ENV 1 development). PQ-17
    migration notice INFORMATIONAL fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: resolve (OffChainResolver.sol 81-92) reverts OffchainLookup to urls[0] with resolveWithProof as callback; resolveWithProof (97-103) calls SignatureVerifier.verify (SignatureVerifier.sol 25-32), which hashes the 0x1900/address(this)/expires/keccak(request)/keccak(result) tuple (13-15) and recovers with ECDSA.recover (27; ecrecover with all remaining gas at 142, zero recovery reverts InvalidSignature 143-145, ECDSAInvalidSignature 167), then requires signers[signer] (99-101). setSigners (128-133) and removeSigner (140-143) are onlyOwner (Ownable.sol 63-66); owner() is Safe 0xdcc34c0da55cef7aed38bb749ad97dac12a9936c (1.3.0, threshold 3, five codeless owners, nonce 14); setSigners simulated from the owner succeeds, from another address reverts. Signer 0xd0e06f86f772262f957f5c89bdaff419461d2115 is listed (added in a log) and holds no code. No ERC-1271 selector in runtime code; standalone contract (no proxy, no initializer), configured (ENV 1 development). PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "7849124fff64aca5121f5e8a3fb280e40d8114d2983713f052a31d47d1c86efe"
related: []
---

## What happens

This ENS resolver, set to the development environment, sends lookups to its gateway URL and accepts answers only when ECDSA recovers a signer in its stored set. If a stored signer's account takes real code, its answers fail until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a#code) recovers the gateway signature with ECDSA and reverts unless it is a stored signer.
- [setSigners and removeSigner](https://etherscan.io/address/0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a#code) let the owner, a 3-of-5 Safe, replace a signer.
- The stored signer [0xd0e0…2115](https://etherscan.io/address/0xd0e06f86f772262f957f5c89bdaff419461d2115) is listed at the block and holds no code.

## Reviewer notes

### Mechanism

resolve (OffChainResolver.sol lines 81-92) reverts with OffchainLookup to the stored url, naming resolveWithProof as the callback. resolveWithProof (lines 97-103) calls SignatureVerifier.verify (SignatureVerifier.sol lines 25-32), which decodes (result, expires, sig), hashes 0x1900, address(this), expires, keccak(request) and keccak(result) (lines 13-15), and recovers the signer with ECDSA.recover (line 27). ECDSA.recover calls the ecrecover builtin with all remaining gas (ECDSA.sol line 142), treats a zero recovery as InvalidSignature (lines 143-145) and reverts ECDSAInvalidSignature (line 167). resolveWithProof requires signers[signer] (lines 99-101). setSigners (lines 128-133) and removeSigner (lines 140-143) are onlyOwner (Ownable.sol lines 63-66). At block 26,438,999 owner() is the Safe 0xdcc34c0d…936c (version 1.3.0, threshold 3, five owners, Safe nonce 14); setSigners simulated from it passes, from another account reverts OwnableUnauthorizedAccount. signers(0xd0e06f86…2115) is true; that account has no code and nonce 0. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and resolveWithProof refuses that signer's answers until the owner replaces it; an EIP-7702 delegation still recovers. No fixed gas amount sits on the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: resolveWithProof compares the ECDSA recovery with signers[signer] only (lines 97-103), and the bytecode holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: A failure with nobody migrating: the recovery is the ecrecover builtin with all remaining gas and the contract fixes no gas amount; the dossier lists no replay.
- Ruled out: A signature re-checked later after another party relied on it: resolveWithProof verifies and returns the answer in one view call; nothing checks a stored signature later, so this is a migration notice.
- Ruled out: An uninitialized or retired implementation: standalone contract (no proxy, no initializer) with its own owner, gateway URL, ENV 1 (development) and listed signer; it was configured after deployment (signer added at block 19,061,951; ownership moved to the Safe at block 19,325,970), so it is open at the block.
- Ruled out: The other copy 0x9acf316290aaa62edafdddac48b124032c36eb3c (same owner and deployer, ENV 0) has its own card offchainresolver-9acf3162-rotate-signer-before-migrating; this card covers this address alone. Later signer events past the blocks read were not scanned; the notice applies to every listed signer. The resolver holds 0 ETH and no priced tokens; names pointing here (none listed in the study's tables; registry logs not read) depend on its resolution service.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
