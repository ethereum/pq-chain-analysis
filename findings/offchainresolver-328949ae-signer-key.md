---
id: offchainresolver-328949ae-signer-key
format: 2
title: "ENS resolver at ens.squads.id trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x328949aef38c8643b73d10038142058844f60f0b"
  name: "OffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x328949aef38c8643b73d10038142058844f60f0b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x42ac444795f01e747d581b5370f8f394cbe8da3c"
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
  source: "0x328949aef38c8643b73d10038142058844f60f0b"
  file: "squad.sol"
  line: 63
  has: "address signer = ECDSA.recover("
  says: "the gateway response's signer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "allow"
  source: "0x328949aef38c8643b73d10038142058844f60f0b"
  file: "squad.sol"
  line: 183
  has: "require(signers[signer], \"SignatureVerifier: Invalid sigature\");"
  says: "resolveWithProof accepts the answer only if the recovered signer is on the stored list"
  for:
  - evidence-1
  - what
- id: "url"
  call: "0x328949aef38c8643b73d10038142058844f60f0b"
  fn: "url()(string)"
  args: []
  is: "https://ens.squads.id/api/ccip/{sender}/{data}.json"
  says: "the resolver points clients to an off-chain gateway"
  for:
  - what
- id: "rotate"
  source: "0x328949aef38c8643b73d10038142058844f60f0b"
  file: "squad.sol"
  lines: [205, 208]
  has: "function setSigners(address[] calldata _signers) external onlyOwner {"
  says: "the owner can add keys to the signer list"
  for:
  - justification
  - action
- id: "owner"
  call: "0x328949aef38c8643b73d10038142058844f60f0b"
  fn: "owner()(address)"
  args: []
  is: "0x42ac444795f01e747d581b5370f8f394cbe8da3c"
  says: "the owner at the block"
  for:
  - justification
  - action
- id: "owner-live"
  nonce: "0x42ac444795f01e747d581b5370f8f394cbe8da3c"
  min: 163
  says: "the owner account has sent 163 transactions: a live key"
  for:
  - notes
  - justification
- id: "signer"
  call: "0x328949aef38c8643b73d10038142058844f60f0b"
  fn: "signers(address)(bool)"
  args: ["0xdd8b52a7c3653994b6ae00d38f14ec2b6f8bebfb"]
  is: true
  says: "the gateway key is on the signer list at the block"
  for:
  - notes
  - justification
- id: "signer-code"
  code: "0xdd8b52a7c3653994b6ae00d38f14ec2b6f8bebfb"
  is: "empty"
  says: "the gateway key has no code at the block"
  for:
  - notes
  - justification
- id: "newsigners"
  logs: "0x328949aef38c8643b73d10038142058844f60f0b"
  topic: "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7"
  from: 24202542
  to: 24203541
  count: 1
  has: "dd8b52a7c3653994b6ae00d38f14ec2b6f8bebfb"
  says: "NewSigners after deployment lists the gateway key"
  for:
  - notes
  - justification
- id: "adds-only"
  source: "0x328949aef38c8643b73d10038142058844f60f0b"
  file: "squad.sol"
  lines: [205, 209]
  has: "signers[_signers[i]] = true;"
  says: "setSigners only sets keys to true"
  for:
  - justification
- id: "no-remove"
  selector: "0x328949aef38c8643b73d10038142058844f60f0b"
  fn: "removeSigner(address)"
  absent: true
  says: "the code has no removeSigner function"
  for:
  - justification
- id: "no-removes"
  selector: "0x328949aef38c8643b73d10038142058844f60f0b"
  fn: "removeSigners(address[])"
  absent: true
  says: "the code has no removeSigners function"
  for:
  - justification
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x7fa20db15fe451979251bde76362c0b7f90c532c70e0f4952ca5ebb0b9aa77ea"]
  is: "0x328949aef38c8643b73d10038142058844f60f0b"
  says: "the ENS registry names this contract the resolver of squads.id"
  for: [evidence-2, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x7fa20db15fe451979251bde76362c0b7f90c532c70e0f4952ca5ebb0b9aa77ea"]
  is: "0x0366054b64972974bbc1814c125364a18aac0093"
  says: "the owner of squads.id in the ENS registry is 0x0366054b"
  for: [evidence-2, action, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires a listed ECDSA signer; setSigners (squad.sol 205-209) only adds keys, no remove selector; codeless key, live owner"
  claims: "3cf4f11a70352ce98d0a6bf705da16c3eb4979372fed7fb62c3f5244f9872b53"
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after narrowing one log range to 1,000 blocks; the NewSigners event at 24,202,700 lists the gateway key; all checks pass; rating as before."
  claims: "7c222e1d634e5853693d6bbfab84f8b76c40709dcbfc5ce7e91e9ba37053fee6"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; One name uses it, with one owner in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "f78c9793595ec6e888297b4cff4349dc80b589dd89bf80046049ffaec146b180"
related:
- offchainresolver-328949ae-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x328949aef38c8643b73d10038142058844f60f0b#code) recovers the gateway's signature with ECDSA and requires the signer to be on the stored list.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of squads.id. Its [owner](https://etherscan.io/address/0x0366054b64972974bbc1814c125364a18aac0093), a key-held account, can pick another.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup pointing clients to the gateway URL stored in url (ens.squads.id). setSigners (lines 205-210, onlyOwner) only adds keys; nothing removes one. initialize is closed: the constructor disables initializers (Initializable slot reads max uint64), so url and the signer list were set through setURL and setSigners by the owner. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. One name uses it at the block, with one owner in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of squads.id, a key-held account, 0x0366054b, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks. The path is live at the block: its only guards are each answer's expiry and the signer list, which holds a key without code, and the owner key that adds keys has sent transactions.

### Checks

- eth_getCode at block 26,700,000: 6,779 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x42ac444795f01e747d581b5370f8f394cbe8da3c
- Sourcify for 0x328949aef38c8643b73d10038142058844f60f0b: verified, name OffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signer list and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and the check guards only name lookups).
- 2026-12-24: second reader: justification corrected, the owner adds keys but no function removes one; rating unchanged.
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
