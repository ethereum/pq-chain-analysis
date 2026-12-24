---
id: nameflickensresolver-1a801add-signer-key
format: 2
title: "Nameflick's ENS resolver trusts answers signed with one ECDSA key"
status: candidate
severity: LOW
justification: "A forged answer misdirects names it serves; the owner can replace the signer or the resolver."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  name: "NameflickENSResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4f9e155945009828f6d6b10bad350b5e1c128650"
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
- id: "recover"
  source: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  file: "contracts/SignatureVerifier.sol"
  line: 49
  has: "address signer = ECDSA.recover("
  says: "the gateway's response signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "allow"
  source: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  file: "contracts/NameflickENSResolver.sol"
  line: 387
  has: "require(signers[signer], \"SignatureVerifier: Invalid sigature\");"
  says: "resolveWithProof accepts the answer only if the recovered address is in the signer list"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  file: "contracts/NameflickENSResolver.sol"
  line: 165
  has: "function addSigners(address[] memory _signers) external onlyOwner {"
  says: "the owner can add signers"
  for:
  - evidence-1
  - justification
  - action
- id: "remove"
  source: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  file: "contracts/NameflickENSResolver.sol"
  line: 176
  has: "function removeSigners(address[] memory _signers) external onlyOwner {"
  says: "the owner can remove signers"
  for:
  - evidence-1
- id: "url"
  call: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  fn: "urls(uint256)(string)"
  args: [0]
  is: "https://nameflick-beta.0xflick.com/{sender}/{data}"
  says: "the gateway URL clients are sent to"
  for:
  - what
- id: "owner"
  call: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  fn: "owner()(address)"
  is: "0x4f9e155945009828f6d6b10bad350b5e1c128650"
  says: "the owner who can edit the signer list"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- nameflickensresolver-1a801add-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key can make those names point to its own address. The contract holds no funds.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code) recovers the gateway's ECDSA signature and requires the signer to be in the owner-managed list.

## Reviewer notes

### Mechanism

resolve and addr revert with OffchainLookup (EIP-3668) pointing clients at the stored gateway URL. The client then calls resolveWithProof, a view function: SignatureVerifier.verify (SignatureVerifier.sol lines 40-55) recovers the signer of the gateway's response with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 152), and resolveWithProof requires signers[signer] (NameflickENSResolver.sol line 387). addSigners and removeSigners (lines 165-181, onlyOwner) edit the list. Rated LOW (exposure rubric): the check guards only name lookups, nothing can be taken from the contract, and a name's owner can set another resolver at any time.

### Checks

- eth_getCode at block 26,700,000: 12,972 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x4f9e155945009828f6d6b10bad350b5e1c128650
- Sourcify for 0x1a801add97b35b17ba9968986ceacd2cd6e74834: verified, name NameflickENSResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
