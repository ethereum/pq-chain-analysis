---
id: etherflip-3023d5ee-fixed-gas-recovery
format: 2
title: EtherFlip coin flips can never resolve once EIP-8151 raises the recovery cost
status: confirmed
severity: CRITICAL
justification: Its randomness proof check gives the signature check a fixed 3,000 gas, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  name: EtherFlip
  code: verified
  code_url: https://etherscan.io/address/0x3023d5ee05ebee74b61f940433b7783eac1f221e#code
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
action: Keep bets closed and retire EtherFlip before EIP-8151 activates; its proof check cannot be changed.
evidence_level: source
checks:
- id: fixed-gas
  source: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  file: EtherFlip.sol
  line: 985
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the call to the recovery precompile gets a literal 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-bytes
  bytecode: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  file: EtherFlip.sol
  lines:
  - 814
  - 818
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a signature passes only if the recovered address equals the expected key's address
  for:
  - what
- id: branch
  source: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  file: EtherFlip.sol
  line: 1141
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: the callback plays the flip only when the proof check passes
  for:
  - evidence-1
  - what
- id: refund
  source: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  file: EtherFlip.sol
  line: 1144
  has: playerAddress[_queryId].transfer(amount);
  says: a failed proof sends the bet back to the player
  for:
  - evidence-1
  - what
  - whose
- id: bet-gate
  source: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  file: EtherFlip.sol
  line: 1128
  has: if (msg.value > maxBet || msg.value < minBet) throw;
  says: a bet must lie between minBet and maxBet
  for:
  - action
- id: bounds
  source: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  file: EtherFlip.sol
  lines:
  - 1187
  - 1189
  has: function updateMaxMinComparables(uint updatedMaxBet, uint updatedMinBet, uint updatedBaseComparable, uint
    updatedMDTComparable) ownerAction {
  says: the owner sets the bet limits
  for:
  - action
- id: max
  call: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  fn: maxBet()(uint256)
  is: 10
  says: the largest bet is 10 wei
  for:
  - what
- id: min
  call: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  fn: minBet()(uint256)
  is: 10
  says: the smallest bet is 10 wei
  for:
  - what
- id: owner
  call: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  fn: owner()(address)
  is: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  says: the owner at the block
  for:
  - action
- id: owner-live
  nonce: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: 228
  says: the owner is an account that has sent 228 transactions
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: no-proxy
  storage: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x3023d5ee05ebee74b61f940433b7783eac1f221e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: orc1-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: an Oraclize callback sender's count at block 12,000,000
  for:
  - what
- id: orc1-b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: it has sent nothing since'
  for:
  - what
- id: orc2-a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the other callback sender's count in August 2021
  for:
  - what
- id: orc2-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: orc2-c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: it has sent nothing since January 2022'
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
- who: r-3023d5ee, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EtherFlip (verified): its own code gives the Oraclize proof''s recovery a fixed 3,000 gas (line
    985, bytes 60006001610bb8f1), and the result decides whether a bet is played or refunded (lines 1141-1146);
    not upgradeable. Re-rated MEDIUM to CRITICAL, PQ-14 (a gas amount fixed in code with no update path). Impact
    liveness (bets are refunded). Dormant, not closed: the live owner can reopen bets and the connector can register
    a sender. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EtherFlip (verified): its own code gives the Oraclize proof's recovery a fixed 3,000 gas (line 985, bytes 60006001610bb8f1), and the result decides whether a bet is played or refunded (lines 1141-1..."
  claims: "339587b201e7ab2b040bbcbd13169bf8e706db22d8d364e20986f2475430307e"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a failed proof sends the bet back to the player, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "79d7443262461a83bb23fad51019de4c88eb4588ee3d4fee4ca5eb41f531ba0b"
related: []
---

## What happens

EtherFlip pays a coin flip only if the oracle's randomness proof passes its signature checks; else it refunds. Those checks get a fixed 3,000 gas, so under EIP-8151 every proof fails and no flip resolves. Bets are set to 10 wei, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x3023d5ee05ebee74b61f940433b7783eac1f221e#code) calls the recovery with 3,000 gas; a failed proof sends the bet back instead of playing it.

## Reviewer notes

### Mechanism

The fallback function takes a bet between minBet and maxBet and asks Oraclize for Ledger-proved randomness (lines 1126-1136). __callback (lines 1139-1185) runs oraclize_randomDS_proofVerify__returnCode; a non-zero code refunds the bet (lines 1141-1146), zero plays the flip. The proof check (lines 887-934) always runs verifySig on sig1 (step 5), and on a new session key also on the attestation and Ledger signatures. verifySig (lines 794-820) calls safer_ecrecover with v 27 and 28 and compares the result with the hash of the expected public key. safer_ecrecover (lines 965-994) calls address 1 with a literal 3,000 gas (runtime bytecode 60006001610bb8f1). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, the call fails, the output buffer keeps the input hash, the comparison fails, and every proof returns code 2: every bet is refunded and no flip resolves. No proxy slot, no upgrade or delegatecall: the verification cannot change. The owner (an EOA with nonce 228) can only change bet limits, payouts and the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the 3,000-gas call is in this address's runtime code (bytecode 60006001610bb8f1), not only in creation code.
- Ruled out: the result gates the payout: the proof verdict picks between refund and play (lines 1141-1146); a proof cannot pass with a failed recovery because step 5 always runs verifySig (lines 924-927).
- Ruled out: path closed for good: not shown; bets are limited to 10 wei but the owner, a live EOA, can raise the limits with updateMaxMinComparables.
- Ruled out: funds locked or lost: a failed proof refunds the bet in full, and the contract holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the refund path's own source line (task #2225).
