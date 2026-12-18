---
id: etherflipraffletoken-2948002e-fixed-gas-recovery
format: 2
title: EtherFlipRaffleToken's fixed 3,000-gas recovery stops every raffle draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy, and every draw sets the Ledger proof and checks it
  in the callback.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  name: EtherFlipRaffleToken
  code: verified
  code_url: https://etherscan.io/address/0x2948002e609e5b5e286b91f1d47bb924c4274b69#code
  copies: 4
  family: 93941d18ad05cecc9065126740fec48e
  upgradeable: 'no'
  admin: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
value:
  usd: 27
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop starting draws with manualRaffle and move the raffle to a contract that gives the signature check all
  gas.
evidence_level: source
checks:
- id: gas
  source: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  file: EtherFlipRaffleToken.sol
  line: 1166
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  file: EtherFlipRaffleToken.sol
  line: 1005
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  file: EtherFlipRaffleToken.sol
  line: 1298
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) oraclizeAction {
  says: the oracle callback settles each draw
  for:
  - what
- id: skip
  source: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  file: EtherFlipRaffleToken.sol
  lines:
  - 1299
  - 1300
  has: ProofFailed(true);
  says: a failed Ledger proof only logs ProofFailed
  for:
  - evidence-2
  - justification
  - what
- id: pay
  source: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  file: EtherFlipRaffleToken.sol
  line: 1304
  has: raffleTokenReward.transfer(raffleAddress[winningNumber], raffleRewardAmount);
  says: only a passed proof pays the winner
  for:
  - evidence-2
  - what
- id: setproof
  source: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  file: EtherFlipRaffleToken.sol
  line: 1310
  has: oraclize_setProof(proofType_Ledger);
  says: every draw asks for a Ledger proof
  for:
  - justification
- id: fallback
  source: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  file: EtherFlipRaffleToken.sol
  line: 1271
  has: if (msg.sender != owner) { revert(); }
  says: only the owner can send ETH in
  for:
  - whose
- id: entries
  call: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  fn: numberInRaffle()(uint256)
  is: 237
  says: 237 raffle entries wait for a draw
  for:
  - what
- id: cbfail
  call: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x00'
  from: '0x0000000000000000000000000000000000000000'
  is: ''
  says: a callback with a failing proof returns without reverting
  for:
  - notes
- id: owner
  call: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  fn: owner()(address)
  is: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: 228
  says: the owner has sent transactions
  for:
  - action
- id: mr
  call: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  fn: manualRaffle()()
  from: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: ''
  says: the owner can still start a draw (simulated)
  for:
  - action
- id: mrx
  call: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  fn: manualRaffle()()
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  is: '14866641265459200'
  says: ETH held at the block
  for:
  - whose
- id: rt
  call: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  fn: refundTransfer(address,uint256)()
  args:
  - '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  - '14866641265459200'
  from: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: ''
  says: the owner can send the whole balance out (simulated)
  for:
  - whose
- id: rtx
  call: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  fn: refundTransfer(address,uint256)()
  args:
  - '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  - '14866641265459200'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - whose
- id: prize
  call: '0xc997d07b0bc607b6d1bcb6fb9d4a5579c466c3e5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  is: 0
  says: the contract holds none of the prize token
  for:
  - notes
- id: setef
  call: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
  fn: setEFContract(address,address,uint256)()
  args:
  - '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  - '0xc997d07b0bc607b6d1bcb6fb9d4a5579c466c3e5'
  - '0'
  from: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: ''
  says: the owner can change the prize token and amount (simulated)
  for:
  - notes
- id: no-proxy
  storage: '0x2948002e609e5b5e286b91f1d47bb924c4274b69'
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
  says: Provable's historical callback sender, which answered this contract, is not a registered callback address
    at the block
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
- who: r-2948002e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EtherFlipRaffleToken: safer_ecrecover gives the precompile a fixed 3,000 gas, no proxy or update
    path, so the raffle (237 entries) never resolves under EIP-8151; its one real draw was answered by Provable''s
    first known sender, now unregistered (dormant). Only the owner deposits and withdraws (refundTransfer); it holds
    no prize token: whose operator, liveness. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. Refuter agreed.'
related: []
---

## What happens

Raffle draws settle in a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every draw fails. 237 entries wait. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x2948002e609e5b5e286b91f1d47bb924c4274b69#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x2948002e609e5b5e286b91f1d47bb924c4274b69#code) only logs ProofFailed when the Ledger proof fails; only a passed proof picks and pays a winner.

## Reviewer notes

### Mechanism

The owner starts a draw with manualRaffle (line 1310 sets the Ledger proof type, then a Provable random query). __callback (line 1298) checks the Provable sender (line 1228) and then oraclize_randomDS_proofVerify__returnCode (line 1299). The proof's signatures go through verifySig (line 1005 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1166, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, no proof verifies, and every callback only emits ProofFailed (line 1300): no winner is picked and numberInRaffle (237 at the block) is never reset. The callback returns rather than reverting (simulated from the zero address, which the connector's cbAddress returns for an unregistered sender). The contract's last draws were answered by Provable sender 0x26588a93 (transaction 0x1b8839...0c62). The owner, an account with no code that has sent transactions, can still start a draw (simulated) and holds the contract's ETH exit (refundTransfer).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and manualRaffle sets the Ledger proof type on every draw.
- Ruled out: locked funds: the ETH (sent in only by the owner, line 1271) leaves through the owner's refundTransfer (simulated), without a signature; the contract holds 0 of the FLIP prize token, so a draw that passed its proof today would also fail on the prize until the owner refills it or changes it with setEFContract (simulated).
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
