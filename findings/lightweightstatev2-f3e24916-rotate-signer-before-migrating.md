---
id: lightweightstatev2-f3e24916-rotate-signer-before-migrating
format: 2
title: Rarimo state mirror signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the signer takes real code, identity states stop and users can''t make it vouch; only it can sign in a new key.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3e2491627b9ef3816a4143010b39b2b67f33e55'
  name: LightweightStateV2
  project: rarimo
  code: verified
  code_url: https://etherscan.io/address/0x18d87b64aa5d6076635455cc3aa0d75ece889090#code
  proxy_of: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace the validators' signer key with changeSigner before that key's account takes real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: signer-slot
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 16
  has: address public signer;
  says: the contract keeps one signer address in storage
  for:
  - evidence-1
  - what
- id: recover
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 59
  has: address signer_ = signHash_.recover(signature_);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 61
  has: 'require(signer == signer_, "Signers: invalid signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: merkle-sig
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 72
  has: _checkSignature(merkleRoot_, signature_);
  says: the signed Merkle root is checked against the stored signer
  for:
  - what
- id: signed-state
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: contracts/LightweightStateV2.sol
  line: 62
  has: _checkMerkleSignature(_getSignHash(stateData_, gistData_, prevState_, prevGist_), proof_);
  says: signedTransitState checks the signer's signature on each state update
  for:
  - what
- id: rotate-check
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: contracts/LightweightStateV2.sol
  line: 34
  has: _checkSignature(keccak256(newSignerPubKey_), signature_);
  says: changeSigner requires a signature by the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-set
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: contracts/LightweightStateV2.sol
  line: 36
  has: signer = _convertPubKeyToAddress(newSignerPubKey_);
  says: changeSigner stores the signer derived from the new public key
  for:
  - action
  - evidence-2
  - justification
- id: upgrade-sig
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: contracts/LightweightStateV2.sol
  lines:
  - 146
  - 151
  has: uint8(MethodId.AuthorizeUpgrade)
  says: upgrade authorization checks the signer's signature
  for:
  - what
- id: upgrade-entry
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: '@rarimo/evm-bridge/bridge/proxy/UUPSSignableUpgradeable.sol'
  line: 16
  has: _authorizeUpgrade(newImplementation_, signature_);
  says: upgradeToWithSig passes the signature to the upgrade authorization
  for:
  - what
- id: validators
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: contracts/interfaces/ILightweightStateV2.sol
  line: 9
  has: timestamp signatures from the Rarimo network validators
  says: the source names the Rarimo network validators as the signers of migrated data
  for:
  - action
  - project
  - what
- id: signer-state
  call: '0xf3e2491627b9ef3816a4143010b39b2b67f33e55'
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
- id: gist-root
  call: '0xf3e2491627b9ef3816a4143010b39b2b67f33e55'
  fn: getCurrentGISTRootInfo()((uint256,uint256,uint256,uint256,uint256,uint256))
  is:
  - '4284472209992168723104522101127784233711680500141953464320748814813878453696'
  - 0
  - 1692259153
  - 0
  - 46408576
  - 0
  says: the current state root carries the timestamp 1692259153, 17 August 2023
  for:
  - evidence-3
- id: upgrade-off
  call: '0xf3e2491627b9ef3816a4143010b39b2b67f33e55'
  fn: upgradeTo(address)
  args:
  - '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  reverts_with: 'LightweightStateV2: this upgrade method is off'
  says: the unsigned upgrade entry reverts
  for:
  - notes
- id: initialized
  call: '0xf3e2491627b9ef3816a4143010b39b2b67f33e55'
  fn: __LightweightStateV2_init(address,address,string)
  args:
  - '0xFBCC100421aC00FDf826948e467f0c95fDE72e18'
  - '0x624ce98D2d27b20b8f8d521723Df8fC4db71D79D'
  - Ethereum
  reverts_with: 'Initializable: contract is already initialized'
  says: the proxy is already initialized
  for:
  - notes
- id: init-only
  source: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  file: '@rarimo/evm-bridge/utils/Signers.sol'
  line: 21
  has: function __Signers_init(address signer_, string calldata chainName_) public onlyInitializing
  says: the signer initializer runs only during initialization
  for:
  - notes
