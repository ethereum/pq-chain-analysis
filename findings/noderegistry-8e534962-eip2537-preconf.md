---
id: noderegistry-8e534962-eip2537-preconf
format: 2
title: Nillion's Covenants node registry checks key proofs on a pairing curve's G1
status: candidate
severity: LOW
justification: 'Node master keys are proven by a Schnorr check on BLS12-381 G1; nothing is registered yet, so nothing can be taken.'
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  name: "NodeRegistry"
  project: nillion
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e534962f6151d7991ad5043f54dedf3c6fe4743#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Before nodes register, plan the key scheme so recovery of a G1 key cannot stand in for a node.
evidence_level: source
checks:
- id: schnorr-pop
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: NodeRegistry.sol
  line: 611
  has: 6. `z·P1 == R + c·mpk`             two G1MSM and one G1ADD
  says: the proof of possession is a Schnorr equation on BLS12-381 G1, computed with the EIP-2537 G1 precompiles
  for: [what, evidence-1, justification, action]
- id: precompiles
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: NodeRegistry.sol
  line: 133
  has: address internal constant BLS12_G1ADD = address(0x0b); //    375 gas; on-curve only, NO subgroup check
  says: the check runs on the BLS12-381 G1ADD (0x0b) and G1MSM (0x0c) precompiles, with no pairing
  for: [what, evidence-1]
- id: registration-stake
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: NodeRegistry.sol
  line: 299
  has: vault.registerStake(
  says: a passing proof binds the operator and pulls its stake into the vault
  for: [notes, evidence-2]
- id: no-nodes
  call: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  fn: nextNodeId()(uint256)
  is: 1
  says: no node is registered at the block; the next id is the first
  for: [justification, notes]
- id: team-dst
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: NodeRegistry.sol
  line: 142
  has: bytes internal constant DST_POP = "NILLION-DUSK-V01-POP";
  says: the domain-separation tag names Nillion's Dusk deployment family
  for: [project]
- id: team-title
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: NodeRegistry.sol
  line: 52
  has: /// @title Covenants — NodeRegistry (identity, operator binding, IBE keys, markup)
  says: the protocol is named Covenants; its master keys issue IBE keys
  for: [project, notes]
sources:
- who: "skylenet:T-01a27d0b-3716-73e5-a3da-fda4420b6c14"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Nillion's Covenants registers nodes here: each proves possession of a BLS12-381 G1 master key with a Schnorr equation `z·P1 == R + c·mpk` on the G1ADD and G1MSM precompiles. The proof binds the key to an operator and pulls its stake; the key roots the node's IBE keys. No node is registered yet.

## Evidence

- The [proof-of-possession](https://etherscan.io/address/0x8e534962f6151d7991ad5043f54dedf3c6fe4743#code) is the Schnorr equation `z·P1 == R + c·mpk`, checked with two G1MSM and one G1ADD call and no pairing.
- A passing proof [binds the operator and registers the stake](https://etherscan.io/address/0x8e534962f6151d7991ad5043f54dedf3c6fe4743#code) in the vault.

## Reviewer notes

### Mechanism

`registerNode` (line 284) takes a 48-byte compressed G1 master key, its uncompressed form, a Schnorr commitment and response, then `_verifyPop` (line 631) runs six documented steps: both point expansions are re-compressed and compared with the calldata form, the compressed key is hashed for the challenge, the subgroup check comes from G1MSM (EIP-2537 checks it), and the last step verifies `z·P1 == R + c·mpk`. The key's hash is marked used (equal keys would reuse GCM nonces downstream), then `vault.registerStake` (line 299) pulls the stake and freezes the policy tuple. Rotation re-runs the same proof against the node id. The registry itself is not a proxy; its `config` (0xa757…dc03, behind a UUPS proxy) and `vault` (0xacd5…d21b) are immutables.

### Checks

- eth_getCode at block 26,438,999: 12,426 bytes; not a proxy itself (the DELEGATECALL-shaped hit is an external call pattern in the module); owner() and admin() give no answer.
- State at block 26,438,999: `nextNodeId()` is 1 and the Staking vault (0xacd5…d21b) holds 0 ETH, so no key is registered and no stake is locked.
- The comment at lines 136-139 says the protocol is being renamed to Covenants while the contract and SDK still carry the `NILLION-DUSK` tag.
- A second account ran the same code at the census block; not identified. The deployer is 0x3046…4250.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999; filed as a candidate, LOW (no registrations at the block).
- 2026-12-16: confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)): every check re-run at block 26438999; pattern (PQ-31, second shape: a key proof over a pairing-curve group with no pairing) and LOW rating re-judged against the classical-exposure rubric. The two questions closed as outside the card's claims: this card claims the registration path (the PoP binds the key and pulls the stake) and rests on no registrations at the block, and any client-side decryption or share-forgery impact of a recovered master key would be a finding of its own once real deployments register.
- 2026-12-28: back to a candidate, parithosh's stamp removed: our card noderegistry-9a2667ec-bls-key-proof claims this issue on the same code, before this card was filed (#5918).
