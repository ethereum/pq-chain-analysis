---
id: beacon-f861d058-bls-attestations
format: 2
title: "Canon's beacon slashes and finalizes on BLS keys a quantum computer can recover"
status: confirmed
severity: HIGH
justification: "Forged BLS votes slash validators' stake even after they register hash keys; the beacon cannot change."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  name: "Beacon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5#code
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
  txs_90d: 1
  last:
impact: funds-loss
action: Register hash-based keys and withdraw before a quantum computer exists; BLS slashing stays open to forged votes until the stake leaves.
evidence_level: source
checks:
- id: attest
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 382
  has: "if (!BLS.verify(buf, BLS.hashToG2(abi.encodePacked(d), BLS.DST_SIG), BLS.g2(sig))) revert BadSignature();"
  says: attest checks a committee's aggregate BLS12-381 signature on a vote
  for: [what, evidence-1]
- id: slash
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 507
  has: "function slash(uint256 index, Vote calldata a, bytes calldata sigA, Vote calldata b, bytes calldata sigB)"
  says: slash takes two conflicting votes
  for: [what, evidence-1]
- id: slash-bls
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 516
  has: "if (!BLS.verify(pk, BLS.hashToG2(abi.encodePacked(digest(a)), BLS.DST_SIG), BLS.g2(sigA))) {"
  says: and checks both against the validator's BLS key
  for: [what, evidence-1]
- id: lean
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 305
  has: "function setLeanKey(uint256 index, bytes32 seed, bytes32 root, uint8 height) external {"
  says: a validator may register a hash-based key
  for: [justification, action, notes]
- id: burn
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 553
  has: "CANON.burn(Spec.DEPOSIT / Spec.SLASH_BURN_DIV);"
  says: a slashing burns half the stake
  for: [what, evidence-1]
- id: whistle
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 554
  has: "CANON.transfer(msg.sender, Spec.DEPOSIT / Spec.WHISTLEBLOWER_DIV);"
  says: whoever sends the two votes is paid from the stake
  for: [what]
- id: sixteenth
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Spec.sol
  line: 38
  has: "uint256 internal constant WHISTLEBLOWER_DIV = 16;"
  says: that part is a sixteenth
  for: [what]
- id: reward-to
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 445
  has: "address to = v.withdrawal;"
  says: claim pays the validator's own withdrawal address
  for: [notes]
- id: pays
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 461
  has: "_pay(to, amount);"
  says: claim pays finalized epochs' rewards in ETH
  for: [notes]
- id: pairing
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: BLS.sol
  line: 127
  has: "let success := staticcall(150000, 0x0f, q, 0x300, q, 0x20)"
  says: the check is the BLS12-381 pairing precompile
  for: [what]
- id: no-proxy
  storage: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action]
- id: started
  call: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  fn: "started()(bool)"
  is: false
  says: the beacon chain has not started at the block
  for: [what, notes]
- id: stake
  call: "0xb58a80b2f2999b3c4100c79d38f2b0748fd5fd71"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"]
  is: 0
  says: the beacon holds no CANON stake at the block
  for: [whose, evidence-2]
- id: deposit-amount
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Spec.sol
  line: 16
  has: "uint256 internal constant DEPOSIT = 32_000e18;"
  says: a validator stakes 32,000 CANON
  for: [what, justification]
- id: deposit-open
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  lines: [260, 265]
  has: "function deposit(bytes calldata pubkey, bytes calldata pop, bytes32 leanSeed, bytes32 leanRoot, uint8 leanHeight) external nonReentrant returns (uint256 index) { uint256 e = _enter();"
  says: deposit has no start gate, so deposits are open before genesis
  for: [what, evidence-2]
- id: no-validators
  call: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  fn: "liveCount()(uint256)"
  is: 0
  says: no validator has deposited at the block
  for: [evidence-2, notes]
- id: slash-until-withdraw
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  lines: [507, 521]
  has: "function slash(uint256 index, Vote calldata a, bytes calldata sigA, Vote calldata b, bytes calldata sigB) external nonReentrant { uint256 e = _enter(); _offense(a, b); if (validators[index].withdrawal == address(0)) revert NoValidator(); bytes32[3] storage k = _keys[index]; bytes memory pk = BLS.g1(k[0], k[1], k[2]);"
  says: slash guards on the BLS key with no hash-key epoch test, so it works until the stake is withdrawn
  for: [notes, justification]
- id: exit-started
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 484
  has: "if (!started || v.exit != NEVER || v.flags & SLASHED != 0) revert CannotExit();"
  says: exit is allowed only once the beacon chain has started
  for: [justification, action, notes]
