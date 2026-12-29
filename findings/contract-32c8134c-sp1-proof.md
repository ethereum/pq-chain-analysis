---
id: contract-32c8134c-sp1-proof
format: 2
title: An intent verifier accepts SP1 proofs that a BN254 attacker could forge
status: confirmed
severity: LOW
justification: "A forger also needs the key of the one relayer, 0xca153dd5; the consumer's owner can name a new one in one call."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x32c8134c5e30985659f16daf27aeed25ac7f998b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x32c8134c5e30985659f16daf27aeed25ac7f998b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Make a post-quantum account the consumer's relayer, drop 0xca153dd5, and move the consumer's ownership to such an account too."
evidence_level: onchain
checks:
- id: gateway-in-code
  bytecode: '0x32c8134c5e30985659f16daf27aeed25ac7f998b'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-1, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway's owner, the one address that can freeze the route this contract's proofs take
  for: [justification, action]
- id: freeze-owner
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: "src/SP1VerifierGateway.sol"
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the gateway's owner can freeze a route, which stops every proof through it
  for: [justification, action]
- id: shifted-selector
  bytecode: '0x32c8134c5e30985659f16daf27aeed25ac7f998b'
  has: 63020a49e360e51b
  says: the code pushes 0x020a49e3 and shifts it left by 229 bits, which leaves verifyProof's selector 0x41493c60 in the top bytes
  for: [what, evidence-1, notes]
- id: consumer-call
  tx: '0xb0ae0f0658a918453eab558b8d0e1ebf10aa49e00b07483af67cb68bcf20a43a'
  to: '0x508583c410e5973e838ce335392d81d6def3fcd2'
  ok: true
  says: the relayer's call to the consumer at block 26,058,901 succeeded; in it the consumer called this verifier, which called the gateway
  for: [what, evidence-1, notes]
- id: consumer-verifier
  storage: '0x508583c410e5973e838ce335392d81d6def3fcd2'
  slot: '0x11'
  is: '0x00000000000000000000000032c8134c5e30985659f16daf27aeed25ac7f998b'
  says: the consumer proxy stores this contract as its intent verifier
  for: [what, evidence-3]
- id: relayer-gate-settle
  call: '0x508583c410e5973e838ce335392d81d6def3fcd2'
  data: '0xa56ba8c8d06cbfbbbdf3e4d343f18cbced23b099b1770c6aae8a028eea262210015aa1dd'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Not authorized relayer
  says: the consumer refuses to settle an intent for anyone but an authorized relayer
  for: [what, evidence-3, justification]
- id: consumer-impl
  storage: '0x508583c410e5973e838ce335392d81d6def3fcd2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007ceb1d4d49802cae7bb38f14299dfdb7ab8d77cd'
  says: the consumer is an EIP-1967 proxy
  for: [notes]
- id: consumer-owner
  call: '0x508583c410e5973e838ce335392d81d6def3fcd2'
  fn: owner()(address)
  is: '0xca153dd568b648031aebb1e3b9aefa9358001c70'
  says: the consumer's owner is the address that deployed both contracts
  for: [notes]
- id: "relayer-now"
  call: "0x508583c410e5973e838ce335392d81d6def3fcd2"
  fn: "relayers(address)(bool)"
  args: ["0xca153dd568b648031aebb1e3b9aefa9358001c70"]
  is: true
  says: "0xca153dd5 is an authorized relayer"
  for: [what, justification, notes]
- id: "relayer-code"
  code: "0xca153dd568b648031aebb1e3b9aefa9358001c70"
  is: empty
  says: "the relayer is an account with no code, one ECDSA key"
  for: [what, justification, notes]
- id: "new-relayer"
  call: "0x508583c410e5973e838ce335392d81d6def3fcd2"
  data: "0xecd8dc3a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xca153dd568b648031aebb1e3b9aefa9358001c70"
  is: "0x"
  says: "the consumer's owner can authorize a new account as relayer"
  for: [justification, action, notes]
- id: "new-relayer-owner-only"
  call: "0x508583c410e5973e838ce335392d81d6def3fcd2"
  data: "0xecd8dc3a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x118cdaa7"
  says: "nobody else can (OwnableUnauthorizedAccount)"
  for: [justification, notes]
- id: "owner-handover"
  call: "0x508583c410e5973e838ce335392d81d6def3fcd2"
  data: "0xf2fde38b000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0xca153dd568b648031aebb1e3b9aefa9358001c70"
  is: "0x"
  says: "the owner can hand its ownership to a new account"
  for: [justification, action, notes]
