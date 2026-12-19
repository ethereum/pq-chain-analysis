---
id: entrypoint-4337084d-sender-gas-limits
format: 2
title: Bundles sent with tight gas limits to EntryPoint v0.8 revert under EIP-8151
status: candidate
severity: LOW
justification: 6 of 63 bundles found had 190-359 gas spare, under what their recoveries add; the bundler can raise
  its limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  name: EntryPoint
  project:
  code: verified
  code_url: https://etherscan.io/address/0x4337084d9e255ff0702461cf8895ce9e3b5ff108#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 13813
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have bundler 0x5bf952c8 and other bundlers estimate handleOps gas limits under EIP-8151 rules before sending
  bundles.
evidence_level: executed
checks:
- id: aa95
  source: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  file: contracts/core/EntryPoint.sol
  line: 247
  has: revert FailedOp(opIndex, "AA95 out of gas");
  says: too little gas for the inner call reverts the whole bundle
  for:
  - action
  - what
- id: inner-check
  source: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  file: contracts/core/EntryPoint.sol
  lines:
  - 388
  - 393
  has: gasleft() * 63 / 64 <
  says: the gas left after validation must cover the signed call and postOp limits plus 10,000
  for:
  - what
- id: acct-rec
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: contracts/src/multi-token-permit-paymster/CryptoPay7702Account.sol
  line: 47
  has: return ECDSA.recover(hash, signature) == address(this);
  says: the account recovers its own address in validation
  for:
  - evidence-3
  - justification
  - what
- id: acct-deleg
  code: '0x0f91002050055beb999df9ed3a1bb201767410f7'
  is: delegation
  target: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  says: the sender of 0xb8eac497 delegates to CryptoPay7702Account
  for:
  - what
- id: acct-deleg2
  code: '0xfc9b3c7779068ba370ad4410ae590ed2818faf96'
  is: delegation
  target: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  says: the sender of 0x6ffb5bb0 delegates to CryptoPay7702Account
  for:
  - evidence-3
  - what
- id: r-tx
  tx: '0x1ad06fd7b9d4446458caab510359535e4f1559e2a71e21b794778f857b4c04cd'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: 'handleOps from 0x5bf952c8: limit 199,004, least that passes 198,645 (eth_call bisect)'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: r-today
  replay: '0x1ad06fd7b9d4446458caab510359535e4f1559e2a71e21b794778f857b4c04cd'
  run: today
  ok: true
  says: the bundle succeeds as sent today
  for:
  - evidence-1
  - justification
  - what
- id: r-eip
  replay: '0x1ad06fd7b9d4446458caab510359535e4f1559e2a71e21b794778f857b4c04cd'
  run: eip8151
  ok: false
  says: under EIP-8151, with no account changed, it reverts at its bundler's limit
  for:
  - evidence-1
  - justification
  - what
- id: b-c094
  tx: '0xc094c55451727cbeeef4d8111ce3f20495e374de46ddca03056ad04418bbfd5d'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: 'handleOps from 0x5bf952c8: limit 199,004, used 176,600, least that passes 198,645 (eth_call bisect)'
  for:
  - action
  - justification
  - what
- id: b-b8ea
  tx: '0xb8eac497fa44bea9c792b0ec505c6215a33e7c479ef9bdac3f041f73881af50d'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: 'handleOps from 0x5bf952c8: limit 199,004, used 176,600, least that passes 198,645 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: b-9f70
  tx: '0x9f70f79bac051676dcc2d8bd97e8a6afb0681592849a0f08163f8fe8472d277c'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: 'handleOps from 0x5bf952c8: limit 199,004, used 176,600, least that passes 198,645 (eth_call bisect)'
  for:
  - action
  - justification
  - what
- id: b-6ffb
  tx: '0x6ffb5bb05a942ce4b367bdcae87ca308b587b89e1ee5c0bf9b7428bf985c3fb7'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: 'handleOps from 0x5bf952c8: limit 233,047, least that passes 232,857 (eth_call bisect)'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dep-pm1
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4be61c8ae8744369784c75801406020ee989ab3'
  is: 8938250146164491
  says: the entry point holds a deposit for paymaster 0xa4be61c8
  for:
  - whose
