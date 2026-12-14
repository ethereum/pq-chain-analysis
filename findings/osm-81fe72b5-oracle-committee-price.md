---
id: osm-81fe72b5-oracle-committee-price
format: 2
title: Sky's ETH price delay holds any price a quantum computer signs
status: confirmed
severity: MEDIUM
justification: A forged Chronicle report becomes the ETH vaults' price after an hour; Sky can stop this OSM or repoint its source.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  name: "OSM"
  project: sky
  label:
  code: verified
  code_url: https://etherscan.io/address/0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763#code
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
impact: funds-loss
action: Stop this OSM or repoint its source to a feed with post-quantum signatures before a forged report is queued.
evidence_level: source
checks:
- id: src
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "src()(address)"
  is: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  says: the OSM's only source is Chronicle's ETH / USD feed
  for: [what, evidence-1]
- id: hop
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "hop()(uint16)"
  is: 3600
  says: each value waits one hour before readers see it
  for: [what, evidence-1, justification]
- id: stopped
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "stopped()(uint256)"
  is: 0
  says: the OSM is running at the block
  for: [what, notes]
- id: poke
  source: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  file: "OSM.sol"
  line: 393
  has: "(bytes32 wut, bool ok) = DSValue(src).peek();"
  says: anyone's poke takes the feed's value
  for: [what, evidence-1]
- id: queue
  source: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  file: "OSM.sol"
  line: 396
  has: "nxt = Feed(uint128(uint(wut)), 1);"
  says: and queues it as the next value, making the previous queue current
  for: [what, evidence-1]
- id: hour
  source: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  file: "OSM.sol"
  line: 374
  has: "return uint64(ts - (ts % hop));"
  says: a queued value goes live at the next hour boundary
  for: [what, notes]
- id: peek
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "peek()(bytes32,bool)"
  from: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  is: ["0x000000000000000000000000000000000000000000000050a21dc2cf1afef800", true]
  says: the Spotter reads 1487.42 USD from the OSM
  for: [what, evidence-3]
- id: change
  source: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  file: "OSM.sol"
  line: 364
  has: "function change(address src_) external note auth {"
  says: an authed account can point the OSM at another source
  for: [action, notes]
- id: stop
  source: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  file: "OSM.sol"
  line: 357
  has: "function stop() external note auth {"
  says: an authed account can stop it
  for: [action, notes]
- id: ward-pause
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "wards(address)(uint256)"
  args: ["0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"]
  is: 1
  says: Sky's pause proxy can change the source or stop the OSM
  for: [action, notes]
- id: ward-mom
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "wards(address)(uint256)"
  args: ["0x76416a4d5190d071bfed309861527431304aa14f"]
  is: 1
  says: the OSM Mom is a ward and can stop it
  for: [action, notes]
- id: mom-stop
  source: "0x76416a4d5190d071bfed309861527431304aa14f"
  file: "OsmMom.sol"
  lines: [94, 95]
  has: "OsmLike(osms[ilk]).stop();"
  says: the Mom's stop halts an ilk's OSM
  for: [action, notes]
- id: mom-ilk
  call: "0x76416a4d5190d071bfed309861527431304aa14f"
  fn: "osms(bytes32)(address)"
  args: ["0x4554482d41000000000000000000000000000000000000000000000000000000"]
  is: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  says: ETH-A's OSM in the Mom is this contract
  for: [notes]
- id: spot-pip
  call: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  fn: "ilks(bytes32)(address,uint256)"
  args: ["0x4554482d41000000000000000000000000000000000000000000000000000000"]
  is: ["0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763", 1450000000000000000000000000]
  says: the Spotter prices ETH-A with this OSM at a 145% liquidation ratio
  for: [what, evidence-3]
- id: vat-eth-a
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "ilks(bytes32)(uint256,uint256,uint256,uint256,uint256)"
  args: ["0x4554482d41000000000000000000000000000000000000000000000000000000"]
  is: [107200297909385930087252537, 1408990707209718892940414683, 1025807746965517241379310344827, 0, 7500000000000000000000000000000000000000000000000]
  says: ETH-A carries 151.0M DAI of debt priced from this OSM
  for: [what, evidence-3]
- id: spot-eth-b
  call: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  fn: "ilks(bytes32)(address,uint256)"
  args: ["0x4554482d42000000000000000000000000000000000000000000000000000000"]
  is: ["0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763", 1300000000000000000000000000]
  says: the Spotter prices ETH-B with this OSM too
  for: [evidence-3, notes]
- id: spot-eth-c
  call: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  fn: "ilks(bytes32)(address,uint256)"
  args: ["0x4554482d43000000000000000000000000000000000000000000000000000000"]
  is: ["0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763", 1700000000000000000000000000]
  says: and ETH-C
  for: [evidence-3, notes]
- id: vat-eth-b
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "ilks(bytes32)(uint256,uint256,uint256,uint256,uint256)"
  args: ["0x4554482d42000000000000000000000000000000000000000000000000000000"]
  is: [813184929262866340622208, 1490981489595224932246560258, 1144170179307692307692307692307, 0, 25000000000000000000000000000000000000000000000000]
  says: ETH-B carries 1.2M DAI of debt
  for: [evidence-3, notes]
- id: vat-eth-c
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "ilks(bytes32)(uint256,uint256,uint256,uint256,uint256)"
  args: ["0x4554482d43000000000000000000000000000000000000000000000000000000"]
  is: [136204294249859876195749306, 1306328919423002938885519574, 874953666529411764705882352941, 0, 3500000000000000000000000000000000000000000000000]
  says: ETH-C carries 177.9M DAI of debt
  for: [evidence-3, notes]