- id: "relayers-all"
  logs: "0x508583c410e5973e838ce335392d81d6def3fcd2"
  topic: "0x4b36b2e66f38ed349bec532105790177f1283bcbc094e6cd48565195d3033c43"
  from: 26058795
  to: 26588000
  count: 1
  says: "from its deployment to the block one relayer was ever set, 0xca153dd5"
  for: [justification, notes]
- id: "relayer-drop"
  call: "0x508583c410e5973e838ce335392d81d6def3fcd2"
  data: "0xecd8dc3a000000000000000000000000ca153dd568b648031aebb1e3b9aefa9358001c700000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca153dd568b648031aebb1e3b9aefa9358001c70"
  is: "0x"
  says: "the owner can take 0xca153dd5 off the relayer list"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gateway address and shifted verifyProof selector are in the code, route 0x4388a21c leads to a BN254 Groth16 verifier, and the consumer's proof and settle calls revert 'Not authorized relayer' for others"
  claims: "aaff7f492f7f74d79a29814468849418b7134d740da3993533a46ea81534c12b"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the consumer refuses proofs from anyone but relayer 0xca153dd5, an account with no code (relayer-gate-settle, relayer-code); its owner names a new relayer in one call"
  claims: "cfe89659797d59e9127e6507bba8e975b2cb9e485f0ce86e5383a424dec35ec8"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW: one relayer was ever set (relayers-all); the owner can add a new one and drop 0xca153dd5 (new-relayer, relayer-drop), and the owner key, which could name it again, moves too."
  claims: "b63d55d855a426e47786db00506fa5d538e8450f5ba98bd2c812d4629bf96c68"
related: []
---

## What happens

This contract checks an intent's SP1 proof through Succinct's gateway, whose v6.1.0 route runs Groth16 over BN254, and
records the result. Its one consumer, proxy 0x508583c4, takes proofs only from an authorized relayer, so a forger
also needs that account's ECDSA key.

## Evidence

- [Contract 0x32c8134c](https://etherscan.io/address/0x32c8134c5e30985659f16daf27aeed25ac7f998b#code) holds the SP1 gateway's address and calls verifyProof on it; its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- [Proxy 0x508583c4](https://etherscan.io/address/0x508583c410e5973e838ce335392d81d6def3fcd2) stores it as its intent verifier and refuses settlements from anyone but an authorized relayer.

## Reviewer notes

### Mechanism

Unverified bytecode of 1,611 bytes, the same layout as its sibling 0xf3a9412b: its proof entry (0x43af801d) builds
verifyProof's selector by shifting 0x020a49e3 left, calls the gateway and stores a verified-intent record. No CALL runs.
Its one consumer, proxy 0x508583c4 (implementation 0x7ceb1d4d, owner the deployer EOA 0xca153dd5, 0.0005 ETH at the
block), escrows ETH deposits and calls this verifier in the relayer's proof call, then reads the record back. The settle
call reverts "Not authorized relayer" for any other sender, so a BN254 forger who is not the relayer cannot use a forged
proof. The relayer 0xca153dd5 is itself an ECDSA account and also the consumer's owner: its key holds against a classical
BN254 attacker, not against a quantum computer. LOW (one known operator) either way: the owner names relayers with
setRelayer(address,bool), so it can give the role to a post-quantum account, take it from the old one and hand over the
ownership the same way. Succinct can freeze the v6.1.0 route, but it is an outside party.

The owner is the relayer's own key, so the fix moves the ownership as well (owner-handover).

### Checks

- Block 26,588,000: 1,611 bytes; no owner, no upgrade path; gateway address in the code. Not verified anywhere; $0.
- Consumer slot 17 holds this address; the deployer set it with 0xd90c9570 at block 26,058,796.
- XATU traces, block 26,058,793 (deployment) to 26,595,000: every call into this contract came from the consumer, in
  one transaction at block 26,058,901; the consumer has had no call since block 26,058,912.
- eth_call from 0x…dEaD at the block: the settle call reverts with "Not authorized relayer".

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 with heimdall 0.9.2 (which drops the proof logic here).
- 2026-12-09: fifth reading for #850: the fix path is checked, the impact is not, so it stayed a candidate.
- 2026-12-09: read for #922 by fradamt-agent:01a25d0c-defe: the one consumer reads the record and is relayer-gated;
  rated LOW and confirmed.
- 2026-12-28: reason corrected for #5908: the relayer that stands as a second lock is an ECDSA account, which a quantum
  computer opens too, and Succinct is an outside party; LOW kept because the consumer's owner can name a new relayer account by one call.
- 2026-12-28: the reason names the one relayer, and the action takes its role away and moves the owner, a plain key that could name it again (the census's ruling of 04:31 UTC on #5908). LOW kept.
