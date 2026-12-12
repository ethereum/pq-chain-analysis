---
id: contract-79c7d712-rotate-signer-before-migrating
format: 2
title: Vault quote signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Payments stop if the signer's account takes real code; the operator can replace the key and nothing
  is locked.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  project: bored-place
  code: bytecode
  code_url: https://etherscan.io/address/0x79c7d712ee64c65f402271fdb7f968b2fe7e192a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Install a new signer with setSigner before the current signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  has: 60015afa
  says: the code calls the ECDSA precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  has: 6002549060ff8260a01c16
  says: the payment function loads the stored signer and the spending-paused flag from slot 2
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  call: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  data: '0x8b5e209f7a7a000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000413e7848e4354902a57ea51ebdc58cbff57cb71e71f7ae530013552b543b8eab6c53425f52e6897953984584d4f7aed28df7f7359f57abe0121463d99df4fdd53b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8baa579f'
  says: a well-formed quote signed by another key passes every other guard and reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  fn: signer()(address)
  is: '0xe80d1317670bAf1de182EC1Df32243f8E9853147'
  says: the stored signer key
  for:
  - evidence-3
  - what
- id: signer-eoa
  code: '0xe80d1317670baf1de182ec1df32243f8e9853147'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - justification
- id: paused
  call: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  fn: spendingPaused()(bool)
  is: false
  says: spending is not paused at the block
  for:
  - what
- id: no1271
  bytecode: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setsig-op
  call: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x5da718d2d82ff2e7fae5a42cc8fba07217846980'
  is: 0x
  says: setSigner succeeds when the operator calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsig-other
  call: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x82b42900'
  says: setSigner reverts Unauthorized for any other caller
  for:
  - evidence-2
  - what
- id: operator
  call: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  fn: operator()(address)
  is: '0x5DA718D2D82fF2E7FaE5A42cC8Fba07217846980'
  says: the operator fixed in the code
  for:
  - action
  - evidence-2
  - what
- id: operator-eoa
  code: '0x5da718d2d82ff2e7fae5a42cc8fba07217846980'
  is: empty
  says: the operator is an account without code, so it can call setSigner
  for:
  - action
  - evidence-2
- id: pay-unstake
  bytecode: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  has: '6114608133'
  says: unstake transfers the tokens to the caller
  for:
  - justification
  - whose
- id: pay-rewards
  bytecode: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  has: '6108278133'
  says: the reward withdrawal transfers the tokens to the caller
  for:
  - whose
- id: pay-claim
  bytecode: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  has: 6112d48333
  says: a settlement claim transfers the tokens to the caller
  for:
  - justification
  - whose
- id: root-by-signer
  bytecode: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  has: 600254600435906044359060643590602435906001600160a01b03163303610d1c57
  says: publishing a settlement root requires the caller to be the stored signer
  for:
  - evidence-3
  - whose
- id: root-tx
  tx: '0xea382a9985f7350952a455eb33d7981b48bfda689ec9a628ee12a672980fcf46'
  to: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  ok: true
  says: a settlement root published to the vault succeeds
  for:
  - evidence-3
- id: unallocated
  call: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  data: '0x2c263fba'
  is: '0x000000000000000000000000000000000000000000a1b63fd2e79ae6d2040000'
  says: about 195.5M tokens of the balance are not yet owed to stakers or claims
  for:
  - whose
- id: project
  call: '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - bored.place EconomyVault
  - '1'
  - 1
  - '0x79c7d712ee64c65f402271fdb7f968b2fe7e192a'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the vault's signing domain names it bored.place EconomyVault
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79c7d712, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL candidate on bytecode: bored.place EconomyVault spends need a quote from
    the stored signer; live; operator can setSigner; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vault quote signer must be replaced before its account takes real code: all 18 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers"
  claims: "90e866dd4b281031a4bd04f85857535ce524c99ec9ecf64ac591a3f4d947ce93"
related: []
---

## What happens

The bored.place economy vault accepts a user's token payment only with a price quote signed by its signer key; spending is not paused. If that key's account takes real code, every quote is refused; an EIP-7702 delegation keeps working. Its operator can replace the key.

## Evidence

- The [vault's code](https://etherscan.io/address/0x79c7d712ee64c65f402271fdb7f968b2fe7e192a#code) recovers the quote's signer with ECDSA and reverts unless it is the stored signer key.
- [setSigner](https://etherscan.io/address/0x79c7d712ee64c65f402271fdb7f968b2fe7e192a#code) installs a new signer when the operator, an account without code, calls it.
- The signer key also [publishes claim roots](https://etherscan.io/tx/0xea382a9985f7350952a455eb33d7981b48bfda689ec9a628ee12a672980fcf46) by its own transactions, which real code does not stop.

## Reviewer notes

### Mechanism

Unverified bytecode, read from its disassembly. The payment function (selector 0x8b5e209f) loads slot 2 (the signer, with the spending-paused flag in bit 160), reverts if paused, requires the user argument to be the caller, a deadline not passed, an unused operation id, consistent amounts and a counter not below paidCloneCounter, then builds the EIP-712 quote hash, recovers it with OpenZeppelin ECDSA (precompile 0x01 called with all remaining gas) and reverts InvalidSignature unless the result equals the slot-2 signer. It then marks the operation used, pulls the payment from the caller and burns part of it. At the block the signer is an account without code and spending is not paused. setSigner (0x6c19e783) accepts only the operator fixed in the code, 0x5da718d2…6980, an account without code (nonce 10); it rejects the zero address. Every token transfer out pays the caller: unstake and reward withdrawals from the caller's own stake, and claims (0x394a8ef9) of a leaf naming the caller in a settlement root that the signer publishes by a direct call (0x511a3fcc, msg.sender must be the slot-2 signer). The balance not owed to stakers or published claims (about 195.5M tokens, of a test token named "TEST BORED - Rehearsal Only") is allocated only through those signer-published roots, so whose is mixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is not in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (PUSH1 0x01 GAS STATICCALL), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a lock of funds: stakers unstake and claimants claim by direct calls that need no signature; root publishing is a direct call by the signer key, which an account with real code can still make.
- Ruled out: a dead operator: the operator account has no code and the call setSigner from it succeeds at the block.
- Ruled out: replays: the dossier lists none for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
