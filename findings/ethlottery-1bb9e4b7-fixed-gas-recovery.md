---
id: ethlottery-1bb9e4b7-fixed-gas-recovery
format: 2
title: 'EthLottery: only Provable''s sender could warm its 3,000-gas check'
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
  address: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  name: EthLottery
  code: verified
  code_url: https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code
  copies: 1
  upgradeable: 'no'
  admin: '0x15535be9d9f7dfe419630794b0fc62eb6a1d452d'
value:
  usd: 42
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
unfixed: third-party
action: 'Tell players not to bet: a draw pays only if Provable answers again and warms the signer; the code cannot change.'
evidence_level: source
checks:
- id: gas
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 983
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 1192
  has: require(msg.sender == oraclize_cbAddress());
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: ver
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 814
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 1190
  has: function __callback(bytes32 queryId, string result, bytes proof) public {
  says: the oracle callback runs the draw
  for:
  - what
- id: revert
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 1193
  has: require(oraclize_randomDS_proofVerify__returnCode(queryId, result, proof) == 0);
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: prize
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 1211
  has: pendingWithdrawals[winner] +=
  says: the prize is credited only in the callback
  for:
  - what
- id: withdraw
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 1056
  has: uint amount = pendingWithdrawals[msg.sender];
  says: withdraw pays only credited amounts
  for:
  - evidence-2
- id: lottery
  call: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  fn: getLotteryDetails(uint16)(uint8,uint256,uint16,uint16,address,address,uint16[],address[])
  args:
  - 1
  is:
  - 8
  - '5000000000000000'
  - 100
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - - 16
    - 41
    - 99
    - 95
    - 47
  - - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
    - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
    - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
    - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
    - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
  says: 'lottery 1: 5 of 100 tickets sold at 0.005 ETH, all to 0x8ddc...4b25, no winner'
  for:
  - what
  - whose
- id: oldowner
  call: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  fn: owner()(address)
  is: '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
  at: 25869459
  says: the ticket buyer was the contract's owner until block 25,869,460
  for:
  - whose
- id: handover
  tx: '0xe6bc9776b7909d6e615f90b3a80ea58ca5442664ddb053da4ecb8987b9dc7ad8'
  to: '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
  ok: true
  says: the old owner's account called changeOwner to hand the contract to 0x1553...452d
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  is: '23000000000000000'
  says: the contract holds 0.023 ETH
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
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
- who: r-1bb9e4b7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: the study lead (2026-12-01): the card now also says Provable''s two known callback senders are silent since
    early 2022 (REFUTER.md rule), backed by the sender nonce checks; nothing else changed. CRITICAL PQ-14 kept.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: call(3000,1,...) at EthLottery.sol:983; __callback requires oraclize_cbAddress (:1192) and reverts on a failed proof (:1193); ticket holder 0x8ddc is neither sender nor signer"
  claims: "f2936e2dc4d04d360d2694e6d0b7dab89b1544445628e82e0a79dcec783f1f4e"
related: []
---

## What happens

EthLottery's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and lottery 1's 0.023 ETH stays. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code) reverts on a failed proof; withdraw pays only credited amounts.

## Reviewer notes

### Mechanism

purchaseTicket takes the ticket price (line 1140) and credits the owner's cut to pendingWithdrawals (line 1159). finalizeLottery, open to anyone once every ticket is sold (line 1170), asks Oraclize for a random number. __callback (line 1190) requires the Oraclize sender and requires oraclize_randomDS_proofVerify__returnCode to return 0 (line 1193); only then does it set the winner and credit the prize to pendingWithdrawals (line 1211). The proof check recovers the Ledger proof's signatures through verifySig (line 814 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 983, a constant 3,000 gas. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, every __callback reverts. withdraw (line 1056) pays only pendingWithdrawals. At block 26,438,999 lottery 1 has 5 of 100 tickets sold at 0.005 ETH and no winner; the contract holds 0.023 ETH, the owner's 8% cut already withdrawn. All five tickets belong to 0x8ddc...4b25, which was the contract's owner until it handed ownership to 0x1553...452d at block 25,869,460, so the money held is the operator's own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner path out: changeOwner only moves ownership, initLottery needs a winner for the current lottery (line 1102), and withdraw pays pendingWithdrawals, where the owner's is 0.
- Ruled out: an update path for the gas: the contract is no proxy, and the gas is a literal in safer_ecrecover.
- Ruled out: the fixed Ledger key: it is checked through the same fixed-gas call (line 851), so it adds nothing beside this card.
- Ruled out: The draw path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
