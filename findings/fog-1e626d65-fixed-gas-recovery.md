---
id: fog-1e626d65-fixed-gas-recovery
format: 2
title: 'Fog: only Provable''s sender could warm its 3,000-gas check'
status: candidate
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  name: Fog
  code: verified
  code_url: https://etherscan.io/address/0x1e626d65205e15daace5fdb5b4c1eb914a25ac37#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3adc67ed4c3fe20f100d8fdce2bd5b4c69c89f27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: 'Return any stake move() takes after EIP-8151 with drain(value): unless Provable warms the signer, Fog keeps it.'
evidence_level: source
checks:
- id: notproxy
  code: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  is: contract
  says: the address runs its own code, not a proxy
  for:
  - justification
- id: myconn
  storage: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector is 0x3dbd...fcf6
  for:
  - what
- id: netname
  storage: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  slot: '0x2'
  is: '0x6574685f6d61696e6e6574000000000000000000000000000000000000000016'
  says: the network name the proof is checked against is eth_mainnet, so a proof can pass today
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: cbtx
  tx: '0x4f8aa59a2cefdb8b8e928eb7ce6465388c0ac10e9e133380c3ce9937f85e6886'
  to: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  ok: true
  says: Provable's sender 0x0000...6297 answered a query here at block 6,379,061 (September 2018) and the callback
    succeeded
  for:
  - evidence-2
  - what
- id: cbthen
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  at: 6379060
  says: that sender was registered then
  for:
  - evidence-2
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: '0x0000000000000000000000000000000000000000'
  says: that sender is not a registered callback address at the block
  for:
  - what
- id: n0
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62156
  says: that sender's transaction count at block 12,000,000
  at: 12000000
  for:
  - what
- id: n1
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62191
  says: that sender's transaction count at block 13,000,000
  at: 13000000
  for:
  - what
- id: n2
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62191
  says: that sender's transaction count at the block, unchanged
  for:
  - what
- id: gascall
  bytecode: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  has: 60006001610bb8f1
  says: the runtime code calls the ecrecover precompile with a constant 3,000 gas
  for:
  - justification
  - what
- id: src3000
  source: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  file: Fog.sol
  line: 1116
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the precompile 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cbgate
  source: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  file: Fog.sol
  line: 1211
  has: if (msg.sender != oraclize_cbAddress()) revert();
  says: only the connector's registered callback sender can answer
  for:
  - justification
  - notes
  - what
- id: srcfail
  source: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  file: Fog.sol
  lines:
  - 1213
  - 1215
  has: // the proof verification has failed
  says: a failed proof check ends the callback without paying the player
  for:
  - action
  - evidence-1
  - what
- id: pay
  source: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  file: Fog.sol
  lines:
  - 1216
  - 1234
  has: playerAddress.transfer(doubleValue);
  says: only a passed proof pays the player double or 80%
  for:
  - what
- id: movesrc
  source: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  file: Fog.sol
  lines:
  - 1193
  - 1204
  has: oraclize_newRandomDSQuery(delay, N, callbackGas);
  says: move() takes the stake and sends a Provable random query
  for:
  - action
  - what
- id: drainsrc
  source: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  file: Fog.sol
  lines:
  - 1239
  - 1242
  has: owner.transfer(value);
  says: drain(value) sends the owner any amount below the balance
  for:
  - action
- id: owner
  call: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  fn: owner()(address)
  is: '0x3adc67ed4c3fe20f100d8fdce2bd5b4c69c89f27'
  says: the owner is 0x3adc...9f27
  for:
  - action
- id: ownercode
  code: '0x3adc67ed4c3fe20f100d8fdce2bd5b4c69c89f27'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: ownernonce
  nonce: '0x3adc67ed4c3fe20f100d8fdce2bd5b4c69c89f27'
  is: 25
  says: the owner has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  is: '1'
  says: the contract holds 1 wei
  for:
  - notes
- id: fwdfee
  source: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  file: Fog.sol
  lines:
  - 333
  - 335
  has: oraclize.query_withGasLimit.value(price)(0, datasource, arg, gaslimit);
  says: the query forwards the fee from Fog's balance to the connector
  for:
  - what
- id: price
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: getPrice(string,uint256)(uint256)
  args:
  - random
  - 200000
  from: '0x1e626d65205e15daace5fdb5b4c1eb914a25ac37'
  is: '4042379346001950'
  says: Provable's fee for Fog's random query at the block
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1e626d65-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Fog (verified): the proof recovers with a fixed 3,000 gas (safer_ecrecover), no proxy or setter;
    a failed proof pays nothing, so after EIP-8151 Fog keeps each stake minus Provable''s fee (0.00404 ETH forwarded
    on each move()); answered by Provable''s fifth sender (dormant); drain() lets the owner take what is retained.
    Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The first refuter''s objection (the fee) was applied;
    a second round agreed.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: call(3000,1,...) at Fog.sol:1116; only cbAddress may answer (:1211); a failed proof pays nothing (:1213-1215); price now reads Provable's 0.00404 ETH fee, backing the notes"
  claims: "e5df03b0dab1415d41bdfff6699362b1bec2419310b3d4713cd467df726ffc75"
related: []
---

## What happens

Fog's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and Fog keeps each stake minus the fee. Provable's sender that answered it is silent since 2021.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x1e626d65205e15daace5fdb5b4c1eb914a25ac37#code) calls address 1 with 3,000 gas; __callback pays nothing when the proof fails.
- Provable answered a [bet](https://etherscan.io/tx/0x4f8aa59a2cefdb8b8e928eb7ce6465388c0ac10e9e133380c3ce9937f85e6886) from 0x0000...2a6297 in September 2018.

## Reviewer notes

### Mechanism

move() (lines 1193-1204) stores the player and stake and sends a Provable randomDS query through the connector named by the resolver (slot 1: 0x3dbd...fcf6). __callback (line 1209) requires the connector's cbAddress(), then runs oraclize_randomDS_proofVerify__returnCode; verifySig recovers the session key signature with safer_ecrecover, whose assembly gives address 1 a literal 3,000 gas (line 1116). Under the amended EIP-8151, unless the callback's sender warms the signer, that call runs out of gas, ret is false and addr is the hash left in memory, so verifySig returns false, the proof check returns 2, and the callback ends with only the comment 'the proof verification has failed' (lines 1213-1215): nothing is paid and the stake stays in the contract. Only the owner's drain moves ETH, and only below the balance. The network name in slot 2 is eth_mainnet, so a proof passes today. The answering sender 0x0000...2a6297 is unregistered and its nonce has not moved since block 13,000,000; the connector's admin (no code) can register a sender with addCbAddress, so the path is dormant, not closed for good. Balance at the block: 1 wei; storage shows the last player 0x76ec...a945 with a 0.01 ETH stake.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: not a proxy, no setter for the gas; transferOwnership and drain do not touch the recovery.
- Ruled out: Not-affected (proof can never pass): slot 2 holds eth_mainnet, not an empty name.
- Ruled out: Not-affected (path closed for good): the connector's admin can register a callback sender again, so the game is dormant.
- Ruled out: An owner withdrawal as a fix: drain moves ETH out but a bet still gets no payout; it stays CRITICAL.
- Ruled out: Fog keeping the whole stake: move() forwards Provable's fee (0.00404 ETH at the block for 200,000 callback gas) to the connector; only the rest stays.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### Questions

- Was the last bet (player 0x76ecae8bffca24d2bf7744aa4b2d242325cba945, 0.01 ETH in slots 6-7) answered? Reader: read Fog's Winner/Looser/CupCake logs after that player's move() transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
