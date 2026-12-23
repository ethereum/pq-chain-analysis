---
id: contract-9bd0db36-fixed-signer
format: 2
title: Purchase orders cannot be paid once the order signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the order signer's account takes real code; the key is in the code and payers can't make it vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9bd0db369beda6b10eadbb6719bb1efcf02937b8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9bd0db369beda6b10eadbb6719bb1efcf02937b8#code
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
impact: liveness
unfixed: third-party
action: Deploy a contract whose order signer a function can replace, before the signer's account takes real code; an EIP-7702 delegation is safe.
evidence_level: bytecode
checks:
- id: order-fn
  bytecode: "0x9bd0db369beda6b10eadbb6719bb1efcf02937b8"
  has: 63e3f3ab2a
  says: the dispatcher has the purchase function 0xe3f3ab2a
  for:
  - what
- id: signer-in-code
  bytecode: "0x9bd0db369beda6b10eadbb6719bb1efcf02937b8"
  has: 610f4692505050565b90507f000000000000000000000000a30756ba1f99cb19f0bf437d9105ef2a6173195773ffffffffffffffffffffffffffffffffffffffff16
  says: after the recovery routine returns, a constant signer in the runtime code is pushed for the compare
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer-code
  code: "0xa30756ba1f99cb19f0bf437d9105ef2a61731957"
  is: empty
  says: the order signer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0xa30756ba1f99cb19f0bf437d9105ef2a61731957"
  is: 0
  says: the order signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: token
  call: "0x9bd0db369beda6b10eadbb6719bb1efcf02937b8"
  fn: USDT()(address)
  is: "0xdAC17F958D2ee523a2206206994597C13D831ec7"
  says: the contract moves USDT
  for:
  - what
- id: no1271
  bytecode: "0x9bd0db369beda6b10eadbb6719bb1efcf02937b8"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no-owner
  selector: "0x9bd0db369beda6b10eadbb6719bb1efcf02937b8"
  fn: owner()
  absent: true
  says: no owner function in the runtime code
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- who: "skylenet:T-01a2a0b8-243a-77bf-84f6-05f764c8126d"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract takes a payer's USDT and splits it among payees only for a purchase order signed by one order signer key, written into its code. If that key's account takes real code, every order fails. Payers send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [The purchase function](https://etherscan.io/address/0x9bd0db369beda6b10eadbb6719bb1efcf02937b8#code) compares the order's recovered signer with a constant; the contract has no owner, no setter and no proxy.
- The [order signer](https://etherscan.io/address/0xa30756ba1f99cb19f0bf437d9105ef2a61731957) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

The purchase function (0xe3f3ab2a, name unknown) takes a purchase order with payout legs and a signature, recovers the signer of its EIP-712 digest and requires it to equal a constant pushed from the code; a mismatch reverts with an error that carries the expected signer. It then marks the order settled and moves the payer's USDT to each leg in the same call. The runtime has one SSTORE (the settled flag), no owner function and no DELEGATECALL, so only a new deployment changes the key. Payers send the call; they lose the service when the key does not vouch, and cannot make it vouch: third-party. Nothing is held. The same deployer made contract-62375be7-fixed-signer, which has the same functions and its own order signer.

### Checks

- eth_getCode at block 26,660,000: 7,346 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x9bd0db369beda6b10eadbb6719bb1efcf02937b8: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The signer constant is pushed for the compare after the recovery routine (the bytecode check); it differs from contract-62375be7's.
- Disassembly at the block: the same 13 dispatcher selectors as contract-62375be7, one SSTORE, no DELEGATECALL.
- Use: no transaction has called it up to the block; it is ready for orders signed by its key.
- Ruled out: an ERC-1271 path (no 1626ba7e); a setter (the only SSTORE writes the settled flag).
- Read from the disassembly and the dispatcher; no override run of an order.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: judged for task #4708 as a sibling of contract-62375be7-fixed-signer, from the code and the state at the block.
