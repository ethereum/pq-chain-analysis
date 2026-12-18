---
id: contract-4337e45e-fixed-gas-recovery
format: 2
title: Lottery's random-number contract rejects every proof once EIP-8151 is live
status: candidate
severity: LOW
justification: Every randomness proof fails at activation; the lottery's owner can switch it to another random-number
  contract.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4337e45eadb70fbde5d3877b644801f3d360e519'
  code: bytecode
  code_url: https://etherscan.io/address/0x4337e45eadb70fbde5d3877b644801f3d360e519#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Point the lottery at a random-number contract that does not fix the signature check's gas before EIP-8151
  activates.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x4337e45eadb70fbde5d3877b644801f3d360e519'
  has: 60006001610bb8f1
  says: a CALL to precompile 0x01 with a constant 3,000 gas (PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL)
  for:
  - evidence-1
  - justification
  - what
- id: proof-fails
  bytecode: '0x4337e45eadb70fbde5d3877b644801f3d360e519'
  has: 50726f6f66204e4f5420736174697366696564
  says: the code carries the revert reason 'Proof NOT satisfied' used when the randomness proof fails
  for:
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x4337e45eadb70fbde5d3877b644801f3d360e519'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x4337e45eadb70fbde5d3877b644801f3d360e519'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: main
  call: '0x4337e45eadb70fbde5d3877b644801f3d360e519'
  fn: mainContractAddress()(address)
  is: '0x8daa97c53ad1e27ebaa9cef863e2f004e1022689'
  says: this contract serves the lottery contract 0x8daa97c5
  for:
  - evidence-2
  - what
- id: lottery-uses
  call: '0x8daa97c53ad1e27ebaa9cef863e2f004e1022689'
  fn: RandomContract()(address)
  is: '0x4337e45eadb70fbde5d3877b644801f3d360e519'
  says: the lottery takes its random numbers from this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-random-sel
  bytecode: '0x8daa97c53ad1e27ebaa9cef863e2f004e1022689'
  has: 639b4ecae4
  says: the lottery dispatches selector 0x9b4ecae4, the owner-only function that sets RandomContract
  for:
  - action
  - evidence-2
  - justification
- id: set-random-event
  bytecode: '0x8daa97c53ad1e27ebaa9cef863e2f004e1022689'
  has: 991d28e1be28e9aa3089250700414344f0248c80a0d2f4e7af0c009da8683933
  says: the lottery emits SetRandomContract(address) when the random-number contract is replaced
  for:
  - action
  - evidence-2
  - justification
- id: lottery-owner
  call: '0x8daa97c53ad1e27ebaa9cef863e2f004e1022689'
  fn: owner()(address)
  is: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  says: the lottery's owner is 0x63a2fa3d, also this contract's owner
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 67
  says: the owner has sent 67 transactions
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4337e45eadb70fbde5d3877b644801f3d360e519'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: orc1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: the first known Oraclize callback sender had this nonce at block 12,000,000
  for:
  - what
- id: orc1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and has sent nothing since
  for:
  - what
- id: orc2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second known sender's nonce in August 2021
  for:
  - what
- id: orc2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: its nonce in January 2022
  for:
  - what
- id: orc2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'unchanged at the block: nothing sent since January 2022'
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
- who: r-4337e45e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified Oraclize random-number supplier for a game at 0x8daa97c5: its proof check gives 0x01
    a constant 3,000 gas, so under EIP-8151 every proof reverts. The game''s owner-only setter (0x9b4ecae4, with
    a SetRandomContract event) can point the game at another random contract, and the owner is a live EOA: PQ-14
    LOW (re-rated from MEDIUM). Both contracts hold no ETH; callback path dormant, oracle silent since January 2022.
    Refuter agreed; no corrections. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All checks ok at block 26438999: bytecode holds the constant 3,000-gas CALL to 0x01 and 'Proof NOT satisfied'; the lottery's RandomContract points here and its live EOA owner can repoint it."
  claims: "a99dde312474c1e40ad31a979a7e809a7204fe8851eac8b54f2856ab960aee84"
related: []
---

## What happens

It gives a lottery random numbers and checks each oracle proof with a fixed 3,000 gas for the signature check. Under EIP-8151 that check costs more, so every proof is rejected. It holds no ETH; the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x4337e45eadb70fbde5d3877b644801f3d360e519#code) calls the signature check with a constant 3,000 gas and reverts with "Proof NOT satisfied" when a proof fails.
- The [lottery](https://etherscan.io/address/0x8daa97c53ad1e27ebaa9cef863e2f004e1022689#code) reads its random numbers from this address; it has a function to set another one.

## Reviewer notes

### Mechanism

Unverified bytecode, read through a decompilation. The Oraclize callback (selector 0x38bbfa50) runs the randomDS proof check; its signature routine calls precompile 0x01 at pc 0x4b7a with PUSH2 0x0bb8 (3,000 gas), drops the success flag and reads the output buffer as the signer (the oraclizeAPI safer_ecrecover shape). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the buffer still holds the hash, the signer never matches the session key, and the callback reverts with 'Proof NOT satisfied'. No random number is stored, so the lottery at 0x8daa97c5 (mainContractAddress here; its RandomContract points back here) never gets its array through getRandomNumberArray. The lottery's owner-only function 0x9b4ecae4 writes RandomContract and emits SetRandomContract(address); both contracts have the same owner, an EOA with nonce 67. The RNG contract itself has no proxy slot and no upgrade function, so the update path is the lottery's setting: one known operator, LOW.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade of this address: the EIP-1967 slot is empty and upgradeTo is absent; the decompilation shows no delegatecall.
- Ruled out: a second recovery path with forwarded gas: the one call to 0x01 is the 3,000-gas one; no STATICCALL exists in the code.
- Ruled out: funds locked here or in the lottery: both hold 0 ETH at the block, so impact is liveness.
- Ruled out: a replay: the dossier lists none, and nothing called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
