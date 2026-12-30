---
id: contract-f06b5cd2-bip340-schnorr-verifier
format: 2
title: A quantum computer could forge the Schnorr signatures this verifier accepts
status: confirmed
severity: CRITICAL
justification: "Forged group signatures approve what the custody DAOs and their vault act on; nobody can change the check."
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf06b5cd242098956e3fc28e7a2fc361c44a052bf#code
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
impact: funds-loss
action: "Take no deposits here; deploy the custody contracts again with a post-quantum signature check."
evidence_level: bytecode
checks:
- id: gx
  bytecode: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the code pushes secp256k1's generator x
  for: [what, evidence-1]
- id: gy
  bytecode: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  has: "7f483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8"
  says: and its generator y, so it does point arithmetic in plain code
  for: [what, evidence-1]
- id: bip340-tag
  bytecode: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  has: "424950303334302f6368616c6c656e6765"
  says: the code holds the BIP0340/challenge tag of BIP340 Schnorr signatures
  for: [what, evidence-1]
- id: verify-ok
  call: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  data: "0xea0d0df000000000000000000000000000000000000000000000000000000000000000809c09ff1172d4038c73983346749be33c0dc81b7d1eacf0b9b40affba1be946bd00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000020554e6746a413c22a31ee4e9e0da5a9d3b42a38f2cdb3fc29d186d30c9320491f000000000000000000000000000000000000000000000000000000000000004005e32c1b7a26cac212445b38214a02bb528839d3e4a89e338bd103b89dd3da1003c76a69c53d0894b164f002d521945bd6cc331b8bca326020afe1fda57e25a400000000000000000000000000000000000000000000000000000000000000075363686e6f727200000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a real approval's message, x-only group key and signature verify
  for: [what, evidence-1]
- id: verify-bad
  call: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  data: "0xea0d0df000000000000000000000000000000000000000000000000000000000000000809c09ff1172d4038c73983346749be33c0dc81b7d1eacf0b9b40affba1be946bc00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000020554e6746a413c22a31ee4e9e0da5a9d3b42a38f2cdb3fc29d186d30c9320491f000000000000000000000000000000000000000000000000000000000000004005e32c1b7a26cac212445b38214a02bb528839d3e4a89e338bd103b89dd3da1003c76a69c53d0894b164f002d521945bd6cc331b8bca326020afe1fda57e25a400000000000000000000000000000000000000000000000000000000000000075363686e6f727200000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the same with one bit of the message changed does not
  for: [what, evidence-1]
- id: dao-embeds
  bytecode: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  has: "f06b5cd242098956e3fc28e7a2fc361c44a052bf"
  says: the custody DAO 0x4e677e6d holds this verifier's address in its code
  for: [what, evidence-2, justification]
- id: dao2-embeds
  bytecode: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  has: "f06b5cd242098956e3fc28e7a2fc361c44a052bf"
  says: so does the custody DAO 0x2ec0a5a9
  for: [notes]
- id: dao3-embeds
  bytecode: "0x9ad02a6bf4c092f78f5875c94ec7555e8a0bb25b"
  has: "f06b5cd242098956e3fc28e7a2fc361c44a052bf"
  says: and the custody DAO 0x9ad02a6b
  for: [notes]
- id: real-approval
  tx: "0x052d9dcf9f6c01a6bc9f536271818bf6b790ddb2c4035b9ce50651e5c168b25f"
  to: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  ok: true
  says: a real approval of 2026-12-07 by that DAO, whose trace calls this verifier
  for: [evidence-2]
- id: approve-open
  call: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  data: "0x370a2ab500000000000000000000000000000000000000000000000000000000000000039c09ff1172d4038c73983346749be33c0dc81b7d1eacf0b9b40affba1be946bd000000000000000000000000d86505597015b858bbc760ba10ba1cfdcd0721d7"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x"
  at: 26576979
  says: that approval succeeds from any sender one block before it was made
  for: [notes]
- id: ecrecover-call
  bytecode: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  has: "60015afa"
  says: the code also holds a call to the ecrecover precompile (address 1)
  for: [notes]