- id: refund-withdraw
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  lines: [577, 578]
  has: "if (v.exit == NEVER) { if (!refundOpen()) revert NotWithdrawable();"
  says: a validator that never exited takes its stake back only while refunds are open
  for: [justification, action, notes]
- id: withdraw-wait
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 582
  has: "} else if (!(withdrawalsOpen() && e >= uint256(v.exit) + Spec.WITHDRAW_DELAY)) {"
  says: an exited validator's stake is paid only once withdrawals open and eight epochs pass
  for: [justification, action, notes]
- id: refund-rule
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  lines: [660, 664]
  has: "function refundOpen() public view returns (bool) { return !started && scheduled == 0 && chain != address(0) && IChain(chain).genesisTime() != 0 && block.timestamp >= uint256(IChain(chain).genesisTime()) + Spec.GENESIS_DEADLINE; }"
  says: refunds open when no genesis was scheduled 60 days after the pool opened
  for: [justification, action, notes]
- id: refund-open
  call: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  fn: "refundOpen()(bool)"
  is: true
  says: at the block a pre-genesis depositor can take its stake back at once
  for: [justification, action, notes]
- id: no-genesis
  call: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  fn: "scheduled()(uint32)"
  is: 0
  says: no genesis epoch was scheduled at the block
  for: [justification, notes]
sources:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Exit needs a started chain (Beacon.sol:484) and exited stake waits for Shapella plus 8 epochs (582); at the block refunds are open (660-664, refundOpen true); slash has no hash-key guard."
  claims: "1d32d6e753992c7601d2f7da7a5ef79a8a104456833c45ab9339c8f2156633bc"
- who: "skylenet:T-01a2b168-96db-72f0-b387-4a2e4c8b45e4, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source burns half the stake on slash and pays the sender a sixteenth; epoch rewards go to validators' withdrawal addresses, so forged votes leave 14,000 of 32,000 and pay the sender 2,000."
  claims: "d028160f9603a548238ac5945cdbfa47d01142bd215695fbdfbad04f2242858f"
related: []
---

## What happens

Canon's beacon runs proof of stake: validators stake 32,000 CANON and sign votes with BLS12-381 keys. A quantum computer recovers a validator's secret key from its public key and signs two conflicting votes. Half the validator's stake is then burned, and a sixteenth goes to the forger.

## Evidence

- In the [verified source](https://etherscan.io/address/0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5#code), attest checks aggregate BLS signatures, and slash burns half the stake of a validator shown to have signed two conflicting votes, checked with BLS.
- At the block the [beacon](https://etherscan.io/address/0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5) has not started and holds no CANON stake; deposits are open.

## Reviewer notes

### Mechanism

attest checks a committee's aggregate signature (BLS.verify, pairing 0x0f); two thirds justify a checkpoint and
claim pays an epoch's rewards to the validators whose votes counted, not to
whoever sent them, so forged votes move no rewards to the forger. A sender of votes gets only the aggregator's tip,
1/64 of the pot. slash checks two votes against the validator's BLS key and burns half its stake. The
contract plans its own migration: setLeanKey registers a Winternitz key, and once two thirds hold one (hegotaEpoch)
votes are hash-based; slash checks the BLS key with no hash-key epoch test, so it works until the stake is withdrawn.
No owner, no proxy. Rated HIGH: users' own stake stays forgeable after they move to hash keys, and the contract
cannot change. Exiting is not enough: once the chain starts, withdrawal waits for the merge plus sixteen epochs
(Shapella) and eight epochs after exit; before genesis, with no genesis scheduled, the stake refunds at once.

### Checks

- Block 26,588,000: started, the CANON held, the source lines above.
- Activity: one call in the 90 days to the block (XATU).

- Run on a fork at block 26,700,000 with test BLS keys: a validator deposits 32,000 CANON and registers a hash key;
  two conflicting votes signed with its BLS key leave it 14,000 and pay the sender 2,000. Another key's votes are
  refused. With 64 validators, votes signed with all their keys justify two epochs and finalize the first; its rewards
  go to the validators, and the sender gets a tip of 0.0625 ETH out of a pot of 4 ETH.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: exit question answered from the source: exit needs a started chain (Beacon.sol:484), and an exited validator is paid only when withdrawalsOpen() and eight epochs after exit (Beacon.sol:582), so exited stake waits for the merge plus sixteen epochs. At the block no genesis is scheduled and refundOpen() is true (Beacon.sol:660-664), so a pre-genesis depositor takes its stake back at once.
- 2026-12-09: confirmed at block 26,588,000: no proxy, no owner, a BLS12-381 pairing check on attest and on both slash signatures, and the exit, withdrawal and refund guards above; wording read for a classical BLS12-381 attacker.
- 2026-12-26: #5330: the harm run on a fork. The card no longer says that a forger claims the validators' rewards: they are paid to the validators.
