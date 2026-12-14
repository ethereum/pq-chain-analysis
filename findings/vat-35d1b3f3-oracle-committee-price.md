---
id: vat-35d1b3f3-oracle-committee-price
format: 2
title: "Sky's vault engine trusts ETH prices that a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged ETH price frees collateral or liquidates healthy vaults; only a governance spell before the OSM step stops it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  name: "Vat"
  project: sky
  label:
  code: verified
  code_url: https://etherscan.io/address/0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the ETH OSMs at a feed with post-quantum signatures once one exists, and stop any OSM that queues a forged price."
evidence_level: source
checks:
- id: frob-safe
  source: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  file: "Vat.sol"
  line: 189
  has: "require(either(both(dart <= 0, dink >= 0), tab <= mul(urn.ink, ilk.spot)), \"Vat/not-safe\");"
  says: "a vault may withdraw collateral while its debt stays under its collateral times the ilk's spot price"
  for: [what, evidence-1]
- id: frob-ceiling
  source: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  file: "Vat.sol"
  line: 187
  has: "require(either(dart <= 0, both(mul(ilk.Art, ilk.rate) <= ilk.line, debt <= Line)), \"Vat/ceiling-exceeded\");"
  says: "the debt ceiling applies only when debt grows"
  for: [evidence-1, notes]
- id: eth-a
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  data: "0xd9638d364554482d41000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000058aed3de94083dfaf689720000000000000000000000000000000000000000048d7d6349d6c2888c52cedb000000000000000000000000000000000000000ccd8d3d259553d88266f08d3d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000521b7a1a5eafae3c9684d30c63a67800000000000"
  says: "ETH-A carries about 151 million DAI of debt (Art times rate) and a debt ceiling of 0"
  for: [notes]
- id: project-vat
  call: "0xda0ab1e0017debcd72be8599041a2aa3ba7e740f"
  fn: "getAddress(bytes32)(address)"
  args: ["0x4d43445f56415400000000000000000000000000000000000000000000000000"]
  is: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  says: "the chainlog lists this contract under the key MCD_VAT"
  for: [project]
- id: project-sky
  call: "0xda0ab1e0017debcd72be8599041a2aa3ba7e740f"
  fn: "getAddress(bytes32)(address)"
  args: ["0x534b590000000000000000000000000000000000000000000000000000000000"]
  is: "0x56072c95faa701256059aa122697b133aded9279"
  says: "the same chainlog lists its governance token under the key SKY"
  for: [project]
- id: project-sky-name
  source: "0x56072c95faa701256059aa122697b133aded9279"
  file: "src/Sky.sol"
  line: 30
  has: "contract Sky {"
  says: "that token's verified code declares the contract Sky"
  for: [project]
- id: spot-pip
  call: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  data: "0xd9638d364554482d41000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000081fe72b5a8d1a857d176c3e7d5bd2679a9b85763000000000000000000000000000000000000000004af69718154b9f1ea000000"
  says: "the Spotter prices ETH-A with the OSM 0x81fe72b5, at a liquidation ratio of 145%"
  for: [what, evidence-2, notes]
- id: spot-peek
  source: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  file: "Spotter.sol"
  line: 144
  has: "(bytes32 val, bool has) = ilks[ilk].pip.peek();"
  says: "poke reads the OSM's current value"
  for: [what, evidence-2]
- id: spot-file
  source: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  file: "Spotter.sol"
  line: 146
  has: "vat.file(ilk, \"spot\", spot);"
  says: "and writes the spot price into the Vat; anyone may call poke"
  for: [what, evidence-2, notes]
- id: osm-src
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "src()(address)"
  is: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  says: "the OSM's source is Chronicle's ETH / USD oracle 0x46ef0071"
  for: [what, evidence-2, notes]
- id: osm-hop
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "hop()(uint16)"
  is: 3600
  says: "the OSM holds a new value for one hour"
  for: [what, justification, notes]
- id: osm-live
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "stopped()(uint256)"
  is: 0
  says: "the OSM is running"
  for: [notes]
- id: osm-poke
  source: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  file: "OSM.sol"
  lines: [393, 396]
  has: "nxt = Feed(uint128(uint(wut)), 1);"
  says: "anyone's poke queues the source's value and makes the previous queued value current"
  for: [what, evidence-2, notes]
- id: osm-peek
  source: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  file: "OSM.sol"
  line: 403
  has: "return (bytes32(uint(cur.val)), cur.has == 1);"
  says: "readers get the current value"
  for: [what, notes]
