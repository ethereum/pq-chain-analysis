---
id: m4sporehunt-34507d88-sender-gas-limits
format: 2
title: M4SporeHunt collects sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real collect fails as sent under EIP-8151; a resend with more gas should pass, as the check gets
  all gas left.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  name: M4SporeHunt
  code: verified
  code_url: https://etherscan.io/address/0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbeed5427b0e728ac7efaad279c51d511472f9ee2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: 'Re-estimate the gas limit of collects under EIP-8151: a real collect sent with a tight limit runs out of
  gas.'
evidence_level: executed
checks:
- id: recover
  source: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  file: src/M4SporeHunt.sol
  lines:
  - 141
  - 142
  has: ECDSA.tryRecover(MessageHashUtils.toEthSignedMessageHash(totalMessage(wallet, total)), signature);
  says: _collect recovers the signature with ECDSA and accepts only the stored signer
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin given all the gas of the call; no gas amount is set
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  file: src/M4SporeHunt.sol
  line: 153
  has: desk.grant(wallet, units);
  says: a collect has the desk grant SPORE to the wallet
  for:
  - what
- id: resend
  source: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  file: src/M4SporeHunt.sol
  lines:
  - 150
  - 152
  has: collected[wallet] = had + units;
  says: a collect is recorded only when the call completes, so a reverted one can be sent again with the same signed
    total
  for:
  - justification
- id: signer
  call: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  fn: signer()(address)
  is: '0xec2cfe3d9bcf6d316b2af6ff8308860029aee2f4'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xec2cfe3d9bcf6d316b2af6ff8308860029aee2f4'
  is: empty
  says: the signer has no code, so EIP-8151 still recovers it
  for:
  - notes
- id: paused
  call: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  fn: paused()(bool)
  is: false
  says: collecting is open at the block
  for:
  - what
