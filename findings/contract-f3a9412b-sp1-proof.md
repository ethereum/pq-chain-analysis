---
id: contract-f3a9412b-sp1-proof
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
  address: "0xf3a9412bb9abb3caeef3d4397e728564bc521196"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf3a9412bb9abb3caeef3d4397e728564bc521196#code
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
  bytecode: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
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
- id: no-proxy-admin
  storage: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: no-proxy-beacon
  storage: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty
  for:
  - notes
- id: no-owner-getter
  selector: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  fn: 'owner()'
  absent: true
  says: the code has no owner getter
  for:
  - notes
- id: no-upgrade-and-call
  selector: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: the code has no upgrade-and-call function either
  for:
  - notes
- id: no-proof-selector
  selector: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  fn: 'verifyProof(bytes32,bytes,bytes)'
  absent: true
  says: the verifyProof selector is not pushed whole
  for:
  - notes
- id: shifted-selector
  bytecode: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  has: 63020a49e360e51b
  says: the code pushes 0x020a49e3 and shifts it left by 229 bits, which leaves verifyProof's selector 0x41493c60 in the top bytes
  for: [what, evidence-1, notes]
- id: consumer-call
  tx: '0xcfe0a2eb735b20428af9ab90bfd80afd07cc0ac50d249dab0144edefa1703322'
  to: '0x3edb03e11a5595037bab56eab11547a06ef79ac6'
  ok: true
  says: a relayer's call to the consumer at block 26,165,635 succeeded; in it the consumer called this verifier, which called the gateway
  for: [what, evidence-1, notes]
- id: consumer-verifier
  storage: '0x3edb03e11a5595037bab56eab11547a06ef79ac6'
  slot: '0x11'
  is: '0x000000000000000000000000f3a9412bb9abb3caeef3d4397e728564bc521196'
  says: the consumer proxy stores this contract as its intent verifier
  for: [what, evidence-3]
- id: relayer-gate-settle
  call: '0x3edb03e11a5595037bab56eab11547a06ef79ac6'
  data: '0xa56ba8c856eb25d7c5a4befc73f451be705945be32bf11b68a4ce034a61fca5a351131a2'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Not authorized relayer
  says: the consumer refuses to settle an intent for anyone but an authorized relayer
  for: [what, evidence-3, justification]
- id: relayer-gate-prove
  call: '0x3edb03e11a5595037bab56eab11547a06ef79ac6'
  data: '0x1945ca1556eb25d7c5a4befc73f451be705945be32bf11b68a4ce034a61fca5a351131a20000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001644388a21c0000000000000000000000000000000000000000000000000000000000000000002f850ee998974d6cc00e50cd0814b098c05bfade466d28573240d057f25352000000000000000000000000000000000000000000000000000000000000000006d86c4377097c9e4bb052f5e7b3db6bb8c1fb9aeecf6ffe1e8b6b5ab2d089a82940710ab0226237023b3219b7f63c0ed150d792af1a25dc30f1c6cf6380c81f03d4d2887e102a305fd161944b060d05a8ffafd488db0c0134db14253500859817b3ecabe6e1261b5c6f4f4d07a1433f5857d9314119737127012cdcee5e88241db3e32926e2ae03bdaaa4f6b32c8d7052df4910ad9d0a344150d9849139ce2b186887b95e0b4a75908668c2b48ec031871d2b7988ad91b65cd23538197c663113b91976e8cac9c4fc6b9b557b0c0553d07adf7acefd9836056ac9ae83b9b36700974c2f2694d88c99fc44aeb45b71068d28a6aa3d04c8c7e9f6113cd1a9611c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010056eb25d7c5a4befc73f451be705945be32bf11b68a4ce034a61fca5a351131a200000000000000000000000000000000000000000000000000000911524ef4000000000000000000000000000000000000000000000000000000000000037756000000000000000000000000584c868dac3fe997b645f0a30ca0963474e7f693f457313fcbe000eb71ff008d8004ce1562eb4b9b66cd552c299ddc222dfdfe0d000000000000000000000000000000000000000000000000000000008810de5c000000000000000000000000000000000000000000000000000000006acad8680000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  at: 26165634
  reverts_with: Not authorized relayer
  says: the proof call the relayer made at block 26,165,635, sent by another address one block earlier, is refused
  for: [what, evidence-3, justification]
- id: consumer-impl
  storage: '0x3edb03e11a5595037bab56eab11547a06ef79ac6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000073a768bae143ff6b4606f5155c65763a6017aa1c'
  says: the consumer is an EIP-1967 proxy
  for: [notes]
- id: consumer-owner
  call: '0x3edb03e11a5595037bab56eab11547a06ef79ac6'
  fn: owner()(address)
  is: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
  says: the consumer's owner
  for: [notes]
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
- id: "relayer-now"
  call: "0x3edb03e11a5595037bab56eab11547a06ef79ac6"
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
  call: "0x3edb03e11a5595037bab56eab11547a06ef79ac6"
  data: "0xecd8dc3a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
  is: "0x"
  says: "the consumer's owner can authorize a new account as relayer"
  for: [justification, action, notes]
- id: "new-relayer-owner-only"
  call: "0x3edb03e11a5595037bab56eab11547a06ef79ac6"
  data: "0xecd8dc3a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x118cdaa7"
  says: "nobody else can (OwnableUnauthorizedAccount)"
  for: [justification, notes]
