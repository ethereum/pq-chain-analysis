---
id: contract-20ba390d-fixed-signer
format: 2
title: Purchase orders cannot be paid once the order signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the order signer's account takes real code; the key is in the code and payers can't make it vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x20ba390d26006ee76eada71318c07c88fef50845"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x20ba390d26006ee76eada71318c07c88fef50845#code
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
  bytecode: "0x20ba390d26006ee76eada71318c07c88fef50845"
  has: 63e3f3ab2a
  says: the dispatcher has the purchase function 0xe3f3ab2a
  for:
  - what
- id: signer-in-code
  bytecode: "0x20ba390d26006ee76eada71318c07c88fef50845"
  has: 610f4692505050565b90507f0000000000000000000000002151eb554bea179d0be5a2726f268ce328428b0173ffffffffffffffffffffffffffffffffffffffff16
  says: after the recovery routine returns, a constant signer in the runtime code is pushed for the compare
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer-code
  code: "0x2151eb554bea179d0be5a2726f268ce328428b01"
  is: empty
  says: the order signer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0x2151eb554bea179d0be5a2726f268ce328428b01"
  is: 0
  says: the order signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: token
  call: "0x20ba390d26006ee76eada71318c07c88fef50845"
  fn: USDT()(address)
  is: "0xdAC17F958D2ee523a2206206994597C13D831ec7"
  says: the contract moves USDT
  for:
  - what
- id: no1271
  bytecode: "0x20ba390d26006ee76eada71318c07c88fef50845"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no-owner
  selector: "0x20ba390d26006ee76eada71318c07c88fef50845"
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
- id: other-key
  call: '0x20ba390d26006ee76eada71318c07c88fef50845'
  data: '0xe3f3ab2a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e093e5163f7071ed2f48cdc5523442eb36bfa8b4662cab83c9604b7a7be74d4d7b0000000000000000000000006f2e4a2bfaafa755e3c95a4568a077b01436317e00000000000000000000000099b45f91505dbee9faffd7ed6b705240a977c3ad0000000000000000000000000000000000000000000000000000000003fe56c0000000000000000000000000000000000000000000000000000000007a93a4e600000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000020000000000000000000000008847bb02516e3a717a248661e69811caec5841a40000000000000000000000000000000000000000000000000000000000ff95b0fe966b2cd090514897fb5aab68ab99f0bd6d3df45ff9839e144d17e09c2b2a4200000000000000000000000070993c6eda01389f2bbeac018c07ecd70ebbfd710000000000000000000000000000000000000000000000000000000002fec1104fe5a765410aedc82cf5b3ffe7cded7c62731175b6a29f64e41a0bedaded31560000000000000000000000000000000000000000000000000000000000000041abfbf7b40048321930e12f0a7252a040878c28cd9f7151837db25b1939c58e597aa972fbe465e800c4dc4344eb90ac4571166c24becf71fd92b2306c5ff9f1451c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6f2e4a2bfaafa755e3c95a4568a077b01436317e'
  reverts_with: '0x42d750dc0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002151eb554bea179d0be5a2726f268ce328428b01'
  says: an order signed by a test key is refused; the error names the signer the contract expects, 0x2151eb55, beside the test key
  for:
  - what
  - evidence-1
  - justification
  - notes
sources:
- who: "skylenet:T-01a2a0b8-243a-77bf-84f6-05f764c8126d"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The refusal of a test-key order names the constant signer; with that key put in the code the check passes; one SSTORE, no DELEGATECALL."
  claims: "d642ada544619a66b69e6c7f28a6916d6b5a237a8e3f82a4a0834e23e36d23a0"
related: []
---

## What happens

This contract takes a payer's USDT and splits it among payees only for a purchase order signed by one order signer key, written into its code. If that key's account takes real code, every order fails. Payers send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [The purchase function](https://etherscan.io/address/0x20ba390d26006ee76eada71318c07c88fef50845#code) compares the order's recovered signer with a constant; the contract has no owner, no setter and no proxy.
- The [order signer](https://etherscan.io/address/0x2151eb554bea179d0be5a2726f268ce328428b01) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

The purchase function (0xe3f3ab2a, name unknown) takes a purchase order with payout legs and a signature, recovers the signer of its EIP-712 digest and requires it to equal a constant pushed from the code; a mismatch reverts with an error that carries the expected signer. It then marks the order settled and moves the payer's USDT to each leg in the same call. The runtime has one SSTORE (the settled flag), no owner function and no DELEGATECALL, so only a new deployment changes the key. Payers send the call; they lose the service when the key does not vouch, and cannot make it vouch: third-party. Nothing is held. The same deployer made contract-62375be7-fixed-signer, which has the same functions and its own order signer.

### Checks

- eth_getCode at block 26,660,000: 7,346 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x20ba390d26006ee76eada71318c07c88fef50845: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The signer constant is pushed for the compare after the recovery routine (the bytecode check); it differs from contract-62375be7's.
- Disassembly at the block: the same 13 dispatcher selectors as contract-62375be7, one SSTORE, no DELEGATECALL.
- Use: no transaction has called it up to the block; it is ready for orders signed by its key.
- Ruled out: an ERC-1271 path (no 1626ba7e); a setter (the only SSTORE writes the settled flag).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: judged for task #4708 as a sibling of contract-62375be7-fixed-signer, from the code and the state at the block.
- 2026-12-23: confirmed for task #4736 (parithosh:01a25a43-beea): the code was compared with contract-9bd0db36's (only the signer, the address and the domain separator differ). An order signed by a test key is refused, and passes the signer check once that key stands in the code in the signer's place.
