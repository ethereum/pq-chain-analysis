---
id: contract-56ba1432-fixed-gas-recovery
format: 2
title: Lottery's random-number proofs will all fail once EIP-8151 is live
status: candidate
severity: LOW
justification: The 3,000-gas check is fixed in code, but the lottery's owner can point the lottery at another random
  source.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  code: bytecode
  code_url: https://etherscan.io/address/0x56ba14327bd88b82f3c65be145c1aa0df2fc9622#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Point the lottery at a random source that gives the signature check enough gas before EIP-8151, or retire
  both contracts.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  has: 60208160808360006001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: sig-false
  bytecode: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  has: 8786613ce6565b1515612f0357600098
  says: when the signature check returns false, the proof check returns false
  for:
  - evidence-1
  - what
- id: proof-gate
  bytecode: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  has: 611f06565b60ff1614151561099257
  says: the callback requires the proof's return code to be zero before it goes on
  for:
  - evidence-1
  - what
- id: proof-msg
  bytecode: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  has: 50726f6f66204e4f5420736174697366696564
  says: the callback's revert reason is 'Proof NOT satisfied'
  for:
  - notes
- id: locked
  call: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  fn: getRandomNumber()()
  args: []
  from: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  reverts_with: Random number getter is NOT unlocked
  says: at the block no new random-number request can be made
  for:
  - what
- id: seats
  call: '0x7b798e755329ca6688cee13770660a7bcc7d6139'
  fn: banner()(string)
  args: []
  is: Welcome to bonfire 250 - V. Seats are Not available yet.
  says: the lottery shows no seats on sale
  for:
  - what
- id: owner
  call: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  fn: owner()(address)
  args: []
  is: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  says: the owner of this contract
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 67
  says: the owner has sent 67 transactions
  for:
  - action
  - justification
- id: main-a
  call: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  fn: mainContractAddress()(address)
  args: []
  is: '0x7b798e755329ca6688cee13770660a7bcc7d6139'
  says: the lottery is the contract allowed to read the numbers
  for:
  - evidence-2
- id: main-rc
  call: '0x7b798e755329ca6688cee13770660a7bcc7d6139'
  fn: RandomContract()(address)
  args: []
  is: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  says: the lottery takes its random numbers from this address
  for:
  - evidence-2
  - justification
  - what
- id: setter
  call: '0x7b798e755329ca6688cee13770660a7bcc7d6139'
  data: '0x9b4ecae400000000000000000000000056ba14327bd88b82f3c65be145c1aa0df2fc9622'
  from: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 0x
  says: the owner can call the lottery's function that sets its random source
  for:
  - action
  - evidence-2
  - justification
- id: setter-event
  bytecode: '0x7b798e755329ca6688cee13770660a7bcc7d6139'
  has: 991d28e1be28e9aa3089250700414344f0248c80a0d2f4e7af0c009da8683933
  says: the lottery's code emits SetRandomContract(address)
  for:
  - notes
- id: owner-main
  call: '0x7b798e755329ca6688cee13770660a7bcc7d6139'
  fn: owner()(address)
  args: []
  is: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  says: the same account owns the lottery
  for:
  - notes
- id: restart
  call: '0x7b798e755329ca6688cee13770660a7bcc7d6139'
  data: '0xb5e9b2300000000000000000000000000000000000000000000000000000000000000001'
  from: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 0x
  says: the owner can start a new round of the lottery today
  for:
  - notes
- id: no-proxy
  storage: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56ba14327bd88b82f3c65be145c1aa0df2fc9622'
  is: 0
  says: this contract holds no ETH
  for:
  - notes
- id: bal-main
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b798e755329ca6688cee13770660a7bcc7d6139'
  is: 0
  says: the lottery holds no ETH
  for:
  - notes
- id: orc-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: an Oraclize callback sender's count at block 12,000,000
  for:
  - what
- id: orc-a-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: nothing sent since'
  for:
  - what
- id: orc-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the other known sender's count in August 2021
  for:
  - what
- id: orc-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: the other known sender's count in January 2022
  for:
  - what
- id: orc-b-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: nothing sent since January 2022'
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
- who: r-56ba1432, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified Oraclize random source for the Bonfire lottery 0x7b79...6139: its own code gives the
    proof''s recovery a fixed 3,000 gas and the callback reverts on a failed proof. Re-rated MEDIUM to LOW, PQ-14:
    the lottery''s owner (who also owns this contract, a live account) can point the lottery at another random source
    with its setter, a setting on the contract that trusts it. Dormant, not closed. Refuter agreed; no correction
    by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Oraclize random source for the Bonfire lottery 0x7b79...6139: its own code gives the proof's recovery a fixed 3,000 gas and the callback reverts on a failed proof. Re-rated MEDIUM to LOW..."
  claims: "bde4e945a9da11333d35412701f453c9588b5a77b76cbaee3808e9517b33615f"
related: []
---

## What happens

This contract takes random numbers from the Oraclize oracle for a lottery and checks each proof's signature with a fixed 3,000 gas. Under EIP-8151 that check runs out of gas, so every proof is refused. The lottery is idle, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x56ba14327bd88b82f3c65be145c1aa0df2fc9622#code) gives the signature check a constant 3,000 gas; a failed check reverts the oracle's callback.
- The [lottery](https://etherscan.io/address/0x7b798e755329ca6688cee13770660a7bcc7d6139#code) reads its numbers from this address, and its owner can replace that source.

## Reviewer notes

### Mechanism

The oracle callback (0x38bbfa50, to 0x07b7) checks that a request is unlocked and that the sender is the oracle's callback address, then requires the randomDS proof's return code to be 0 (0x0916-0x0924, else revert 'Proof NOT satisfied'); the numbers are stored only after that. The proof check (0x27c1) calls verifySig (0x3ce6) and returns false when it fails (0x2eee-0x2f02), giving code 2. verifySig recovers through a helper (0x4b51) that calls precompile 0x01 with a constant 3,000 gas (0x4b70-0x4b7d), writing the output over the input hash. Under EIP-8151 a recovery costs more than 3,000, the call fails, the slot keeps the hash, the address never matches, and every proof is refused. The fixed gas is in this address's runtime code. Only the lottery (mainContractAddress) reads the numbers. The contract is not a proxy and has no upgrade function. The lottery stores this address as RandomContract and has an owner-only setter (0x9b4ecae4, emits SetRandomContract) that replaces it; both contracts have owner 0x63a2...29b1, an account with 67 transactions. At the block getRandomNumber reverts 'Random number getter is NOT unlocked' and the lottery shows no seats and holds nothing, but the owner can open a new round (0xb5e9b230 succeeds from it): dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: children: the 3,000-gas call is in the runtime code read at the block (offset 0x4b7a), not in creation code.
- Ruled out: gas: the call's success flag is not what decides; a failed call leaves the hash in the output slot, the recovered address cannot match, verifySig returns false and the callback reverts, so the failure is not handled.
- Ruled out: a result that gates nothing: the proof's return code must be 0 or the callback reverts 'Proof NOT satisfied' (0x0916-0x0924), and the numbers are stored only after it.
- Ruled out: path-closed: the request is locked at the block, but the owner, an account with transactions, can start a new round on the lottery today.
- Ruled out: erc1271 and key-state: the signature checked is the oracle's session key against a public-key hash in the proof, not an Ethereum account; nothing depends on an account migrating.
- Ruled out: copies and dependents: the dossier lists none; the lottery found here stores this address in storage, not as a constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