- id: dep-pm2
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e526c2fb8d7a0b6297f8c98c57584104e41f893'
  is: 46273507980041116
  says: the entry point holds a deposit for paymaster 0x7e526c2f
  for:
  - whose
- id: no-upgrade
  storage: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the entry point is not a proxy'
  for:
  - upgradeable
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 200 more when the recovered address is warm and 3,100 more when cold
  for:
  - evidence-3
  - justification
  - what
- id: acct-1271
  source: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  file: contracts/src/multi-token-permit-paymster/CryptoPay7702Account.sol
  line: 43
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the account's ERC-1271 answer also recovers its key
  for:
  - what
- id: acct-0f91
  code: '0x0f91002050055beb999df9ed3a1bb201767410f7'
  is: delegation
  target: '0x45126d6de83cba2d2cb01cd6aba6a6063accf079'
  says: the sender of 0xb630896c delegates to CryptoPay7702Account
  for:
  - what
- id: pm-permit
  bytecode: '0x30778344e2dd6958d6ae3235b7019564f22e11dc'
  has: d505accf
  says: the paymaster's code calls permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - what
- id: permit-b630
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x0000000000000000000000000f91002050055beb999df9ed3a1bb201767410f7'
  - '0x000000000000000000000000a4be61c8ae8744369784c75801406020ee989ab3'
  from: 26412623
  to: 26412623
  count: 1
  says: 'in 0xb630896c''s block, USDC logged the account''s approval of the paymaster: the permit, a second recovery
    of the account''s key'
  for:
  - what
- id: permit-1ad0
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x0000000000000000000000000b8904750a73d633c13b736d004a7f027625e27a'
  - '0x000000000000000000000000a4be61c8ae8744369784c75801406020ee989ab3'
  from: 26406804
  to: 26406804
  count: 1
  says: the replayed bundle 0x1ad06fd7 also carries the permit
  for:
  - what
- id: permit-6ffb
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000fc9b3c7779068ba370ad4410ae590ed2818faf96'
  - '0x000000000000000000000000a4be61c8ae8744369784c75801406020ee989ab3'
  from: 26305623
  to: 26305623
  count: 1
  says: bundle 0x6ffb5bb0 also carries the permit
  for:
  - evidence-3
