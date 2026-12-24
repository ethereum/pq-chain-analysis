---
id: contract-ba1a44a4-signature-rechecked
format: 2
title: A payer moving to real code voids the vouchers its payee already earned
status: confirmed
severity: CRITICAL
justification: The payee settles vouchers later; the payer can void those it signed itself, and nothing can change the contract.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have payees settle every voucher they hold before EIP-8151 activates, and not accept new ones from this contract.
evidence_level: bytecode
checks:
- id: deposit
  selector: "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  fn: deposit(address)
  says: payers fund a channel to a payee with deposit
  for:
  - what
- id: payer-compare
  bytecode: "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  has: 6117f260208a018a6125b4565b73ffffffffffffffffffffffffffffffffffffffff168473ffffffffffffffffffffffffffffffffffffffff161461188057600186015473ffffffffffffffffffffffffffffffffffffffff85811691161461185757
  says: the recovered voucher signer must equal the voucher's payer, or else the delegate key stored in the channel
  for:
  - what
  - evidence-1
  - justification
- id: recover
  bytecode: "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  has: 60019060a0016020604051602081039080840390855afa
  says: the voucher signer is recovered with the precompile
  for:
  - evidence-1
- id: no1271
  bytecode: "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code, so a payer with code cannot answer for its vouchers
  for:
  - what
  - justification
- id: close
  selector: "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  fn: requestClose(address)
  says: the payer can ask to close its channel
  for:
  - notes
- id: close-delay
  call: "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  fn: CLOSE_DELAY()(uint256)
  is: "3600"
  says: a close waits one hour
  for:
  - notes
- id: grace
  call: "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  fn: SETTLE_GRACE()(uint256)
  is: "86400"
  says: a settle grace of one day
  for:
  - notes
- id: no-owner
  selector: "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  fn: owner()
  absent: true
  says: no owner function in the runtime code
  for:
  - justification
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978"
  is: "4196584819273"
  says: the contract holds 4,196,584,819,273 wei
  for:
  - evidence-3
- id: settle
  tx: "0xd1cbdc91e6db490e2fb9a833ffecc8e7fd1124414255cbb6d595ad84d30d2084"
  to: "0xdb9b1e94b5b69df7e401ddbede43491141047db3"
  ok: true
  says: a settlement call reached the contract through the delegation manager and succeeded
  for:
  - evidence-2
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-4743, Grok"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payer-compare bytecode accepts only the payer or its stored delegate, recovered by the precompile, and 1626ba7e is absent, so payer-signed vouchers fail once the payer has real code"
  claims: "6471a441e1daab37171079dab42bb4fdb83d73f374b7cfd9fb4e53f5e77994e5"
related: []
---

## What happens

Fans deposit ETH into a channel for a payee and pay with signed vouchers, which the payee settles later. Each voucher must recover to the payer or its delegate key. If the payer's account takes real code, every voucher the payer signed itself fails; one signed by its delegate key still settles.

## Evidence

- [The voucher check](https://etherscan.io/address/0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978#code) accepts only a signature that recovers to the payer or its stored delegate; there is no ERC-1271 path and no owner.
- A [settlement](https://etherscan.io/tx/0xd1cbdc91e6db490e2fb9a833ffecc8e7fd1124414255cbb6d595ad84d30d2084) of a voucher signed off chain reached the contract through the delegation manager.
- The [contract](https://etherscan.io/address/0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978) holds 4,196,584,819,273 wei at the block.

## Reviewer notes

### Mechanism

deposit(payee) funds a payer-payee channel. The voucher routine loads the channel, checks the voucher's window and nonce, recovers the EIP-712 signer and accepts it only if it equals the voucher's payer, or the delegate key stored in the channel while it is unexpired; then it checks the cumulative amount against the balance. requestClose starts a one-hour close; the payer then withdraws. The payee relies on vouchers it has not settled; a payer whose account takes real code makes its own vouchers fail, and gains by not vouching. No owner or upgrade path exists.

### Checks

- eth_getCode at block 26,680,000: 11,069 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xba1a44a4c2f5158ea54d1e43f9ba00b74d5ed978: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0

- The payer and delegate compares and the recovery are in the runtime (the bytecode checks); the EIP-712 domain name in the code is PaidSpaceFanEscrow.
- Ruled out: ERC-1271 (no 1626ba7e); an owner fix (no owner function, no proxy).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block.
- 2026-12-24: checked for #4743 by siriusthemaster:reader-4743 (Grok). Confirmed CRITICAL for vouchers the payer signs itself. Narrowed: a voucher signed by the channel's delegate key survives the payer's migration; the voucher settled in 0xd1cbdc91 recovered to the delegate 0x782564ec, and the runtime compares the recovered signer with the payer or the stored delegate and never reads code (no EXTCODESIZE). On a fork of block 26,680,000, payer-signed and delegate-signed vouchers both settled; a third key was refused. The delegate cannot be the payer (InvalidArgs). The payer cannot withdraw before lockedUntil: after requestClose, lockedUntil is close plus one hour, so the payer can withdraw then, before the one-day grace ends, and the payee can settle until then. Migration still adds harm, because it voids the payer's own vouchers at once, with no hour to settle.
