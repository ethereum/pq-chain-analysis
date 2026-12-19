---
id: offchainresolver-2a12fc09-rotate-signer-before-migrating
format: 2
title: ENS resolver rejects answers if a gateway signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a gateway signer takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x2a12fc09c8034767e4b681aa069960e72d6a0803#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf006779eabe823f8eed05464a1628383af1f7afb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any gateway signer key with addSigners and removeSigners before that signer's account takes real
  code.
evidence_level: source
checks:
- id: ens
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: OffchainResolver.sol
  lines:
  - 16
  - 20
  has: Implements an ENS resolver that directs all queries to a CCIP read gateway.
  says: the contract describes itself as an ENS resolver that directs queries to a CCIP read gateway
  for:
  - what
- id: resolve
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: OffchainResolver.sol
  lines:
  - 53
  - 58
  has: revert OffchainLookup(address(this), urls, callData, OffchainResolver.resolveWithProof.selector, callData);
  says: resolve() sends queries to the configured gateway URL and names resolveWithProof as the callback
  for:
  - what
- id: callback
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: OffchainResolver.sol
  line: 66
  has: (address signer, bytes memory result) = SignatureVerifier.verify(extraData, response);
  says: resolveWithProof verifies the gateway response with SignatureVerifier.verify
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: SignatureVerifier.sol
  line: 27
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the response signature is recovered with ECDSA over this contract's hash
  for:
  - evidence-1
  - what
- id: ecrecover-zero
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: ECDSA.sol
  lines:
  - 152
  - 155
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovered address comes from the ecrecover precompile, and a zero answer is rejected as invalid
  for:
  - what
- id: invalid-sig
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: a failed recovery reverts, so resolveWithProof returns nothing
  for:
  - what
- id: require-signer
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: OffchainResolver.sol
  line: 67
  has: 'require(signers[signer], ''SignatureVerifier: Invalid sigature'');'
  says: the recovered signer must be enabled in the stored signer set
  for:
  - evidence-1
  - what
- id: gateway-signers
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: OffchainResolver.sol
  lines:
  - 83
  - 87
  has: Adds signers of the CCIP read gateway.
  says: the source calls these accounts signers of the CCIP read gateway
  for:
  - action
  - evidence-2
  - justification
- id: add-signers
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: OffchainResolver.sol
  line: 87
  has: function addSigners(address[] calldata _signers) external onlyOwner {
  says: addSigners adds signers and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
- id: remove-signers
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: OffchainResolver.sol
  line: 97
  has: function removeSigners(address[] calldata _signers) external onlyOwner {
  says: removeSigners removes signers and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
- id: only-owner
  source: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  file: OwnableUpgradeable.sol
  lines:
  - 55
  - 57
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the account returned by owner() passes the onlyOwner check
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  fn: owner()(address)
  is: '0xf006779eabe823f8eed05464a1628383af1f7afb'
  says: the owner at the block is 0xf006779eabe823f8eed05464a1628383af1f7afb
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xf006779eabe823f8eed05464a1628383af1f7afb'
  min: 1
  says: the owner account has sent transactions and is live at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-set
  call: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  fn: signers(address)(bool)
  args:
  - '0x7edf51bd4eadcca3929697370252e513978274e6'
  is: true
  says: signer 0x7edf51bd4eadcca3929697370252e513978274e6 is enabled at the block
  for:
  - evidence-3
  - justification
- id: signer-eoa
  code: '0x7edf51bd4eadcca3929697370252e513978274e6'
  is: empty
  says: the enabled signer has no code at the block
  for:
  - justification
- id: gateway-url
  call: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  fn: url()(string)
  is: https://gateway.nimi.id
  says: the resolver's gateway URL at the block is https://gateway.nimi.id
  for:
  - what
- id: no-proxy
  storage: '0x2a12fc09c8034767e4b681aa069960e72d6a0803'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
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
- who: r-2a12fc09, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This ENS offchain resolver checks signatures against a stored signer set that the live owner
    can change with addSigners and removeSigners. The study filed the row LOW; a notice that breaks only when a
    signer moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part:
    the signer is set and has no code, the owner is live, and there is no ERC-1271 or direct-call path. No correction
    to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: resolveWithProof recovers the gateway signer with ECDSA and requires it in the signer set, and the owner can add or remove signers."
  claims: "f446ef83d23624df437dbbe4d88e45c01c701706df7cb4ae260b256f94329977"
related: []
---

## What happens

This ENS offchain resolver directs queries to the gateway at gateway.nimi.id and accepts answers signed by an address in its stored signer set. A signer whose account takes real code stops being recovered, so its answers are rejected; an EIP-7702 delegation keeps working.

## Evidence

- resolveWithProof recovers the signer with ECDSA and requires signers[signer] ([OffchainResolver](https://etherscan.io/address/0x2a12fc09c8034767e4b681aa069960e72d6a0803#code)).
- The owner can add and remove signers through addSigners and removeSigners ([OffchainResolver](https://etherscan.io/address/0x2a12fc09c8034767e4b681aa069960e72d6a0803#code)).
- Signer 0x7edf51bd4eadcca3929697370252e513978274e6 is enabled in the signer set at the block ([resolver](https://etherscan.io/address/0x2a12fc09c8034767e4b681aa069960e72d6a0803)).

## Reviewer notes

### Mechanism

resolve() reverts OffchainLookup with url https://gateway.nimi.id and callback resolveWithProof (OffchainResolver.sol lines 53-58). resolveWithProof calls SignatureVerifier.verify (lines 65-69), which decodes (result, expires, sig), hashes target, expires, request and result, and calls ECDSA.recover (SignatureVerifier.sol line 27). OpenZeppelin ECDSA.tryRecover calls ecrecover and returns InvalidSignature when it yields address(0) (ECDSA.sol lines 152-155), which _throwError reverts (line 27), so under EIP-8151 a signer whose account has real code makes resolveWithProof revert. resolveWithProof then requires signers[signer] (OffchainResolver.sol line 67). The signers mapping (line 22) is written by initialize (lines 30-36) and by addSigners and removeSigners, both onlyOwner (lines 87-101); the owner check requires owner() == msg.sender (OwnableUpgradeable.sol line 56). At the block owner() is 0xf006779eabe823f8eed05464a1628383af1f7afb (live EOA, nonce 415), signers[0x7edf51bd4eadcca3929697370252e513978274e6] is true, and that signer has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: resolveWithProof only calls ECDSA.recover and requires signers[signer]; there is no isValidSignature or ERC-1271 path in OffchainResolver.sol or SignatureVerifier.sol.
- Ruled out: direct-path: resolve() always reverts OffchainLookup and only resolveWithProof returns a result, so there is no signature-free way to get a name answer from this contract.
- Ruled out: signature-rechecked: the gateway signature is checked in the same call that returns the result (resolveWithProof), not later on chain after another party acted on it.
- Ruled out: fixed-gas: the recovery is a plain Solidity ecrecover call; no gas amount is fixed in the code, so EIP-8151 alone only raises the cost and does not break the call.
- Ruled out: key-state: signers[0x7edf51bd4eadcca3929697370252e513978274e6] is true at the block and the signer has no code, so the path is live today.
- Ruled out: setter: addSigners and removeSigners are onlyOwner, and owner() is 0xf006779eabe823f8eed05464a1628383af1f7afb with nonce 415, so the owner can rotate the key.
- Ruled out: unused-implementation: the address is not a proxy (the EIP-1967 implementation slot is empty) and its own state has owner, url and signer set, so it is in use itself.
- Ruled out: activity: the dossier reports 0 transactions in the 90 days to the block; the owner is live, so signer changes remain possible.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
