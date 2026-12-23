---
id: eosbetdice-b533ff57-fixed-gas-recovery
format: 2
title: EOSBet dice bets can never settle once EIP-8151 raises the recovery cost
status: confirmed
severity: CRITICAL
justification: Its bet-settling signature check has fixed gas that fails under EIP-8151, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  name: EOSBetDice
  code: verified
  code_url: https://etherscan.io/address/0xb533ff572f5e33d04d02b149e7dcfe980e424c63#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the dice game paused for good and point players elsewhere; its 3,000-gas signature check cannot be
  changed.
evidence_level: source
checks:
- id: gas
  source: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  file: EOSBetDice.sol
  line: 965
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover calls precompile 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gas-bytes
  bytecode: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  file: EOSBetDice.sol
  lines:
  - 803
  - 808
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: verifySig accepts a signature only if the recovered address matches the expected public key
  for:
  - justification
  - what
- id: main-sig
  source: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  file: EOSBetDice.sol
  line: 910
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;
  says: every proof check recovers the session key's signature
  for:
  - what
- id: return-code
  source: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  file: EOSBetDice.sol
  line: 861
  has: if (proofVerified == false) return 2;
  says: a failed proof gives a non-zero return code
  for:
  - what
- id: callback-branch
  source: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  file: EOSBetDice.sol
  line: 1734
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0){
  says: 'the callback branches on the proof check: failure refunds, success rolls and pays'
  for:
  - evidence-1
  - what
- id: refund-transfer
  source: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  file: EOSBetDice.sol
  lines:
  - 1736
  - 1747
  has: data.player.transfer(data.etherReceived);
  says: on a failed proof, with refunds on, the player gets the stake back
  for:
  - evidence-1
  - what
  - whose
- id: refunds-on
  call: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  fn: REFUNDSACTIVE()(bool)
  is: true
  says: refunds are on at the block
  for:
  - what
- id: paused
  call: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  fn: GAMEPAUSED()(bool)
  is: true
  says: the game is paused at the block
  for:
  - action
  - evidence-2
  - what
- id: setpause
  source: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  file: EOSBetDice.sol
  lines:
  - 1605
  - 1609
  has: require(msg.sender == OWNER);
  says: the owner can pause or resume the game
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  fn: OWNER()(address)
  is: '0xab58d311c31231444224cae5b2f335b061817d7f'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xab58d311c31231444224cae5b2f335b061817d7f'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xab58d311c31231444224cae5b2f335b061817d7f'
  min: 185
  says: the owner key has sent transactions
  for:
  - action
  - evidence-2
- id: no-proxy
  storage: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0xb533ff572f5e33d04d02b149e7dcfe980e424c63'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: oz1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: an Oraclize callback sender's count in 2021
  for:
  - what
- id: oz1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: it has sent nothing since'
  for:
  - what
- id: oz2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the other sender's count in August 2021
  for:
  - what
- id: oz2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oz2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: nothing sent since January 2022'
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
- who: r-b533ff57, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EOSBetDice (verified): safer_ecrecover (line 965) gives the Oraclize proof''s recovery a fixed
    3,000 gas inside __callback, and the result decides roll or refund; no upgrade or gas setter. Re-rated MEDIUM
    to CRITICAL, PQ-14. Nothing locked (0 ETH, no liabilities, refunds on). Paused but reopenable by the live owner;
    the connector''s admin can register a sender. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EOSBetDice (verified): safer_ecrecover (line 965) gives the Oraclize proof's recovery a fixed 3,000 gas inside __callback, and the result decides roll or refund; no upgrade or gas setter. Re-rated ..."
  claims: "4475414900df3da7450b2ad1a998dcb51d411e713a4f58743b065b0e4e0be18e"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: on a failed proof, with refunds on, the player gets the stake back, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "c38118606e3ee8ecdba73a5a0cff1eb5384e96884f112c1dd10254c25315c51c"
related: []
---

## What happens

The dice game settles a bet only if the Oraclize random number carries a valid signature, checked with a fixed 3,000 gas. Under EIP-8151 that check always fails, so each bet is refunded and none settles. The owner has paused it; the oracle's known senders have sent nothing since January 2022.

## Evidence

- [The verified code](https://etherscan.io/address/0xb533ff572f5e33d04d02b149e7dcfe980e424c63#code) calls the signature precompile with 3,000 gas; when the proof fails, the callback refunds the bet instead of rolling.
- [The contract](https://etherscan.io/address/0xb533ff572f5e33d04d02b149e7dcfe980e424c63#code) is paused, its owner can resume it, and it is not a proxy and has no upgrade function.

## Reviewer notes

### Mechanism

play (lines 1679-1717) takes a bet, asks Oraclize for 30 random bytes with a Ledger proof, and stores the stake in LIABILITIES. __callback (from line 1724) runs oraclize_randomDS_proofVerify__returnCode (lines 856-864), which calls proofVerify__main; step 5 (line 910) always runs verifySig on sig1, and the session key check (steps 6 and 7) runs verifySig too when the key is new. verifySig (lines 783-809) calls safer_ecrecover with v=27 and v=28 and compares the result with the hash of the expected public key. safer_ecrecover (line 965) calls precompile 1 with a constant 3,000 gas (deployed code: PUSH1 0x01 PUSH2 0x0bb8 CALL). Under EIP-8151 a successful recovery costs at least 3,200, so the call fails, its success flag is ignored and the output word still holds the input hash, which never equals the expected signer. The proof check returns 2, and __callback takes the failure branch (lines 1734-1751): with REFUNDSACTIVE on it refunds the stake and logs LedgerProofFailed; no bet ever reaches the roll and payout branch (payEtherToWinner, line 1825). The bankroll at 0x06adba5a... (about 2.95 ETH, DICE() is this address) backs the payouts. The game is paused (GAMEPAUSED true); the owner, an EOA with nonce 185, can call setGamePaused(false) at any time, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The recovery runs at this address: safer_ecrecover is internal code of this contract, called from __callback; the deployed code holds the 3,000-gas call.
- Ruled out: The result gates the outcome: a failed proof check sends __callback to the refund branch, a passing one to the roll and payout; the failed call is not handled, its output buffer is read as the signer.
- Ruled out: Another path that settles a bet with full gas: none. refund (lines 1653-1675) only returns the stake after the query times out; no other function rolls the dice.
- Ruled out: An update path: no EIP-1967 implementation, no upgradeTo, no DELEGATECALL, and no setter for the gas amount; the owner's settings change only bets, fees, timeouts, pause and refunds.
- Ruled out: Funds at stake here: the address holds 0 ETH and LIABILITIES is 0 at the block, so nothing is locked today; the stakes of future bets would be refunded while refunds are on.
- Ruled out: A fault usable today: a failed recovery leaves the input hash as the signer, which cannot match a public key hash, so nothing passes that should not.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the refund path's own source line (task #2225).
