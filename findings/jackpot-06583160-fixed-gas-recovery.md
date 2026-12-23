---
id: jackpot-06583160-fixed-gas-recovery
format: 2
title: Jackpot players wait on Oraclize warming its proof signers
status: confirmed
severity: CRITICAL
justification: The proof check has 3,000 gas; only Oraclize sends the callback, so players cannot warm the proof
  signers.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06583160e024426d8560832f0883396726e40f29'
  name: Jackpot
  code: verified
  code_url: https://etherscan.io/address/0x06583160e024426d8560832f0883396726e40f29#code
  copies: 2
  family: f5c28441f86a048ab5477d29dfd9fb43
  upgradeable: 'no'
  admin: '0x2dc412d76a07d04fd52202f389f41231f1c60e94'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Stop taking entries and tell players not to send ETH; only Oraclize can settle a round, and this code cannot
  change.
evidence_level: source
checks:
- id: gas-src
  source: '0x06583160e024426d8560832f0883396726e40f29'
  file: Jackpot.sol
  line: 1178
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gas-code
  bytecode: '0x06583160e024426d8560832f0883396726e40f29'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x06583160e024426d8560832f0883396726e40f29'
  file: Jackpot.sol
  line: 1017
  has: return (address(sha3(pubkey)) == signer);
  says: verifySig accepts only when the recovered address matches the expected key
  for:
  - what
- id: cb-proof
  source: '0x06583160e024426d8560832f0883396726e40f29'
  file: Jackpot.sol
  line: 1333
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: the callback does nothing when the proof check fails
  for:
  - evidence-2
  - what
- id: cb-sender
  source: '0x06583160e024426d8560832f0883396726e40f29'
  file: Jackpot.sol
  line: 1331
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only Oraclize's callback address may deliver the random-number proof
  for:
  - evidence-2
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - justification
  - what
- id: pay
  source: '0x06583160e024426d8560832f0883396726e40f29'
  file: Jackpot.sol
  line: 1375
  has: if (!winner.send(balance - balance/10)) throw;
  says: the winner is paid from the contract's balance in the callback's success branch
  for:
  - action
  - evidence-2
  - what
  - whose
- id: fallback
  source: '0x06583160e024426d8560832f0883396726e40f29'
  file: Jackpot.sol
  lines:
  - 1404
  - 1406
  has: require(weiAmount >= 1e16);
  says: players buy tickets by sending at least 0.01 ETH
  for:
  - action
  - what
  - whose
- id: no-proxy
  storage: '0x06583160e024426d8560832f0883396726e40f29'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x06583160e024426d8560832f0883396726e40f29'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06583160e024426d8560832f0883396726e40f29'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: last-index
  call: '0x06583160e024426d8560832f0883396726e40f29'
  fn: lastIndex()(uint256)
  is: '0'
  says: no round is in progress
  for:
  - what
- id: oraclize-1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce at block 12,000,000
  for:
  - what
- id: oraclize-1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'unchanged at the block: it has sent nothing since'
  for:
  - what
- id: oraclize-2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: Oraclize sender nonce at block 13,000,000
  for:
  - what
- id: oraclize-2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: nonce at block 14,000,000 (January 2022)
  for:
  - what
- id: oraclize-2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'unchanged at the block: nothing sent since January 2022'
  for:
  - what
