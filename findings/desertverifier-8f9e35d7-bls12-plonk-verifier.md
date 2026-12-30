---
id: desertverifier-8f9e35d7-bls12-plonk-verifier
format: 2
title: "Lighter's forced-exit verifier accepts proofs a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged exit proof credits any amount in desert mode; the exchange's upgrade gatekeeper can name another verifier."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c"
  name: "DesertVerifier"
  project: lighter
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 534623415
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Name an exit verifier whose proofs are post-quantum, through an upgrade by the gatekeeper."
evidence_level: source
checks:
- id: desert-slot
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 5
  is: '0x0000000000000000000000008f9e35d7d6daee0b0abfe3d3a384f8db3071f68c'
  says: storage slot 5 holds the desert verifier 0x8f9e35d7
  for:
  - what
  - evidence-1
  - notes
- id: desert-pairing
  source: '0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c'
  file: DesertVerifier.sol
  line: 199
  has: uint8 private constant BLS12_PAIR = 0x0f;
  says: the desert verifier uses the BLS12-381 pairing precompile too
  for:
  - what
  - evidence-2
  - justification
- id: desert-off
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: desertMode()(bool)
  is: false
  says: desert mode is not active
  for:
  - what
  - notes
  - justification
- id: target
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: getTarget()(address)
  is: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  says: the proxy runs implementation 0xabe5f0ea
  for:
  - notes
  - evidence-1
- id: master
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: getMaster()(address)
  is: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  says: the proxy's master is the upgrade gatekeeper
  for:
  - action
  - justification
  - notes
- id: gk-master
  call: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: getMaster()(address)
  is: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  says: the gatekeeper's master is 0x97a90ec9
  for:
  - action
  - justification
  - notes
- id: threshold
  call: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  fn: getThreshold()(uint256)
  is: 3
  says: that Safe needs 3 signatures
  for:
  - justification
  - notes
- id: notice
  call: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: approvedUpgradeNoticePeriod()(uint256)
  is: 1814400
  says: upgrades wait three weeks unless the council cuts the notice
  for:
  - notes
- id: curve
  source: '0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c'
  file: DesertVerifier.sol
  line: 25
  has: /// @dev gnark Plonk verifier over BLS12-381.
  says: the verifier is a PLONK verifier over BLS12-381
  for:
  - what
  - evidence-2
- id: team
  source: '0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c'
  file: DesertVerifier.sol
  line: 24
  has: '@author zkLighter Team'
  says: the source names the zkLighter team
  for:
  - project
- id: pairing-call
  source: '0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c'
  file: DesertVerifier.sol
  line: 921
  has: staticcall(gas(), BLS12_PAIR
  says: its answer comes from a BLS12-381 pairing check
  for:
  - what
  - evidence-2
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: 490586433340318
  says: the exchange contract holds 490,586,433 USDC
  for:
  - whose
  - what
  - notes
- id: exit-pays
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 234
  has: bool success = desertVerifier.Verify(proof, inputs);
  says: the exit is credited only when this verifier accepts its proof
  for:
  - what
  - evidence-1
  - justification
  - whose
- id: exit-mode
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  lines:
  - 213
  - 214
  has: if (!desertMode) {
  says: the exit works only in desert mode
  for:
  - what
  - notes
- id: exit-credit
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 239
  has: increaseBalanceToWithdraw(masterAccountIndex, _assetIndex, _totalBaseAmount);
  says: an accepted proof credits the amount named in the call to the account
  for:
  - what
  - evidence-1
  - justification
  - whose
- id: mode-trigger
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  lines:
  - 674
  - 681
  has: block.timestamp >= priorityRequests[executedPriorityRequestCount].expirationTimestamp
  says: anyone turns desert mode on once a user's request has expired unprocessed
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: in desert mode the exchange credits any exit this BLS12-381 PLONK verifier accepts; a live 3-of-n Safe behind the gatekeeper names another verifier by upgrade: MEDIUM."
  claims: "92589a936e7b965fdaa19f71fb36f5c4bb7ad46375480561a9cdcafd9ea01b84"
related: []
---

## What happens

Lighter's exchange asks this contract to check a user's exit proof once desert mode is on. The proof rests on the BLS12-381 pairing curve, so a quantum attacker can forge one and be credited money that isn't theirs. Desert mode is off, and starts when the operator leaves a user's request to expire.

## Evidence

- [Lighter's exchange](https://etherscan.io/address/0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a#code) credits an exit when this verifier accepts its proof, for the amount the caller names.
- [The verifier](https://etherscan.io/address/0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c#code) is a gnark PLONK verifier over BLS12-381; its answer comes from a pairing check.

## Reviewer notes

### Mechanism

performDesert (ZkLighter 0xabe5f0ea, line 205) builds a commitment from the state root, the account, its owner, the asset and the amount, and asks the verifier in storage slot 5, this contract (line 234). On success it adds the amount to the account's withdrawable balance (line 239). With the setup's secret, a proof of any commitment verifies, so an attacker with one registered account is credited any amount up to the asset's balance; no validator key is needed. Desert mode opens only when a priority request expires unprocessed (activateDesertMode, lines 674 to 687), so the attacker also needs the operator to stop. This is the exit half of the exchange's proof system; the batch half is zklighterverifier-ac3ce44b-plonk-bn254-verifier, and both guard the same money.

### Checks

- eth_getCode at block 26,738,500: 7,964 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c: verified, name DesertVerifier
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- It replaced desertverifier-ec6b495b-plonk-verifier (BN254) in slot 5 at block 26,603,141.
- Value: what the exchange contract holds at the block, $534,623,415 in ETH and priced tokens, the same money as on zklighter-3b4d794a-plonk-proof-release: don't add them up.
- Rating: the gatekeeper 0x94da8a99, whose master is a Safe that needs 3 signatures, can upgrade the exchange and name another verifier after a notice of three weeks; a post-quantum one has to be built first: MEDIUM, as on the exchange's card.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-29: judgment written for #209: the replacement of a carded verifier, found when all cards of $1M or more were read again.
