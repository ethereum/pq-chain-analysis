---
id: offchainresolver-0eb8b476-signer-key
format: 2
title: "payfra.me's ENS resolver trusts answers signed with one ECDSA key"
status: candidate
severity: LOW
justification: "A forged answer misdirects names it serves; the owner can replace the signer or the resolver."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  name: "OffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc2a442dc163daecd8eb36fd060389d9a358ebb64"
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
- id: "ecdsa"
  source: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  file: "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/SignatureVerifier.sol"
  line: 27
  has: "address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);"
  says: "the gateway response's signer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "allow"
  source: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  file: "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol"
  lines: [98, 101]
  has: "signers[signer],"
  says: "resolveWithProof accepts the answer only if the recovered signer is on the stored list"
  for:
  - evidence-1
  - what
- id: "url"
  call: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  fn: "url()(string)"
  args: []
  is: "https://payfra.me/resolver/{sender}/{data}.json"
  says: "the resolver points clients to an off-chain gateway"
  for:
  - what
- id: "rotate"
  source: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  file: "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol"
  lines: [128, 131]
  has: "function setSigners(address[] calldata _signers) external onlyOwner {"
  says: "the owner can add keys to the signer list"
  for:
  - justification
  - action
- id: "owner"
  call: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  fn: "owner()(address)"
  args: []
  is: "0xc2a442dc163daecd8eb36fd060389d9a358ebb64"
  says: "the owner at the block"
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
- offchainresolver-0eb8b476-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key can make those names point to its own address. The contract holds no funds.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code) recovers the gateway's signature with ECDSA and requires the signer to be on the stored list.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup pointing clients to the gateway URL stored in url (payfra.me). Clients call resolveWithProof (a view function) with the gateway's response; SignatureVerifier.verify (line 27) recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile forwarding all gas (ECDSA.sol line 142), and checks expiry; resolveWithProof requires signers[signer] (OffChainResolver.sol lines 98-101). setSigners (lines 128-133) adds keys and removeSigner (lines 140-143) removes one, both onlyOwner. Rated LOW (exposure rubric): the check guards only name lookups, nothing can be taken from the contract, and a name's owner can set another resolver at any time.

### Checks

- eth_getCode at block 26,700,000: 7,840 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xc2a442dc163daecd8eb36fd060389d9a358ebb64
- Sourcify for 0x0eb8b476b2d346537f302e99419b215d191a7efa: verified, name OffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
