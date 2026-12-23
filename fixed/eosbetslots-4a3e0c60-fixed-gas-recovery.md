---
id: eosbetslots-4a3e0c60-fixed-gas-recovery
format: 2
title: EOSBetSlots' fixed 3,000-gas recovery stops every spin for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no function that changes the proof type.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  name: EOSBetSlots
  code: verified
  code_url: https://etherscan.io/address/0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 72
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the game paused from 0xab58...7d7f and return the open stakes with refund; a spin settles only if Provable
  answers again.
evidence_level: source
checks:
- id: gas
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 965
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: key
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 804
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1706
  has: require(msg.sender == oraclize_cbAddress()
  says: only the Provable callback sender can settle a spin
  for:
  - what
- id: fail
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1712
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0){
  says: a failed proof takes the refund branch
  for:
  - evidence-2
  - what
- id: refundcb
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1722
  has: data.player.transfer(data.etherReceived);
  says: that branch sends the stake back to the player
  for:
  - evidence-2
  - what
- id: pay
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1844
  has: EOSBetBankrollInterface(BANKROLLER).payEtherToWinner(etherPaidout, data.player);
  says: only a passed proof pays a win
  for:
  - evidence-2
  - what
- id: setproof
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1509
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: no-proxy
  storage: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: paused
  call: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  fn: GAMEPAUSED()(bool)
  is: true
  says: the game is paused at the block
  for:
  - action
  - what
- id: pausereq
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1669
  has: require(!GAMEPAUSED
  says: play is refused while paused
  for:
  - what
- id: pausefn
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1604
  has: GAMEPAUSED = paused;
  says: the owner sets the pause flag
  for:
  - notes
- id: unpause
  call: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  fn: setGamePaused(bool)()
  args:
  - false
  from: '0xab58d311c31231444224cae5b2f335b061817d7f'
  is: ''
  says: a simulated unpause from the owner succeeds
  for:
  - action
- id: unpausex
  call: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  fn: setGamePaused(bool)()
  args:
  - false
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: anyone else is refused
  for:
  - action
- id: owner
  call: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  fn: OWNER()(address)
  is: '0xab58d311c31231444224cae5b2f335b061817d7f'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0xab58d311c31231444224cae5b2f335b061817d7f'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xab58d311c31231444224cae5b2f335b061817d7f'
  is: 185
  says: the owner has sent transactions
  for:
  - action
- id: liab
  call: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  fn: LIABILITIES()(uint256)
  is: '40000000000000000'
  says: 0.04 ETH of stakes is owed to players of unsettled spins
  for:
  - whose
- id: liabsrc
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1697
  has: LIABILITIES = SafeMath.add(LIABILITIES, msg.value);
  says: every stake adds to LIABILITIES until it is settled or refunded
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  is: '40000000000000000'
  says: ETH held at the block equals the open liabilities
  for:
  - whose
- id: refunds
  call: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  fn: REFUNDSACTIVE()(bool)
  is: true
  says: refunds are on
  for:
  - action
- id: refundfn
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1644
  has: '&& (msg.sender == OWNER || msg.sender == data.player)'
  says: refund lets the owner or the player return an unsettled stake after the query time
  for:
  - action
- id: refundpay
  source: '0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40'
  file: EOSBetSlots.sol
  line: 1657
  has: data.player.transfer(data.etherReceived);
  says: refund sends the stake to the player
  for:
  - action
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
- who: r-4a3e0c60, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EOSBetSlots: the proof check gives ecrecover a fixed 3,000 gas, no update path, so a failed proof
    refunds the stake instead of paying a win; Provable dormant; paused (the owner can unpause); the 0.04 ETH is
    the one open spin''s stake, and refund returns it today (simulated from the owner and the player). Re-rated
    MEDIUM to CRITICAL by the PQ-14 rule (candidate). Refuter agreed.'
related: []
---

## What happens

EOSBetSlots settles spins with a Provable random number whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every spin is refunded. It is paused. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40#code) calls the precompile with call(3000, 1, ...).
- [__callback](https://etherscan.io/address/0x4a3e0c60f7fa67e8b65c401ddbbf7c17fea5fe40#code) refunds the stake when the Ledger proof fails; only a passed proof pays a win.

## Reviewer notes

### Mechanism

play (line 1668) takes the stake, adds it to LIABILITIES and sends a Provable random query. __callback (line 1705) requires the Provable sender, then runs oraclize_randomDS_proofVerify__returnCode; the Ledger proof's signatures go through verifySig (line 804 compares the recovered address with the key) and safer_ecrecover, whose call(3000, 1, ...) at line 965 gives the precompile a constant 3,000 gas. Under EIP-8151 no proof verifies, so every callback takes the refund branch (lines 1712-1722) and no spin is ever played. The proof type is set only in the constructor (line 1509); no proxy and no setter change it. No CALLER branch skips the proof. At the block the game is paused (the owner can unpause it; simulated), refunds are on, and LIABILITIES equals the 0.04 ETH balance: stakes of unsettled spins, which the owner or the player can return with refund once the query time has passed (lines 1638-1657).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and the proof type is set only in the constructor.
- Ruled out: locked funds: refund returns unsettled stakes without a signature, to the player, from the owner or the player.
- Ruled out: a wrong verdict: a failed proof refunds the stake (refunds are on), so no spin is paid on a bad number.
- Ruled out: the fixed Ledger key: it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### Questions

- Which queryIds hold the 0.04 ETH of open stakes (BuyCredits logs of this address without a later Refund or payout)? With one, a simulated refund from the owner would back the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
