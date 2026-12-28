---
id: offchainresolver-2a12fc09-signer-key
format: 2
title: "Nimi's ENS resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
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
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and have each name's owner point its ENS record at it."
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
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x6e4a0ae903b1446939682471a0177018dcf42952e77bef76c53dde8828340445"]
  is: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  says: "the ENS registry names this contract the resolver of nimi.id"
  for: [evidence-2, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x6e4a0ae903b1446939682471a0177018dcf42952e77bef76c53dde8828340445"]
  is: "0x4e675ceb415fc41700fb821ff3b43ce5c8b9a83b"
  says: "the owner of nimi.id in the ENS registry is 0x4e675ceb"
  for: [evidence-2, action, justification, notes]
- id: name-resolver-2
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0xf1e068777b75377f27516540464785881e65f0938a0e1f0d1835b733ff25e562"]
  is: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  says: "the ENS registry names this contract the resolver of the name with node 0xf1e06877"
  for: [justification, notes]
- id: name-owner-2
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0xf1e068777b75377f27516540464785881e65f0938a0e1f0d1835b733ff25e562"]
  is: "0xd73f686257a68de70831839eb5bf065b963cc44d"
  says: "the owner of the name with node 0xf1e06877 in the ENS registry is 0xd73f6862"
  for: [justification, notes]
- id: name-resolver-3
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x48684576171e10fb04e01ec65157bd8b7e59994524702475555a6e38fa3d0a67"]
  is: "0x2a12fc09c8034767e4b681aa069960e72d6a0803"
  says: "the ENS registry names this contract the resolver of the name with node 0x48684576"
  for: [justification, notes]
- id: name-owner-3
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x48684576171e10fb04e01ec65157bd8b7e59994524702475555a6e38fa3d0a67"]
  is: "0xf006779eabe823f8eed05464a1628383af1f7afb"
  says: "the owner of the name with node 0x48684576 in the ENS registry is 0xf006779e"
  for: [justification, notes]
- id: name-safe
  call: "0x4e675ceb415fc41700fb821ff3b43ce5c8b9a83b"
  fn: getThreshold()(uint256)
  is: "3"
  says: "that owner is a Safe that needs 3 approvals"
  for: [evidence-2, notes]
- id: name-safe-guard
  storage: "0x4e675ceb415fc41700fb821ff3b43ce5c8b9a83b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the Safe has no guard that could refuse a transaction"
  for: [notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-2, action, justification, notes]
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
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; Three names use it, with three owners in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "a756f131a05769951b8fffa5cba24df07dc90c2d2c0865cca3f03df6484933b0"
related:
- offchainresolver-2a12fc09-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- resolveWithProof recovers the signer with ECDSA and requires signers[signer] ([OffchainResolver](https://etherscan.io/address/0x2a12fc09c8034767e4b681aa069960e72d6a0803#code)).
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of nimi.id. Its [owner](https://etherscan.io/address/0x4e675ceb415fc41700fb821ff3b43ce5c8b9a83b), a 3-of-4 Safe, can pick another.

## Reviewer notes

### Mechanism

resolve() reverts OffchainLookup with url https://gateway.nimi.id and callback resolveWithProof (OffchainResolver.sol lines 53-58). resolveWithProof calls SignatureVerifier.verify (lines 65-69), which decodes (result, expires, sig), hashes target, expires, request and result, and calls ECDSA.recover (SignatureVerifier.sol line 27). resolveWithProof then requires signers[signer] (OffchainResolver.sol line 67). The signers mapping (line 22) is written by initialize (lines 30-36) and by addSigners and removeSigners, both onlyOwner (lines 87-101); the owner check requires owner() == msg.sender (OwnableUpgradeable.sol line 56). Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. Three names use it at the block, with three owners in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of nimi.id, a 3-of-4 Safe, 0x4e675ceb, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks. The path is live at the block: its only guards are each answer's expiry and the signer set, which holds a key without code, and the owner key that changes the set has sent transactions.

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
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
