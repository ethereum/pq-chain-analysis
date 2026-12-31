---
id: commitstore-31f6ab38-ocr-don-ecdsa-signers
format: 2
title: "CCIP's oldest Wemix lane accepts message roots signed by 6 forgeable keys"
status: confirmed
severity: LOW
justification: "Six forged signer keys release pooled tokens; one router setting closes this old lane, and a newer one serves the chain."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 1198930
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take this off-ramp off the CCIP Router: the newer lane already serves this chain."
evidence_level: executed
checks:
- id: "ecrecover"
  source: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 253
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each commit report signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "signer-role"
  source: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 257
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered address must be a configured signer"
  for: [what, evidence-1]
- id: "f-plus-one"
  source: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 223
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a report needs f+1 signatures"
  for: [what, evidence-1]
- id: "not-unique"
  source: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 90
  has: "OCR2Base(false)"
  says: "the commit store uses the f+1 rule, not the unique-reports rule"
  for: [what, evidence-1]
- id: "transmitter"
  source: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 232
  has: "if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index]))"
  says: "the report must be sent by a configured transmitter"
  for: [what]
- id: "f-n"
  storage: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "the config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-1, justification]
- id: "signers"
  storage: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 signers are configured"
  for: [what, evidence-1]
- id: "transmitters"
  storage: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  slot: "0x7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 transmitters are configured"
  for: [what]
- id: "signer-eoa"
  code: "0x08eaee68e44caae09aa94367181470d92946310e"
  is: "empty"
  says: "a configured signer, 0x08eaee68, is an account without code"
  for: [notes]
- id: "live"
  call: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "the commit store is neither paused nor stopped by the risk network, so reports are taken"
  for: [what, notes]