- id: impl-signer
  call: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no signer set
  for:
  - notes
- id: no-1271
  selector: '0x18d87b64aa5d6076635455cc3aa0d75ece889090'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - notes
- id: "who-sends"
  source: "0x18d87b64aa5d6076635455cc3aa0d75ece889090"
  file: "contracts/LightweightStateV2.sol"
  lines: [55, 62]
  has: "function signedTransitState("
  says: "signedTransitState has no gate on its sender"
  for:
  - what
  - justification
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
- who: r-f3e24916, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Rarimo LightweightStateV2 proxy (added from implementation 0x18d87b64): state updates, signer changes
    and upgrades all need an ECDSA signature of one stored signer (no code, never sent a transaction), no ERC-1271
    and no owner; changeSigner, signed by the current signer, replaces it. Migration notice, PQ-17, INFORMATIONAL.
    Refuter agreed. Correction by the reader after verify_card rejected it as unproven: dropped ''no path can replace
    it'' from the notes.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: changeSigner, signedTransitState and upgrade checks all compare ecrecover to stored signer (Signers.sol:58-62; LightweightStateV2.sol:34,62,146); signer 0xFBCC has no code at the block"
  claims: "8980ecec1be66ac5a76d506d42a1f436a65721adee7db8f004a4993ea4357160"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks re-ran ok; only identity-state updates, key changes and signed upgrades stop; no funds held (usd 0); users cannot make the validators' key vouch; action is set, no open question."
  claims: "8749a5835878fec79bb99e0eeb99d48398c4675ac08f659bc05af01baa7c5655"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Named search found one reader (QueryMTPValidatorOffChain) that checks proofs and holds no money; checks ok; action set; no Questions; every part has a check in for"
  claims: "5450589ac767a67719363cb85a2b21564547bbd0649dc1cc4db5df2c6a791f2f"
related: []
---

## What happens

This proxy mirrors identity states signed by the Rarimo validators' key, stored as one ECDSA signer. The same key signs key changes and upgrades. If its account takes real code, all three stop, and users who rely on new states can't make it vouch; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x18d87b64aa5d6076635455cc3aa0d75ece889090#code) recovers each signature with ECDSA and requires it to equal the stored signer.
- [changeSigner](https://etherscan.io/address/0x18d87b64aa5d6076635455cc3aa0d75ece889090#code) takes a signature by the current signer and sets the signer from the new public key.
- The [signer account](https://etherscan.io/address/0xFBCC100421aC00FDf826948e467f0c95fDE72e18) has no code; the current state root carries a timestamp of 17 August 2023.

## Reviewer notes

### Mechanism

The proxy delegates to LightweightStateV2 0x18d87b64. Signers.sol keeps signer in storage (line 16); _checkSignature (lines 58-62) recovers with OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 152) and requires the address to equal signer. signedTransitState (LightweightStateV2.sol line 62) checks a Merkle root signed by that key (Signers.sol line 72). changeSigner (lines 30-37) checks the current signer's signature over the new public key and stores the derived address. changeSourceStateContract (lines 45-50) and upgradeToWithSig (UUPSSignableUpgradeable.sol line 16, _authorizeUpgrade lines 146-151) use the same key. The unsigned upgradeTo reverts (line 155). Rotation and signed upgrades both need that key's signature. signedTransitState has no gate on its sender. It moves no money. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): QueryMTPValidatorOffChain 0xad2979dd; it checks identity proofs and holds no money. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: _checkSignature only compares the recovered address; the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: Unsigned upgrade: upgradeTo reverts with 'this upgrade method is off' at the block.
- Ruled out: Re-initialization: __LightweightStateV2_init reverts 'already initialized'; __Signers_init is onlyInitializing.
- Ruled out: Unused implementation: this address is the proxy, initialized with signer 0xFBCC...2e18; the implementation's own signer() is zero.
- Ruled out: A fault with nobody migrating: no fixed gas amount on the path (OpenZeppelin ECDSA forwards all gas) and the dossier lists no replays.
- Ruled out: Other copies: the same signer key also guards the LightweightState proxy 0xb11d49e8 (its own card); this card covers 0xf3e24916 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
