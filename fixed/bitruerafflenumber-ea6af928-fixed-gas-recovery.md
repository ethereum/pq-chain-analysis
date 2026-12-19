---
id: bitruerafflenumber-ea6af928-fixed-gas-recovery
format: 2
title: Raffle draw will reject every oracle random number once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, too little under the new price, and the code cannot be
  changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  name: BitrueRaffleNumber
  code: verified
  code_url: https://etherscan.io/address/0xea6af92839cf5a0e8b4e6873d58634681cf701d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Draw raffle numbers with a new contract before EIP-8151 activates; this one cannot be changed.
evidence_level: source
checks:
- id: fixed-gas
  bytecode: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  has: 6001610bb8f1
  says: the deployed code calls address 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: src-gas
  source: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  file: BitrueRaffleNumber.sol
  line: 1142
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the precompile 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  file: BitrueRaffleNumber.sol
  lines:
  - 980
  - 984
  has: return (address(keccak256(pubkey)) == signer);
  says: verifySig accepts a signature only when the recovered address equals the key's address
  for:
  - evidence-1
  - what
- id: callback
  source: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  file: BitrueRaffleNumber.sol
  lines:
  - 1228
  - 1231
  has: require(oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0);
  says: the callback reverts unless the random value's proof verifies
  for:
  - evidence-2
  - what
- id: generate
  source: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  file: BitrueRaffleNumber.sol
  line: 1239
  has: function generateN(uint d) onlyOwner public payable{
  says: only the owner requests and pays for a draw
  for:
  - whose
- id: withdraw
  source: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  file: BitrueRaffleNumber.sol
  lines:
  - 1248
  - 1249
  has: msg.sender.transfer(amount);
  says: the owner can take ETH out without any signature
  for:
  - whose
- id: no-proxy
  storage: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: owner
  call: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  fn: owner()(address)
  is: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  says: the owner at the block
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  is: 0
  says: the contract holds no ETH
  for:
  - what
  - whose
- id: last-date
  call: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  fn: currentDate()(uint256)
  is: 20201102
  says: the last requested draw is for date 20201102
  for:
  - notes
- id: last-number
  call: '0xea6af92839cf5a0e8b4e6873d58634681cf701d1'
  fn: dateMapNumber(uint256)(uint256)
  args:
  - 20201102
  is: 549902
  says: that draw's number is stored
  for:
  - notes
- id: oar-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first Oraclize callback sender's count at block 12,000,000
  for:
  - what
- id: oar-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'unchanged at the block: it has sent nothing since'
  for:
  - what
- id: oar-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second Oraclize callback sender's count at block 13,000,000
  for:
  - what
- id: oar-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count at block 14,000,000 (January 2022)
  for:
  - what
- id: oar-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'unchanged at the block: it has sent nothing since January 2022'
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
- who: r-ea6af928, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: BitrueRaffleNumber (verified): the Oraclize random proof is recovered with call(3000, 1, ...) (line
    1142), so under EIP-8151 every callback reverts. CRITICAL, PQ-14: a gas amount fixed in code with no update
    path. Dormant (last draw 20201102, oracle senders silent, the connector''s admin can re-register one), not closed.
    Impact liveness; the owner withdraws ETH without a signature. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BitrueRaffleNumber (verified): the Oraclize random proof is recovered with call(3000, 1, ...) (line 1142), so under EIP-8151 every callback reverts. CRITICAL, PQ-14: a gas amount fixed in code with..."
  claims: "0bb477c2f245b005174a19a12fc9263d53ffbfaf4b594ebc2b978deead1f725a"
related: []
---

## What happens

The raffle contract stores a number drawn from an Oraclize random value after checking the proof's signatures with a fixed 3,000 gas. Under EIP-8151 every check fails and the callback reverts. It holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xea6af92839cf5a0e8b4e6873d58634681cf701d1#code) calls the check with 3,000 gas; a failed call makes verifySig return false.
- [__callback](https://etherscan.io/address/0xea6af92839cf5a0e8b4e6873d58634681cf701d1#code) requires the proof check to pass before storing the number.

## Reviewer notes

### Mechanism

__callback (lines 1228-1236) requires oraclize_randomDS_proofVerify__returnCode to return 0. The proof check reaches verifySig (lines 960-986) for the session key signature and, for a new session key, for the app key and Ledger key signatures. verifySig calls safer_ecrecover, which calls the precompile with a constant 3,000 gas (line 1142; bytecode PUSH1 0x01 PUSH2 0x0bb8 CALL). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails; the output buffer still holds the hash written as input, so the address read is not the key's address, verifySig returns false, the return code is 2 and __callback reverts. No number can be stored again. generateN (owner only, payable) asks Oraclize for a random value; withdrawEther (owner only) sends ETH to the owner. At the block the contract holds 0 ETH, the owner is an account with no code and nonce 758, currentDate is 20201102 and that date's number (549902) is set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 implementation slot is empty and the code has no upgradeTo; the code has no setter for the gas amount.
- Ruled out: a wrong verdict instead of a revert: a failed recovery makes verifySig return false, so the proof is rejected, not accepted.
- Ruled out: locked funds: the contract holds 0 ETH and withdrawEther lets the owner take any ETH out without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
