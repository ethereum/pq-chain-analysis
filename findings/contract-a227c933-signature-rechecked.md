---
id: contract-a227c933-signature-rechecked
format: 2
title: "Chequebook stops paying cheques once its issuer's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "The issuer can already withdraw all it holds without migrating; a migration only ends the cheque path for good."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa227c933a3775356d527f3946a1a82e4fd6f33e8"
  name:
  project:
  label:
  code: decompiled
  code_url: code/2eee5bf2146f811b481a5d3d66e0e0ac8233a11dc66117937e735c7ff8866980.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
unfixed: third-party
action: "Before the issuer's account takes real code, let beneficiaries cash their cheques, or move to a chequebook that takes ERC-1271."
evidence_level: bytecode
primitive: ecrecover
checks:
- id: code
  code: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  is: contract
  bytes: 7775
  says: the address runs 7,775 bytes of contract code
  for: [what, notes]
- id: no-upgrade
  selector: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for: [what, notes]
- id: no-upgrade-call
  selector: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall selector
  for: [notes]
- id: cash-beneficiary
  selector: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: cashChequeBeneficiary(address,uint256,bytes)
  says: the runtime code has cashChequeBeneficiary
  for: [what, evidence-1, justification]
- id: cash-cheque
  selector: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: cashCheque(address,address,uint256,bytes,uint256,bytes)
  says: the runtime code has cashCheque
  for: [what, evidence-1]
- id: ecrecover
  bytecode: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  has: 60018682858560405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the code contains the ecrecover staticcall sequence
  for: [what, evidence-1, evidence-2, justification, notes]
- id: issuer-sig-text
  bytecode: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  has: 53696d706c65537761703a20696e76616c696420697373756572536967
  says: "the code holds the text SimpleSwap: invalid issuerSig"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: not-issuer-text
  bytecode: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  has: 53696d706c65537761703a206e6f7420697373756572
  says: "the code holds the text SimpleSwap: not issuer"
  for: [notes]
- id: increase-hard-deposit
  selector: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: increaseHardDeposit(address,uint256)
  says: the runtime code has increaseHardDeposit
  for: [what, notes]
- id: prepare-decrease
  selector: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: prepareDecreaseHardDeposit(address,uint256)
  says: the runtime code has prepareDecreaseHardDeposit
  for: [notes]
- id: decrease-hard-deposit
  selector: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: decreaseHardDeposit(address)
  says: the runtime code has decreaseHardDeposit
  for: [notes]
- id: withdraw
  selector: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: withdraw(uint256)
  says: the runtime code has withdraw
  for: [what, notes]
- id: issuer
  call: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: issuer()(address)
  is: '0x616a997fc1442931dc4dc698d606b2f6b725f722'
  says: issuer() returns the stored issuer address
  for:
  - what
  - notes
  - whose
- id: total-hard-deposit
  call: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: totalHardDeposit()(uint256)
  is: 0
  says: totalHardDeposit() returns zero at the block
  for: [notes]
- id: liquid-balance
  call: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: liquidBalance()(uint256)
  is: 2
  says: liquidBalance() returns 2 wei at the block
  for:
  - notes
  - whose
- id: default-timeout
  storage: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  slot: '0x0'
  is: 86400000000000
  says: slot 0 holds the default hard-deposit decrease timeout
  for: [what, justification, notes]
- id: issuer-code
  code: '0x616a997fc1442931dc4dc698d606b2f6b725f722'
  is: empty
  says: the issuer is an account without code at the block
  for: [notes]
- id: issuer-nonce
  nonce: '0x616a997fc1442931dc4dc698d606b2f6b725f722'
  min: 1
  says: the issuer has sent transactions, so the key is live
  for: [notes]
- id: cash-beneficiary-bad-sig
  call: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: cashChequeBeneficiary(address,uint256,bytes)
  args: ['0x000000000000000000000000000000000000dead', 1, '0x725e4014c5c34e5f8b41127f0e0a8369a5794e02b9dce8cea4331dd45f9f76377e5b8b0cdfe07aa66c332ad454a3265d3a3a62a0a1bf1eb189a19d68a4d6f1e21c']
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: "SimpleSwap: invalid issuerSig"
  says: a cheque call with a signature from another key reverts on the issuerSig check
  for: [what, justification, action, notes]
- id: increase-only-issuer
  call: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: increaseHardDeposit(address,uint256)
  args: ['0x000000000000000000000000000000000000dead', 1]
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: "SimpleSwap: not issuer"
  says: an account other than the issuer cannot add a hard deposit
  for: [what, notes]
- id: withdraw-locked
  call: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  fn: withdraw(uint256)
  args: [1]
  from: '0x616a997fc1442931dc4dc698d606b2f6b725f722'
  override:
    '0xa227c933a3775356d527f3946a1a82e4fd6f33e8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: "SimpleSwap: liquidBalance not sufficient"
  says: with the whole 2 wei balance marked as hard deposit, withdraw(1) reverts
  for: [what, notes]
