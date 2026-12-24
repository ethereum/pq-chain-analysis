---
id: rwaidoffchainresolver-5bf038c1-signer-key
format: 2
title: "RWA ID name resolver trusts answers signed with one ECDSA key"
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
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

The code was read from its bytecode (4,857 bytes). resolveWithProof(bytes,bytes) hashes the response, recovers the signer with a staticcall to the ecrecover precompile that forwards all gas (OpenZeppelin ECDSA tryRecover with the high-s bound), then reads mapping slot 3, signers[recovered], and reverts "Invalid signer" when it is false. setSigner(address,bool) first runs the owner check (slot 0 compared with the caller; error 0x118cdaa7) and flips the mapping entry. Owner is Ownable2Step; the Safe accepted ownership in block 26,188,055. Rated LOW (exposure rubric): the check guards only name lookups, nothing can be taken from the contract, and a name's owner can set another resolver at any time.

### Checks

- eth_getCode at block 26,700,000: 4,857 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab
- Etherscan for 0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0: verified, name RwaIdOffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
