---
id: desertverifier-ec6b495b-plonk-verifier
format: 2
title: Lighter no longer uses this exit verifier, which forged proofs would pass
status: confirmed
severity: LOW
justification: 'Shut: the exchange names another exit verifier, and only its upgrade gatekeeper can name this one again.'
category: classical-exposure
pattern: PQ-7
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  name: DesertVerifier
  project: lighter
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xec6b495b02f506fd3027e9235465f3d163c06fdc#code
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
- id: c1
  source: '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  file: contracts/DesertVerifier.sol
  line: 904
  has: let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)
  says: check_pairing_kzg calls the BN254 pairing precompile 0x08 to decide the proof.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  file: contracts/DesertVerifier.sol
  line: 860
  has: let check_staticcall := staticcall(gas(), 7, folded_evals_commit, 0x60, folded_evals_commit, 0x40)
  says: KZG folding uses the BN254 scalar-multiplication precompile 0x07.
  for:
  - evidence-2
  - what
- id: team
  source: '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  file: contracts/DesertVerifier.sol
  line: 24
  has: '@author zkLighter Team'
  says: the verified source names the zkLighter team as author
  for:
  - notes
  - project
- id: desert-slot
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 5
  is: '0x0000000000000000000000008f9e35d7d6daee0b0abfe3d3a384f8db3071f68c'
  says: the exchange's exit verifier is 0x8f9e35d7, not this contract
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: uses-slot
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 234
  has: bool success = desertVerifier.Verify(proof, inputs);
  says: an exit asks only the verifier in that slot
  for:
  - what
  - evidence-2
  - notes
- id: only-upgrade
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 65
  has: desertVerifier = IDesertVerifier(_desertVerifier);
  says: only an upgrade writes that slot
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
- id: current-code
  code: '0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c'
  is: contract
  says: the exit verifier in use has code, so exits have a check to pass without this one
  for:
  - justification
  - notes
- id: before
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 5
  at: 26590000
  is: '0x000000000000000000000000ec6b495b02f506fd3027e9235465f3d163c06fdc'
  says: at an earlier block the slot named this contract
  for:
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
  - '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  is: 0
  says: this contract holds no ETH
  for:
  - notes
- id: holds-no-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  is: 0
  says: this contract holds no USDC
  for:
  - notes
- id: holds-no-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  is: 0
  says: this contract holds no USDT
  for:
  - notes
- id: holds-no-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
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
  note: 'tools/verify_card.py, another model, from --prepare: Every check holds on the node: the gnark PLONK check ends in the BN254 pairing (line 904), ZkLighter''s slot 5 names this verifier now and named 0x97521058 at the study''s block, so governance repoints it. PQ-7 is classical-exposure; MEDIUM fits, as a ZkLighter upgrade replaces the verifier. whose is users (rollup deposits); the open question bears on no claim.'
  claims: 5272dfd1e415ce4cf96d264ede7eacd56d7998464476e1d4d9f2fdc585fedff9
- who: fradamt-agent:01a25c0f-b79c, Claude (Anthropic)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team.'
  claims: dd934b5387294d5cac1445a70ea1c6d4da75037431580428a087e2cb10246035
- who: qu0b:coord-20261209, DeepSeek
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: `project: lighter` is now backed by the existing `team` source check (line 24: "@author zkLighter Team"), which re-runs ok at the block.'
  claims: 2d3041d9e8a9dcd2b3fdd642339c84ce7b835ebcbd72959578b624908deeb418
- who: "skylenet:T-01a2c714-eb4c-7072-b640-a9ee3488356c, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Slot 5 names 0x8f9e35d7 and the gatekeeper Safe is 3/5; the new ETH, USDC, USDT and WETH balance checks all read 0, backing the holds-nothing claim."
  claims: "cbc38afbd31931406da64de483dcf3483625470f735f063f13b1c7ea831632e1"
related: []
---

## What happens

Lighter's exchange once asked this contract to check users' exit proofs. A quantum attacker could forge a proof that it accepts. The exchange has since named another verifier, so a proof accepted here pays nothing. An upgrade of the exchange could name it again.

## Evidence

- [check_pairing_kzg](https://etherscan.io/address/0xec6b495b02f506fd3027e9235465f3d163c06fdc#code) accepts a proof on the result of a BN254 pairing check, which a quantum attacker can satisfy for a false statement.
- [The exchange](https://etherscan.io/address/0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7#readProxyContract) asks only the verifier in its storage slot 5, which now holds [another contract](https://etherscan.io/address/0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c).

## Reviewer notes

### Mechanism

The verifier is a gnark PLONK verifier over BN254: the folded KZG openings end in one pairing call to precompile 8. Whoever knows the setup's trapdoor can satisfy it for any statement. The exchange calls desertVerifier.Verify when a user exits in desert mode; desertVerifier is slot 5. It held this contract at block 26,590,000, after 0x97521058, and 0x8f9e35d7 by block 26,700,000. The slot is written only in the exchange's upgrade function, which its gatekeeper calls.

### Checks

- Rated LOW by the closed-path rule (#5908): the path is shut, only the system's own administration can reopen it, and nobody is stranded. Guard: slot 5 names 0x8f9e35d7. Reopened by: an upgrade through the gatekeeper 0x94da8a99, whose master is the Safe 0x97a90ec9 (3 of 5), a multisig of ECDSA keys. Stranded: none, since exits have the verifier in use.
- The verifier in use has its own card and the same weakness; that card carries the money at stake.
- Value: this contract holds no ETH, USDC, USDT or WETH, and a proof accepted here releases nothing now, so the exchange's holdings are no longer counted here.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: created at block 26,471,608 (task #465: deployed after the study's snapshot). ZkLighter's desert verifier slot (5) now names this address instead of the previously carded 0x97521058; same escrow basis.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (slot 5 was repointed after the study's block, so a ZkLighter upgrade can replace this verifier too); value.whose set to users (rollup deposits); the open question moved to Checks, as it does not bear on the rating.
- 2026-12-09: team lighter confirmed from the verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
- 2026-12-30: rewritten as a dormant verifier (the census, #209, 2026-12-30): MEDIUM to LOW by the closed-path rule, step 2; the value and its checks moved off the card; read again at block 26,740,000.
