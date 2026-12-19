---
id: contract-c1797140-signed-shortcut-lost
format: 2
title: Exchange users lose signed trades and withdrawals if they take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; a direct withdraw stays open to that user.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  code: bytecode
  code_url: https://etherscan.io/address/0xc1797140f8487131e629f0e700bcb0a2acfd2c8b#code
  copies: 2
  family: e9aa3d1fa17711b0e7d5dfc48053b0f0
  upgradeable: 'no'
  admin: '0x91954e575021ae2c5ba731968607c51bdd8ea7b3'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the owner's ETH directly before moving that account to real code, or make sure the new code accepts
  a 2,300-gas transfer.
evidence_level: bytecode
checks:
- id: prefix
  bytecode: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the code hashes Ethereum Signed Message digests before ecrecover (adminWithdraw and twice in trade)
  for:
  - evidence-1
  - justification
  - what
- id: adm-cmp
  bytecode: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff16141515610e2b57
  says: adminWithdraw reverts unless the address ecrecover returns equals the named user
  for:
  - evidence-1
  - justification
  - what
- id: sel-trade
  selector: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  fn: trade(uint256[8],address[4],uint8[2],bytes32[4])
  says: the code has trade, whose maker and taker signatures are recovered
  for:
  - evidence-1
  - what
- id: sel-adminwithdraw
  selector: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  fn: adminWithdraw(address,uint256,address,uint256,uint8,bytes32,bytes32,uint256)
  says: the code has adminWithdraw, a withdrawal sent by an admin on the user's signature
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: withdraw-gate
  bytecode: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  has: 5b600060075461334f43600460003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002054611985565b101561335a57600080fd
  says: withdraw checks only that the caller's idle time since its last activity is at least the period in slot
    7, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-send
  bytecode: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  has: 3373ffffffffffffffffffffffffffffffffffffffff166108fc8390811502
  says: withdraw pays ETH to the caller with the 2,300-gas stipend (0x8fc times iszero of the value)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: period
  call: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  fn: inactivityReleasePeriod()(uint256)
  is: '100000'
  says: the idle wait is 100,000 blocks at the block
  for:
  - action
  - evidence-2
- id: cap
  bytecode: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  has: 620f4240821115611e6957600080fd5b8160078190555060
  says: setInactivityReleasePeriod reverts above 1,000,000 blocks before storing slot 7
  for:
  - evidence-2
- id: owner
  call: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  fn: owner()(address)
  is: '0x91954e575021ae2c5ba731968607c51bdd8ea7b3'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - what
  - whose
- id: owner-eoa
  code: '0x91954e575021ae2c5ba731968607c51bdd8ea7b3'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0x91954e575021ae2c5ba731968607c51bdd8ea7b3'
  min: 2657
  says: the owner's key has sent 2,657 transactions
  for:
  - action
- id: owner-bal
  call: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x91954e575021ae2c5ba731968607c51bdd8ea7b3'
  is: '100000000000000000'
  says: the owner is credited with 0.1 ETH on the exchange's ledger
  for:
  - action
  - evidence-3
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  is: '100000000000000000'
  says: the exchange holds 0.1 ETH, the same as the owner's ledger balance
  for:
  - evidence-3
  - what
  - whose
- id: last
  call: '0xc1797140f8487131e629f0e700bcb0a2acfd2c8b'
  fn: lastActiveTransaction(address)(uint256)
  args:
  - '0x91954e575021ae2c5ba731968607c51bdd8ea7b3'
  is: '5524502'
  says: the owner's last activity on the exchange is block 5,524,502, so its idle wait has passed
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1797140, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified IDEX-style exchange: trades and adminWithdraw act only on users'' ECDSA signatures (all
    gas, no ERC-1271); a user can still withdraw directly (the owner''s 0.1 ETH direct withdraw succeeds at the
    block). PQ-19, INFORMATIONAL, impact funds-locked (ETH leaves only by a 2,300-gas transfer). Refuter agreed;
    no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified IDEX-style exchange: trades and adminWithdraw act only on users' ECDSA signatures (all gas, no ERC-1271); a user can still withdraw directly (the owner's 0.1 ETH direct withdraw succeeds..."
  claims: "860396785691a35a86931939f24caa25d7e23240fdade1554c42e0b9add42e2e"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send; the admin's signed withdrawal is vouched by the owner's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "860396785691a35a86931939f24caa25d7e23240fdade1554c42e0b9add42e2e"
related: []
---

## What happens

This exchange settles trades and admin-sent withdrawals on users' ECDSA signatures; a user whose account takes real code loses both, while an EIP-7702 delegation keeps working. All the ETH it holds is the owner's balance, which a direct withdraw pays out with no signature, by a 2,300-gas transfer.

## Evidence

- [The code](https://etherscan.io/address/0xc1797140f8487131e629f0e700bcb0a2acfd2c8b#code) requires ECDSA recoveries to match the user named in a trade or an admin-sent withdrawal, with no ERC-1271 path.
- [withdraw](https://etherscan.io/address/0xc1797140f8487131e629f0e700bcb0a2acfd2c8b#code) pays the caller after an admin-set idle wait (100,000 blocks, at most 1,000,000); ETH leaves by a 2,300-gas send.
- [The owner](https://etherscan.io/address/0x91954e575021ae2c5ba731968607c51bdd8ea7b3) is credited with all 0.1 ETH the exchange holds; its last activity there is at block 5,524,502.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. adminWithdraw (selector 0x2295115b) is open only to the owner (slot 0) or an address in admins (slot 3) (bytes at 0x0b28-0x0bdb); it marks the withdrawal hash used, recovers the signer of an Ethereum Signed Message hash with ecrecover, forwarding all gas, and reverts unless it equals the named user (0x0e03-0x0e26), then pays ETH by a call with 0x8fc*iszero(value) gas, the 2,300-gas stipend (0x11b0). trade (0xef343588) recovers two signatures the same way (calls at 0x229a and 0x2491), as maker and taker. withdraw (0xf3fef3a3, 0x3301) needs no signature: it requires block.number minus lastActiveTransaction[caller] to be at least inactivityReleasePeriod (slot 7), debits tokens[token][caller] and pays ETH by the same 2,300-gas send (0x351f). setInactivityReleasePeriod is owner-or-admin and caps the wait at 1,000,000 blocks (0x1e5a). At the block the owner is an account without code that has sent 2,657 transactions, admins(owner) is false, the wait is 100,000 blocks, and tokens(0x0, owner) equals the whole ETH balance, 0.1 ETH; the owner's lastActiveTransaction is block 5,524,502, so its wait has passed and its direct withdraw is open now. Under EIP-8151 a user whose account has real code recovers nothing, so trade and adminWithdraw refuse it; withdraw still pays it, but its ETH only if the new code accepts a 2,300-gas transfer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount to the precompile: both recoveries and the adminWithdraw one forward GAS (0x5af1 at 0x0dee, 0x229a, 0x2491).
- Ruled out: a closed path: the owner, an account without code at the block, can still send trade and adminWithdraw; no pause flag exists among the functions.
- Ruled out: a copy in use elsewhere: the study counts 2 addresses with this code and this one as the only one holding value; the dossier lists no other copy address.
- Ruled out: other depositors' balances: only the owner's can be read without logs; it equals the whole ETH balance, and the contract holds no priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
