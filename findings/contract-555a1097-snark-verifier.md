---
id: contract-555a1097-snark-verifier
format: 2
title: Game pays its ETH prize against a proof a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: 'If it is funded again, a false proof pays out the pot: the deployer''s own money. Spent today.'
category: classical-exposure
pattern: PQ-7
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x555a10976653f95661aec7503a47ef5790f70f07"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x555a10976653f95661aec7503a47ef5790f70f07#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Do not fund this game again; deploy one whose proof check uses a hash-based verifier.
evidence_level: bytecode
checks:
- id: pairing
  bytecode: "0x555a10976653f95661aec7503a47ef5790f70f07"
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: payout
  bytecode: "0x555a10976653f95661aec7503a47ef5790f70f07"
  has: 66ff0000000000001960065416600655826001558280555af1
  says: the settlement clears the funded flag and the pot, then sends the ETH
  for:
  - what
  - evidence-1
  - notes
- id: settle-unfunded
  call: "0x555a10976653f95661aec7503a47ef5790f70f07"
  data: "0xadb5086200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xd5ef09ba"
  from: "0x1111111111111111111111111111111111111111"
  says: settlement is refused while the game is not funded
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: withdraw-unfunded
  call: "0x555a10976653f95661aec7503a47ef5790f70f07"
  data: "0x9e9e2b1c"
  reverts_with: "0xd5ef09ba"
  from: "0xf579a21c77499e454c83b07202ad73023fc89192"
  says: the deployer has nothing to withdraw either
  for:
  - evidence-3
  - notes
- id: flags
  storage: "0x555a10976653f95661aec7503a47ef5790f70f07"
  slot: 6
  is: "0x0000000000000000000000000000000000000000000000000000000100000001"
  says: the game's flag word at the block, with the funded byte clear
  for:
  - notes
- id: refund
  call: "0x555a10976653f95661aec7503a47ef5790f70f07"
  data: "0xa89bc69c00000000000000000000000000000000000000000000000000030ece9605c577"
  reverts_with: "0x201c04ab"
  from: "0xf579a21c77499e454c83b07202ad73023fc89192"
  says: funding it again as the deployer passes the caller, state and minimum checks and stops only at the ETH sent with it
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: "0x555a10976653f95661aec7503a47ef5790f70f07"
  data: "0xa89bc69c00000000000000000000000000000000000000000000000000030ece9605c577"
  reverts_with: "0x618bbdd5"
  from: "0x1111111111111111111111111111111111111111"
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: entry
  tx: "0xcf9e75abb61b406754e47c2df47580bd56b013603457f029bed10f6e259e0b54"
  to: "0x555a10976653f95661aec7503a47ef5790f70f07"
  ok: true
  says: a player entered a round with the server's signature
  for:
  - evidence-2
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode verifies the proof before it clears the pot and sends ETH; funding as the deployer with 0.012 ETH plus the minimum succeeds at the block."
  claims: "240915b37f5a58ca02fe61e521a80a4eb36af70e1fe691601d8d471d5aa6cd99"
related: []
---

## What happens

This unverified game pays its deployer's ETH to a player who settles a round with a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof. The game is spent, but its deployer can fund it again.

## Evidence

- The [game's code](https://etherscan.io/address/0x555a10976653f95661aec7503a47ef5790f70f07#code) checks a proof with the BN254 pairing precompile on the path that pays out the ETH.
- A [player entered a round](https://etherscan.io/tx/0xcf9e75abb61b406754e47c2df47580bd56b013603457f029bed10f6e259e0b54) with the server's signature.
- The [contract](https://etherscan.io/address/0x555a10976653f95661aec7503a47ef5790f70f07) holds no ETH. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The ETH variant of the deployer's game (deployer 0xf579a21c, a constant in the code). The deployer funds it with 0xa89bc69c: a stake of at least 0x030ece9605c577 wei plus a fixed 0.012 ETH, sent with the call; that sets the funded byte of slot 6 and clears the others. A player enters with the fixed server key's signature (0x553b7826). Settlement 0xadb50862 (11 words) answers only the stored player, wants a block at most 128 blocks old, and verifies a compressed Groth16 proof over BN254 (precompiles 0x05 to 0x08; the verifier is also exposed alone as 0x5f6b495f and 0xf6f017ea, which write nothing). A stack-tracking walk of the dispatcher shows 0xadb50862 is the only function that reaches the pairing call and also writes state; on that path it clears the pot and flags and sends the ETH. The verification key is fixed in the code. A new deployment fixes it: MEDIUM, as for the spent escrows of the same design family.

### Checks

- eth_getCode at block 26,680,000: 13,429 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x555a10976653f95661aec7503a47ef5790f70f07: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a call at block 26,680,000 with the deployer's balance raised, funding with the minimum stake plus 0.012 ETH (12,860,705,373,144,439 wei) succeeds; the deployer held 1,051,633,313,923,832 wei.
- The settle path's order (block hash, proof, then payout) comes from the bytecode flow, not from a traced settlement.
- The game's fixed server key is not on this card: the census left it as a copy of a filed game entry, for tools/copies.py.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 on the lead's ruling that the BN254 verifier goes under its own pattern, as for 0x0c79f913; spent and refundable as the escrows on #4657.
- 2026-12-23: confirmed for task #4736 (parithosh:01a25a43-beea): every branch of the settlement was walked: only the stored player gets past the caller check, the proof's pairing call comes before the payout, and the payout clears the pot. The rating is that of the confirmed contract-0c79f913-snark-verifier: a new deployment fixes it.
