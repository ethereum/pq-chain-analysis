---
id: luckyprovable-ae83c952-fixed-gas-recovery
format: 2
title: LuckyProvable draws fail under EIP-8151; the raffle can switch randomness
status: confirmed
severity: LOW
justification: The raffle's creator, a live account, can point the raffle at another randomness contract.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  name: LuckyProvable
  code: verified
  code_url: https://etherscan.io/address/0xae83c95290559a7489ad7c1209f2979e2c477910#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 218
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Point the raffle at a randomness contract that gives the signature check all gas, with setupManekiProvable.
evidence_level: source
checks:
- id: gas
  source: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  file: cache/solpp-generated-contracts/provableAPI_0.6.sol
  line: 1269
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - what
- id: ver
  source: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  file: cache/solpp-generated-contracts/provableAPI_0.6.sol
  line: 1135
  has: if (address(uint160(uint256(keccak256(_pubkey)))) == signer) {
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: setproof
  source: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  file: cache/solpp-generated-contracts/LuckyProvable.sol
  line: 27
  has: provable_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - notes
- id: skip
  source: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  file: cache/solpp-generated-contracts/LuckyProvable.sol
  line: 73
  has: emit RandomResponse(_queryId, 0xDEAD, false);
  says: a failed proof only logs a failure
  for:
  - evidence-2
  - what
- id: draw
  source: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  file: cache/solpp-generated-contracts/LuckyProvable.sol
  line: 79
  has: requests[_queryId].callback(requests[_queryId].index, randomNumber);
  says: only a passed proof calls the raffle or reveal back
  for:
  - evidence-2
  - what
- id: wd
  source: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  file: cache/solpp-generated-contracts/LuckyProvable.sol
  line: 86
  has: '(bool success, ) = payable(recipient).call{value: amt}("");'
  says: the creator's withdraw sends ETH with all gas
  for:
  - whose
- id: rset
  source: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  file: cache/solpp-generated-contracts/LuckyRaffle.sol
  line: 49
  has: ctxProvable = LuckyProvable(payable(provable));
  says: setupManekiProvable replaces the raffle's randomness contract
  for:
  - action
  - justification
- id: rcheck
  source: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  file: cache/solpp-generated-contracts/LuckyRaffle.sol
  line: 115
  has: require(msg.sender == address(ctxProvable), "!provable");
  says: the raffle accepts a draw only from its randomness contract
  for:
  - what
- id: reveal1
  source: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  file: cache/solpp-generated-contracts/LuckyManekiNFT.sol
  line: 85
  has: require(revealOffset == 0, "!!reveal");
  says: the reveal runs once
  for:
  - notes
- id: creator
  call: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  fn: creator()(address)
  is: '0xb7cee0c476efd5834b17516228dfd85c135940e4'
  says: LuckyProvable's creator
  for:
  - whose
- id: rcreator
  call: '0x1294db3b145eb077853db6087eaea30f3d3e9b97'
  fn: creator()(address)
  is: '0xb7cee0c476efd5834b17516228dfd85c135940e4'
  says: the raffle's creator is the same account
  for:
  - action
  - justification
- id: rprov
  call: '0x1294db3b145eb077853db6087eaea30f3d3e9b97'
  fn: ctxProvable()(address)
  is: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  says: the raffle draws through this contract
  for:
  - what
- id: ccode
  code: '0xb7cee0c476efd5834b17516228dfd85c135940e4'
  is: empty
  says: the creator is an account with no code
  for:
  - action
  - justification
- id: cnonce
  nonce: '0xb7cee0c476efd5834b17516228dfd85c135940e4'
  is: 697
  says: the creator has sent transactions
  for:
  - action
  - justification
- id: rsel
  selector: '0x1294db3b145eb077853db6087eaea30f3d3e9b97'
  fn: setupManekiProvable(address,address)
  says: the raffle's code has setupManekiProvable
  for:
  - justification
- id: switch
  call: '0x1294db3b145eb077853db6087eaea30f3d3e9b97'
  fn: setupManekiProvable(address,address)()
  args:
  - '0x14f03368b43e3a3d27d45f84fabd61cc07ea5da3'
  - '0x0000000000000000000000000000000000000001'
  from: '0xb7cee0c476efd5834b17516228dfd85c135940e4'
  is: ''
  says: a simulated switch of the randomness contract by the creator succeeds
  for:
  - action
  - justification
- id: switchx
  call: '0x1294db3b145eb077853db6087eaea30f3d3e9b97'
  fn: setupManekiProvable(address,address)()
  args:
  - '0x14f03368b43e3a3d27d45f84fabd61cc07ea5da3'
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
  - justification
- id: compile
  call: '0x1294db3b145eb077853db6087eaea30f3d3e9b97'
  fn: compileRaffle()(uint256)
  from: '0xb7cee0c476efd5834b17516228dfd85c135940e4'
  is: '115'
  says: the creator can still compile raffle 114 from tokens not yet raffled
  for:
  - what
- id: ridx
  call: '0x1294db3b145eb077853db6087eaea30f3d3e9b97'
  fn: raffleIndex()(uint256)
  is: '114'
  says: 114 raffles compiled so far
  for:
  - notes
- id: exec
  call: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  fn: execRaffle(uint256)()
  args:
  - '113'
  from: '0xb7cee0c476efd5834b17516228dfd85c135940e4'
  is: ''
  says: a simulated draw request by the creator succeeds
  for:
  - what
- id: revealed
  call: '0x14f03368b43e3a3d27d45f84fabd61cc07ea5da3'
  fn: revealOffset()(uint256)
  is: '12107'
  says: the reveal already happened
  for:
  - notes
- id: wdsim
  call: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  fn: withdraw(address,uint256)()
  args:
  - '0xb7cee0c476efd5834b17516228dfd85c135940e4'
  - '120567904846567700'
  from: '0xb7cee0c476efd5834b17516228dfd85c135940e4'
  is: ''
  says: a simulated withdrawal of the whole balance by the creator succeeds
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae83c95290559a7489ad7c1209f2979e2c477910'
  is: '120567904846567700'
  says: ETH held at the block
  for:
  - whose
- id: no-proxy
  storage: '0xae83c95290559a7489ad7c1209f2979e2c477910'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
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
- who: r-ae83c952, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: LuckyProvable: the raffle draws'' proof recovers with a fixed 3,000 gas, but the live creator
    of raffle 0x1294db3b can repoint it to another randomness contract (setupManekiProvable, simulated), after which
    this address is no longer used: an update path, LOW by the PQ-14 rule; the creator withdraws the 0.121 ETH.
    Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

LuckyProvable draws Lucky Maneki raffle winners in a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 no draw lands. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xae83c95290559a7489ad7c1209f2979e2c477910#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xae83c95290559a7489ad7c1209f2979e2c477910#code) only logs a failure when the Ledger proof fails; only a passed proof calls the raffle back.

## Reviewer notes

### Mechanism

execRaffle (creator only) sends a Provable random query for a raffle index. __callback checks the Provable sender, then provable_randomDS_proofVerify__returnCode; verifySig (provableAPI line 1135) compares the recovered address with the Ledger key, recovering through safer_ecrecover: call(3000, 1, ...) at line 1269, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, no proof verifies, and the callback only emits a failed RandomResponse (line 73), so the raffle's __execRaffle is never called. At the block raffles 0 to 113 are compiled; raffleIndex is 114 and a simulated compileRaffle by the creator returns 115, so a new draw can still be requested. The raffle (0x1294...9b97) accepts draws only from ctxProvable, and its creator, the same live account as LuckyProvable's, can replace ctxProvable with setupManekiProvable (simulated). The 0.121 ETH here can leave only through the creator's withdraw, which forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path in this contract: no proxy, the gas is a literal in safer_ecrecover, and the proof type is set only in the constructor; the fix is the raffle's switch of randomness contract.
- Ruled out: the NFT reveal: it already happened (revealOffset 12107) and __execReveal runs only once.
- Ruled out: locked funds: the creator can withdraw the whole balance (simulated), with all gas.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
