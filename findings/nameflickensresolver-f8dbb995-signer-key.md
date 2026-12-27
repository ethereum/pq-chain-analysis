---
id: nameflickensresolver-f8dbb995-signer-key
format: 2
title: "Name resolver accepts answers on one stored key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  name: "NameflickENSResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4#code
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
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and have each name's owner point its ENS record at it."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  file: "contracts/SignatureVerifier.sol"
  lines: [49, 52]
  has: "address signer = ECDSA.recover("
  says: "verify recovers the answer's signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "member"
  source: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  file: "contracts/NameflickENSResolver.sol"
  line: 383
  has: "require(signers[signer], \"SignatureVerifier: Invalid sigature\");"
  says: "resolveWithProof requires the recovered address to be a stored signer"
  for: [evidence-1, what, justification, action, notes]
- id: "offchain"
  source: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  file: "contracts/NameflickENSResolver.sol"
  lines: [274, 280]
  has: "NameflickENSResolver.resolveWithProof.selector,"
  says: "lookups are sent to the gateway URLs with resolveWithProof as the callback"
  for: [what, notes]
- id: "add"
  source: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  file: "contracts/NameflickENSResolver.sol"
  lines: [165, 170]
  has: "function addSigners(address[] memory _signers) external onlyOwner {"
  says: "the owner can add signers"
  for: [what, notes]
- id: "owner"
  call: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  fn: "owner()(address)"
  is: "0x4f9E155945009828F6D6B10bad350B5e1C128650"
  says: "the owner is set"
  for: [what, notes]
- id: "deploylog"
  logs: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  topic: "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7"
  from: 16306826
  to: 16306826
  count: 1
  has: "cbc456bce65a8d5c7c77b8a952fce051cfc2db8b"
  says: "at deployment the contract set one signer, 0xcbc4…db8b"
  for: [what, notes]
- id: "issigner"
  call: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  fn: "signers(address)(bool)"
  args: ["0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b"]
  is: "true"
  says: "the deployment signer is still trusted"
  for: [what, notes]
- id: "add-signer"
  call: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  data: "0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x4f9e155945009828f6d6b10bad350b5e1c128650"
  is: "0x"
  says: "the owner can add a signer"
  for: [evidence-2, justification, action, notes]
- id: "add-signer-other"
  call: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  data: "0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0xa8ac5a9e11e8d315f783258b527fc1e8eeee7bc7b8056aab0a1fa407a27a7852"]
  is: "0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4"
  says: "the ENS registry names this contract the resolver of the name with node 0xa8ac5a9e"
  for: [evidence-3, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0xa8ac5a9e11e8d315f783258b527fc1e8eeee7bc7b8056aab0a1fa407a27a7852"]
  is: "0x4f9e155945009828f6d6b10bad350b5e1c128650"
  says: "the owner of the name with node 0xa8ac5a9e in the ENS registry is 0x4f9e1559"
  for: [evidence-3, action, justification, notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-3, action, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: name resolver accepts answers on one stored key's forgeable signature."
  claims: "1806ed3e788cf37a646a3c3a5bfaa7aaee95847dfcd22e35b49a8814fe42e569"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; One name uses it, with one owner in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "2932c197d53f6e72aa4d6072ab0331408fa9454027c3dfe80e5743dc91d60760"
related:
- nameflickensresolver-f8dbb995-rotate-signer-before-migrating
---

## What happens

This ENS resolver sends lookups to a gateway and accepts an answer that a stored key signed with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4#code) recovers the answer's signer with ECDSA and requires it to be in the stored signer list.
- The [owner](https://etherscan.io/address/0x4f9e155945009828f6d6b10bad350b5e1c128650) can store another key, which still signs with ECDSA.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of an ENS name. Its [owner](https://etherscan.io/address/0x4f9e155945009828f6d6b10bad350b5e1c128650), a key-held account, can pick another.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup for names it can't answer on chain; the client fetches from the gateway and calls resolveWithProof (NameflickENSResolver.sol 374-385), where SignatureVerifier.verify recovers the signer with ECDSA and signers[signer] is required. addSigners and removeSigners are the owner's. The signed path is live: a key is listed and resolveWithProof is open to any account. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. One name uses it at the block, with one owner in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of , a key-held account, 0x4f9e1559, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks.

### Checks

- eth_getCode at block 26,700,000: 12,977 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x4f9e155945009828f6d6b10bad350b5e1c128650
- Sourcify for 0xf8dbb995ee1a6abe1b78e1dc92ab6d9119413ec4: verified, name NameflickENSResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: on-chain answers being affected: they carry no signature.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
