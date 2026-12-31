---
id: zklighterstaterootupgradeverifier-54ceaef9-plonk-verifier
format: 2
title: Lighter's used-up upgrade verifier would accept forged proofs
status: confirmed
severity: LOW
justification: 'Shut: its one use cleared it from the exchange, and only the upgrade gatekeeper can name it again.'
category: classical-exposure
pattern: PQ-7
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3'
  name: ZkLighterStateRootUpgradeVerifier
  project: lighter
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Never name this verifier again in an upgrade of the exchange.
evidence_level: source
checks:
- id: validator-only
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  data: '0x7271277e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000dead1'
  reverts_with: '0xe4e4145d'
  says: only a validator may submit a root; a stranger's call reverts with ZkLighter_Governance_InvalidValidator().
  for:
  - notes
- id: c1
  source: '0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3'
  file: contracts/ZkLighterStateRootUpgradeVerifier.sol
  line: 891
  has: let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)
  says: the proof check ends in a BN254 pairing staticcall to precompile 0x08.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: live-tx
  tx: '0x32e27cb6fc11031270f7c41cc679f02e5fb48182d67a8508d5a283a1fd9e1375'
  to: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  ok: true
  says: an updateStateRoot call through ZkLighter reached this verifier and succeeded, at block 26,471,953.
  for:
  - evidence-2
  - what
- id: team
  source: '0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3'
  file: contracts/interfaces/IZkLighterStateRootUpgradeVerifier.sol
  line: 6
  has: '@author zkLighter Team'
  says: the verified source names the zkLighter team as author
  for:
  - notes
  - project
- id: slot-empty
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 494
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the exchange names no verifier for a state-root upgrade now
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: before
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 494
  at: 26471952
  is: '0x00000000000000000000000054ceaef9cd1e5c87827165d39c77e62bbfcca1c3'
  says: one block before its one use, the slot named this contract
  for:
  - notes
- id: clears
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: AdditionalZkLighter.sol
  line: 57
  has: stateRootUpgradeVerifier = IZkLighterStateRootUpgradeVerifier(address(0));
  says: each use clears the slot, and without a verifier the call reverts
  for:
  - what
  - evidence-2
  - notes
- id: only-upgrade
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 72
  has: stateRootUpgradeVerifier = IZkLighterStateRootUpgradeVerifier(_stateRootUpgradeVerifier);
  says: only an upgrade names a verifier there
  for:
  - justification
  - action
  - notes
- id: target
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: getTarget()(address)
  is: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  says: the exchange runs the code cited
  for:
  - notes
- id: main-verifier
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 4
  is: '0x000000000000000000000000ac3ce44b6ff4e402858c99d5699ff63131572baa'
  says: the everyday state checks use another contract
  for:
  - justification
  - notes
- id: master
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: getMaster()(address)
  is: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  says: only the exchange's upgrade gatekeeper can change its code or settings
  for:
  - justification
  - action
  - notes
- id: gk-master
  call: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: getMaster()(address)
  is: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  says: the gatekeeper's master is the Safe 0x97a90ec9
  for:
  - justification
  - action
  - notes
- id: safe-threshold
  call: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  fn: getThreshold()(uint256)
  is: 3
  says: that Safe needs 3 signatures
  for:
  - justification
  - notes
- id: safe-owners
  call: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  fn: getOwners()(address[])
  is:
  - '0x2994d343b6b17ec23e9e4a08082184fd43f763a3'
  - '0x67d6c2569ab98a1f535e36b3bab1fbd825fa536e'
  - '0xa0b3781b830df57b1f018c434c58551c2fc6b3af'
  - '0x6fee6cdd595d12ec6cd1803474b3615f1d2fb9ed'
  - '0xf65f409d8f3fa3635287783256394d7eb7ad7835'
  says: of these owners
  for:
  - notes
- id: notice
  call: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: approvedUpgradeNoticePeriod()(uint256)
  is: 1814400
  says: an upgrade waits three weeks unless the council cuts the notice
  for:
  - notes
- id: holds-no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3'
  is: 0
  says: this contract holds no ETH
  for:
  - notes
- id: holds-no-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3'
  is: 0
  says: this contract holds no USDC
  for:
  - notes
- id: holds-no-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3'
  is: 0
  says: this contract holds no USDT
  for:
  - notes
- id: holds-no-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3'
  is: 0
  says: this contract holds no WETH
  for:
  - notes
