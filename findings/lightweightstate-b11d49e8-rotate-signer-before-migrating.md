---
id: lightweightstate-b11d49e8-rotate-signer-before-migrating
format: 2
title: LightweightState signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code; it can replace its key first with
  changeSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb11d49e873a1b4a8c54520a9b6a3c8e017afe7bb'
  name: LightweightState
  code: verified
  code_url: https://etherscan.io/address/0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a#code
  proxy_of: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  copies: 2
  family: 779b20b4b1bd7e178b9d2ddcb6750d5d
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace the signer key with changeSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: signer-slot
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 16
  has: address public signer;
  says: the contract keeps one signer address in storage
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 59
  has: address signer_ = signHash_.recover(signature_);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 61
  has: 'require(signer == signer_, "Signers: invalid signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: signed-state
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: contracts/LightweightState.sol
  line: 67
  has: _checkMerkleSignature(_getSignHash(gistData_, newIdentitiesStatesRoot_), proof_);
  says: signedTransitState checks the signer's signature on the state update
  for:
  - what
- id: rotate-check
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: contracts/LightweightState.sol
  line: 41
  has: _checkSignature(keccak256(newSignerPubKey_), signature_);
  says: changeSigner requires a signature by the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-set
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: contracts/LightweightState.sol
  line: 43
  has: signer = _convertPubKeyToAddress(newSignerPubKey_);
  says: changeSigner writes the new signer derived from the public key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-sig
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: contracts/LightweightState.sol
  lines:
  - 136
  - 141
  has: uint8(MethodId.AuthorizeUpgrade)
  says: the upgrade authorization uses the signer's signature
  for:
  - what
- id: upgrade-entry
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: '@rarimo/evm-bridge/bridge/proxy/UUPSSignableUpgradeable.sol'
  line: 16
  has: _authorizeUpgrade(newImplementation_, signature_);
  says: upgradeToWithSig passes the signature to the upgrade authorization
  for:
  - what
- id: signer-state
  call: '0xb11d49e873a1b4a8c54520a9b6a3c8e017afe7bb'
  fn: signer()(address)
  is: '0xFBCC100421aC00FDf826948e467f0c95fDE72e18'
  says: at the block the proxy's stored signer is 0xFBCC100421aC00FDf826948e467f0c95fDE72e18
  for:
  - action
  - what
- id: signer-code
  code: '0xfbcc100421ac00fdf826948e467f0c95fde72e18'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xfbcc100421ac00fdf826948e467f0c95fde72e18'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - what
- id: state-root
  call: '0xb11d49e873a1b4a8c54520a9b6a3c8e017afe7bb'
  fn: getIdentitiesStatesRootData(bytes32)((bytes32,uint256))
  args:
  - '0x8525629cb93fbe0a8355203e8018b2a4591f9b8ea3675a17753fff85e0a358b4'
  is:
  - '0x8525629cb93fbe0a8355203e8018b2a4591f9b8ea3675a17753fff85e0a358b4'
  - 1693433327
  says: the stored state root was recorded on 30 August 2023
  for:
  - evidence-3
- id: initialized
  call: '0xb11d49e873a1b4a8c54520a9b6a3c8e017afe7bb'
  fn: __LightweightState_init(address,address,string,string)
  args:
  - '0xFBCC100421aC00FDf826948e467f0c95fDE72e18'
  - '0x5ac96945a771d417B155Cb07A3D7E4b8e2F33FdE'
  - Rarimo
  - Ethereum
  reverts_with: 'Initializable: contract is already initialized'
  says: the proxy is already initialized
  for:
  - notes
- id: upgrade-off
  call: '0xb11d49e873a1b4a8c54520a9b6a3c8e017afe7bb'
  fn: upgradeTo(address)
  args:
  - '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  reverts_with: 'LightweightState: This upgrade method is off'
  says: the unsigned upgrade entry reverts
  for:
  - notes
- id: impl-signer
  call: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no signer set
  for:
  - notes
- id: no-1271
  selector: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - notes
- id: init-only
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 21
  has: function __Signers_init(address signer_, string calldata chainName_) public onlyInitializing
  says: the signer initializer runs only during initialization
  for:
  - notes
- id: source-change
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: contracts/LightweightState.sol
  lines:
  - 52
  - 57
  has: uint8(MethodId.ChangeSourceStateContract)
  says: changeSourceStateContract uses the signer's signature
  for:
  - notes
- id: merkle-sig
  source: '0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 72
  has: _checkSignature(merkleRoot_, signature_);
  says: the state update signature is checked against the stored signer
  for:
  - what
- id: reader-1
  call: "0xdf8d9c9f46785e1e333fdb67e1bfc06a4ad33a99"
  fn: "lightweightState()(address)"
  is: "0xb11d49e873a1b4a8c54520a9b6a3c8e017afe7bb"
  says: "a proof checker, QueryMTPValidator, reads this state"
  for: [notes]
- id: reader-2
  call: "0x50efb0370739ce41b39e08c600468caca2f8b26e"
  fn: "getQueryValidator(string)(address)"
  args: ["IDENTITY_PROOF"]
  is: "0xdf8d9c9f46785e1e333fdb67e1bfc06a4ad33a99"
  says: "the list of queries names that checker"
  for: [notes]
