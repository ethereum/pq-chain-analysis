---
id: contract-738014d1-fixed-signer
format: 2
title: Users cannot withdraw by signature once the signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; no function rewrites the key and users cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x738014d1320c063b3c0ee041b5655a03b0897562#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Move users to a contract whose signer a function can replace, before the signer's account takes real code; an EIP-7702 delegation is safe.
evidence_level: bytecode
checks:
- id: sel-withdraw
  selector: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  fn: withdraw(uint256,uint256,uint256,bytes)
  says: the runtime code has the withdraw selector
  for:
  - what
- id: signer-read
  bytecode: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  has: 600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16905090565b
  says: an internal function returns the address in slot 5, the stored signer
  for:
  - evidence-1
  - notes
- id: signer
  call: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  fn: signerAccount()(address)
  is: "0x02125EE0E3b6D3515Eb54b54E772a15e6298F669"
  says: the signer key at the block
  for:
  - what
  - evidence-2
- id: signer-slot
  storage: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  slot: "0x5"
  is: "0x00000000000000000000000002125ee0e3b6d3515eb54b54e772a15e6298f669"
  says: slot 5 holds the signer
  for:
  - evidence-1
  - notes
- id: signer-code
  code: "0x02125ee0e3b6d3515eb54b54e772a15e6298f669"
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0x02125ee0e3b6d3515eb54b54e772a15e6298f669"
  is: 0
  says: the signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: no-setter
  selector: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  fn: setSignerAccount(address)
  absent: true
  says: no setSignerAccount selector in the runtime code
  for:
  - justification
  - notes
- id: no1271
  bytecode: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: withdrawal
  tx: "0xea13d21bb806c9c3df542813df8d790ceb5c59876d9e703424e31044365d0812"
  to: "0x738014d1320c063b3c0ee041b5655a03b0897562"
  ok: true
  says: a user, not the signer, sent a signed withdrawal
  for:
  - evidence-3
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
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Users deposit here and withdraw with a message signed by one signer key, stored at deployment. No function writes it again. If that key's account takes real code, every signed withdrawal fails; users send the call and cannot make the key vouch.

## Evidence

- [withdraw](https://etherscan.io/address/0x738014d1320c063b3c0ee041b5655a03b0897562#code) recovers the signer of a message and compares it with the stored signer; no setter writes that slot.
- The [signer](https://etherscan.io/address/0x02125EE0E3b6D3515Eb54b54E772a15e6298F669) has no code and has never sent a transaction.
- A [withdrawal](https://etherscan.io/tx/0xea13d21bb806c9c3df542813df8d790ceb5c59876d9e703424e31044365d0812) was sent by a user, not by the signer.

## Reviewer notes

### Mechanism

withdraw (0xfe55892d) builds a message hash from the caller and its arguments, applies the Ethereum signed-message prefix, recovers the signer and requires it to equal signerAccount, kept in slot 5. The code reads slot 5 in two places, the getter and an internal function, and its SSTORE sites write other slots only, so only the constructor set it. There is no DELEGATECALL and no proxy slot. Users send withdraw; they lose the signed exit when the key does not vouch, and cannot make it vouch: third-party.

### Checks

- eth_getCode at block 26,680,000: 12,319 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x738014d1320c063b3c0ee041b5655a03b0897562: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $1

- The signer is read from slot 5 (the bytecode check, and the slot itself), and signerAccount() returns it.
- Ruled out: an ERC-1271 path (no 1626ba7e); a setter (no write to slot 5 in the code).
- Read from the decompile and the dispatcher; no override run of a withdrawal.

### Questions

- What withdraw pays (ETH or a token) and whose the balance is: the decompile shows owner-only functions that send the contract's ETH, USDT and USDC to the owner, so users' funds may not be locked, but those functions were not run.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block.
