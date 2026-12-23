---
id: etherfliplite-3c9680f1-fixed-gas-recovery
format: 2
title: Coin-flip game rejects every oracle proof once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: Every valid proof fails under the fixed gas, and the code cannot change, so no bet can ever resolve.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  name: EtherFlipLite
  code: verified
  code_url: https://etherscan.io/address/0x3c9680f1ef75693f22de279c1fb35067fc15e2fa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep bets closed and retire this game; a new game must give the signature check all its gas before EIP-8151
  activates.
evidence_level: source
checks:
- id: fixed-gas
  bytecode: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  has: 6001610bb8f1
  says: the runtime code calls precompile 0x01 with a constant 3,000 gas
  for:
  - justification
  - what
- id: src-gas
  source: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  file: EtherFlipLite.sol
  line: 985
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the precompile 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-verify
  source: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  file: EtherFlipLite.sol
  lines:
  - 814
  - 818
  has: safer_ecrecover(tosignh, 27, sigr, sigs)
  says: verifySig accepts only when the recovered address is the given public key's
  for:
  - evidence-1
  - what
- id: src-step5
  source: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  file: EtherFlipLite.sol
  lines:
  - 925
  - 926
  has: checkok = verifySig(sha256(tosign1), sig1, sessionPubkey);
  says: every proof needs the session key's signature to verify
  for:
  - evidence-1
  - what
- id: src-refund
  source: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  file: EtherFlipLite.sol
  lines:
  - 1121
  - 1124
  has: playerAddress[_queryId].transfer(amount);
  says: a failed proof refunds the bet instead of resolving it
  for:
  - evidence-2
  - justification
  - what
- id: src-bet
  source: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  file: EtherFlipLite.sol
  lines:
  - 1108
  - 1115
  has: playerAmount[queryId] = msg.value;
  says: the money at stake is each player's bet
  for:
  - whose
- id: src-limits
  source: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  file: EtherFlipLite.sol
  lines:
  - 1167
  - 1169
  has: maxBet = updatedMaxBet * 1 wei;
  says: the owner sets the bet limits
  for:
  - action
- id: no-proxy
  storage: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: owner
  call: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  fn: owner()(address)
  is: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  says: the owner at the block
  for:
  - action
- id: owner-live
  nonce: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: 228
  says: the owner is an account that has sent transactions
  for:
  - action
- id: maxbet
  call: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  fn: maxBet()(uint256)
  is: 0
  says: the maximum bet is 0
  for:
  - what
- id: minbet
  call: '0x3c9680f1ef75693f22de279c1fb35067fc15e2fa'
  fn: minBet()(uint256)
  is: 0
  says: the minimum bet is 0
  for:
  - what
- id: oz1-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce at block 12,000,000
  for:
  - what
- id: oz1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same nonce at the block: no transaction since'
  for:
  - what
- id: oz2-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: Oraclize sender nonce in August 2021
  for:
  - what
- id: oz2-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: Oraclize sender nonce in January 2022
  for:
  - what
- id: oz2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same nonce at the block: no transaction since January 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-3c9680f1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EtherFlipLite checks the oracle''s proof with an ecrecover given a fixed 3,000 gas; under EIP-8151
    every proof fails, verifySig ignores the failed call and each bet is refunded, so no bet ever resolves. PQ-14
    with no update path (not a proxy, no setter): CRITICAL from MEDIUM by the fixed-gas rule, impact liveness since
    nothing is lost or locked. Dormant: bet limits are 0 and it holds no ETH, but the live owner can reopen bets.
    Refuter agrees.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proof check gives ecrecover a fixed 3,000 gas and verifySig ignores the failure; no setter or proxy; bet limits 0 at the block, owner live"
  claims: "9e104c0b38090c3c1e52d41a045f718aa6d65e330b770551ab31da125e5086a7"
related: []
---

## What happens

This coin-flip game checks the oracle's randomness proof with ECDSA recoveries given a fixed 3,000 gas. Under EIP-8151 every recovery fails, so each bet is refunded and none resolves. Bet limits are 0 at the block, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x3c9680f1ef75693f22de279c1fb35067fc15e2fa#code) calls the recovery with a fixed 3,000 gas; then no key matches and the proof check fails.
- [__callback](https://etherscan.io/address/0x3c9680f1ef75693f22de279c1fb35067fc15e2fa#code) refunds the bet when the proof check fails and pays out only when it passes.

## Reviewer notes

### Mechanism

The fallback takes a bet between minBet and maxBet and asks Oraclize for a random number with a Ledger proof (lines 1106-1116). __callback (line 1119) runs oraclize_randomDS_proofVerify__returnCode; step 5 calls verifySig (line 925), which recovers through safer_ecrecover, whose assembly calls precompile 0x01 with a constant 3,000 gas (line 985; bytecode PUSH1 01 PUSH2 0bb8 CALL). Under EIP-8151 a recovery costs 3,200 or 6,100 gas, so the call fails, the output buffer keeps the hash, verifySig compares a wrong address with the session key and returns false, and __callback takes its refund branch (lines 1121-1126). The game never pays a win or a token reward. The contract is not a proxy and has no upgrade function, so the gas cannot change. At the block maxBet and minBet are 0, the contract holds no ETH, and owner 0x165c...82fa is an EOA with nonce 228 that can reopen bets with updateMaxMinComparables (lines 1167-1172).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the keys checked are public keys in the proof and the Ledger key constant; no path asks a contract.
- Ruled out: gas: the 3,000 is a literal below 3,200, and its failure is not caught as an error: it reads as a bad proof, which refunds every bet.
- Ruled out: path-closed: bets are off (limits 0), but the owner is a live EOA (nonce 228) that can raise the limits, so the path is not closed for good; an Oraclize sender nobody can list may still answer.
- Ruled out: upgrade: the EIP-1967 slot is empty and upgradeTo is absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
