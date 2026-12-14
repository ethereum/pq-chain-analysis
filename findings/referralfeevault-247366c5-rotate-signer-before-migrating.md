---
id: referralfeevault-247366c5-rotate-signer-before-migrating
format: 2
title: Claim payouts stop if both operators move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an operator moves to real code; the admin can replace operator keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  name: ReferralFeeVault
  code: verified
  code_url: https://etherscan.io/address/0x247366c5fd6bfc55793600cebfa600fde884e155#code
  copies: 2
  family: e8207c9998f928dda745fbb7d11514af
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace each operator key with setOperators, from the admin account, before that operator's account takes
  real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  has: 60019060a0016020604051602081039080840390855afa
  says: the runtime code holds a STATICCALL to address 1 (the recovery precompile) that passes all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  has: 6001600160a01b0316815260208101919091526040015f205460ff16
  says: the runtime code holds a read of a one-byte flag from a mapping keyed by an address
  for:
  - evidence-1
  - justification
  - what
- id: claim-slots
  bytecode: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  has: 6106ca838383600260036004610c7756
  says: the runtime code holds a jump into an internal check with storage slots 2, 3 and 4 as arguments
  for:
  - evidence-1
  - what
- id: isop-slot
  bytecode: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  has: 5f9081526002602052604090205460ff169056
  says: the runtime code holds a read of a one-byte flag from the address mapping at slot 2
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  has: 4f70657261746f725369676e617475726528436c61696d496e666f20636c6169
  says: the runtime code holds the text OperatorSignature(ClaimInfo clai, the start of a signed type
  for:
  - what
- id: sel-claim
  selector: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  fn: claim((uint256,address,address,uint256),bytes)
  says: the code has the claim function's selector
  for:
  - what
- id: no1271
  selector: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: setops-write
  bytecode: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  has: 5f908152600260205260409020805460ff1916831515179055
  says: the runtime code holds a write of a one-byte flag into the address mapping at slot 2
  for:
  - action
  - evidence-2
  - justification
- id: setops-guard
  bytecode: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  has: 5b5f6105f6816107dc56
  says: the runtime code holds a jump that pushes role 0 into the role check used by setOperators
  for:
  - action
  - evidence-2
  - justification
- id: sel-setops
  selector: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  fn: setOperators(address[],bool)
  says: the code has the setOperators selector
  for:
  - notes
- id: op-c8
  call: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  fn: isOperator(address)(bool)
  args:
  - '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: true
  says: 0xc8ff439b14157aa2c049873cc5037bf04782248a is an operator
  for:
  - what
- id: op-8f
  call: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  fn: isOperator(address)(bool)
  args:
  - '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: true
  says: 0x8f7c75702b1de36b621a11a8730e89d2773a21cb is an operator
  for:
  - what
- id: code-c8
  code: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: empty
  says: the account 0xc8ff439b14157aa2c049873cc5037bf04782248a has no code
  for:
  - what
- id: code-8f
  code: '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: empty
  says: the account 0x8f7c75702b1de36b621a11a8730e89d2773a21cb has no code
  for:
  - what
- id: admin-c8
  call: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: true
  says: 0xc8ff439b14157aa2c049873cc5037bf04782248a holds role 0, the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin-dep
  call: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0320f7e3fc8cca3e619332404957a5c3d5a1831b'
  is: false
  says: the deployer 0x0320f7e3fc8cca3e619332404957a5c3d5a1831b does not hold role 0
  for:
  - evidence-2
- id: paused
  call: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: ops-log
  logs: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  topic: '0x1ebda167c6796e7592836b2f4a53423564e55a1643ff88b32e0eba261667d4cf'
  from: 24669000
  to: 24670999
  count: 1
  has: 8f7c75702b1de36b621a11a8730e89d2773a21cb
  says: one OperatorsSet event in these blocks names 0x8f7c75702b1de36b621a11a8730e89d2773a21cb
  for:
  - evidence-2
- id: claims-log
  logs: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  topic: '0x226ef6f1bae40652ccb10f3f1fd5dcb420bf4af34899b540efca6135c71dbf8a'
  from: 24733000
  to: 24734999
  count: 2
  says: two Claimed events in blocks 24,733,000 to 24,734,999 (2026-03-25)
  for:
  - what
- id: pending
  call: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  fn: getBalance(uint256,address)(uint256)
  args:
  - '0x6623c05c10a44c20ac121adb2652220c'
  - '0x0000000000000000000000000000000000000000'
  is: 1793984491292
  says: claim id 0x6623c05c10a44c20ac121adb2652220c has 1,793,984,491,292 wei of ETH credited
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x247366c5fd6bfc55793600cebfa600fde884e155'
  is: 1793984491292
  says: the contract holds 1,793,984,491,292 wei
  for:
  - what
- id: name
  source: '0x247366c5fd6bfc55793600cebfa600fde884e155'
  file: src/vaults/ReferralFeeVault.sol
  line: 24
  has: contract ReferralFeeVault is
  says: the verified source declares the contract ReferralFeeVault
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-247366c5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate: ReferralFeeVault claims pay on one signature from either of
    two operators; the admin can replace them with setOperators. The refuter agrees; reopened only to set the contract''s
    name.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c22948749b2257491a2f3eb4b753136a3efc4f4ceb07b868140e9e3dcbdbaed8"
related: []
---

## What happens

The contract pays out a credited balance by claim when one approved operator signs the claim with ECDSA. An operator whose account takes real code stops counting; an EIP-7702 delegation keeps working. Claims are not paused; two were paid in March 2026, and one claim id still waits for its payout.

## Evidence

- The [contract code](https://etherscan.io/address/0x247366c5fd6bfc55793600cebfa600fde884e155#code) recovers the claim signer with ECDSA and accepts it only if it is a stored operator.
- The admin [set the two operators](https://etherscan.io/tx/0xab65bfd20bb69ebf4d8d81af1359f44fc40bbb261203378873cb900c3da614ee) with setOperators and can replace them the same way.

## Reviewer notes

### Mechanism

claim (0xca0aa548) is non-reentrant and checks the pause flag, then calls its check with storage slots 2 (operators), 3 (balances per claim id and token) and 4 (nonces per claim id). The check requires the balance to cover the amount, builds an EIP-712 digest of OperatorSignature(ClaimInfo claimInfo,uint256 nonce) with ClaimInfo(uuid, recipient, token, amount) and nonce+1, recovers the signer with OpenZeppelin ECDSA (precompile at address 1 given all gas) and reads operators[signer]. One operator signature is enough. On success it lowers the balance, raises the nonce and pays the recipient in ETH or the token. setOperators (0xa3111bdb) is guarded by role 0 (DEFAULT_ADMIN_ROLE) and writes operators[addr] for each address in slot 2; it pays nothing out, so it runs regardless of the balance. At the block the operators are 0xc8ff439b14157aa2c049873cc5037bf04782248a and 0x8f7c75702b1de36b621a11a8730e89d2773a21cb, both without code; 0xc8ff439b14157aa2c049873cc5037bf04782248a also holds DEFAULT_ADMIN_ROLE, and the deployer 0x0320f7e3fc8cca3e619332404957a5c3d5a1831b renounced it. Balances are credited by updateBalance from EXCHANGE_ROLE holders 0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02 and 0x33da1c398da00fdf76982f2b68d102428632e046 (both contracts). The whole ETH balance is credited to claim id 0x6623c05c10a44c20ac121adb2652220c (credited 2026-04-01, nonce 0).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for operators with code: the selector 0x1626ba7e is not in the code.
- Ruled out: a fixed gas amount for the recovery: the call to address 1 passes GAS, so the higher price under EIP-8151 does not break it by itself.
- Ruled out: a proxy: the code is 6,203 bytes with no upgrade function; its one DELEGATECALL byte sits in the metadata after the code ends.
- Ruled out: another exit for credited funds: sweep (0x6ea056a9) lets an ADMIN_ROLE holder send ETH or tokens to itself; nobody holds ADMIN_ROLE at the block, and its admin role is DEFAULT_ADMIN_ROLE, so 0xc8ff439b14157aa2c049873cc5037bf04782248a could grant it. This moves money to the caller, not to a claimant.
- Ruled out: a copy: the family has 2 addresses; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
