---
id: offchainresolver-2a12fc09-signer-key
format: 2
title: "Nimi's ENS resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged answer misdirects names it serves; the owner can replace the signer or the resolver."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  name: "OffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2a12fc09c8034767e4b681aa069960e72d6a0803#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf006779eabe823f8eed05464a1628383af1f7afb"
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
- id: "callback"
  source: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  file: "OffchainResolver.sol"
  line: 66
  has: "(address signer, bytes memory result) = SignatureVerifier.verify(extraData, response);"
  says: "resolveWithProof verifies the gateway response with SignatureVerifier.verify"
  for:
  - evidence-1
- id: "recover"
  source: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  file: "SignatureVerifier.sol"
  line: 27
  has: "address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);"
  says: "the response signature is recovered with ECDSA over this contract's hash"
  for:
  - evidence-1
  - what
- id: "require-signer"
  source: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  file: "OffchainResolver.sol"
  line: 67
  has: "require(signers[signer], 'SignatureVerifier: Invalid sigature');"
  says: "the recovered signer must be enabled in the stored signer set"
  for:
  - evidence-1
  - what
- id: "resolve"
  source: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  file: "OffchainResolver.sol"
  lines: [53, 58]
  has: "revert OffchainLookup(address(this), urls, callData, OffchainResolver.resolveWithProof.selector, callData);"
  says: "resolve() sends queries to the configured gateway URL and names resolveWithProof as the callback"
  for:
  - what
- id: "add-signers"
  source: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  file: "OffchainResolver.sol"
  line: 87
  has: "function addSigners(address[] calldata _signers) external onlyOwner {"
  says: "addSigners adds signers and only the owner can call it"
  for:
  - justification
  - action
- id: "only-owner"
  source: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  file: "OwnableUpgradeable.sol"
  lines: [55, 57]
  has: "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"
  says: "only the account returned by owner() passes the onlyOwner check"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  fn: "owner()(address)"
  is: "0xf006779eabe823f8eed05464a1628383af1f7afb"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "owner-live"
  nonce: "0xf006779eabe823f8eed05464a1628383af1f7afb"
  min: 1
  says: "the owner account has sent transactions and is live at the block"
  for:
  - notes
  - justification
- id: "signer-set"
  call: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  fn: "signers(address)(bool)"
  args: ["0x7edf51bd4eadcca3929697370252e513978274e6"]
  is: true
  says: "signer 0x7edf51bd4eadcca3929697370252e513978274e6 is enabled at the block"
  for:
  - notes
  - justification
- id: "signer-eoa"
  code: "0x7edf51bd4eadcca3929697370252e513978274e6"
  is: "empty"
  says: "the enabled signer has no code at the block"
  for:
  - notes
  - justification
- id: "remove-signers"
  source: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  file: "OffchainResolver.sol"
  line: 97
  has: "function removeSigners(address[] calldata _signers) external onlyOwner {"
  says: "removeSigners removes signers and only the owner can call it"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires an ECDSA-recovered enabled signer (OffchainResolver.sol); a codeless signer and a live owner at the block"
  claims: "c223b3f63631688c30da727b013e2b6b7b2186c561d1dd12d86be538e857719c"
related:
- offchainresolver-2a12fc09-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key can make those names point to its own address. The contract holds no funds.

## Evidence

- resolveWithProof recovers the signer with ECDSA and requires signers[signer] ([OffchainResolver](https://etherscan.io/address/0x2a12fc09c8034767e4b681aa069960e72d6a0803#code)).

## Reviewer notes

### Mechanism

resolve() reverts OffchainLookup with url https://gateway.nimi.id and callback resolveWithProof (OffchainResolver.sol lines 53-58). resolveWithProof calls SignatureVerifier.verify (lines 65-69), which decodes (result, expires, sig), hashes target, expires, request and result, and calls ECDSA.recover (SignatureVerifier.sol line 27). resolveWithProof then requires signers[signer] (OffchainResolver.sol line 67). The signers mapping (line 22) is written by initialize (lines 30-36) and by addSigners and removeSigners, both onlyOwner (lines 87-101); the owner check requires owner() == msg.sender (OwnableUpgradeable.sol line 56). Rated LOW (exposure rubric): the check guards only name lookups, nothing can be taken from the contract, and a name's owner can set another resolver at any time. The path is live at the block: its only guards are each answer's expiry and the signer set, which holds a key without code, and the owner key that changes the set has sent transactions.

### Checks

- eth_getCode at block 26,700,000: 5,335 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xf006779eabe823f8eed05464a1628383af1f7afb
- Sourcify for 0x2a12fc09c8034767e4b681aa069960e72d6a0803: verified, name OffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signer set and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and the check guards only name lookups).