- id: scribe-bar
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "bar()(uint8)"
  is: 13
  says: "a Chronicle report needs 13 validators"
  for: [what, evidence-2]
- id: scribe-bar-check
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/Scribe.sol"
  line: 166
  has: "if (numberFeeds != bar) {"
  says: "a poke must carry exactly bar validators"
  for: [evidence-2, notes]
- id: scribe-sig
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/libs/LibSchnorr.sol"
  line: 96
  has: "ecrecover(bytes32(msgHash), uint8(v), bytes32(r), bytes32(s));"
  says: "their aggregated Schnorr signature over secp256k1 is checked through ecrecover"
  for: [what, evidence-2]
- id: scribe-op
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/ScribeOptimistic.sol"
  line: 161
  has: "address signer = ecrecover("
  says: "an optimistic poke is signed by one validator's ECDSA key and stands unless challenged"
  for: [notes]
- id: scribe-op-period
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "opChallengePeriod()(uint16)"
  is: 600
  says: "the challenge period for an optimistic poke is ten minutes"
  for: [notes]
- id: dog-unsafe
  source: "0x135954d155898d42c90d2a57824c690e0c7bef1b"
  file: "Dog.sol"
  line: 181
  has: "require(spot > 0 && mul(ink, spot) < mul(art, rate), \"Dog/not-unsafe\");"
  says: "the Dog liquidates any vault below the spot price"
  for: [what, evidence-3]
- id: dog-ilk
  call: "0x135954d155898d42c90d2a57824c690e0c7bef1b"
  data: "0xd9638d364554482d41000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000c67963a226eddd77b91ad8c421630a1b0adff2700000000000000000000000000000000000000000000000000fae910354310000000000000000000000006ae91c5255f4c03439524822cc6b6c400000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "ETH-A liquidations go to the Clipper 0xc67963a2 with a 13% penalty and no practical limit"
  for: [evidence-3, notes]
- id: clip-top
  source: "0xc67963a226eddd77b91ad8c421630a1b0adff270"
  file: "Clipper.sol"
  line: 252
  has: "top = rmul(getFeedPrice(), buf);"
  says: "an auction starts at a multiple of the OSM price"
  for: [evidence-3, notes]
- id: clip-price
  source: "0xc67963a226eddd77b91ad8c421630a1b0adff270"
  file: "Clipper.sol"
  line: 215
  has: "(bytes32 val, bool has) = pip.peek();"
  says: "the Clipper reads the same OSM through the Spotter"
  for: [evidence-3, notes]
- id: clip-buf
  call: "0xc67963a226eddd77b91ad8c421630a1b0adff270"
  fn: "buf()(uint256)"
  is: 1100000000000000000000000000
  says: "the starting multiple is 1.1"
  for: [evidence-3, notes]
- id: clip-live
  call: "0xc67963a226eddd77b91ad8c421630a1b0adff270"
  fn: "stopped()(uint256)"
  is: 0
  says: "ETH-A auctions are not stopped"
  for: [notes]
- id: mom-osm
  call: "0x76416a4d5190d071bfed309861527431304aa14f"
  fn: "osms(bytes32)(address)"
  args: ["0x4554482d41000000000000000000000000000000000000000000000000000000"]
  is: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  says: "the OSM Mom can stop ETH-A's OSM"
  for: [justification, action, notes]
- id: mom-ward
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "wards(address)(uint256)"
  args: ["0x76416a4d5190d071bfed309861527431304aa14f"]
  is: 1
  says: "the OSM Mom is a ward of the OSM"
  for: [justification, notes]
- id: mom-stop
  source: "0x76416a4d5190d071bfed309861527431304aa14f"
  file: "OsmMom.sol"
  lines: [94, 95]
  has: "OsmLike(osms[ilk]).stop();"
  says: "its stop halts an ilk's OSM"
  for: [justification, action, notes]
- id: mom-authority
  call: "0x76416a4d5190d071bfed309861527431304aa14f"
  fn: "authority()(address)"
  is: "0x929d9a1435662357f54adcf64dcee4d6b867a6f9"
  says: "and its authority is the Chief, whose elected spell can call it without the pause delay"
  for: [justification, notes]
- id: pause-delay
  call: "0xbe286431454714f511008713973d3b053a2d38f3"
  fn: "delay()(uint256)"
  is: 172800
  says: "a change through the pause, such as a new pip, waits 48 hours"
  for: [notes]
