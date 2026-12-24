---
id: offchainresolver-31d4bc06-signer-key
format: 2
title: "exe.ai's ENS resolver trusts answers signed with one ECDSA key"
status: candidate
severity: LOW
justification: "A forged answer misdirects names it serves; the signer list is fixed, but each name can move to another resolver."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x31d4bc0685844232aae3507180b729620a98cb25"
  name: "OffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x31d4bc0685844232aae3507180b729620a98cb25#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Move the names to a resolver that keeps records on chain or checks a post-quantum signature."
evidence_level: source
checks:
- id: "check"
  source: "0x31d4bc0685844232aae3507180b729620a98cb25"
  file: "contracts/OffchainResolver.sol"
  lines: [57, 61]
  has: "signers[signer]"
  says: "resolveWithProof requires the recovered signer to be in the signers set"
  for:
  - evidence-1
  - what
- id: "ctor"
  source: "0x31d4bc0685844232aae3507180b729620a98cb25"
  file: "contracts/OffchainResolver.sol"
  lines: [23, 27]
  has: "signers[_signers[i]] = true;"
  says: "the signers set is written in the constructor"
  for:
  - evidence-1
  - justification
  - action
- id: "recover"
  source: "0x31d4bc0685844232aae3507180b729620a98cb25"
  file: "contracts/SignatureVerifier.sol"
  line: 29
  has: "ECDSA.recover("
  says: "the signer is recovered with ECDSA"
  for:
  - what
- id: "url"
  call: "0x31d4bc0685844232aae3507180b729620a98cb25"
  fn: "url()(string)"
  is: "https://www.exe.ai/api/ens/lookup/{sender}/{data}.json"
  says: "the resolver sends lookups to this gateway"
  for:
  - what
- id: "is-signer"
  call: "0x31d4bc0685844232aae3507180b729620a98cb25"
  fn: "signers(address)(bool)"
  args: ["0x80f3c988b995cbfeeb2ce3d551acca592d76aafe"]
  is: "true"
  says: "0x80f3c988 is in the signer set at the block"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- offchainresolver-31d4bc06-fixed-signer
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key can make those names point to its own address. The contract holds no funds.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x31d4bc0685844232aae3507180b729620a98cb25#code) accepts a gateway answer only from a signer the constructor stored.

## Reviewer notes

### Mechanism

resolve (OffchainResolver.sol 41-52) reverts with OffchainLookup pointing clients to the gateway URL. resolveWithProof (57-63) calls SignatureVerifier.verify, which recovers the signer with OpenZeppelin ECDSA.recover over the request and result hash (SignatureVerifier.sol 94-102) and then requires signers[signer]. The signers mapping is written only in the constructor (23-29); the contract has no setter, owner or upgrade path. Rated LOW (exposure rubric): the check guards only name lookups, nothing can be taken from the contract, and a name's owner can set another resolver at any time.

### Checks

- eth_getCode at block 26,700,000: 6,642 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x31d4bc0685844232aae3507180b729620a98cb25: verified, name OffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
