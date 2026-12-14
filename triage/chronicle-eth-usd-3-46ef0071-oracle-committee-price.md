---
id: chronicle-eth-usd-3-46ef0071-oracle-committee-price
format: 2
title: Chronicle's ETH price feed publishes any price a quantum computer signs
status: candidate
severity: MEDIUM
justification: A forged report sets any ETH price; Sky's ETH vaults and Spark read it, and Sky governance can repoint or stop the feed.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  name: "Chronicle_ETH_USD_3"
  project: chronicle
  label:
  code: verified
  code_url: https://etherscan.io/address/0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1494
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Repoint the ETH-A OSM at a feed with post-quantum signatures, or stop it, before a forged report is queued.
evidence_level: source
checks:
- id: bar
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "bar()(uint8)"
  is: 13
  says: a report needs exactly 13 of the feed's validators
  for: [what, evidence-2]
- id: feeds
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "feeds()(address[])"
  is:
  - "0x15e6e59F95000e5039CBFF5f23FDa9c03d971F66"
  - "0x16655369Eb59F3e1cAFBCfAC6D3Dd4001328f747"
  - "0x1DCB8CcC022938e102814F1A299C7ae48A8BAAf6"
  - "0x4b0E327C08e23dD08cb87Ec994915a5375619aa2"
  - "0x60da93D9903cb7d3eD450D4F81D402f7C4F71dd9"
  - "0x71eCFF5261bAA115dcB1D9335c88678324b8A987"
  - "0x77EB6CF8d732fe4D92c427fCdd83142DB3B742f7"
  - "0x8aFBD9c3D794eD8DF903b3468f4c4Ea85be953FB"
  - "0x8de9c5F1AC1D4d02bbfC25fD178f5DAA4D5B26dC"
  - "0x8ff6a38A1CD6a42cAac45F08eB0c802253f68dfD"
  - "0x91242198eD62F9255F2048935D6AFb0C2302D147"
  - "0x950d6400238Cf4AF4f55020D61c201E905631356"
  - "0xa580BBCB1Cee2BCec4De2Ea870D20a12A964819e"
  - "0xA8EB82456ed9bAE55841529888cDE9152468635A"
  - "0xaC8519b3495d8A3E3E44c041521cF7aC3f8F63B3"
  - "0xba0bDd0a0894268a4F42572e00E13AC185E0b779"
  - "0xC9508E9E3Ccf319F5333A5B8c825418ABeC688BA"
  - "0xceF2c86E638701554c44400E751c647e8c6064c2"
  - "0xcfC62b2269521e3212Ce1b6670caE6F0e34E8bF3"
  - "0xd72BA9402E9f3Ff01959D6c841DDD13615FFff42"
  - "0xd94BBe83b4a68940839cD151478852d16B3eF891"
  - "0xDA1d2961Da837891f43235FddF66BAD26f41368b"
  - "0xE6367a7Da2b20ecB94A25Ef06F3b551baB2682e6"
  - "0xFa6eb665e067759ADdE03a8E6bD259adBd1D70c9"
  - "0xFbaF3a7eB4Ec2962bd1847687E56aAEE855F5D00"
  says: 25 feed addresses are lifted; any 13 of them sign a report
  for: [what, evidence-2]
- id: bar-check
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/Scribe.sol"
  line: 166
  has: "if (numberFeeds != bar) {"
  says: a poke must name exactly bar feeds, no more and no fewer
  for: [what, notes]
- id: agg-sig
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/Scribe.sol"
  line: 212
  has: "bool ok = aggPubKey.toAffine().verifySignature("
  says: the report is accepted on one aggregated Schnorr signature over the summed feed keys
  for: [what, evidence-1, justification]
- id: schnorr
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/libs/LibSchnorr.sol"
  line: 96
  has: "ecrecover(bytes32(msgHash), uint8(v), bytes32(r), bytes32(s));"
  says: the Schnorr check runs on secp256k1 through the recovery precompile
  for: [what, evidence-1]
- id: lift
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/Scribe.sol"
  line: 366
  has: "function lift(LibSecp256k1.Point memory pubKey, ECDSAData memory ecdsaData)"
  says: lift adds a feed's public key, auth only
  for: [action, notes]
- id: drop
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/Scribe.sol"
  line: 425
  has: "function drop(uint8 feedId) external auth {"
  says: drop removes a feed, auth only
  for: [action, notes]
- id: setbar
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/Scribe.sol"
  line: 449
  has: "function setBar(uint8 bar_) external auth {"
  says: setBar changes the quorum, auth only
  for: [action, notes]
