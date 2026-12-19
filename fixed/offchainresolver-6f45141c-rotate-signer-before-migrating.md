---
id: offchainresolver-6f45141c-rotate-signer-before-migrating
format: 2
title: Offchain name resolver fails if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a listed key moves to real code, and the owner can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d#code
  copies: 2
  family: 067968432f37bc222686aaa0b2e3e86e
  upgradeable: 'no'
  admin: '0x0e76a6dc9af8080b48c51e564e964cd15b9d6664'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signing key with setSigner and remove the old one before the gateway's key moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  file: contracts/ccip/SignatureVerifier.sol
  line: 28
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway's answer is checked by recovering its signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 175
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns zero is an invalid signature, so the answer is refused
  for:
  - justification
  - what
- id: require
  source: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  file: contracts/ccip/OffchainResolver.sol
  lines:
  - 64
  - 69
  has: '(address signer, bytes memory result) = SignatureVerifier.verify(extraData, response); require( signers[signer],
    "SignatureVerifier: Invalid sigature"); return result;'
  says: resolveWithProof returns the answer only when the recovered signer is in the list
  for:
  - evidence-1
  - justification
  - what
- id: reject
  call: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  data: '0xf4d4d2f8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004111329e05886460b28376d96fcaaecb39821760af4b04e16ed7f1486b4ae377337c3d0b504a443c7b6078700a504fe8788524c27dc04b63aa617bcf3b85c503ee1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SignatureVerifier: Invalid sigature'
  says: a valid, unexpired signature by a key not in the list (private key 1) is refused
  for:
  - evidence-1
  - what
- id: url
  call: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  fn: url()(string)
  is: https://gateway.space.id/bnb/{sender}/{data}
  says: the gateway URL the resolver sends lookups to is set
  for:
  - what
- id: set
  source: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  file: contracts/ccip/OffchainResolver.sol
  lines:
  - 37
  - 39
  has: function setSigner(address signer, bool enabled) external onlyOwner { signers[signer] = enabled;
  says: the owner can add or remove a signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  fn: owner()(address)
  is: '0x0e76a6dc9af8080b48c51e564e964cd15b9d6664'
  says: the owner who can add and remove signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x0e76a6dc9af8080b48c51e564e964cd15b9d6664'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-nonce
  nonce: '0x0e76a6dc9af8080b48c51e564e964cd15b9d6664'
  is: 57
  says: the owner has sent 57 transactions, so it is a live key
  for:
  - justification
- id: set-owner
  call: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  fn: setSigner(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0x0e76a6dc9af8080b48c51e564e964cd15b9d6664'
  is: ''
  says: a call of setSigner from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deploy
  tx: '0xc0c6551210925b6d03b5977c439eb0a48c3317f7db288431ecbc22bd67b092fe'
  ok: true
  says: the deployment transaction of the resolver
  for:
  - evidence-2
- id: deploy-logs
  logs: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  topic: '0x5fcbb78b58c04f459e28fba113b7b7248255a48fc71eca69650310daea630451'
  from: 17079205
  to: 17079205
  count: 1
  has: 66e7bf63e0f1c831b51aa36e02000a05b9fa0e90
  says: the deployment set 0x66e7bf63e0f1c831b51aa36e02000a05b9fa0e90 as signer (SetSigner)
  for:
  - evidence-2
- id: signer-listed
  call: '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  fn: signers(address)(bool)
  args:
  - '0x66e7bf63e0f1c831b51aa36e02000a05b9fa0e90'
  is: true
  says: the key set at deployment is still a signer at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x66e7bf63e0f1c831b51aa36e02000a05b9fa0e90'
  is: empty
  says: the listed key's account has no code yet
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d'
  is: 0
  says: the resolver holds no ETH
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
- who: r-6f45141c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Offchain name resolver (gateway.space.id): resolveWithProof accepts an answer only when ECDSA
    recovers a key on its signer list; no ERC-1271 path. Nothing breaks unless a signer key holder moves to code:
    a migration notice, LOW to INFORMATIONAL, PQ-17. Action: the owner (live, 57 transactions; setSigner from it
    succeeds) replaces the signer first. Project left empty: no check names the team. Refuter agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "67c952c4f2a1fe19253e3e1d92be440980f7f69d09b9dbe60edae0c0a1520b98"
related: []
---

## What happens

This resolver sends name lookups to an offchain gateway and accepts an answer only if a key in its signer list signed it with ECDSA. If that key's account moves to real code, lookups fail until the owner adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x6f45141cbc8bc4e01e4b49a0ae407a94b68cef4d#code) recovers the gateway's signature with ECDSA and refuses a signer not in its list.
- The [owner](https://etherscan.io/address/0x0e76a6dc9af8080b48c51e564e964cd15b9d6664) can add and remove signers; the key set at [deployment](https://etherscan.io/tx/0xc0c6551210925b6d03b5977c439eb0a48c3317f7db288431ecbc22bd67b092fe) is still listed.

## Reviewer notes

### Mechanism

resolve always reverts with OffchainLookup, pointing clients to the gateway URL stored in url (https://gateway.space.id/bnb/{sender}/{data} at the block). The client then calls resolveWithProof with the gateway's answer: SignatureVerifier.verify (lines 26-33) recovers the signer with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero (ECDSA.sol lines 173-175), and resolveWithProof (OffchainResolver.sol lines 64-69) requires signers[signer]. Under EIP-8151 a listed key whose account has real code recovers to zero, so every answer is refused. setSigner (lines 37-40) is onlyOwner; the owner 0x0e76...6664 is an account without code that has sent 57 transactions, and a call of setSigner from it succeeds at the block while one from another address reverts. The deployment (tx 0xc0c6...92fe, block 17,079,205, sent by the owner) emitted SetSigner(0x66e7bf63e0f1c831b51aa36e02000a05b9fa0e90, true); signers() still returns true for that key, whose account has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover (ECDSA.sol line 173), which forwards the remaining gas; no constant gas appears in the source.
- Ruled out: an ERC-1271 path for a signer with code: resolveWithProof has none (lines 64-69).
- Ruled out: a path without a signature: resolveWithProof is the only function that returns a result, and it needs a listed signer.
- Ruled out: a random key: a well-formed, unexpired signature by private key 1 is refused with 'SignatureVerifier: Invalid sigature', so the list is enforced.
- Ruled out: funds: the contract holds 0 ETH and has no payable or withdrawal function; what depends on it is name resolution only, so whose is left empty.
- Ruled out: other signers: only the deployment block's SetSigner logs were read; keys added later were not listed, and no card sentence depends on them. Which names use this resolver was not read (lookups are calls, not transactions, so 0 transactions in 90 days says nothing about use). The study counted one more address running this code; it was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
