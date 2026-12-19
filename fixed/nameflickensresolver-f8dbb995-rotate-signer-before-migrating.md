---
id: nameflickensresolver-f8dbb995-rotate-signer-before-migrating
format: 2
title: ENS resolver refuses its gateway's answers once the signer has real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the trusted signer moves to real code; the owner can add another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4'
  name: NameflickENSResolver
  code: verified
  code_url: https://etherscan.io/address/0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigners and remove the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4'
  file: contracts/SignatureVerifier.sol
  lines:
  - 49
  - 52
  has: address signer = ECDSA.recover(
  says: verify recovers the answer's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4'
  file: contracts/NameflickENSResolver.sol
  line: 383
  has: 'require(signers[signer], "SignatureVerifier: Invalid sigature");'
  says: resolveWithProof requires the recovered address to be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: offchain
  source: '0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4'
  file: contracts/NameflickENSResolver.sol
  lines:
  - 274
  - 280
  has: NameflickENSResolver.resolveWithProof.selector,
  says: lookups are sent to the gateway URLs with resolveWithProof as the callback
  for:
  - what
- id: add
  source: '0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4'
  file: contracts/NameflickENSResolver.sol
  lines:
  - 165
  - 170
  has: function addSigners(address[] memory _signers) external onlyOwner {
  says: the owner can add signers
  for:
  - action
  - justification
  - what
- id: remove
  source: '0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4'
  file: contracts/NameflickENSResolver.sol
  lines:
  - 176
  - 181
  has: function removeSigners(address[] memory _signers) external onlyOwner {
  says: the owner can remove signers
  for:
  - action
- id: owner
  call: '0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4'
  fn: owner()(address)
  is: '0x4f9E155945009828F6D6B10bad350B5e1C128650'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: ownercode
  nonce: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
  is: 48
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: deploylog
  logs: '0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 16306826
  to: 16306826
  count: 1
  has: cbc456bce65a8d5c7c77b8a952fce051cfc2db8b
  says: at deployment the contract set one signer, 0xcbc4…db8b
  for:
  - what
- id: issigner
  call: '0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4'
  fn: signers(address)(bool)
  args:
  - '0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b'
  is: 'true'
  says: the deployment signer is still trusted
  for:
  - what
- id: scode
  code: '0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b'
  is: empty
  says: the signer holds no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f8dbb995, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NameflickENSResolver accepts an offchain gateway answer only when a stored signer signed it with
    ECDSA; no ERC-1271 path. The owner (a live account) adds and removes signers, so it breaks only if a signer
    migrates unprepared: a migration notice, PQ-17 INFORMATIONAL (was LOW). The one known signer comes from the
    NewSigners event at deployment (block 16,306,826) and is still trusted with no code; later additions need a
    wide log scan and are not claimed. NFT-linked names resolve without the gateway. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires signers[ECDSA.recover(...)] (NameflickENSResolver.sol:383, SignatureVerifier.sol:49); signers(0xcbc4\u2026db8b) is true, no code; onlyOwner addSigners/removeSigners at 165-181"
  claims: "7ebae680b8b25070a7c95ed484eec63dbd91dc8a7155da8f31c881bf8c81eb87"
related: []
---

## What happens

This ENS resolver sends lookups to an offchain gateway and accepts an answer only if a stored signer signed it with ECDSA. Its one signer from deployment is still trusted and has no code. If it moves to real code, answers stop resolving until the owner adds another signer.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4#code) recovers the answer's signer with ECDSA and requires it to be in the stored signer list.

## Reviewer notes

### Mechanism

resolve (NameflickENSResolver.sol, lines 319-367) answers address and avatar queries for registered NFT names on chain and otherwise reverts OffchainLookup with the gateway URLs and resolveWithProof as callback (lines 274-280). resolveWithProof (lines 374-385) calls SignatureVerifier.verify, which recovers the signer with OpenZeppelin ECDSA.recover (SignatureVerifier.sol line 49) and requires the response not to be expired, then requires signers[signer] to be true. addSigners and removeSigners (lines 165-181) are onlyOwner and set or clear entries of the signers mapping. The owner is an EOA with 48 transactions. The constructor emitted NewSigners with one address, 0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b, which signers() still reports true at the block; it has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: SignatureVerifier.verify (lines 40-55) only calls ECDSA.recover; resolveWithProof (lines 374-385) has no other branch.
- Ruled out: a gas amount fixed in code: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas to the precompile; nothing breaks with nobody migrating.
- Ruled out: a direct path: only names registered with an NFT contract get addr and avatar answers on chain without a signature (lines 325-364); every other query needs a signed gateway answer.
- Ruled out: other signers added later: the signers mapping cannot be listed without a wide log scan; only the deployment signer was read. The action applies to any signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