- id: auth
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "lib/chronicle-std/src/auth/Auth.sol"
  line: 42
  has: "modifier auth() {"
  says: lift, drop and setBar are gated by auth
  for: [action, notes]
- id: authed
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "authed()(address[])"
  is:
  - "0x40C33e796be78148CeC983C2202335A0962d172A"
  - "0x371A53bB4203Ad5D7e60e220BaC1876FF3Ddda5B"
  - "0xD4C5694cA1272a3d66236d45694f5777EcC94eF3"
  - "0x0C4B4B7e40216071796532A15D8A169B87bC0c94"
  - "0x579A8DA69D80aAD3C83BEdf372dA157B9d07F927"
  says: five accounts hold auth at the block
  for: [notes]
- id: osm-src
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "src()(address)"
  is: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  says: Sky's ETH-A OSM takes its value from this feed, with no second source
  for: [what, evidence-3, justification]
- id: osm-hop
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "hop()(uint16)"
  is: 3600
  says: the OSM holds each value for one hour before readers see it
  for: [what, evidence-3, notes]
- id: osm-peek
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "peek()(bytes32,bool)"
  from: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  is: ["0x000000000000000000000000000000000000000000000050a21dc2cf1afef800", true]
  says: the Spotter reads 1487.42 USD as ETH-A's price
  for: [what, evidence-3]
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
  says: ETH-A carries 151.0M DAI of debt (Art times rate) priced by this feed
  for: [what, evidence-3]
- id: live
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "readWithAge()(uint256,uint256)"
  from: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  is: [1487421233100000000000, 1797138287]
  says: the feed last published 1487.42 USD at 17,971,38287, live at the block
  for: [what, notes]
- id: project-chronicle
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "lib/chronicle-std/src/IChronicle.sol"
  line: 7
  has: "Interface for Chronicle Protocol's oracle products"
  says: the feed's own source names Chronicle Protocol
  for: [project]
sources:
- who: "skylenet:T-01a2745a-7be2-7537-b20b-af4455a2a3d2"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews: []
related: [osm-81fe72b5-oracle-committee-price, vat-35d1b3f3-oracle-committee-price, pool-c13e21b6-oracle-committee-price]
---

## What happens

Chronicle's ETH / USD feed publishes a value only when 13 of its 25 feeds sign it with one Schnorr signature over secp256k1. A quantum computer derives their keys from the points stored here and signs any price. Sky's ETH vaults take it through their OSM, with no second source.

## Evidence

- The feed accepts one aggregated Schnorr signature over the summed feed keys, checked through `ecrecover`: [Scribe.sol](https://etherscan.io/address/0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e#code).
- Its bar is 13 and 25 feeds are lifted, so any 13 sign for all: [the feed](https://etherscan.io/address/0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e#code).
- Sky's ETH-A OSM reads it as its only source and holds each value for an hour: [OSM](https://etherscan.io/address/0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763#code).

## Reviewer notes

### Mechanism

Up to 256 feed public keys sit in `_pubKeys`, indexed by the top byte of each feed's address. A poke names exactly `bar` feed ids; the code sums their stored points and checks one Schnorr signature over keccak(wat, val, age), with `ecrecover` as the curve gadget (LibSchnorr: sG - eP). It writes `_pokeData`. Reads are tolled: 19 addresses may call `read`, `readWithAge` or `peek`. Sky's OSM 0x81fe72b5 is one; it queues each value for `hop` = 3600 s and the Spotter writes it into the Vat as ETH-A/B/C's spot. The feed last poked at 17,971,38287, about three hours before the block.

### Checks

- bar() 13; feeds() 25; authed() 5; tolled() 19.
- The OSM's src() is this feed, hop() 3600, stopped() 0; peek() from the Spotter is 1487.42 USD.
- Vat ETH-A: Art 107,200,297.909 DAI at rate 1.40899 (151.0M DAI); ETH-B 1.2M; ETH-C 177.9M.
- Who can change the signer set: lift, drop and setBar are `auth`; the five authed accounts (0x40C3…, 0x371A…, 0xD4C5…, 0x0C4B…, 0x579A…) all have code.
- Ruled out: the feed is not a proxy and has no upgrade path; the OSM reads one source; Sky's pause proxy is a ward of the OSM and can change its source or stop it.

### History

- 2026-12-14: filed by skylenet:T-01a2745a-7be2-7537-b20b-af4455a2a3d2 at block 26,620,000.
