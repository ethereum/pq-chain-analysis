---
id: contract-734a601a-fixed-gas-recovery
format: 2
title: A standalone signature-recovery check will die for good once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: No admin, owner or upgrade path exists anywhere in this code, so the fixed-gas check cannot be fixed.
category: breaks-at-activation
pattern: PQ-14
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action: Deploy a replacement that forwards enough gas to ecrecover, and point its caller at the new address.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: "0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d"
  has: "5f83526001610bb8fa"
  says: the output word is zeroed, then the ecrecover precompile (address 1) is called with a constant 3,000 gas
  for: [what, evidence-1, justification]
- id: single-fn
  bytecode: "0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d"
  has: "6103e081526004361015610013575f80fd5b5f3560e01c63c7247b4914610026575f80fd5b"
  says: the dispatcher has exactly one selector, 0xc7247b49, and rejects every other call
  for: [what, evidence-2, notes]
- id: no-proxy
  storage: "0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [proxy_of, upgradeable, justification, action]
- id: no-upgrade
  selector: "0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no UUPS upgrade function
  for: [upgradeable, justification, action]
- id: no-upgrade-to
  selector: "0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  selector: "0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d"
  fn: owner()
  absent: true
  says: the code has no owner function, and the single selector confirms it has no admin function of any kind
  for: [admin, justification, action]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode's 3,000-gas literal to ecrecover is below EIP-8151's 3,200 warm minimum, and the single-selector code has no update path; bytecode-only evidence is allowed."
  claims: "98f0fd00e29c210a29bd7c43be69686320e19a29742ed66baeffacb9459eef07"
related: []
---

## What happens

A standalone contract's one function recovers a signer with ecrecover, forwarding a constant 3,000 gas. Once EIP-8151 raises a successful recovery's cost, the call always fails and the check is dead for good; the code has no proxy, upgrade or owner function anywhere.

## Evidence

- The [bytecode](https://etherscan.io/address/0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d#code) zeroes its output word, then calls address `0x01` with a literal `610bb8` (3,000) gas.
- The [bytecode](https://etherscan.io/address/0x734a601a7d8ea8395dfbbfa18f3bfad27e4fae2d#code)'s entire dispatcher is one selector, `0xc7247b49`; every other call reverts.

## Reviewer notes

### Mechanism

The contract exposes one external function, selector `0xc7247b49` (five words of calldata: a `uint256`, an `address`, a `uint32`, and two more `uint256` words — a hash, an expected signer, and `(v, r, s)`-shaped data by their layout). It writes the hash and signature into memory, zeroes the 32-byte output slot, and calls `STATICCALL(gas=0x0bb8, addr=0x01, …)` — the `ecrecover` precompile — at bytecode offset 7873. It then reads that output word and compares it (masked to 160 bits) against the passed-in expected signer. Today the call succeeds and the comparison is meaningful. Under EIP-8151 a successful recovery costs 3,200 (warm) or 6,100 (cold) gas; 3,000 is never enough, so the call fails, the pre-zeroed output word is never overwritten, and the function reads a recovered address of zero — never equal to any real expected signer — making the check permanently reject every signature.

### Checks

- `eth_getCode` at block 26,590,000: 24,574 bytes, one selector in the dispatcher (`0xc7247b49`); not verified on Sourcify or Blockscout.
- No EIP-1967, EIP-1822, beacon or ZeppelinOS proxy slots; no `upgradeTo`, `upgradeToAndCall` or `owner` selector anywhere in the single-selector code: no live key or path can change this contract or move its logic elsewhere.
- Created at block 26,445,158 by an EOA (0x47da8dbA29f6eD62fCD95aCDAaEDa07d6a947147) that has gone on to deploy and call many other, unrelated contracts; this address itself has received no transaction and no internal call since (Blockscout: 0 direct and 0 internal transactions to it), and has emitted no event. Holds 0 ETH and no priced token. Nothing has ever called it, so there is no transaction to replay with the new gas price; the evidence rests on the bytecode's gas constant alone, as PQ-14's Detection note allows.
- Not established: who the deployer is and who, if anyone, meant to call this once; `contract.project` stays empty and no claim on the card depends on it.

### History

- 2026-12-09: reported; created at block 26,445,158, deployed after the study's snapshot (task #465).
- 2026-12-09: confirmed for #671 by a participant other than the finder (parithosh:01a25bae-faff). Settled both questions: with zero calls ever, bytecode-only evidence is what PQ-14's Detection note allows, and the unknown deployer leaves `contract.project` empty, which no claim depends on.
