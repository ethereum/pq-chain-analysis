---
id: etherspin-6de3cc59-fixed-gas-recovery
format: 2
title: 'EtherSpin: only Provable''s sender could warm its 3,000-gas check'
status: confirmed
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  name: EtherSpin
  code: verified
  code_url: https://etherscan.io/address/0x6de3cc59152e19f108378984f45e20a34c9f6338#code
  copies: 1
  upgradeable: 'no'
  admin: '0x004ce63f3edcd6087665f7bf2ff9f64ff90ae47c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: Stop new bets before EIP-8151 activates by setting maxBet below minBet with ownerSetLimits.
evidence_level: source
checks:
- id: gas-src
  source: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  file: EtherSpin.sol
  line: 974
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  file: EtherSpin.sol
  line: 1101
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: gas-bc
  bytecode: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: verify
  source: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  file: EtherSpin.sol
  line: 812
  has: if (address(sha3(pubkey)) == signer) return true;
  says: the proof holds only when the recovered address matches the session key
  for:
  - what
- id: cb
  source: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  file: EtherSpin.sol
  line: 1138
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0 || _proof.length == 0) {
  says: 'a failed proof takes the empty branch: no payout'
  for:
  - evidence-1
  - what
  - whose
- id: no-proxy
  storage: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation slot
  for:
  - justification
- id: no-upgrade
  selector: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: limits
  source: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  file: EtherSpin.sol
  lines:
  - 1172
  - 1176
  has: function ownerSetLimits(uint min, uint max) public onlyOwner {
  says: the owner sets minBet and maxBet with no constraint
  for:
  - action
- id: roll-limits
  source: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  file: EtherSpin.sol
  line: 1115
  has: if (msg.value > maxBet || msg.value < minBet) throw;
  says: a bet outside the limits reverts
  for:
  - action
- id: owner
  call: '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  fn: owner()(address)
  is: '0x004ce63f3edcd6087665f7bf2ff9f64ff90ae47c'
  says: the owner at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x004ce63f3edcd6087665f7bf2ff9f64ff90ae47c'
  is: 8
  says: the owner is an account that has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6de3cc59152e19f108378984f45e20a34c9f6338'
  is: 0
  says: the game holds no ETH
  for:
  - what
- id: n1
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: oracle sender nonce at block 12,000,000
  for:
  - what
- id: n2
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n3
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: oracle sender nonce at block 13,000,000
  for:
  - what
- id: n4
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: nonce in January 2022
  for:
  - what
- id: n5
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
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
- who: r-6de3cc59, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EtherSpin (verified): the proof check gives the recovery a constant 3,000 gas (line 974, also
    in the deployed code); under EIP-8151 every proof fails and __callback deletes the bet without paying; no owner
    function changes the gas or the verifier or settles a bet without the proof, no proxy or upgrade: re-rated from
    MEDIUM to CRITICAL PQ-14. Holds 0 ETH, 4 bets settled; the action (ownerSetLimits with maxBet below minBet)
    stops new bets, and the owner is live. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover calls 0x01 with constant 3000 gas (EtherSpin.sol:974, bytecode 6001610bb8f1); a failed proof takes the empty branch at :1138 and the bet is deleted"
  claims: "f13a8be30e795cda2b1ac0b4cee2ae93ce9c04b3aad16f610052fa4520febcd8"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a failed proof takes the empty branch: no payout, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "9b3bbf1f34b453a1568fa7c37532d7ef3b9e8a4921911e52abed2a06f6a1ed6f"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: call(3000,1,...) at EtherSpin.sol:974 and bytecode 6001610bb8f1; only oraclize_cbAddress may call __callback (:1101), so the losing player cannot warm the signer; failed proof pays nothing (:1138)"
  claims: "674c7de9e1235cdd3533bf0a201ac3512170c053ea2630bde94029fb4da21df1"
related: []
---

## What happens

EtherSpin's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and every bet is kept unpaid. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x6de3cc59152e19f108378984f45e20a34c9f6338#code) calls the recovery with 3,000 gas; a failed recovery fails the proof, and [__callback](https://etherscan.io/address/0x6de3cc59152e19f108378984f45e20a34c9f6338#code) then pays nothing and deletes the bet.

## Reviewer notes

### Mechanism

roll()/rollLo()/fallback take a bet and ask Oraclize for a Ledger-proved random number (proofType_Ledger set in the constructor, line 1107). __callback (line 1135, onlyOraclize) runs oraclize_randomDS_proofVerify__returnCode; verifySig (lines 791-817) recovers the session key with safer_ecrecover, which calls 0x01 with a constant 3,000 gas (line 974; bytecode 6001610bb8f1) and ignores the success flag. Under the amended EIP-8151, unless the callback's sender warms the signer, the call runs out of gas, the output buffer does not hold the signer, the address compare (line 812) fails, the proof is rejected, and the callback's empty branch (line 1138) is taken: no payout, the bet records are deleted, the stake stays in the house balance. No setter changes the proof type, the gas or the verifier; the address is not a proxy. The owner (an EOA with nonce 8) can move ETH (ownerTransferEther), self-destruct (only sends the balance after Cancun) and set bet limits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no EIP-1967 implementation slot, no upgradeTo, and no setter for the proof type or the recovery gas.
- Ruled out: a path that settles without the proof: the callback pays only in the branch where the proof verifies (line 1138).
- Ruled out: closed for good: roll() is open to anyone within minBet 0.1 ETH and maxBet 2 ETH, and the owner key is live (nonce 8); the oracle's silence is stated beside the code fault.
- Ruled out: value: the address holds 0 ETH at the block; nothing is pooled today.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the source line where a failed proof leaves the player's bet with the house (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