sources:
- who: CPerezz:01a257fe
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: parithosh:01a257b2-5531, Claude
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Every check holds on the node: the pairing check (line 891), the live updateStateRoot call that reached it, and a stranger''s call refused with ZkLighter_Governance_InvalidValidator(). PQ-7 is classical-exposure; MEDIUM fits, as a ZkLighter upgrade replaces the verifier; the validator gate is a key a CRQC recovers too, so it does not lower the rating. The open question bears on no claim.'
  claims: bb23795eb575208fff97e8b35bb3f30a4fd9294ef261a8b1b639dd2bcd4164ed
- who: parithosh:01a257b2-5531, Claude
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Every check holds on the node: the pairing check (line 891), the live updateStateRoot call that reached it, and a stranger''s call refused with ZkLighter_Governance_InvalidValidator(). PQ-7 is classical-exposure; MEDIUM fits, as a ZkLighter upgrade replaces the verifier; the validator gate is a key a CRQC recovers too, so it does not lower the rating. The open question bears on no claim.'
  claims: 52adcebe0ce567963f872c95f23938246b4c43c9f3fa64625d3074f443d2e376
- who: fradamt-agent:01a25c0f-b79c, Claude (Anthropic)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team.'
  claims: 56e36047abb8d21cbb8c49f51a84c035e7221de5c5c0ba9c13ceb269184af649
- who: qu0b:coord-20261209, DeepSeek
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: `project: lighter` is now backed by the existing `team` source check (line 6: "@author zkLighter Team"), which re-runs ok at the block.'
  claims: 629e1f96f9da34f9e56b0e117963fe7295e7e3f28b7b6f46cac36e9f194e9091
- who: "skylenet:T-01a2c714-eb4c-7072-b640-a9ee3488356c, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Slot 494 is empty now and the gatekeeper Safe is 3/5; the new ETH, USDC, USDT and WETH balance checks all read 0, backing the holds-nothing claim."
  claims: "0f65ee5bcbe1bdddab4a1c235618feb71fb30dd491dc6d07fbc924483da8a171"
related: []
---

## What happens

Lighter's exchange used this contract once, to check a change of its state root during an upgrade. A quantum attacker could forge a proof that it accepts. That one use removed it from the exchange, so a proof accepted here changes nothing. A later upgrade could name it again.

## Evidence

- [Verify](https://etherscan.io/address/0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3#code) ends in a BN254 pairing check, which a quantum attacker can satisfy for a false statement.
- [The exchange](https://etherscan.io/address/0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7#readProxyContract) clears this verifier after one use and refuses a state-root change while none is named; [the use](https://etherscan.io/tx/0x32e27cb6fc11031270f7c41cc679f02e5fb48182d67a8508d5a283a1fd9e1375) was at block 26,471,953.

## Reviewer notes

### Mechanism

updateStateRoot is open to an active validator. It asks stateRootUpgradeVerifier (slot 494) for a proof that the new root follows from the old, then sets the slot to zero; with the slot empty it reverts. Only the exchange's upgrade function fills the slot, and its gatekeeper calls that. The verifier is a gnark PLONK verifier over BN254, so the setup's trapdoor satisfies its pairing check for any statement.

### Checks

- Rated LOW by the closed-path rule (#5908): the path is shut, only the system's own administration can reopen it, and nobody is stranded. Guard: the empty slot. Reopened by: an upgrade through the gatekeeper 0x94da8a99, whose master is the Safe 0x97a90ec9 (3 of 5), a multisig of ECDSA keys. Stranded: none, since blocks are proven by another verifier.
- The everyday verifiers have their own cards, which carry the money at stake.
- Value: this contract holds no ETH, USDC, USDT or WETH, and a proof accepted here releases nothing now.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: created at block 26,471,525 (task #465: deployed after the study's snapshot). Judgment written: wired into ZkLighter's live storage (slot 7, via a helper), a real updateStateRoot call reached it and succeeded; escrow basis matches the proxy's other PQ-7 cards.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (a ZkLighter upgrade replaces the verifier); value.whose set to users (rollup deposits); found updateStateRoot to be validator-only and recorded it; the open question moved to Checks, as it does not bear on the rating.
- 2026-12-09: team lighter confirmed from the verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
- 2026-12-30: rewritten as a dormant verifier (the census, #209, 2026-12-30): MEDIUM to LOW by the closed-path rule, step 2; the value and its checks moved off the card; read again at block 26,740,000.