- id: spot-ward
  call: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  fn: "wards(address)(uint256)"
  args: ["0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"]
  is: 1
  says: "the pause proxy can set the Spotter's pip for an ilk"
  for: [action, notes]
- id: spot-set-pip
  source: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  file: "Spotter.sol"
  line: 128
  has: "if (what == \"pip\") ilks[ilk].pip = PipLike(pip_);"
  says: "the Spotter's pip for an ilk is a setting"
  for: [action, notes]
- id: osm-step
  source: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  file: "OSM.sol"
  lines: [372, 374]
  has: "return uint64(ts - (ts % hop));"
  says: "a poke dates the queue to the start of its hour, so the queued value can go live at the next hour boundary"
  for: [what, justification, notes]
- id: scr-tolled
  call: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  fn: "tolled(address)(bool)"
  args: ["0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"]
  is: true
  says: "Chronicle lets the OSM read its value"
  for: [notes]
- id: osm-bud-spot
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "bud(address)(uint256)"
  args: ["0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"]
  is: 1
  says: "the OSM lets the Spotter read its value"
  for: [notes]
- id: osm-bud-clip
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "bud(address)(uint256)"
  args: ["0xc67963a226eddd77b91ad8c421630a1b0adff270"]
  is: 1
  says: "and the Clipper"
  for: [notes]
- id: vat-live
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "live()(uint256)"
  is: 1
  says: "the Vat is live, so frob and file run"
  for: [notes]
- id: vat-ward-spot
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "wards(address)(uint256)"
  args: ["0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"]
  is: 1
  says: "the Spotter may file spot into the Vat"
  for: [notes]
- id: spot-live
  call: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  fn: "live()(uint256)"
  is: 1
  says: "the Spotter is live"
  for: [notes]
- id: dog-live
  call: "0x135954d155898d42c90d2a57824c690e0c7bef1b"
  fn: "live()(uint256)"
  is: 1
  says: "the Dog is live"
  for: [notes]
- id: osm-ward-pp
  call: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  fn: "wards(address)(uint256)"
  args: ["0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"]
  is: 1
  says: "the pause proxy is a ward of the OSM and can change its source"
  for: [action, notes]
- id: osm-change
  source: "0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763"
  file: "OSM.sol"
  line: 364
  has: "function change(address src_) external note auth {"
  says: "a ward replaces the OSM source with change"
  for: [action, notes]
- id: mom-owner
  call: "0x76416a4d5190d071bfed309861527431304aa14f"
  fn: "owner()(address)"
  is: "0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"
  says: "the OSM Mom is owned by the pause proxy, whose calls wait the pause delay"
  for: [notes]
- id: chief-cancall
  source: "0x929d9a1435662357f54adcf64dcee4d6b867a6f9"
  file: "lib/chief/src/Chief.sol"
  line: 83
  has: "ok = live == 1 && caller == hat;"
  says: "the Chief authorises only its hat, the spell with the most votes"
  for: [justification, notes]
- id: chief-lift
  source: "0x929d9a1435662357f54adcf64dcee4d6b867a6f9"
  file: "lib/chief/src/Chief.sol"
  line: 142
  has: "require(approvals[whom] > approvals[hat], \"Chief/not-higher-current-hat\");"
  says: "a new spell becomes the hat only with more votes than the current one"
  for: [justification, notes]
- id: chief-live
  call: "0x929d9a1435662357f54adcf64dcee4d6b867a6f9"
  fn: "live()(uint256)"
  is: 1
  says: "the Chief is live"
  for: [notes]
- id: spot-eth-c
  call: "0x65c79fcb50ca1594b025960e539ed7a9a6d434a3"
  fn: "ilks(bytes32)(address,uint256)"
  args: ["0x4554482d43000000000000000000000000000000000000000000000000000000"]
  is: ["0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763", 1700000000000000000000000000]
  says: "ETH-C is priced by the same OSM"
  for: [notes]
- id: v-join
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2f0b23f53734252bda2277357e97e1517d6b042a"]
  is: 233553895301457401751854
  says: "ETH-A's join holds 233,554 WETH of vault collateral"
  for: [notes]
- id: held-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"]
  is: 10000000000000000
  says: "The Vat holds 0.01 DAI at the block"
  for: [notes]
sources:
- who: "skylenet:T-01a26128-f84c-70d0-8530-c8ed1bfbbfd8"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26175-2539-760f-a485-88c5929eb6bd, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: frob and Dog use the spot the Spotter takes from the live OSM over Chronicle (13 secp256k1 validators); the path reads live, and the OSM step and governance stop path match the source."
  claims: "cc9362cad44e613f4167358bb6d2ccc7fe24e2d296d1759f7982445397024be2"