- id: pause-setter
  source: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  file: src/M4SporeHunt.sol
  line: 200
  has: function setPaused(bool paused_) external onlyOwner {
  says: only the owner can pause or reopen collecting
  for:
  - what
- id: owner
  call: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  fn: owner()(address)
  is: '0xbeed5427b0e728ac7efaad279c51d511472f9ee2'
  says: the owner at the block
  for:
  - what
- id: owner-live
  nonce: '0xbeed5427b0e728ac7efaad279c51d511472f9ee2'
  is: 619
  says: 'the owner''s account has sent 619 transactions: a live key'
  for:
  - what
- id: rewarder
  call: '0x3eef592df10145fd957978afe0bc48b51f5778d9'
  fn: rewarder()(address)
  is: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  says: the SPORE desk names this hunt its rewarder at the block
  for:
  - what
- id: pot
  call: '0x3eef592df10145fd957978afe0bc48b51f5778d9'
  fn: rewardsPot()(uint256)
  is: '499989150000000000000000'
  says: the desk's rewards pot is not empty at the block
  for:
  - what
- id: tx
  tx: '0x059646be42adb7c17628335b5bbb315ad30c91ab4a01f74437d38aafc6d5011d'
  to: '0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e'
  ok: true
  says: a real collect sent straight to this address succeeded on chain
  for:
  - action
  - evidence-2
  - what
- id: sender-code
  code: '0x9235d4e609e6b5faec86a96512b248c1d062bd0c'
  is: empty
  says: the collect's sender has no code and sets its own gas limit
  for:
  - action
  - evidence-2
- id: r-today
  replay: '0x059646be42adb7c17628335b5bbb315ad30c91ab4a01f74437d38aafc6d5011d'
  run: today
  ok: true
  says: replayed today the collect reproduces its receipt
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x059646be42adb7c17628335b5bbb315ad30c91ab4a01f74437d38aafc6d5011d'
  run: eip8151
  ok: false
  says: under EIP-8151 the same collect runs out of gas as sent
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34507d88, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''the ECDSA check takes all the gas of the call'' reads as the check burning all the
    gas, which is false (163,392 of 165,856 used today); it should say the check is given all the gas the call has
    left, with no fixed amount.; justification: no eip8151_more_gas run exists for this collect, so ''a resend with
    more gas can pass'' must say it rests on the code giving the recovery all the gas (still a candidate). (the
    card was edited after this answer)'
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: M4SporeHunt: a real collect (2,464 gas to spare) passes today and runs out of gas under EIP-8151
    in the published replay record; the code gives the recovery all gas left and fixes no amount. LOW PQ-18 candidate;
    collecting live. The refuter''s two corrections were applied: the check is given, not uses, all gas left; and
    the fix by more gas is stated as resting on that, the missing more-gas run staying the open question.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tryRecover's ecrecover (ECDSA.sol 148) gets all gas; paused false, desk rewarder is this hunt with a pot; tx 0x0596 (limit 165,856, used 163,392) fails replayed under EIP-8151"
  claims: "6ef6533adf798ec417044db446acd15adc13ce890d5920bf3b09eb1a34b93149"
related: [m4sporehunt-34507d88-rotate-signer-before-migrating]
---

## What happens

M4SporeHunt has its desk pay SPORE to a holder who brings a total the hunt's server signed; the ECDSA check is given all the gas the call has left. Collecting is open at the block and the desk still pays it; the owner can pause it. A real collect runs out of gas replayed under EIP-8151 as sent.

## Evidence

- [_collect](https://etherscan.io/address/0x34507d88d2bb25b58dd5f4e4205c804e8553fb1e#code) recovers the server's signature with ECDSA; no gas amount is set for the recovery.
- [A real collect](https://etherscan.io/tx/0x059646be42adb7c17628335b5bbb315ad30c91ab4a01f74437d38aafc6d5011d) sent straight here succeeds today and runs out of gas replayed under EIP-8151.

## Reviewer notes

### Mechanism

collect (lines 128-136) calls _collect (138-155): it reverts when paused (139), recovers the signer of the wallet's signed total with OpenZeppelin tryRecover (141), whose ecrecover builtin (ECDSA.sol 148) gets all remaining gas, and requires the stored signer (142, 0xec2c...e2f4, no code). It then checks the bar, M4 holding and today's budgets, records the collect (150-152) and calls the desk's grant (153). A revert records nothing, so the same signed total can be sent again. Tx 0x0596...011d (block 26,394,241) is one direct call from 0x9235...bd0c (no code) with limit 165,856 and 163,392 in the receipt; replayed today it reproduces the receipt, under EIP-8151 it runs out of gas at its limit. Its one recovery returns the signer, which has no code, so this is the recovery's higher price, not a refused signature. Guards at the block: paused false, setPaused owner-only; owner 0xbeed...9ee2 is an account with an EIP-7702 delegation and 619 transactions; the desk's rewarder is this address and its pot is not empty.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery is the ecrecover builtin with no gas figure (ECDSA.sol 148), and the scan records no gas constant.
- Ruled out: a refused signature: the signer has no code at the block, so EIP-8151 still recovers it.
- Ruled out: another signed step in the replayed transaction: it is one direct call to collect; the desk's grant is called only after the recovery and holds no recovery on this path in the source read here.
- Ruled out: the signer's migration notice: the separate card m4sporehunt-34507d88-rotate-signer-before-migrating, linked in related, not folded here.

### Questions

- No eip8151_more_gas run is on record for 0x059646be..., so that a higher gas limit carries it is not measured; it rests on the recovery getting all the gas of the call (ECDSA.sol 148). Can the reader run and publish eip8151_more_gas, to give the action its figure?
- An eth_call bisect at block 26,394,240 from the sender with the transaction's calldata passes at 163,392 gas and reverts at 163,391 (2,464 below the 165,856 limit); no check kind re-runs it, so the card states no margin. Should it be backed another way?
- The other collect, 0x142fe5793e8b6d33c8b7b27e6d03986bebd9dad785d74815dfc5a3e123e38cc3 (block 26,393,002, limit 217,563, receipt 214,692), has no replay on record. Does it also fail under EIP-8151 as sent?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