- id: r-fee-src
  source: '0x06583160e024426d8560832f0883396726e40f29'
  file: Jackpot.sol
  line: 606
  has: return oraclize.queryN_withGasLimit.value(price)(0, datasource, args, gaslimit);
  says: the random query pays the oracle's price from the contract's balance
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-06583160, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''the contract has no other way to send ETH out'' is false; once 10 players are in,
    each entry pays an Oraclize query fee from the contract''s balance (about 0.06 ETH at the block); the card should
    say there is no refund or withdrawal and ETH leaves only as the payout or as oracle fees (the card was edited
    after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Jackpot (verified): its Oraclize proof check calls ecrecover through safer_ecrecover with a constant
    3,000 gas (line 1178, bytecode 60006001610bb8f1), so under EIP-8151 every proof fails and the pot is never paid.
    No proxy or upgrade path: PQ-14 CRITICAL by the fixed-gas rule (re-rated from MEDIUM), funds-locked for players
    who enter after activation. Holds 0 ETH, no round open, and Oraclize''s known senders are silent since January
    2022 (and no longer registered on the connector, which can still add senders). Correction from the refuter:
    evidence-2 no longer says the contract has no other way to send ETH out; oracle query fees also leave its balance
    (line 606).'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All checks ok: safer_ecrecover calls 0x01 with literal 3000 gas (line 1178, bytecode 60006001610bb8f1); payout only in proof-success branch; no withdraw or upgrade path."
  claims: "25e785b95b82b585a9b4ff6edafdbbe1ab1d99c882624d55d7f5c79d0db8094b"
- who: "skylenet:T-01a28f1f-5ee4-7631-b36d-88218a0622ec, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only Oraclize's callback address delivers the proof (Jackpot.sol:1331) and the fixed 3,000-gas recovery fails cold, so the players who lose cannot warm the signers; checks re-ran at the block."
  claims: "3a54aee2049a57fa71a781480361ee96e458f17b9e58d88a5f681a1a18e8efb2"
related: []
---

## What happens

Players buy tickets; the pot is paid only if Oraclize's proof verifies in its callback. The check has 3,000 gas, enough warm but not 5,900 cold, and only Oraclize's callback address sends it, so players cannot warm the signers. It holds nothing now.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x06583160e024426d8560832f0883396726e40f29#code) calls the signature precompile with a constant 3,000 gas; the deployed code does the same.
- [__callback](https://etherscan.io/address/0x06583160e024426d8560832f0883396726e40f29#code) pays the pot only when the proof verifies; only Oraclize's callback address may call it, and there is no refund or withdrawal.

## Reviewer notes

### Mechanism

The fallback (lines 1404-1436) takes at least 0.01 ETH, records tickets and, once ten players have joined, calls oraclize_newRandomDSQuery. __callback (1329-1381) requires msg.sender to be the Oraclize callback address (line 1331), then runs oraclize_randomDS_proofVerify__returnCode; only when it returns 0 does it pick a winner and send 10% to the owner and the rest to the winner. The proof check calls verifySig (993-1019) for the session key, the app key and the Ledger key; verifySig recovers with safer_ecrecover, which does call(3000, 1, ...) (line 1178; bytecode 60006001610bb8f1). Under the amended text a recovery costs 3,000 gas warm and 5,900 cold, so the fixed call succeeds only when the callback's sender has warmed the signer. Only Oraclize's callback address sends that transaction, and the players who lose the pot cannot warm its signers. Left cold, the call fails, the output buffer still holds the input hash, the compared address never matches, and the proof returns 2; the callback then does nothing, so the pot is never paid. Jackpot's own functions are the fallback, __callback, getPlayers, getTickets and Ownable's transferOwnership: none moves ETH or changes the gas. At block 26,438,999 lastIndex and lastTicketNumber are 0 and the balance is 0; the owner 0x2dc4...0e94 is an account with nonce 45.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an upgrade or proxy: the EIP-1967 slot is empty, no upgradeTo selector, and the source has no delegatecall or selfdestruct.
- Ruled out: an owner exit: Ownable gives the owner only transferOwnership; there is no withdraw.
- Ruled out: a handled failure: verifySig ignores the call's success flag and compares the stale buffer, so the proof fails instead of reverting; funds stay in the contract.
- Ruled out: a round in progress: lastIndex and lastTicketNumber are 0 and the balance is 0 at the block, so nothing is locked today.
- Ruled out: the amended text covering it: only Oraclize's callback address sends the paying transaction, and the players who lose cannot warm its signers (cb-sender).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: re-read for the amended EIP-8151; only Oraclize's callback address can warm the proof signers, not the players who lose.
