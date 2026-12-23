---
id: contract-20011abe-fixed-signer
format: 2
title: Signed payments stop here once the authorizer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the authorizer's account takes real code; the key is fixed in the code and payers cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x20011abef588e6c2b4bfd3079ebc77bceec53f2c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x20011abef588e6c2b4bfd3079ebc77bceec53f2c#code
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
action: Deploy a new contract whose authorizer a function can replace, before its account takes real code; an EIP-7702 delegation is safe.
evidence_level: bytecode
checks:
- id: pay-fn
  bytecode: "0x20011abef588e6c2b4bfd3079ebc77bceec53f2c"
  has: 6358afb37a
  says: the dispatcher has the payment function 0x58afb37a
  for:
  - what
- id: signer-in-code
  bytecode: "0x20011abef588e6c2b4bfd3079ebc77bceec53f2c"
  has: 60015afa15610797575f517f000000000000000000000000c465145d68c2c2450ab2d22451e8c5c12df550306001600160a01b0390811691161415
  says: the answer of the recovery precompile is compared with a constant authorizer in the runtime code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer
  call: "0x20011abef588e6c2b4bfd3079ebc77bceec53f2c"
  fn: authorizer()(address)
  is: "0xC465145D68C2c2450ab2d22451E8c5c12Df55030"
  says: the authorizer key at the block
  for:
  - what
  - evidence-2
- id: signer-code
  code: "0xc465145d68c2c2450ab2d22451e8c5c12df55030"
  is: empty
  says: the authorizer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0xc465145d68c2c2450ab2d22451e8c5c12df55030"
  is: 0
  says: the authorizer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: usdc
  call: "0x20011abef588e6c2b4bfd3079ebc77bceec53f2c"
  fn: allowedToken(address)(bool)
  args:
  - "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  is: "true"
  says: USDC is an allowed payment token
  for:
  - what
- id: no-setter
  selector: "0x20011abef588e6c2b4bfd3079ebc77bceec53f2c"
  fn: setAuthorizer(address)
  absent: true
  says: no setAuthorizer selector in the runtime code
  for:
  - notes
- id: no1271
  bytecode: "0x20011abef588e6c2b4bfd3079ebc77bceec53f2c"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: payment
  tx: "0x19fd5d67edcdc97c2fcfbb7f3f74075ac58c021e874b7aaa25388573ece93900"
  to: "0x20011abef588e6c2b4bfd3079ebc77bceec53f2c"
  ok: true
  says: a payer, not the authorizer, sent a signed payment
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
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The authorizer is a constant, no function writes it, and the real payment is refused with another key in its place. The payer sends and loses."
  claims: "2a2091175621af94f1b38ff13e430bccb86410d747d70ee3fbf5d12f010af388"
related: []
---

## What happens

This contract takes payments in ETH, USDC or USDT only with a payment signed by one authorizer key, written into its code. If that key's account takes real code, every payment fails. Payers send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- The [payment function](https://etherscan.io/address/0x20011abef588e6c2b4bfd3079ebc77bceec53f2c#code) compares the recovered signer with a constant authorizer; the contract has no setter and no proxy.
- The [authorizer](https://etherscan.io/address/0xC465145D68C2c2450ab2d22451E8c5c12Df55030) has no code and has never sent a transaction.
- A [payment](https://etherscan.io/tx/0x19fd5d67edcdc97c2fcfbb7f3f74075ac58c021e874b7aaa25388573ece93900) was sent by a payer, not by the authorizer.

## Reviewer notes

### Mechanism

The payment function (0x58afb37a, name unknown) checks a deadline, a constant policy digest and a one-time id, recovers the signer with the precompile and requires it to equal the authorizer, an immutable pushed from the code. The getters are authorizer, treasury, policyDigest, allowedToken, consumed and the domain separator. No function writes the authorizer, and there is no DELEGATECALL or proxy slot, so only a new deployment changes it. Payers send the call; they lose the service when the key does not vouch, and cannot make it vouch: third-party. The contract holds nothing.

### Checks

- eth_getCode at block 26,680,000: 3,924 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x20011abef588e6c2b4bfd3079ebc77bceec53f2c: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0

- The authorizer constant is compared with the precompile's answer (the bytecode check), and authorizer() returns the same address.
- Ruled out: an ERC-1271 path (no 1626ba7e); a setter (no function writes the authorizer).
- Run on the real payment, one block earlier, with its ETH: it passes, and is refused with another address in place of the constant key, or from another sender.
- That payment's ETH went out in the same call: 98.8% to the payee named in it, the rest to the treasury. Nothing stays here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block.
- 2026-12-23: confirmed for task #4706 from the code, and the real payment run again with another key.