- id: "relayers-all"
  logs: "0x3edb03e11a5595037bab56eab11547a06ef79ac6"
  topic: "0x4b36b2e66f38ed349bec532105790177f1283bcbc094e6cd48565195d3033c43"
  from: 26059000
  to: 26588000
  count: 1
  says: "from its deployment to the block one relayer was ever set, 0xca153dd5"
  for: [justification, notes]
- id: "relayer-drop"
  call: "0x3edb03e11a5595037bab56eab11547a06ef79ac6"
  data: "0xecd8dc3a000000000000000000000000ca153dd568b648031aebb1e3b9aefa9358001c700000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
  is: "0x"
  says: "the owner can take 0xca153dd5 off the relayer list"
  for: [action, notes]
- id: "owner-plain"
  code: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
  is: empty
  says: "the consumer's owner is an account with no code, one ECDSA key"
  for: [action, notes]
- id: "owner-hands"
  call: "0x3edb03e11a5595037bab56eab11547a06ef79ac6"
  data: "0xf2fde38b000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
  is: "0x"
  says: "the owner can hand its role on"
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode holds the gateway address and STATICCALLs it with 0x020a49e3<<229 (verifyProof); route 0x4388a21c goes to a BN254 Groth16 verifier; consumer slot 17 and relayer-only reverts confirmed"
  claims: "3ed15012b4a7742dedf6243391368b2c6b962e72e679c5ae7de40c6d4dc3e4bb"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both the proof and settle calls refuse anyone but relayer 0xca153dd5, an account with no code; the consumer's owner names a new relayer in one call"
  claims: "c3ebe902ce1a97f335852623827ab12ab5250e74cb3fd74fd281acb8bc70190b"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW holds: BN254 route checked, the relayer gate refuses others, the consumer's plain-key owner (no code, gated by call) names a new relayer; action matches its checks; all checks ok"
  claims: "b01ecd205cb0f47f79575cc474b9d118d57eb14cabada33981c1b9bba56f0713"
related: []
---

## What happens

This contract checks an intent's SP1 proof through Succinct's gateway, whose v6.1.0 route runs Groth16 over BN254, and
records the result. Its one consumer, proxy 0x3edb03e1, takes proofs only from an authorized relayer, so a forger
also needs that account's ECDSA key.

## Evidence

- [Contract 0xf3a9412b](https://etherscan.io/address/0xf3a9412bb9abb3caeef3d4397e728564bc521196#code) holds the SP1 gateway's address and calls verifyProof on it; its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- [Proxy 0x3edb03e1](https://etherscan.io/address/0x3edb03e11a5595037bab56eab11547a06ef79ac6) stores it as its intent verifier and refuses proofs and settlements from anyone but an authorized relayer.

## Reviewer notes

### Mechanism

Unverified bytecode of 1,608 bytes. Its proof entry (0x43af801d) builds verifyProof's selector by shifting 0x020a49e3
left, calls the gateway, and stores a verified-intent record its getters return. No CALL runs. Its consumer, proxy
0x3edb03e1 (implementation 0x73a768ba, owner EOA 0x4b7ccecc, 0.00218 ETH at the block), escrows ETH deposits and, in
the relayer's proof call, calls this verifier, then reads the record back. Both the proof call and the settle call
revert "Not authorized relayer" for any other sender, so a BN254 forger who is not the relayer cannot use a forged
proof. The relayer 0xca153dd5 is itself an ECDSA account: its key holds against a classical BN254 attacker, not against a
quantum computer. LOW (one known operator) either way: the consumer's owner names relayers with setRelayer(address,bool), so
one call gives the role to a post-quantum account and another takes it from the old one. Succinct can freeze the v6.1.0
route, but it is an outside party.

The owner 0x4b7ccecc is a plain account too, and can name a relayer again, so the fix moves the ownership as well (owner-hands).

### Checks

- Block 26,588,000: 1,608 bytes; no owner, no upgrade path; gateway address in the code. Not verified anywhere; $0.
- Consumer slot 17 holds this address. Earlier intent verifiers 0x6fb90a59 and 0x2debb18e were replaced (setter
  0xd90c9570, deployer 0xca153dd5).
- XATU traces, block 26,150,023 (deployment) to 26,595,000: every call into this contract came from the consumer, 18
  proof calls between blocks 26,165,635 and 26,215,396, each followed by the consumer's reads.
- eth_call from 0x…dEaD: the settle call at the block and the proof call at block 26,165,634 revert with "Not
  authorized relayer".

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read again for #850: the gateway's address is a constant and there is no owner, admin or upgrade path;
  the call path and the release question stayed open.
- 2026-12-09: read for #922 by fradamt-agent:01a25d0c-defe: the call path is a shifted selector; the one consumer is
  relayer-gated; rated LOW and confirmed.
- 2026-12-28: reason corrected for #5908: the relayer that stands as a second lock is an ECDSA account, which a quantum
  computer opens too, and Succinct is an outside party; LOW kept because the consumer's owner can name a new relayer account by one call.
- 2026-12-28: the reason names the one relayer, and the action takes its role away and moves the owner, a plain key that could name it again (the census's ruling of 04:31 UTC on #5908). LOW kept.
