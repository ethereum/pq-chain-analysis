---
id: contract-b0532180-fixed-signer
format: 2
title: Invoices cannot be paid here once the issuer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the issuer's account takes real code; the key is fixed in the code and payers cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c"
  name: "PublicInvoiceExecutor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c#code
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
action: Deploy an invoice contract whose issuer a function can replace, before the issuer's account takes real code; an EIP-7702 delegation is safe.
evidence_level: bytecode
checks:
- id: sel-pay
  selector: "0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c"
  fn: pay((bytes32,address,address,uint256,address,uint256,uint256),bytes)
  says: the runtime code has the pay selector
  for:
  - what
- id: signer-in-code
  bytecode: "0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c"
  has: 90507f000000000000000000000000770b03a0f0a000bdb5c8f388faed8f96e74c648b6001600160a01b031661045a
  says: the issuer is a constant in the runtime code, pushed for the compare with the recovered signer of the invoice digest
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer
  call: "0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c"
  fn: issuer()(address)
  is: "0x770b03A0f0A000bDb5C8F388faed8f96e74c648B"
  says: the issuer key at the block
  for:
  - what
  - evidence-2
- id: signer-code
  code: "0x770b03a0f0a000bdb5c8f388faed8f96e74c648b"
  is: empty
  says: the issuer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0x770b03a0f0a000bdb5c8f388faed8f96e74c648b"
  is: 0
  says: the issuer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: no-setter
  selector: "0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c"
  fn: setIssuer(address)
  absent: true
  says: no setIssuer selector in the runtime code
  for:
  - notes
- id: no1271
  bytecode: "0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: payment
  tx: "0x215686d2eb07251c0277d7d95d41065bdd0ae73b0d776f9598ea83002c1f3441"
  to: "0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c"
  ok: true
  says: a payer, not the issuer, paid a signed invoice
  for:
  - evidence-3
  - what
- id: real-call
  call: "0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c"
  data: '0x9c9a840c71fcbf740a2ea72c420cc2458d5e9f871b7aef6974910817eec87d2a659de025000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000008912b2e0178d30d0507117353e61ccf9f6c9da7e00000000000000000000000000000000000000000000000000000000000dbba00000000000000000000000007edf93822ed91800a6ad698300d7b0295790938800000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000006ae864f000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041200204a0d7c8a088f43dc0e0db2983a90df1f9d5674929a1e8e06ca6be7957ab4e75bc6c493cbb68463fba559ee3a9d883b726c3dfa4cab8e3535a4910bbe3d41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x054054325cdbfc254b7c86dded8d0ff061c7dc2f'
  at: 26276348
  is: '0x'
  says: the real signed call passes in the block before it was sent
  for:
  - what
  - notes
- id: other-signer
  call: "0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c"
  data: '0x9c9a840c71fcbf740a2ea72c420cc2458d5e9f871b7aef6974910817eec87d2a659de025000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000008912b2e0178d30d0507117353e61ccf9f6c9da7e00000000000000000000000000000000000000000000000000000000000dbba00000000000000000000000007edf93822ed91800a6ad698300d7b0295790938800000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000006ae864f000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041200204a0d7c8a088f43dc0e0db2983a90df1f9d5674929a1e8e06ca6be7957ab4e75bc6c493cbb68463fba559ee3a9d883b726c3dfa4cab8e3535a4910bbe3141b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x054054325cdbfc254b7c86dded8d0ff061c7dc2f'
  at: 26276348
  reverts_with: '0x8baa579f'
  says: the same call with one digit of the signature changed is refused
  for:
  - what
  - justification
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: The issuer is a constant among five functions, none a setter; the real payment passes and a changed signature is refused. The payer sends and loses."
  claims: "0d872cc0da59d70af725b3bebb4fb518df21d94c6a9ac1ea5729311df47bed16"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The address has verified source on Etherscan now, so code and name follow it; the issue, rating and other claims hold as the checks show."
  claims: "a441b29a523563955192892572bd6cb487cd0f597c450bc8bc2a97d10c7c4da1"
related: []
---

## What happens

This contract pays an invoice in tokens from the payer to a merchant only when the invoice is signed by one issuer key, written into its code. If that key's account takes real code, every invoice fails. Payers send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [pay](https://etherscan.io/address/0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c#code) recovers the invoice's signer and compares it with a constant issuer; the contract has no setter and no proxy.
- The [issuer](https://etherscan.io/address/0x770b03A0f0A000bDb5C8F388faed8f96e74c648B) has no code and has never sent a transaction.
- An [invoice](https://etherscan.io/tx/0x215686d2eb07251c0277d7d95d41065bdd0ae73b0d776f9598ea83002c1f3441) was paid by a payer, not by the issuer.

## Reviewer notes

### Mechanism

pay (0x9c9a840c) takes an invoice (id, payer, merchant, amount, token, fee, deadline) and a signature. It builds an EIP-712 digest, recovers the signer and requires it to equal issuer, an immutable pushed from the code, records the receipt and moves the payer's tokens. The runtime has five selectors: issuer, a digest helper, eip712Domain, pay and receipts. None writes the issuer, and there is no DELEGATECALL or proxy slot. Payers send pay; they lose the service when the key does not vouch, and cannot make it vouch: third-party. Nothing is held.

### Checks

- eth_getCode at block 26,680,000: 4,406 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Etherscan for 0xb0532180ab0f63dd017fe0620ab5af10cc5dec3c: verified now, name PublicInvoiceExecutor; the card was read from the bytecode.
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0

- The issuer constant is pushed for the compare after the digest (the bytecode check), and issuer() returns the same address.
- Ruled out: an ERC-1271 path (no 1626ba7e); a setter (none of the five selectors writes the key).
- Run on the real payment, one block earlier: it passes, and is refused with one digit of the signature changed, or with another address in place of the constant key.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the code and the state at the block.
- 2026-12-23: confirmed for task #4706 from the code, and the real payment run again with a changed signature and with another key.
- 2026-12-27: code facts corrected (#5760): this address has verified source on Etherscan now, under the name PublicInvoiceExecutor. Nothing else changes.