- id: reader-3
  call: "0x33674f6d7c68c3a616d76ec08b783cd5e630a6d1"
  fn: "zkpQueriesStorage()(address)"
  is: "0x50efb0370739ce41b39e08c600468caca2f8b26e"
  says: "IdentityVerifier uses that list"
  for: [notes]
- id: reader-3-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x33674f6d7c68c3a616d76ec08b783cd5e630a6d1"]
  is: 0
  says: "IdentityVerifier holds no ETH"
  for: [notes]
- id: reader-3-does
  source: "0xaf1ac80f3d0501f9262fa1cd15295b5677c4ef01"
  file: "contracts/IdentityVerifier.sol"
  line: 103
  has: "_identitiesProofInfo[identityId_] = IdentityProofInfo(msg.sender, true);"
  says: "it records that a caller has proved an identity, and pays nothing"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b11d49e8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): LightweightState trusts one stored ECDSA signer
    that can rotate with changeSigner (signed by the current signer) before its account takes real code; path is
    live. At block 26,438,999 the proxy is initialized with signer 0xFBCC... (no code, nonce 0), its implementation
    is uninitialized, upgradeTo without a signature reverts, no ERC-1271 path, value /bin/bash. Fix: replace the
    signer before that account takes real code. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature requires signer == recovered ECDSA address; changeSigner signed by current signer; unsigned upgrade reverts; no ERC-1271; signer code-less"
  claims: "e615aac7bfd8a1a7eabd160c959547392a144c38cb11be4624dcf5083e8abff4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One stored key signs states, its own replacement and upgrades, by ECDSA only. Its readers are a proof checker, a query list and IdentityVerifier, which records identities and pays nobody. Users submit signed states and can't make the key vouch: third-party, INFORMATIONAL."
  claims: "c821cd17e2f5794da6da6f15e46d9d72ca939e0b1910d3dfe5836384cf8f4a91"
related: []
---

## What happens

A stored ECDSA signer authorises state updates, signer changes and upgrades. It is set with no code at the block, so the signed path is live. If its account takes real code, its signatures are refused and signed actions stop; an EIP-7702 delegation still works. changeSigner replaces the key.

## Evidence

- The [verified source](https://etherscan.io/address/0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a#code) recovers each signature with ECDSA and requires it to equal the stored signer.
- [changeSigner](https://etherscan.io/address/0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a#code) takes a signature by the current signer and sets the signer from the new public key.
- The [signer account](https://etherscan.io/address/0xFBCC100421aC00FDf826948e467f0c95fDE72e18) has no code at the block; the stored state root was recorded on 30 August 2023.

## Reviewer notes

### Mechanism

The proxy 0xb11d49e873a1b4a8c54520a9b6a3c8e017afe7bb delegates to LightweightState 0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a. Signers.sol keeps `signer` in storage (line 16). `_checkSignature` (lines 58-61) recovers the address from the hash with ECDSA (`ecrecover`, ECDSA.sol line 152) and requires it to equal `signer`. `changeSigner` (LightweightState.sol lines 37-44) checks a signature on `keccak256(newSignerPubKey_)` and writes the address derived from that public key. `signedTransitState` (line 67), `changeSourceStateContract` (lines 52-57) and `upgradeToWithSig` (UUPSSignableUpgradeable.sol lines 12-18; `_authorizeUpgrade`, LightweightState.sol lines 130-142) all rely on the same stored `signer`. The one-argument `_authorizeUpgrade` reverts (lines 144-146), so the unsigned upgrade entries are off.

### Checks

- Readers: one chain of three. QueryMTPValidator 0xdf8d9c9f checks proofs against this state, ZKPQueriesStorage 0x50efb037 lists it, and IdentityVerifier 0x33674f6d records who proved an identity (reader-1 to reader-3-does). None pays anyone. IdentityVerifier was last called in August 2023. No other storage or code holds one of these addresses (all storage changes and new code on mainnet up to block 26,740,000 searched). Nobody loses money: INFORMATIONAL.
- Not covered by a vouch: anyone may send a signed state, as users did in 2023, and none of them can make the signer vouch.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: `_checkSignature` calls `ECDSA.recover` and compares the address; the implementation has no `isValidSignature` entry point (selector check).
- Ruled out: Unsigned upgrade: `upgradeTo(address)` reverts with "LightweightState: This upgrade method is off" (call check).
- Ruled out: Unused implementation: the implementation 0xd39f1432fdb9d2c298f702b0e4c3a214c3b7e69a has `signer()` zero and is not initialized; the proxy 0xb11d49e873a1b4a8c54520a9b6a3c8e017afe7bb holds the state and is initialized (call checks).
- Ruled out: Re-initialization: `__LightweightState_init` reverts "Initializable: contract is already initialized" (call check); `__Signers_init` is `onlyInitializing` (source check).
- Ruled out: No fixed gas amount on the signed path and no replay in the dossier, so nothing is shown to fail with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read: only the stored signer's own signature replaces it or upgrades the contract; the rating waits on a search for its readers.
- 2026-12-31: the question is answered: its readers pay nobody (#6858). Confirmed.