- who: "casparschwa:T-01a26175-2539-760f-a485-88c5929eb6bd, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: frob and Dog use the spot the Spotter takes from the live OSM over Chronicle (13 secp256k1 validators); the path reads live, and the OSM step and governance stop path match the source."
  claims: "1334845099ca9f1e5f5845dfe2a2c5995b8370659b059931cc808fe00751b9f0"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vat.sol:189 checks spot from the Spotter/OSM over Chronicle (13 secp256k1 validators, ecrecover); guards read live; holdings stated with limits; no duplicate."
  claims: "f61f1a73b49b8d03ef8f277c523b449e3383729400bfecbeb35f29b2270091fb"
related: []
---

## What happens

Sky's Vat checks vaults against an ETH price the Spotter takes from an OSM, which passes on Chronicle's report, signed by 13 validator keys on secp256k1, at its next hourly step. A forged high price lets owners withdraw the collateral behind their debt; a forged low one liquidates healthy vaults.

## Evidence

- [frob](https://etherscan.io/address/0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b#code) lets a vault withdraw collateral while its debt stays under collateral times the spot price; debt ceilings bind only new debt.
- The [Spotter](https://etherscan.io/address/0x65c79fcb50ca1594b025960e539ed7a9a6d434a3#code) sets spot from the [OSM](https://etherscan.io/address/0x81fe72b5a8d1a857d176c3e7d5bd2679a9b85763#code), which serves [Chronicle's ETH / USD](https://etherscan.io/address/0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e#code) value at its next hourly step; a report needs 13 validators.
- The [Dog](https://etherscan.io/address/0x135954d155898d42c90d2a57824c690e0c7bef1b#code) liquidates any vault below spot, and the [Clipper](https://etherscan.io/address/0xc67963a226eddd77b91ad8c421630a1b0adff270#code) starts its auction at 1.1 times the same OSM price.

## Reviewer notes

### Mechanism

Spotter.poke (line 143), callable by anyone, reads pip.peek() (line 144) and writes spot into the Vat (line 146). ETH-A and ETH-C use the OSM 0x81fe72b5; its poke (lines 391-399), open to anyone once per hour, queues the source's value and makes the previous one current, and peek returns the current one (line 403). The source is ScribeOptimistic 0x46ef0071: a poke carries exactly bar = 13 validators (Scribe.sol line 166) whose aggregated Schnorr signature is checked through ecrecover (LibSchnorr line 96); an optimistic poke is signed by one validator's ECDSA key and stands after a ten-minute challenge period (ScribeOptimistic line 161). Vat.frob checks a vault against spot (line 189); the debt ceiling applies only when debt grows (line 187). So a forged high price lets vault owners withdraw collateral and leave debt unbacked, and a forged low price lets Dog.bark (line 181) liquidate healthy vaults into Clipper auctions that start at 1.1 times the forged price (Clipper lines 215, 252).

### Checks

- Value basis held: the Vat keeps accounts, and collateral sits in the join adapters, such as 233,554 WETH in ETH-A's join (check v-join). It holds 0 ETH and 0.01 DAI (check held-dai), dust; other tokens were not read, and its code was not read for ways to send tokens out. ETH-A's debt ceiling is 0 and its debt about 151 million DAI (check eth-a), so a forged price mints no new DAI there; ETH-C, at 1.70 liquidation ratio, uses the same OSM (spot-eth-c); other ilks not followed.
- Path state: live. Chronicle tolls the OSM, the OSM tolls the Spotter and the Clipper, the OSM and the Clipper are not stopped, and the Vat, Spotter and Dog are live.
- What bounds it: a queued value goes live at the first poke after the next hour boundary (OSM lines 372-374), so the window is up to an hour and shorter when the value is queued late in an hour. Only the Chief's hat may stop the OSM through the OSM Mom without the pause (Chief line 83); a new spell becomes the hat only with more votes than the current one (line 142). The Mom's owner is the pause proxy.
- Who can fix it: governance, through the pause (48 hours), points the Spotter's pip at another oracle (Spotter line 128) or changes the OSM's source (OSM line 364). Rated MEDIUM as a governance vote; it needs a feed whose reports carry post-quantum signatures, which does not exist yet.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b: verified, name Vat

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-10: second reading for #1468; MEDIUM kept. The OSM's delay is up to an hour, not a full hour; guards read live; unbacked ETH-B and debt figures dropped.
