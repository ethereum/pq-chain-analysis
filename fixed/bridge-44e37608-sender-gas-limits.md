---
id: bridge-44e37608-sender-gas-limits
format: 2
title: DL bridge withdrawals sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44e37608f744a7aeb16f7dc9bf052c310e6cd015'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x3f2e4e5a70f2a424d7c4e4e0323c878c77c20537#code
  proxy_of: '0x3f2e4e5a70f2a424d7c4e4e0323c878c77c20537'
  copies: 1
  upgradeable: 'yes'
  admin: '0xab014cfff054692eeae239777c06647b47832d4c'
value:
  usd: 57514
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate withdrawal gas limits: this call used 3,100 more gas and went 1,154 above its 100,087 limit.'
evidence_level: executed
checks:
- id: wd
  source: '0x3f2e4e5a70f2a424d7c4e4e0323c878c77c20537'
  file: contracts/bridge/Bridge.sol
  has: function withdrawERC20(
  says: the withdrawal entry
  line: 35
  for:
  - what
- id: chk
  source: '0x3f2e4e5a70f2a424d7c4e4e0323c878c77c20537'
  file: contracts/bridge/Bridge.sol
  has: _checkSignatures(signHash_, signatures_);
  says: withdrawals check the signers' signatures
  line: 55
  for:
  - what
- id: rec
  source: '0x3f2e4e5a70f2a424d7c4e4e0323c878c77c20537'
  file: contracts/utils/Signers.sol
  has: signers_[i] = signHash_.toEthSignedMessageHash().recover(signatures_[i]);
  says: each signature is recovered with ECDSA, with all remaining gas
  line: 46
  for:
  - evidence-2
  - justification
  - what
- id: tx
  tx: '0xbc0bd4bf06296bc6a229dda78c791961a34382ddac0c783d699d218c7161da75'
  to: '0x44e37608f744a7aeb16f7dc9bf052c310e6cd015'
  ok: true
  says: a real withdrawal sent to this bridge succeeded
  for:
  - action
  - evidence-1
- id: r-today
  replay: '0xbc0bd4bf06296bc6a229dda78c791961a34382ddac0c783d699d218c7161da75'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-1
  - what
- id: r-8151
  replay: '0xbc0bd4bf06296bc6a229dda78c791961a34382ddac0c783d699d218c7161da75'
  run: eip8151
  ok: false
  says: under EIP-8151 the same transaction reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0xbc0bd4bf06296bc6a229dda78c791961a34382ddac0c783d699d218c7161da75'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thr
  call: '0x44e37608f744a7aeb16f7dc9bf052c310e6cd015'
  fn: signaturesThreshold()(uint256)
  is: '1'
  says: one signature is required
  for:
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x44e37608f744a7aeb16f7dc9bf052c310e6cd015'
  is: '29000544351708830739'
  says: the bridge holds this ETH at the block, the funds it pays out to its users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44e37608, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: DL bridge withdrawals sent with tight gas limits fail under EIP-8151. This bridge releases a
    withdrawal when it carries ECDSA signatures from its signers, recovered with all remaining gas. Under EIP-8151
    a real withdrawal sent with today''s gas limit fails; the same call with more gas succeeds. ''Re-estimate withdrawal
    gas limits: this call used 3,100 more gas and went 1,154 above its 100,087 limit.'' LOW PQ-18 (confirmed), re-rated
    from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the bridge holds this ETH at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "5af578982ae36b96a68b8e809a0e55c022e75bcc364eaa4d4e86cbd88f022dea"
related: []
---

## What happens

This bridge releases a withdrawal when it carries ECDSA signatures from its signers, recovered with all remaining gas. Under EIP-8151 a real withdrawal sent with today's gas limit fails; the same call with more gas succeeds.

## Evidence

- [This withdrawal](https://etherscan.io/tx/0xbc0bd4bf06296bc6a229dda78c791961a34382ddac0c783d699d218c7161da75) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.
- [_checkSignatures](https://etherscan.io/address/0x3f2e4e5a70f2a424d7c4e4e0323c878c77c20537#code) recovers each signature with ECDSA, forwarding all gas.

## Reviewer notes

### Mechanism

withdrawERC20 (Bridge.sol lines 35-55) checks the transaction hash and calls _checkSignatures (line 55), which recovers each signature with OpenZeppelin ECDSA (Signers.sol line 46) and requires signaturesThreshold valid signers. No gas amount is fixed in code. On the fork engine transaction 0xbc0bd4bf (gas limit 100,087) used 98,141 gas today; under EIP-8151 it reverts, and with 300,000 more gas it succeeds using 101,241, 3,100 more than today. The bridge holds about $57k, mostly 29 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: recovery forwards all gas (Signers.sol line 46) and the replay with more gas succeeds.
- Ruled out: transaction 0x5caf854b to this bridge also fails under EIP-8151 and passes with more gas; one replay is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
