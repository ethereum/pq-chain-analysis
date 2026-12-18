---
id: cillionaire-02b97cca-fixed-gas-recovery
format: 2
title: Cillionaire's draw gives ecrecover a fixed 3,000 gas and stops under EIP-8151
status: confirmed
severity: CRITICAL
justification: A literal 3,000 gas, no proxy, no round without the proof; dormant since 2017 with its 0.01 ETH reserve.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  name: Cillionaire
  project: cillionaire
  code: verified
  code_url: https://etherscan.io/address/0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Run any new rounds from a new contract whose proof check gives ecrecover all its gas; this one cannot be
  fixed.
evidence_level: source
checks:
- id: gas
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  line: 967
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the precompile a literal 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls 0x01 with constant gas 0x0bb8 (3,000)
  for:
  - evidence-1
  - justification
- id: throw
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  line: 855
  has: if (proofVerified == false) throw;
  says: a proof that fails to verify makes the callback revert
  for:
  - evidence-2
  - what
- id: cb
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  line: 1124
  has: oraclize_randomDS_proofVerify(_queryId, _result, _proof)
  says: __callback runs the proof check before anything else
  for:
  - evidence-2
  - what
- id: nextround
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  line: 1128
  has: startRound(nextBeneficiary);
  says: the callback is the only function that starts a new round
  for:
  - evidence-2
  - justification
  - what
- id: endround
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  lines:
  - 1116
  - 1119
  has: oraclize_newRandomDSQuery(0, 7, oraclizeCallbackGas);
  says: the donation that ends a round sets state ENDED and asks Provable for the draw
  for:
  - what
- id: retry
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  lines:
  - 1134
  - 1136
  has: oraclize_newRandomDSQuery(0, 7, oraclizeCallbackGas);
  says: the owner's fail-safe only asks Provable again
  for:
  - justification
  - what
- id: onlydonate
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  line: 1110
  has: function donate() external payable onlyState(State.DONATE) {
  says: donations are taken only while a round is open
  for:
  - what
- id: setproof
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  line: 1086
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof is chosen in the constructor
  for:
  - justification
- id: noproxy
  storage: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: state
  call: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  fn: state()(uint8)
  is: 1
  says: a round is open (DONATE)
  for:
  - justification
- id: endts
  call: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  fn: endTimestamp()(uint256)
  is: 1504817870
  says: the open round's end time passed in 2017, so the next donation ends it
  for:
  - justification
- id: owner
  call: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  fn: owner()(address)
  is: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  says: the owner
  for:
  - action
  - whose
- id: ownercode
  code: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  is: 70
  says: the owner has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  is: '10000000000000000'
  says: 0.01 ETH held at the block
  for:
  - justification
- id: retain
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  line: 1049
  has: uint public constant retainBalance = 0.01 ether;
  says: the contract keeps a 0.01 ETH reserve for Provable fees
  for:
  - whose
- id: withdraw
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  lines:
  - 1142
  - 1146
  has: uint amount = this.balance - retainBalance;
  says: the owner withdraws only what is above the reserve
  for:
  - whose
- id: wdrev
  call: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  fn: withdraw()
  from: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  reverts: true
  says: 'at the block the owner cannot withdraw: the balance is the reserve'
  for:
  - notes
- id: deposit
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  line: 1138
  has: function deposit() external payable onlyOwner {
  says: the owner funds the reserve
  for:
  - whose
- id: fee
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  lines:
  - 1110
  - 1122
  has: beneficiary.transfer(amountAfterFee);
  says: each donation goes to the beneficiary at once, less the fee the contract keeps
  for:
  - whose
- id: cbtx
  tx: '0xa2a4d1a082a9ee3fb2f9fa33979a0247b0dcf6a47295d281789c02bed49e70b8'
  to: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  ok: true
  says: a 2017 Provable callback that drew a round
  for:
  - evidence-3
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
- id: team
  source: '0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9'
  file: Cillionaire.sol
  line: 1019
  has: 'Copyright 2017 Cillionaire /u/cillionaire'
  says: the source's copyright line names Cillionaire
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-02b97cca, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Cillionaire: the draw''s proof callback recovers with a fixed 3,000 gas and is the only thing
    that starts a round; no upgrade or setting; Provable dormant (its 2017 callbacks came from the first known sender).
    The 0.01 ETH is the operator''s reserve. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. Refuter agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team cillionaire: Cillionaire.sol line 1019 reads Copyright 2017 Cillionaire /u/cillionaire with the owner address; other checks pass."
  claims: "bd623eb07b839932790ba0e0dc2f7892aaec25021b1e669949c0eead5808e1b1"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cillionaire: Cillionaire.sol:1019 reads \"Copyright 2017 Cillionaire /u/cillionaire\"; all 34 checks and the header facts hold on the node"
  claims: "f546b6c2c620473f09485b224494a522d2df54265276f339329eb8076f37e000"
related: []
---

## What happens

Its draw checks Provable's proof with a fixed 3,000-gas ecrecover; under EIP-8151 every callback reverts, so after the next donation no round starts again. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9#code) calls precompile 0x01 with a literal 3,000 gas.
- [__callback](https://etherscan.io/address/0x02b97cca6d6a5227e464b2a60ee1a580ea4f7da9#code) reverts on a failed proof and is the only function that starts a new round.
- [A 2017 draw](https://etherscan.io/tx/0xa2a4d1a082a9ee3fb2f9fa33979a0247b0dcf6a47295d281789c02bed49e70b8) was a Provable callback to this contract.

## Reviewer notes

### Mechanism

donate (lines 1110-1122) forwards each donation, less the fee, to the current beneficiary; the donation that reaches the end time sets state ENDED and requests a Provable random number with a Ledger proof. __callback (line 1124) runs oraclize_randomDS_proofVerify, which verifies the proof chain through verifySig and safer_ecrecover; safer_ecrecover calls 0x01 with a literal 3,000 gas (line 967). Under EIP-8151 a recovery costs up to 6,100 gas, so the recovery fails, the proof fails and the callback throws (line 855). Only the callback calls startRound (line 1128); the owner's startNextRound only re-queries. The contract is not a proxy and the proof type is fixed in the constructor (line 1086), so nothing can restore draws. The callback path is dormant, not closed for good: the connector's admin can register a callback sender. The 2017 callbacks came from 0x26588a93..., the first known sender.

### Checks

- Team: line 1019 of Cillionaire.sol in the verified source reads "Copyright 2017 Cillionaire /u/cillionaire".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no proxy slot, no setter for the recovery's gas or the proof type, no function that starts a round without the callback.
- Ruled out: locked user funds: donations go to the beneficiary at once; the 0.01 ETH left is the operator's reserve, which withdraw keeps by design today too.
- Ruled out: an open bet: the round has no stake waiting for the draw; donationSum was already paid out on receipt.
- Ruled out: the callback path closed for good: the connector's admin can register a callback sender again.
- Ruled out: the filed format-1 card on this address is the old claim this card replaces.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
