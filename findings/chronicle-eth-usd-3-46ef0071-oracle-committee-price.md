---
id: chronicle-eth-usd-3-46ef0071-oracle-committee-price
format: 2
title: Chronicle's ETH price feed publishes any price a quantum computer signs
status: confirmed
severity: MEDIUM
justification: A forged report sets the ETH price Sky's vaults and Spark read; the fix is a new feed with post-quantum signatures.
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
action: Deploy an ETH feed that checks post-quantum signatures and have Sky's OSM and Spark's aggregator read it instead.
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
  says: Sky's ETH OSM takes its value from this feed, with no second source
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
  says: the feed last published 1487.42 USD with age 1,797,138,287, live at the block
  for: [what, notes]
- id: op-period
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "opChallengePeriod()(uint16)"
  is: 600
  says: an optimistic report can be challenged for 600 seconds
  for: [what, evidence-2, notes]
- id: op-ecrecover
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/ScribeOptimistic.sol"
  line: 161
  has: "address signer = ecrecover("
  says: opPoke recovers one ECDSA signer for the report
  for: [what, evidence-2, notes]
- id: op-feed
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/ScribeOptimistic.sol"
  line: 173
  has: "if (_pubKeys[feedId].toAddress() != signer) {"
  says: and accepts it when that signer is one lifted feed
  for: [what, evidence-2, notes]
- id: op-final
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/ScribeOptimistic.sol"
  line: 451
  has: "opPokeData.age + opChallengePeriod <= uint32(block.timestamp);"
  says: readers get the optimistic value once the challenge period passes unchallenged
  for: [what, evidence-2, notes]
- id: op-challenge
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/ScribeOptimistic.sol"
  line: 247
  has: "(ok, err) = _verifySchnorrSignature("
  says: a challenge re-checks the committed Schnorr signature, which a forger of 13 keys also passes
  for: [notes]
- id: osm-tolled
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "tolled(address)(bool)"
  args: ["0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"]
  is: true
  says: Sky's ETH OSM may read the feed
  for: [evidence-3, what]
- id: agg-tolled
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "tolled(address)(bool)"
  args: ["0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"]
  is: true
  says: Spark's ETH aggregator may read the feed
  for: [what]
- id: agg-leg
  call: "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"
  fn: "chronicle()(address)"
  is: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  says: Spark's ETH aggregator takes this feed as its Chronicle leg
  for: [what]
- id: spot-eth-b
  call: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  fn: "ilks(bytes32)(address,uint256)"
  args: ["0x4554482d42000000000000000000000000000000000000000000000000000000"]
  is: ["0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763", 1300000000000000000000000000]
  says: the Spotter prices ETH-B with the same OSM
  for: [notes]
- id: spot-eth-c
  call: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  fn: "ilks(bytes32)(address,uint256)"
  args: ["0x4554482d43000000000000000000000000000000000000000000000000000000"]
  is: ["0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763", 1700000000000000000000000000]
  says: and ETH-C
  for: [notes]
- id: vat-eth-b
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "ilks(bytes32)(uint256,uint256,uint256,uint256,uint256)"
  args: ["0x4554482d42000000000000000000000000000000000000000000000000000000"]
  is: [813184929262866340622208, 1490981489595224932246560258, 1144170179307692307692307692307, 0, 25000000000000000000000000000000000000000000000000]
  says: ETH-B carries 1.2M DAI of debt
  for: [notes]
- id: vat-eth-c
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "ilks(bytes32)(uint256,uint256,uint256,uint256,uint256)"
  args: ["0x4554482d43000000000000000000000000000000000000000000000000000000"]
  is: [136204294249859876195749306, 1306328919423002938885519574, 874953666529411764705882352941, 0, 3500000000000000000000000000000000000000000000000]
  says: ETH-C carries 177.9M DAI of debt
  for: [notes]
- id: tolled
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "tolled()(address[])"
  is: ["0x0000000000000000000000000000000000000000", "0x2465f23218b62485482e72ab2ec5e18d7b873bef", "0xb56c656c7a809944188d1e4f904a57769e1d8ab0", "0x9385cd242534995de664875bd0ebc8ff6e5541f4", "0x04fcd15c3582f0fa81a46533795196a5257f79c8", "0x1f03bd53b080493ca228fbd290500538c92e8bfd", "0xf07ca0e66a798547e4cb3899ec592e1e99ef6cb3", "0x00480cd3ed33de45555410ba71b2f932a14b1cf2", "0x69115a2826eb47fe9dfd1d5ca8d8642697c8b68a", "0xb20a1374efcafa32f701ab14316fa2e5b3400ed5", "0x956c9b887cb8779140eed942fa91f51b13bd1b86", "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763", "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6", "0x723614640c10a3052359b9094b3bda75d10c7371", "0x0ef80293c8120b61ea49b0f9fb0ca435a05bbb0e", "0xdfadab6a071e190f51e65a83afd67e9b18bba450", "0xf64e941926745c3a0b25eb80119d6c6300de9926", "0xc51c54e39424c3419dbdbc4000d764c1d3673fb9", "0xb56524d5fea15429d853e0c00c8ec327f6d32ab6"]
  says: 19 entries may read the feed, one of them the zero address
  for: [notes]