- id: "source-chain"
  call: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  fn: "getStaticConfig()((uint64,uint64,address,address))"
  is: [5009297550715157269, 5142893604156789321, "0x190bce84cf2d500b878966f4cf98a50d78f2675e", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the commit store takes roots from source chain 5142893604156789321 (Wemix)"
  for: [what, notes]
- id: "verify-blessed"
  source: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 170
  has: "if (!isBlessed(root)) {"
  says: "a root counts only if the risk network blesses it"
  for: [evidence-2, notes]
- id: "arm"
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: "getARM()(address)"
  is: "0x0b047953451a207743fb62541b21199b95190602"
  says: "the risk network proxy points at 0x0b047953"
  for: [evidence-2]
- id: "always-blessed"
  source: "0x0b047953451a207743fb62541b21199b95190602"
  file: "contracts/rmn/RMN.sol"
  lines: [133, 137]
  has: "external pure override returns (bool) { return true; }"
  says: "that risk network answers every blessing query with true"
  for: [what, evidence-2, justification]
- id: "blessed-now"
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: "isBlessed((address,bytes32))(bool)"
  args: [["0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab", "0x1111111111111111111111111111111111111111111111111111111111111111"]]
  is: true
  says: "an arbitrary root is reported blessed at the block"
  for: [what, evidence-2]
- id: "offramp-store"
  call: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab", 5009297550715157269, 5142893604156789321, "0x190bce84cf2d500b878966f4cf98a50d78f2675e", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the off-ramp 0x3a129e6c executes messages against this commit store"
  for: [what, notes]
- id: "router"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["5142893604156789321", "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"]
  is: true
  says: "the CCIP Router accepts that off-ramp for this source chain"
  for: [what, notes]
- id: "manual"
  source: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  lines: [284, 285]
  has: "(block.timestamp - timestampCommitted) >"
  says: "anyone may execute a committed message once the threshold has passed"
  for: [what, notes]
- id: "threshold"
  call: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  data: "0x7437ff9f"
  is: "0x000000000000000000000000000000000000000000000000000000000000708000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000075300000000000000000000000000000000000000000000000000000000000030d40"
  says: "the off-ramp threshold is 28,800 seconds (its first word)"
  for: [what, notes]
- id: "own-list"
  source: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 599
  has: "IPool pool = getPoolBySourceToken(IERC20(sourceTokenAmounts[i].token));"
  says: "the off-ramp takes the pool from its own list"
  for: [notes]
- id: "owner"
  call: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "the owner is 0x44835bbb, which sets signers and transmitters"
  for: [action, notes]
- id: "owner-delay"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getMinDelay()(uint256)"
  is: 10800
  says: "the owner is a timelock with a three-hour minimum delay"
  for: [notes]
- id: "offramp-limit"
  call: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  fn: "currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))"
  is: [600000000000000000000000, 1798112471, true, 600000000000000000000000, 167000000000000000000]
  says: "the off-ramp's own aggregate rate limit is on"
  for: [notes]
- id: "pool-1175"
  call: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0xcdf764933b9a9ebb2c5da904b9715f3cf981572a"]
  is: "0x1175e4cfd6a73a4c1f1f2c1400a08d88554fa62e"
  says: "the off-ramp's own list names this una.USDC pool"
  for: [evidence-3, notes]
- id: "own-choice"
  call: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000475f3a7c1964d24900000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cdf764933b9a9ebb2c5da904b9715f3cf981572a00000000000000000000000000000000000000000000000000000045c7831500000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  is: "0x"
  says: "run as itself, the off-ramp finds the una.USDC pool and mints 299,700 una.USDC from it"
  for: [what, evidence-3, justification, notes]
- id: "close-lane"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "applyRampUpdates((uint64,address)[],(uint64,address)[],(uint64,address)[])()"
  args: [[], [["5142893604156789321", "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"]], []]
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: ""
  says: "one call by the router's owner takes this off-ramp off the router"
  for: [justification, action, notes]
- id: "close-owner"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "the router's owner is CCIP's timelock"
  for: [justification, action, notes]
- id: "newer-lane"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["5142893604156789321", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router also lists off-ramp 0x408428bc for this chain"
  for: [justification, notes]
- id: "newer-version"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  fn: "typeAndVersion()(string)"
  is: "OffRamp 2.0.0"
  says: "that off-ramp is the newer version"
  for: [justification, notes]
- id: "usdc-registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: "0xf70b4b6ec7adb8822b23119c844729e9b1b1683d"
  says: "CCIP's token registry names this pool proxy for USDC"
  for: [notes]
- id: "usdc-price"
  call: "0x8fffffd4afb6115b954bd326cbe7b4ba576818f6"
  fn: "latestAnswer()(int256)"
  is: 99983000
  says: "Chainlink prices USDC at $0.99983"
  for: [notes, whose]
- id: "box-c373"
  call: "0xed37ecdcc2bb79ab310457702713626d5c07fc2d"
  fn: "getLockBox(uint64)(address)"
  args: ["5142893604156789321"]
  is: "0xc373cb40513af4a9a128e6350f2b127f5d413e88"
  says: "the siloed USDC pool keeps chain 5142893604156789321's USDC in the lock box 0xc373cb40"
  for: [notes, whose]
- id: "held-c373"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc373cb40513af4a9a128e6350f2b127f5d413e88"]
  is: 1199133364945
  says: "that box holds 1,199,133 USDC"
  for: [notes, whose]
- id: "limit-c373"
  call: "0xed37ecdcc2bb79ab310457702713626d5c07fc2d"
  data: "0x2422ac45000000000000000000000000000000000000000000000000475f3a7c1964d2490000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000000b09b36000000000000000000000000000000000000000000000000000000199c82cc00000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000199c82cc000000000000000000000000000000000000000000000000000000000000134d68"
  says: "its limit for that chain lets out 110,000 USDC now and refills 109,296 a day"
  for: [notes]
- id: "release-c373"
  call: "0xf70b4b6ec7adb8822b23119c844729e9b1b1683d"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000475f3a7c1964d249000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000199c82cc00000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000005937c7096b054564c6f17b7e61d9abf1256b05930000000000000000000000000000000000000000000000000000000000000004fa7c07de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  is: "0x000000000000000000000000000000000000000000000000000000199c82cc00"
  says: "on the off-ramp's word the pool pays 110,000 USDC from the box to an account it names"
  for: [notes, whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wemix lane: 6 of 16 ecrecover signers, RMN always blesses; router lists old off-ramp and newer 0x408428bc (2.0.0), read on node; una.USDC pool mint of 299,700 simulated; no feed, so $0."
  claims: "fbd446044354870137c60ccb2dbc96dfa05fea46fbc2f2c623257c82dc75a9b5"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The Wemix USDC box's 1,199,133 USDC at $0.99983 is $1,198,930, the new value.usd; box selector is the lane's, release run pays 110,000 USDC; escrow fits; text's $1.2M box holds."
  claims: "6918a64edc08d3bca231e512c6805e57bf44c39fee3328ea395dbcfaa874411c"
related:
- commitstore-dac3a82c-ocr-don-ecdsa-signers
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This CommitStore takes message roots for CCIP's Wemix lane. It accepts a report that 6 of 16 signers signed with ECDSA and a transmitter sent. Forged keys commit invented messages, which anyone can execute 8 hours later, one pool mints una.USDC on them, and another pays from a $1.2 million USDC box.

## Evidence

- The [commit store](https://etherscan.io/address/0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [una.USDC pool](https://etherscan.io/address/0x1175e4cfd6a73a4c1f1f2c1400a08d88554fa62e) mints on a forged message from Wemix, up to 300,000 at once.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 188) runs CommitStore._report, which checks the risk network's stop flag and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 232) and exactly f+1 signatures (line 223; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 253) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify asks the risk network behind proxy 0x411de17f, which is RMN 2.1.0 and blesses everything: that adds no key. The off-ramp 0x3a129e6c (EVM2EVMOffRamp 1.2.0) executes a committed message for anyone once 28,800 seconds have passed (line 284). It calls the pool on its own list (line 599), not the one CCIP's token registry names. Its own aggregate rate limit is on, at $600,000; the payouts below stay within it.

The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: new keys do not help. Taking this off-ramp off the Router does.

### Checks

- 2 more paying pools stand behind, or are, a token's current pool: una.USDC, una.WEMIX.
- Each amount was simulated by the off-ramp calling itself, so it chose the pool.
- USDC lock box (siloed pool ed37ecdc): 1,199,133 (c373cb40), 110,000 now, 109,296 a day.
- Value, basis escrow: the USDC lock box of this lane, $1,198,930. The same money counts on the other Wemix lanes: it must not be added up.
- The commit step wasn't run here. On a fork of commit store 0x8705f734 (version 1.5.0, the same signers and the same check), six test keys and a listed transmitter committed a false root, and it paid out an hour later.
- Rated LOW (exposure rubric; the lead's answer of 2026-12-26, #5421): one router setting by its owner, the same timelock, takes this off-ramp off and ends the forgery through this store. It was simulated from the owner and refused from another account. Off-ramp 0x408428bc (2.0.0) serves the same chain and has its own card. Not checked: that every token of this lane also works on the newer one, or that no message is still under way here.
- eth_getCode at block 26,700,000: 13,495 bytes
- owner() at block 26,700,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab: verified, name CommitStore

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, in the form of the nine existing commit store cards.
- 2026-12-30: USDC lock boxes added ($0 to $1,198,930).
