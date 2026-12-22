---
id: contract-736d9b6a-fixed-gas-recovery
format: 2
title: 'This EthereumPot copy: only Provable''s sender could warm its 3,000-gas check'
status: confirmed
severity: CRITICAL
justification: Only Provable's callback sender could warm the signer for the fixed 3,000 gas; the players who lose cannot.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  code: bytecode
  code_url: https://etherscan.io/address/0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfd97b6d9977cb009cdf95fac9dd4878b53233b94'
value:
  usd: 39
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Warn players not to join a reopened pot: its draw pays only if Provable warms the signer; Kill no longer removes
  the code.'
evidence_level: bytecode
checks:
- id: bc-gas
  bytecode: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  line: 1080
  has: if(msg.sender != oraclize_cbAddress()) throw;
  says: in the verified twin only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: cb
  selector: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Oraclize proof callback
  for:
  - what
- id: kill-sel
  selector: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  fn: Kill()
  says: the contract has EthereumPot's owner-only Kill
  for:
  - action
  - justification
  - whose
- id: wb-sel
  selector: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  fn: withdrawBalance()
  says: players withdraw credited winnings with withdrawBalance
  for:
  - notes
- id: rw-open
  call: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  data: '0xfebdb9b8'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'rewardWinner succeeds from a plain address at the block: anyone can reopen the empty pot'
  for:
  - action
  - evidence-2
  - what
- id: join-now
  call: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  data: '0x11daca81'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: 'joinPot reverts at the block: the 2017 round has ended'
  for:
  - what
- id: locked
  call: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  fn: locked()(bool)
  is: false
  says: no draw is pending
  for:
  - evidence-2
  - what
- id: potsize
  call: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  fn: potSize()(uint256)
  is: 0
  says: no tickets are in the pot
  for:
  - evidence-2
  - what
- id: endtime
  call: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  fn: endTime()(uint256)
  is: 1497172961
  says: the last round ended in June 2017
  for:
  - what
- id: owner
  call: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  fn: owner()(address)
  is: '0xfd97b6d9977cb009cdf95fac9dd4878b53233b94'
  says: the owner is 0xfd97...3b94
  for:
  - action
- id: ownercode
  code: '0xfd97b6d9977cb009cdf95fac9dd4878b53233b94'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: owner-cred
  call: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  fn: balances(address)(uint256)
  args:
  - '0xfd97b6d9977cb009cdf95fac9dd4878b53233b94'
  is: '599999999992000'
  says: the owner's fee credit is 0.0006 ETH
  for:
  - whose
- id: w3
  call: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  fn: balances(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000003'
  is: '29399999999608000'
  says: the last winner credit, 0.0294 ETH, sits at address 0x3, a precompile that sends no transactions
  for:
  - whose
- id: twin-gas
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  line: 973
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: 'the verified EthereumPot at 0xeda2 shows what this byte sequence is: safer_ecrecover''s fixed 3,000-gas
    call'
  for:
  - evidence-1
  - what
- id: twin-throw
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  line: 861
  has: if (proofVerified == false) throw;
  says: in the verified twin a failed proof reverts the callback
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  is: '21811236187340800'
  says: the contract holds 0.0218 ETH
  for:
  - whose
- id: noproxy
  storage: '0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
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
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-736d9b6a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified EthereumPot twin: its runtime matches 0xeda2b1cc opcode for opcode except a 16-byte
    retry-wait check, and a failed proof reverts in its own bytes (0x997); fixed 3,000-gas recovery, no update path.
    Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x1513: CALL(3000, 0x01) in safer_ecrecover; the SELFDESTRUCT is the owner's Kill the card names; node checks hold"
  claims: "5efa8626e9cd1229ab0fe0af41f4ecb6a95d5ab083725599e2589fedf622a89b"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cb-sender in the verified twin limits the draw to Provable's sender while a reopened pot's players lose; the fixed justification and Mechanism now condition failure on a cold signer"
  claims: "91eb0bde5b475394ca89d00aceefbef230275f0050ce21647590e5bb1e1f109c"
related: []
---

## What happens

This EthereumPot copy's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and a reopened pot's stakes stay. Provable's known senders are silent since early 2022.

## Evidence

- [Runtime code](https://etherscan.io/address/0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0#code) calls the precompile with a constant 3,000 gas, as safer_ecrecover does in the verified twin.
- [rewardWinner](https://etherscan.io/address/0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0#code) runs from any address at the block, reopening the empty pot.

## Reviewer notes

### Mechanism

The runtime code is the verified EthereumPot at 0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d with one 16-byte sequence removed (DUP1 PUSH2 JUMPI POP SLOAD SLOAD ADD TIMESTAMP LT: the 'now < endTime + potTime' retry wait in rewardWinner) and the jump offsets shifted by it; everything else, including safer_ecrecover's call(3000, 1, ...) (bytes 6001610bb8f1), matches byte for byte. So __callback runs the proof modifier, which throws when verifySig fails; under the amended EIP-8151 the fixed 3,000-gas recovery fails while the signer is cold, so every draw reverts unless Provable's sender warms the signer. At block 26,438,999 the pot is empty (potSize 0, locked false, endTime June 2017); joinPot reverts, but rewardWinner from any address reopens a 300-second round. A new round with two players makes rewardWinner set locked and ask Oraclize; with the callback reverting, locked stays true and the stakes stay until the owner's Kill sends the whole balance to the owner (since EIP-6780 the code stays). Held now: the owner's 0.0006 ETH fee credit and a 0.0294 ETH winner credit recorded for address 0x3, a precompile that cannot withdraw; only Kill moves it, to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 slot is empty and the verified twin has no upgrade function; the owner can only Kill.
- Ruled out: the fixed Ledger key: it is checked through the same fixed-gas call, so this card covers it.
- Ruled out: The draw path is dormant, not closed for good: anyone can reopen the pot and the connector's admin can register a callback sender again.
- Ruled out: The verified twin 0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d (owner 0x14ce...58df) has its own card.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