- id: no-proxy
  storage: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  call: "0xf06b5cd242098956e3fc28e7a2fc361c44a052bf"
  fn: "owner()(address)"
  reverts: true
  says: the contract answers no owner
  for: [notes]
- id: vault-reads-dao
  bytecode: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  has: "6384a77a2160e01b"
  says: the vault that embeds the DAO reads a record from it with selector 0x84a77a21
  for: [notes]
- id: vault-claim
  bytecode: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  has: "63cd2689f0"
  says: the vault's claim entry point is 0xcd2689f0, which needs that record
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at the block, the header facts match the node, and the open question is answered by the probe recorded under Checks"
  claims: "682dc2cd8861b1c4523188f8f2c5192492dafbed8b3557fce2d87cf669162e3d"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at the block, the header facts match the node, and the open question is answered by the probe recorded under Checks"
  claims: "fd434913892d3ddf6cb8d065964a5c4dddbf7073e41315c0b100b235d228d295"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: 22 checks pass; a real DAO approval calls this BIP340 verifier, and the verifier has no owner, proxy or upgrade."
  claims: "f401447f4f55abb9b87817a29047d6d9cfcb42b5c377f3d808ef2d518804c4d5"
related: []
---

## What happens

This contract checks BIP340 Schnorr signatures on secp256k1 for a threshold-custody system: custody DAOs approve
operations once it accepts the group's signature. A quantum computer could recover the group key from its public
key and sign any operation.

## Evidence

- [The code](https://etherscan.io/address/0xf06b5cd242098956e3fc28e7a2fc361c44a052bf#code) holds secp256k1's
  generator and the BIP340 tag, and accepts a real approval's signature but not one with its message changed.
- [A real approval](https://etherscan.io/tx/0x052d9dcf9f6c01a6bc9f536271818bf6b790ddb2c4035b9ce50651e5c168b25f) by the
  custody DAO `0x4e677e6d` checks the group's signature with this verifier.

## Reviewer notes

### Mechanism

`0xea0d0df0(bytes32 message, bytes key, bytes signature, string scheme)` (layout read from real calls) computes the
BIP340 challenge with SHA-256 and checks the signature with point arithmetic in plain code and `modexp` for
square roots and an inverse (traced with a real approval's input), and returns true or false. Its code also calls `ecrecover` on
a path that approval does not take (the `scheme` argument may select it; not read). Part of a threshold-custody stack deployed twice by `0x46cbf096` after the study's block (68 contracts, all
unverified): a key-generation coordinator publishes the group's x-only secp256k1 key, a signing coordinator runs
FROST sessions, this BIP340 verifier checks signatures, and three custody DAOs (`0x4e677e6d`, `0x2ec0a5a9`,
`0x9ad02a6b`) embed the second coordinator and verifier. A DAO's `0x370a2ab5`, open to anyone, records
`approvedOperations(opHash)` when a session's group signature over it verifies; the vault `0xad083319` embeds the
DAO `0x4e677e6d`. A quantum computer recovers the group secret from the published key and signs any operation.

### Checks

- Block 26,588,000: unverified, not a proxy, no owner, no upgrade function; holds nothing, as does every contract of
  the stack at block 26,590,000.
- Same code as the first deployment's verifier `0x2d99de1f` (its own entry). Anyone may call the DAOs'
  `0x370a2ab5`: the real approval's call succeeds from another sender one block before (`eth_call`, block 26,576,979).
- Found by the post-snapshot sweep of task #465 (creations holding the generator's x).
- The verifier reads no storage (no `SLOAD`): the key comes from its caller. All three custody DAOs name it. Who runs
  the system is not established; it rates nothing.

- No claim has ever run: the vault's only transaction is its creation, and no contract of the stack holds value at
  the block. What the vault's claim entry would pay out runs through the stack's unverified contracts and was not
  established; the rating rests on the DAO's approvals themselves, which a forged group key controls. Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does. The vault still asks the DAO before it processes a withdrawal.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): who runs it dropped; all three DAOs name this copy; whether claimed operations move funds stays open.
- 2026-12-10: open question closed: the DAO's approval is the authority, no claim has ever run, and nothing of the stack holds value; the vault's claim entry and its read of the DAO are now checks.
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.
