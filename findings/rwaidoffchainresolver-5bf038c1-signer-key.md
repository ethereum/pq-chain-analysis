---
id: rwaidoffchainresolver-5bf038c1-signer-key
format: 2
title: "RWA ID name resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0"
  name: "RwaIdOffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and have each name's owner point its ENS record at it."
evidence_level: bytecode
checks:
- id: "lookup"
  bytecode: "0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0"
  has: "526003602052604090205490915060ff166107a7"
  says: "the recovered address is looked up in mapping slot 3 and the call reverts if the entry is false"
  for:
  - evidence-1
  - what
- id: "setter"
  selector: "0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0"
  fn: "setSigner(address,bool)"
  says: "setSigner(address,bool) exists, the function that enables or disables a signer"
  for:
  - evidence-2
- id: "gate"
  bytecode: "0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0"
  has: "5b6103bd6107b456"
  says: "the setSigner entry jumps to the owner check (slot 0 against the caller) before it writes"
  for:
  - evidence-2
- id: "owner"
  call: "0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0"
  fn: "owner()(address)"
  is: "0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "safe-threshold"
  call: "0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the Safe needs 2 confirmations (it has 3 owners)"
  for:
  - evidence-2
  - justification
  - action
- id: "rwp"
  selector: "0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0"
  fn: "resolveWithProof(bytes,bytes)"
  says: "the resolver has a resolveWithProof function, the offchain-answer check"
  for:
  - what
- id: "recover"
  bytecode: "0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "a staticcall to precompile 0x01 (ecrecover) forwarding all gas"
  for:
  - what
- id: "enabled"
  call: "0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0"
  fn: "signers(address)(bool)"
  args: ["0xdf8e6a113f98586608c3d7a4eab68a35a97602af"]
  is: true
  says: "0xdf8e…02af is an enabled signer at the block"
  for:
  - what
- id: "safe-owners"
  call: "0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab"
  fn: "getOwners()(address[])"
  is:
  - "0x645cf432e829f9def6eb8e3974d3aee4580cbcdd"
  - "0x2d037f66b9e0ede90c2080558a7d3ff7be36e9a1"
  - "0x0104c88ea4f55c26df89f5cd3ec62f3c8288d69b"
  says: "the owner Safe has three owners"
  for:
  - evidence-2
  - justification
- id: "signer-key"
  nonce: "0xdf8e6a113f98586608c3d7a4eab68a35a97602af"
  is: 0
  says: "the enabled signer is a key that has sent no transaction"
  for:
  - notes
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0xe560d9c28239bdc04a0064c1a6473ce3a69ac03d1a8a39daedbdf2296db4892f"]
  is: "0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0"
  says: "the ENS registry names this contract the resolver of rwa-id.eth"
  for: [evidence-3, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0xe560d9c28239bdc04a0064c1a6473ce3a69ac03d1a8a39daedbdf2296db4892f"]
  is: "0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab"
  says: "the owner of rwa-id.eth in the ENS registry is 0xa28743bd"
  for: [evidence-3, action, justification, notes]
- id: name-safe
  call: "0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab"
  fn: getThreshold()(uint256)
  is: "2"
  says: "that owner is a Safe that needs 2 approvals"
  for: [evidence-3, notes]
- id: name-safe-guard
  storage: "0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the Safe has no guard that could refuse a transaction"
  for: [notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-3, action, justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof accepts an answer from an enabled ECDSA signer; only name lookups depend on it and the 2-of-3 Safe owner can change signers: LOW fits."
  claims: "73d46895745628da9c534923bce071f4b4adf4b1496ebd7331bb9aed17005ec3"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; One name uses it, with one owner in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "3050d19f7688727eb87794583608de9216708e6c023a66fb47c07fe9c5e9f6e6"
related:
- contract-5bf038c1-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- The [code](https://etherscan.io/address/0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0#code) recovers each signature with ecrecover and reverts "Invalid signer" unless the address is enabled.
- The [owner](https://etherscan.io/address/0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab) is a 2-of-3 Safe; only it can call setSigner to enable or disable a signer.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of rwa-id.eth. Its [owner](https://etherscan.io/address/0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab), a 2-of-3 Safe, can pick another.

## Reviewer notes

### Mechanism

The code was read from its bytecode (4,857 bytes). resolveWithProof(bytes,bytes) hashes the response, recovers the signer with a staticcall to the ecrecover precompile that forwards all gas (OpenZeppelin ECDSA tryRecover with the high-s bound), then reads mapping slot 3, signers[recovered], and reverts "Invalid signer" when it is false. setSigner(address,bool) first runs the owner check (slot 0 compared with the caller; error 0x118cdaa7) and flips the mapping entry. Owner is Ownable2Step; the Safe accepted ownership in block 26,188,055. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. One name uses it at the block, with one owner in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of rwa-id.eth, a 2-of-3 Safe, 0xa28743bd, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks.

### Checks

- eth_getCode at block 26,700,000: 4,857 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab
- Etherscan for 0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0: verified, name RwaIdOffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: the owner Safe has three owners and threshold 2; the enabled signer 0xdf8e...02af is a key without code that has sent no transaction. No pause or other flag guards resolveWithProof.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at LOW; added the Safe owners and signer checks.
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