- id: eth-in
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/ScribeOptimistic.sol"
  line: 60
  has: "receive() external payable {}"
  says: the feed takes ETH to fund challenge rewards
  for: [whose]
- id: eth-out
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/ScribeOptimistic.sol"
  line: 275
  has: "if (_sendETH(payable(msg.sender), reward)) {"
  says: its ETH leaves only as a reward to a successful challenger, so it is the operator's
  for: [whose]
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
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: poke checks a 13-of-25 Schnorr signature (Scribe.sol 212) and opPoke one feed's ECDSA (ScribeOptimistic 161-173), live after 600 s unchallenged; the ETH OSM and Spark's aggregator read it"
  claims: "8a293c9bade7d8f3495e836ff1181292614b35f6df0062b8fa71a7d1b48d252d"
related: [osm-81fe72b5-oracle-committee-price, vat-35d1b3f3-oracle-committee-price, pool-c13e21b6-oracle-committee-price]
---

## What happens

Chronicle's ETH / USD feed publishes a value that 13 of its 25 feeds sign with one Schnorr signature over secp256k1, or one feed signs with ECDSA and nobody challenges for 10 minutes. A quantum computer derives those keys and publishes any price, which Sky's ETH OSM and Spark's ETH aggregator read.

## Evidence

- The feed accepts one aggregated Schnorr signature over the summed feed keys, checked through `ecrecover`: [Scribe.sol](https://etherscan.io/address/0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e#code).
- Its bar is 13 of 25 feeds; an [optimistic report](https://etherscan.io/address/0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e#code) needs one feed's ECDSA signature and a 600-second challenge window.
- Sky's ETH OSM reads it as its only source and holds each value for an hour: [OSM](https://etherscan.io/address/0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763#code).

## Reviewer notes

### Mechanism

The contract is a ScribeOptimistic. Up to 256 feed public keys sit in `_pubKeys`, indexed by the top byte of each feed's address. poke names exactly `bar` feed ids, sums their points and checks one Schnorr signature over keccak(wat, val, age), with `ecrecover` as the curve gadget (LibSchnorr: sG - eP). opPoke instead recovers one feed's ECDSA signature over the value and a committed Schnorr signature (ScribeOptimistic.sol 161-173); readers get that value once opChallengePeriod passes (line 451), unless opChallenge shows the committed Schnorr signature invalid, which drops the feed. A quantum forger of 13 keys passes both. Reads are tolled. Sky's OSM 0x81fe72b5 queues each value for `hop` = 3600 s and the Spotter writes it into the Vat as ETH-A/B/C's spot; Spark's aggregator 0x2750e4cb takes it as one of three legs.

### Checks

- bar() 13; feeds() 25; authed() 5; tolled() 19 entries, the zero address among them; opChallengePeriod() 600.
- The OSM's src() is this feed, hop() 3600; peek() from the Spotter is 1487.42 USD; the Spotter prices ETH-A, ETH-B and ETH-C with that OSM.
- Vat debt: ETH-A 151.0M DAI, ETH-B 1.2M, ETH-C 177.9M.
- Spark's aggregator 0x2750e4cb names this feed as chronicle() and is tolled.
- Who can change the signer set: lift, drop and setBar are `auth`; five accounts hold auth. Keys are secp256k1 points, so no setting makes the check post-quantum: the fix is a new feed that readers move to, MEDIUM.
- whose: the $1,494 is ETH held for challenge rewards (receive line 60, paid at line 275), the operator's.
- Ruled out: the feed is not a proxy and has no upgrade path.

### History

- 2026-12-14: filed by skylenet:T-01a2745a-7be2-7537-b20b-af4455a2a3d2 at block 26,620,000.
- 2026-12-14: confirmed for #2633: the optimistic one-feed path, its 600-second window, both direct readers and the reward ETH added; justification and action rewritten for Chronicle; MEDIUM kept.