- id: mom-owner
  call: "0x76416a4d5190d071bfed309861527431304aa14f"
  fn: "owner()(address)"
  is: "0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"
  says: the OSM Mom's owner is Sky's pause proxy
  for: [notes]
- id: mom-authority
  call: "0x76416a4d5190d071bfed309861527431304aa14f"
  fn: "authority()(address)"
  is: "0x929d9a1435662357f54adcf64dcee4d6b867a6f9"
  says: the Mom also lets its authority 0x929d9a14 decide who may call stop
  for: [notes]
- id: mom-auth
  source: "0x76416a4d5190d071bfed309861527431304aa14f"
  file: "OsmMom.sol"
  line: 72
  has: "return AuthorityLike(authority).canCall(src, address(this), sig);"
  says: the Mom asks that authority whether a caller may stop an OSM
  for: [notes]
- id: scribe-bar
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "bar()(uint8)"
  is: 13
  says: the source accepts a report from 13 of its feeds
  for: [what, evidence-2]
- id: scribe-sig
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/Scribe.sol"
  line: 212
  has: "bool ok = aggPubKey.toAffine().verifySignature("
  says: the report is one aggregated Schnorr signature over secp256k1, forgeable by a quantum computer
  for: [what, evidence-2, justification]
- id: project-pip
  call: "0xda0ab1e0017debcd72be8599041a2aa3ba7e740f"
  fn: "getAddress(bytes32)(address)"
  args: ["0x5049505f45544800000000000000000000000000000000000000000000000000"]
  is: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  says: Sky's chainlog lists this OSM as PIP_ETH
  for: [project, what]
- id: project-vat
  call: "0xda0ab1e0017debcd72be8599041a2aa3ba7e740f"
  fn: "getAddress(bytes32)(address)"
  args: ["0x4d43445f56415400000000000000000000000000000000000000000000000000"]
  is: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  says: the same chainlog lists its vault engine under MCD_VAT
  for: [project]
- id: project-sky
  call: "0xda0ab1e0017debcd72be8599041a2aa3ba7e740f"
  fn: "getAddress(bytes32)(address)"
  args: ["0x534b590000000000000000000000000000000000000000000000000000000000"]
  is: "0x56072c95faa701256059aa122697b133aded9279"
  says: and its governance token under SKY
  for: [project]
- id: project-sky-name
  source: "0x56072c95faa701256059aa122697b133aded9279"
  file: "src/Sky.sol"
  line: 30
  has: "contract Sky {"
  says: that token's verified code declares the contract Sky
  for: [project]
sources:
- who: "skylenet:T-01a2745a-7be2-7537-b20b-af4455a2a3d2"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: poke takes src.peek() from Chronicle ETH/USD (OSM.sol 393) and queues it for hop 3600; the Spotter prices ETH-A, ETH-B and ETH-C from this OSM; the pause proxy and the Mom can stop it"
  claims: "915fee7ec46f61dc8943fbb1cde6f71387ccab8ae5a1e333b7a9699b59f21984"
related: [chronicle-eth-usd-3-46ef0071-oracle-committee-price, vat-35d1b3f3-oracle-committee-price]
---

## What happens

This OSM takes Chronicle's ETH / USD value and holds it for an hour before the Spotter reads it as the ETH vaults' price. The feed accepts one Schnorr signature over secp256k1 that a quantum computer can forge, so it can queue any price; Sky's governance can stop the OSM or change its source.

## Evidence

- The OSM reads one source, the Chronicle feed, and queues its value for the next hour: [OSM.sol](https://etherscan.io/address/0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763#code).
- That feed's report is one aggregated Schnorr signature over secp256k1, forgeable by a quantum computer: [Scribe.sol](https://etherscan.io/address/0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e#code).
- The Spotter prices ETH-A, ETH-B and ETH-C, 330.2M DAI of debt, from this OSM: [Spotter](https://etherscan.io/address/0x65c79fcb50ca1594b025960e539ed7a9a6d434a3#code).

## Reviewer notes

### Mechanism

poke() reads DSValue(src).peek() — the Chronicle feed, where this OSM is tolled — and queues nxt; each poke moves the previous queue into cur, and the queue's timestamp is floored to the hour (prev). The Spotter's peek() reads cur, so a value queued now becomes ETH-A's price after hop = 3600 s. change(src), stop(), start(), void() and step(hop) are auth; Sky's pause proxy and the OsmMom are wards; the Mom stops an ilk's OSM for its owner, the pause proxy, or a caller its authority 0x929d9a14 allows. The Scribe's 13-of-25 Schnorr check is where the price is forged.

### Checks

- src 0x46ef0071; hop 3600; stopped 0; peek() from the Spotter is 1487.42 USD.
- The Scribe's bar is 13; its signature line is src/Scribe.sol:212.
- Vat debt: ETH-A 151.0M DAI (Art 107,200,297.909 at rate 1.40899), ETH-B 1.2M, ETH-C 177.9M; the Spotter's pip for all three is this OSM, at 145%, 130% and 170%.
- Who can act: wards(pause proxy) = 1, wards(OsmMom) = 1; the Mom's osms(ETH-A) is this OSM.
- Ruled out: the OSM reads one source and has no second feed; it is not a proxy; a poke by anyone cannot be undone once queued, only the OSM can be stopped before readers take the value.

### History

- 2026-12-14: filed by skylenet:T-01a2745a-7be2-7537-b20b-af4455a2a3d2 at block 26,620,000.
- 2026-12-14: confirmed for #2633: ETH-B and ETH-C priced from this OSM, and the Mom's owner and authority read; MEDIUM kept.
