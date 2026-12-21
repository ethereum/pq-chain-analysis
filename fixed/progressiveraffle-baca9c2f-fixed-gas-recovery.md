---
id: progressiveraffle-baca9c2f-fixed-gas-recovery
format: 2
title: ProgressiveRaffle's RandomDS draw fails under EIP-8151; the owner can use Qrng
status: confirmed
severity: LOW
justification: The 3,000 gas is fixed, but the live owner can select the Qrng source, which has no proof check (selected
  now).
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  name: ProgressiveRaffle
  code: verified
  code_url: https://etherscan.io/address/0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55#code
  copies: 1
  admin: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
value:
  usd: 190
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the Qrng source (updateRandomSource(0)) and never select RandomDS; a draw pays only if Provable answers
  again.
evidence_level: source
checks:
- id: gas
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 432
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 402
  has: if (address(keccak256(pubkey)) == signer) {
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: fail
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 859
  has: RandomProofFailed(queryId, gameId, now);
  says: a failed proof only emits an event and chooses no winner
  for:
  - what
- id: dsquery
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 930
  has: oraclizeData.oraclize_newRandomDSQuery(0, randomBytes, callbackGas);
  says: the RandomDS source sends a proof-carrying random query
  for:
  - what
- id: qrngquery
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 933
  has: oraclizeData.oraclize_query("URL","json(https://qrng.anu.edu.au/API/jsonI.php?length=1&type=hex16&size=32).data[0]",
    callbackGas);
  says: the Qrng source sends a URL query
  for:
  - justification
- id: setsrc
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 1019
  has: randomSource = RandomSource.Qrng;
  says: updateRandomSource selects Qrng for any value but 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: qrngproof
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 1032
  has: oraclizeData.oraclize_setProof(0x00);
  says: under Qrng the contract asks for no proof
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enum
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 747
  has: enum RandomSource { RandomDS, Qrng }
  says: source 1 is Qrng
  for:
  - justification
  - what
- id: nopay
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 1107
  has: function purchaseTicket(uint numTickets, address referrer) public payable costsExactly(0) {
  says: tickets take no ETH; they are paid in the token
  for:
  - whose
- id: deact
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  line: 844
  has: 'raffleState = ticketHolders.length == 0 ? RaffleState.InActive : RaffleState.PendingInActive;'
  says: with no ticket holder, deactivate makes the raffle inactive at once
  for:
  - whose
- id: destroy
  source: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  file: ProgressiveRaffle.sol
  lines:
  - 1150
  - 1155
  has: selfdestruct(owner);
  says: destroy (owner, raffle inactive) sends the tokens and the ETH to the owner
  for:
  - whose
- id: deactowner
  call: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  from: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  data: '0x51b42b00'
  is: 0x
  says: the owner can deactivate the raffle at the block
  for:
  - notes
- id: src1
  call: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  fn: randomSource()(uint8)
  is: '1'
  says: the Qrng source is selected at the block
  for:
  - justification
  - what
- id: srcowner
  call: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  from: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  data: '0xe9b1f1ce0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can select the Qrng source at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: srcplain
  call: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xe9b1f1ce0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a plain address cannot
  for:
  - justification
- id: tickets
  call: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  fn: getTicketHolderCount()(uint256)
  is: '0'
  says: no ticket is sold in the current game
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  is: '105097732257267712'
  says: ETH held at the block
  for:
  - whose
- id: owner
  call: '0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55'
  fn: owner()(address)
  is: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  says: the owner
  for:
  - action
  - justification
- id: ownercode
  code: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  is: 53
  says: the owner has sent transactions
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
- who: r-baca9c2f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: ProgressiveRaffle: only the RandomDS draw''s proof gives ecrecover a fixed 3,000 gas; the live
    owner has already selected Qrng, which needs no proof: an update path, LOW by the PQ-14 rule; tickets are paid
    in FGR, no ETH stake. Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

ProgressiveRaffle checks a RandomDS draw's proof with a fixed 3,000-gas ecrecover; under EIP-8151 that draw pays no one. The owner can pick Qrng, with no proof; it is picked. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55#code) calls the precompile with a fixed 3,000 gas.
- [updateRandomSource](https://etherscan.io/address/0xbaca9c2faf03898fc5197ee90efb6e13df7f1d55#code) lets the owner switch to the Qrng source and sets no proof.

## Reviewer notes

### Mechanism

executeRandomQuery sends a Provable 'random' (RandomDS) query when randomSource is RandomDS, else a URL query to the ANU QRNG. The three-argument __callback runs oraclize_randomDS_proofVerify__returnCode; verifySig recovers the Ledger signatures through safer_ecrecover, call(3000, 1, ...), a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, the proof fails, and the callback emits RandomProofFailed, clears randomQueried and returns without choosing a winner (no revert). updateRandomSource (onlyOwner) selects RandomDS for 1 and Qrng otherwise, and setProof asks Provable for proof 0x00 under Qrng, so the answer comes through the two-argument __callback, which has no recovery. randomSource() is 1, which is Qrng in the enum { RandomDS, Qrng }. The owner 0x9ffc...967b is an account with no code that has sent 53 transactions. No ticket holder is in the current game; tickets are paid in the FGR token, not ETH (costsExactly(0)). The callback path is dormant, not closed for good: the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: CRITICAL (no update path): the owner can select the Qrng source, which has no proof check, and has it selected at the block.
- Ruled out: locked funds: the current game has no ticket holder; the owner can deactivate the raffle and destroy sends the ETH and the FGR tokens to the owner.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Ruled out: A proxy: the tool reads no proxy and the source has no delegatecall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
