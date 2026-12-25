---
id: committee-f000a3b1-signer-quorum
format: 2
title: "StarkEx data committee attests on three members' forgeable signatures"
status: confirmed
severity: LOW
justification: "A forged attestation only hides batch data; the exchange's operator still has to submit the batch."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf000a3b10e1920adc6e7d829828e3357fc5128a9"
  name: "Committee"
  project:
  label:
  code: decompiled
  code_url: code/5b8d0befe5a16d8ed28351c83c9c0576ff7c6e27038691372c8d6e8eab8348cc.sol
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
impact: liveness
action: "Replace the committee with one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "noadd"
  selector: "0xf000a3b10e1920adc6e7d829828e3357fc5128a9"
  fn: "addCommitteeMemeber(address)"
  absent: true
  says: "this committee has no function to add a member"
  for: [notes]
- id: "name"
  source: "0xf000a3b10e1920adc6e7d829828e3357fc5128a9"
  file: "Committee.sol"
  line: 25
  has: "contract Committee is"
  says: "the contract declaration"
  for: [name]
- id: "req"
  call: "0xf000a3b10e1920adc6e7d829828e3357fc5128a9"
  fn: "signaturesRequired()(uint256)"
  is: 3
  says: "signatures required"
  for: [what]
- id: "fact"
  call: "0xf000a3b10e1920adc6e7d829828e3357fc5128a9"
  fn: "hasRegisteredFact()(bool)"
  is: "true"
  says: "whether it has registered a fact"
  for: [what]
- id: "forge"
  call: "0xf000a3b10e1920adc6e7d829828e3357fc5128a9"
  data: "0x504f7f6ffd13e3313641f9e2fd5baf6c31ee2032d91482c60345affac7c1c11c31f27b5c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c3f31e13b9c8a68b5cc0d36a3365e07d51df22ed1dc989ec16b65a563c5e00c2950245504177bcf9b5644926c7db0da19f5884a8af9fc3ae6d6e480b5415b5e9be1beb11426513013c096d3052e1c00c1948f493744a3f2ad00dd23748d7c2dabcee37f31618ee92929e9a56abb66a403ea014d4135c9b5323780f03dd89086f60701c8650bcd2b03590e06b4735c464dd6a99c71c8361f35697453858835aeae33a881ed80841057d0baf97d5c1b7891062a3c198e9af7dd51bcfa55371e37b5f0d6e1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xf000a3b10e1920adc6e7d829828e3357fc5128a9": {"stateDiff": {"0x2573b9400b591ff0963ee2a60272f3a23d7bbd97dda25448d507f3a98388d5ec": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x65852af521575bbf12a3d373415115b1262c7476696daadeec31cf7f783c99af": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x83032cf2ba0d7005aa9af30a39a7f962440a9b39dcbb34c602a96b4cb44a17bf": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "with three test keys as members, their signatures register a made-up batch"
  for: [what, evidence-1, justification, action, notes]
- id: "forge-refused"
  call: "0xf000a3b10e1920adc6e7d829828e3357fc5128a9"
  data: "0x504f7f6ffd13e3313641f9e2fd5baf6c31ee2032d91482c60345affac7c1c11c31f27b5c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c3f31e13b9c8a68b5cc0d36a3365e07d51df22ed1dc989ec16b65a563c5e00c2950245504177bcf9b5644926c7db0da19f5884a8af9fc3ae6d6e480b5415b5e9be1beb11426513013c096d3052e1c00c1948f493744a3f2ad00dd23748d7c2dabcee37f31618ee92929e9a56abb66a403ea014d4135c9b5323780f03dd89086f60701c8650bcd2b03590e06b4735c464dd6a99c71c8361f35697453858835aeae33a881ed80841057d0baf97d5c1b7891062a3c198e9af7dd51bcfa55371e37b5f0d6e1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000024415641494c4142494c4954595f50524f5645525f4e4f545f494e5f434f4d4d4954544545644926c7db0da19f5884a8af9fc3ae6d6e480b5415b5e9be00000000"
  says: "without that change of the member list the same signatures are refused"
  for: [what, evidence-1, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAvailabilityProof needs three ECDSA members; no function adds one; no funds move on the attestation alone; LOW as an auxiliary check."
  claims: "326d5f1dfb2aa08f6c19970f6cb5f36411fd6bc00db6f6b8fd588b3462b802fc"
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAvailabilityProof needs three ECDSA members; no function adds one; no funds move on the attestation alone; LOW as an auxiliary check."
  claims: "751ff828c1027b92c40f9008c9516d0ce275ba50134bb76255a8f55f7047c3dc"
related:
- committee-f000a3b1-fixed-signer
---

## What happens

This committee tells a StarkEx exchange that a batch's data is available when three members sign with ECDSA. A quantum attacker who derives three keys can attest to data nobody has. No funds move on that attestation alone.

## Evidence

- The [decompiled code](code/5b8d0befe5a16d8ed28351c83c9c0576ff7c6e27038691372c8d6e8eab8348cc.sol) recovers each signature with ecrecover and accepts it only from a listed member; three are needed.

## Reviewer notes

### Mechanism

verifyAvailabilityProof recovers signaturesRequired signatures over the claim hash with ecrecover, requires members in rising order and registers the fact. The code has no function that adds a member. The exchange also needs its operator's transaction and a STARK proof for a state update. Rated LOW (exposure rubric): the check guards only an auxiliary feature through which nothing can be taken. The exchange's governance, whose contract trusts this committee, can name another committee.

### Checks

- eth_getCode at block 26,700,000: 1,369 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Routescan for 0xf000a3b10e1920adc6e7d829828e3357fc5128a9: verified, name Committee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a withdrawal on a committee signature: the committee holds and pays nothing.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: the entry was held because only Blockscout shows this source, and it refuses our requests; its source checks are now a simulation with test keys and decompiled code.
- 2026-12-25: confirmed; nothing can be taken through the attestation alone.
- 2026-12-25: named Committee from the Routescan verified source.
