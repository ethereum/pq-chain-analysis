---
id: rwaidoffchainresolver-5bf038c1-signer-key
format: 2
title: "RWA ID name resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged answer misdirects names it serves; the owner Safe can replace the signer or the resolver."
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
impact: liveness
action: "Move the names to a resolver that keeps records on chain or checks a post-quantum signature."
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
related:
- contract-5bf038c1-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key can make those names point to its own address. The contract holds no funds.

## Evidence

- The [code](https://etherscan.io/address/0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0#code) recovers each signature with ecrecover and reverts "Invalid signer" unless the address is enabled.
- The [owner](https://etherscan.io/address/0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab) is a 2-of-3 Safe; only it can call setSigner to enable or disable a signer.

## Reviewer notes

### Mechanism

The code was read from its bytecode (4,857 bytes). resolveWithProof(bytes,bytes) hashes the response, recovers the signer with a staticcall to the ecrecover precompile that forwards all gas (OpenZeppelin ECDSA tryRecover with the high-s bound), then reads mapping slot 3, signers[recovered], and reverts "Invalid signer" when it is false. setSigner(address,bool) first runs the owner check (slot 0 compared with the caller; error 0x118cdaa7) and flips the mapping entry. Owner is Ownable2Step; the Safe accepted ownership in block 26,188,055. Rated LOW (exposure rubric): the check guards only name lookups and nothing can be taken through it.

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