- id: b-b630
  tx: '0xb630896c6f31d1ea43af0367eccbaed29b8525aa6a021333041162d8a88b5e9d'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: 'handleOps from 0x5bf952c8 on 2026-11-14: limit 180,262, used 159,488, least that passes 180,039 (eth_call
    bisect at block 26,412,622,...'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4337084d, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: the count is too low. Bundle 0xb630896c6f31d1ea43af0367eccbaed29b8525aa6a021333041162d8a88b5e9d
    (2026-11-14, bundler 0x5bf952c8, paymaster 0xa4be61c8, sender 0x0f91 with a USDC permit) has limit 180,262 and
    least that passes 180,039 (eth_call bisect at block 26,412,622; 180,038 reverts AA95 out of gas): 223 spare,
    under the 400 its two warm recoveries add. Say ''6 of 63 bundles had 190-359 gas spare'' (the range is unchanged),
    and cite it as a tight bundle.; what-1 / evid (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (EntryPoint v0.8; the failing transactions'' contract): bundles carrying
    CryptoPay7702Account operations recover the account key twice (operation and the paymaster''s USDC permit, +400
    warm) before the AA95 gas check; 6 of 63 bundles had 190-359 spare (author''s and refuter''s bisects); the replay
    reverts under EIP-8151; whose users as on its bundle-signer-code card. LOW PQ-18, liveness, candidate (no more-gas
    run). Refuter''s count and two-recovery fixes applied by the reader with its checks; resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; the team field is empty, as no verified line or call names one"
  claims: "ecfb48f93bac853c4f155d4f2713a38431409c5c5397596ca1cfde89ffbb9744"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the amended EIP-8151 covers it. The bundler sends the transaction, and the recovered signer
    is each operation''s own account: the entry point''s call to validateUserOp has already warmed it, so
    each of its two recoveries (operation, paymaster permit) costs today''s 3,000 and the tight limits hold
    (source acct-rec, acct-deleg). If an account later takes real code, its own wallet vouches for the
    signature in the same validation.'
related: []
---

## What happens

Each operation's CryptoPay7702Account checks its own key twice in validation (operation and paymaster permit); the entry point reverts the bundle if too little gas is left. 6 of 63 such bundles had limits 190 to 359 above the least that passes, under what EIP-8151 adds to their recoveries.

## Evidence

- [A bundle on 2026-11-13](https://etherscan.io/tx/0x1ad06fd7b9d4446458caab510359535e4f1559e2a71e21b794778f857b4c04cd) set a limit 359 above the least that passes; replayed under EIP-8151 it reverts.
- [The last tight bundle found](https://etherscan.io/tx/0xb8eac497fa44bea9c792b0ec505c6215a33e7c479ef9bdac3f041f73881af50d), on 2026-11-15 from the same bundler, has the same limit, gas used and least that passes.
- [A bundle on 2026-10-30](https://etherscan.io/tx/0x6ffb5bb05a942ce4b367bdcae87ca308b587b89e1ee5c0bf9b7428bf985c3fb7) set a limit 190 above the least that passes, under the 400 its two recoveries add.

## Reviewer notes

### Mechanism

handleOps validates each operation first: the account's validateUserOp, which for CryptoPay7702Account (an EIP-7702 delegate, 0x45126d6d) recovers the signature and requires it to be the account itself, and the paymaster's validation. It then calls innerHandleOp with no fixed gas amount; innerHandleOp requires gasleft * 63/64 to cover the signed callGasLimit, postOp limit and 10,000 (lines 388-397), else _executeUserOp reverts the whole bundle with AA95 (line 247). Gas spent in validation comes out of the bundler's limit. UserOperationEvent logs, blocks 25,790,999-26,438,999, with paymaster 0xa4be61c8 (18 operations) or 0x7e526c2f (47) give 63 bundles, all handleOps, every sender a CryptoPay7702Account delegation: 32 from bundler 0x5bf952c8, 31 from 0x8822f5f2. 56 were bisected by eth_call at the block before (bundler, same calldata, value 0); 7 sent with 1,000,000 or 15,000,000 were not. The study's replay of 0x1ad06fd7 (limit 199,004, least 198,645) succeeds today and reverts under EIP-8151, so its recoveries add more than 359. 0xc094c554, 0xb8eac497 and 0x9f70f79b have the same bundler, limit, gas used (176,600) and least that passes. 0x6ffb5bb0 has 190 spare; its account's own recovery is warm (the entry point just called it) and adds 200. All five are 0x5bf952c8's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: 19 more bundles have 213 to 541 spare (0xb630896c 223, 0x2123f544 495, 0xb965f134 504) and 31 have 819 to 3,503; they fail only if their recoveries add more than that, which this card does not show per bundle, so they are not counted.
- Ruled out: a gas amount fixed in the code: the entry point calls innerHandleOp with gas() (line 230); the bundler's limit decides.
- Ruled out: signer migration: each operation recovers its account's own address, which keeps its EIP-7702 delegation; nobody needs to move to real code.
- Ruled out: signed 4337 limits: the least that passes fails with the bundle-wide AA95 check, the bundler's limit; whether an operation's signed verificationGasLimit also falls short is not measured here.
- Ruled out: the shared-signer bundle card for this entry point covers a different fault (a signer taking real code mid-bundle); this card is only the gas cost with nobody migrating.
- Ruled out: the CryptoPay7702Account rows: their own-key notice is a separate card, and their gas row was removed because these transactions are sent to this entry point.

### Questions

- No eip8151_more_gas run exists for 0x1ad06fd7: that a higher limit fixes it rests on gas() forwarding, with no figure.
- How many recoveries each bundle with 213 to 541 spare makes (e.g. 0xb630896c, 0x2123f544, 0xb965f134, whose paymaster 0x7e526c2f may recover a stored signer) needs a trace.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: eth-infinitism emptied: no verified line or call names a team.