- id: issuer-withdraws
  call: '0xa227c933a3775356d527f3946a1a82e4fd6f33e8'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x616a997fc1442931dc4dc698d606b2f6b725f722'
  is: '0x'
  says: the issuer withdraws the whole 2 wei balance by a direct call at the block
  for:
  - what
  - justification
  - notes
  - whose
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address from ecrecover for an account with code
  for: [what, justification, action, notes]
sources:
- who: "skylenet:T-01a28df1-c13b-70e9-b7a9-54bd3e59753f, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:grok-20261223-4622, Grok"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,660,000: 7,775B non-upgradeable chequebook uses ecrecover for issuer 0x616a997f, totalHardDeposit is 0, and issuer withdraw(2) succeeds, confirming PQ-17 third-party."
  claims: "d311fac7db6a922ee945a423ef82c5fbc8901d8b09871bffb58bd56eeb370df9"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Issuer-only withdraw(2) succeeds at block 26,660,000 with totalHardDeposit 0 (issuer-withdraws, withdraw-locked); one tx ever was the issuer's own withdraw, so only the issuer's 2 wei is at stake"
  claims: "fce47a448d4400240313e9b28f9825f72c5fce65dbf6098cf544c650fa6268f1"
related: []
---

## What happens

This chequebook pays only on a cheque its stored issuer signed. The issuer can already withdraw everything; no hard deposit exists, so a cheque is no more than that, and the 2 wei here is the issuer's own. If the issuer's account takes real code, no cheque is paid again; no upgrade exists.

## Evidence

- [Decompiled code](code/2eee5bf2146f811b481a5d3d66e0e0ac8233a11dc66117937e735c7ff8866980.sol) shows cashChequeBeneficiary and cashCheque recovering the issuer's signature before paying a beneficiary.
- [The contract's code on Etherscan](https://etherscan.io/address/0xa227c933a3775356d527f3946a1a82e4fd6f33e8#code) is 7,775 bytes; the decompiled code holds "SimpleSwap: invalid issuerSig" and the ecrecover call.

## Reviewer notes

### Mechanism

The runtime code implements a chequebook. cashChequeBeneficiary (0x0d5f2659) and cashCheque (0x1633fb1d) reach the internal payment path, which recovers the issuer's signature over the cheque and requires the recovered address to equal the stored issuer before paying the beneficiary. The issuer can add a per-beneficiary hard deposit with increaseHardDeposit; withdraw cannot touch totalHardDeposit, and prepareDecreaseHardDeposit and decreaseHardDeposit release a hard deposit only after the decrease timeout. Not PQ-15 at the block: with totalHardDeposit 0 the issuer withdraws the whole balance by a direct call (withdraw, issuer only), so it can take back what a cheque relies on without migrating ("Choosing between patterns", step 2). The check compares with the stored issuer: PQ-17, unfixed third-party, since the beneficiary submits the issuer's signature.

### Checks

- Header facts: this address alone, at block 26,660,000; 7,775 bytes; no proxy and no upgrade; the issuer is an account without code, nonce 39.
- The runtime code has cashChequeBeneficiary, cashCheque, increaseHardDeposit, prepareDecreaseHardDeposit, decreaseHardDeposit and withdraw, the ecrecover staticcall sequence, and the texts "SimpleSwap: invalid issuerSig" and "SimpleSwap: not issuer".
- cashChequeBeneficiary with a signature from another key reverts "SimpleSwap: invalid issuerSig"; increaseHardDeposit from another account reverts "SimpleSwap: not issuer".
- At the block the contract holds 2 wei, totalHardDeposit is 0, liquidBalance is 2 wei, issuer is 0x616a997fc1442931dc4dc698d606b2f6b725f722, and slot 0 holds the default hard-deposit decrease timeout.
- Ruled out: a proxy or upgrade; owner() and admin() give no answer; the code has no DELEGATECALL and no upgrade selector. The signed cheque path is the only one that pays a beneficiary.
- The decompiler misrenders some branches; the checks rest on selectors, strings, storage and calls.
- Etherscan, Sourcify and Routescan report no verified source; Blockscout did not answer.
- XATU: one transaction ever, a withdraw (0x2e1a7d4d) in block 11,786,626; no cheque was cashed by a direct call.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: judged for discover task #3952.
- 2026-12-20: #3999 (reader of another family): re-patterned from PQ-15 CRITICAL to the PQ-17 notice, since the issuer can
  withdraw the whole balance without migrating (check issuer-withdraws).
- 2026-12-20: #4007: skylenet, the finder, agreed with PQ-17.
- 2026-12-22: #4544: the question of a PQ-15 card for a later hard deposit dropped on the lead's ruling: none exists at the block, so the card stays the PQ-17 notice.
- 2026-12-23: independently verified at block 26,660,000, confirmed as PQ-17 migration notice, moved from triage/ to findings/, and stamped (#4622).
- 2026-12-26: #5535: Part B: the 2 wei is the issuer's own; the issuer can withdraw it without migrating.
