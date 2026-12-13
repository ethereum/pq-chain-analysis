---
id: contract-aefcf017-rotate-signer-before-migrating
format: 2
title: Sale pool refuses claims if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  code: bytecode
  code_url: https://etherscan.io/address/0xaefcf0171403deb760a2c3a2326cb492094dc4fc#code
  copies: 3
  family: a7bc2fd209499c6011fdf57c4ef5a856
  upgradeable: 'no'
  admin: '0xe962eee9a89bd4f8b1927f1bf904fb2abc3524f8'
value:
  usd: 896
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setNewSigner before the current signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: signerslot
  storage: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  slot: 4
  is: '0x6a85d1efa05c486c44cc4bd1b632707d3321e366'
  says: slot 4 holds the stored signer
  for:
  - evidence-2
  - what
- id: signercall
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: signer()(address)
  is: '0x6a85d1efa05c486c44cc4bd1b632707d3321e366'
  says: signer() returns the same address
  for:
  - notes
- id: signercode
  code: '0x6a85d1efa05c486c44cc4bd1b632707d3321e366'
  is: empty
  says: the signer is an account without code at the block
  for:
  - notes
- id: claimsig
  bytecode: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  has: 5b600454612fa7906001600160a01b031685858561373756
  says: the claim path loads slot 4 (the signer) and passes it to the claim signature check
  for:
  - evidence-1
  - justification
  - what
- id: notsigner
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: claimTokens(address,uint256,bytes)()
  args:
  - '0x1d97c289916ba9aa845a3e277f753419d22d3d92'
  - 1000
  - '0x1df530c63c571441df7f9d4b0b9e324bd2d597719b0cd241001ee3f20d763ca36aeb48a8349896cae9f4faf4f349204c16057bf4f3e4f557225fa6b9aeb2af891c'
  from: '0x1d97c289916ba9aa845a3e277f753419d22d3d92'
  reverts_with: POOL::NOT_ALLOW_TO_CLAIM
  says: a claim whose signature is not the signer's for it is refused
  for:
  - what
- id: buytx
  tx: '0xc0488a162d1f956dd0c447db37353a11130857c1fa549eb70dc77bcbe61c686d'
  to: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  ok: true
  says: a purchase with permission succeeded in block 19,783,130
  for:
  - evidence-2
- id: buyverify
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: verify(address,address,uint256,uint256,bytes)(bool)
  args:
  - '0x6a85d1efa05c486c44cc4bd1b632707d3321e366'
  - '0x1d97c289916ba9aa845a3e277f753419d22d3d92'
  - 511408333333333282192541
  - 0
  - '0x1df530c63c571441df7f9d4b0b9e324bd2d597719b0cd241001ee3f20d763ca36aeb48a8349896cae9f4faf4f349204c16057bf4f3e4f557225fa6b9aeb2af891c'
  is: true
  says: the purchase's permission recovers to the current signer
  for:
  - evidence-2
  - what
- id: ownergate
  bytecode: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  has: 5b6000546001600160a01b0316331461165957600080fd
  says: setNewSigner first requires the caller to be the owner in slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setwrite
  bytecode: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  has: 5b6004805473ffffffffffffffffffffffffffffffffffffffff19166001600160a01b0392909216919091179055
  says: setNewSigner writes the new address into slot 4
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setcall
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  data: '0x0f9c5d9e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe962eee9a89bd4f8b1927f1bf904fb2abc3524f8'
  is: 0x
  says: setNewSigner succeeds when the owner calls it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  data: '0x0f9c5d9e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1d97c289916ba9aa845a3e277f753419d22d3d92'
  reverts: true
  says: setNewSigner reverts for another caller
  for:
  - notes
- id: owner
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: owner()(address)
  is: '0xe962eee9a89bd4f8b1927f1bf904fb2abc3524f8'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xe962eee9a89bd4f8b1927f1bf904fb2abc3524f8'
  is: 117
  says: the owner is a live account that has sent 117 transactions
  for:
  - notes
- id: close
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: closeTime()(uint256)
  is: 1714734000
  says: the sale closed on 2024-05-03 11:00 UTC
  for:
  - what
- id: closeset
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  data: '0x3be3a3f500000000000000000000000000000000000000000000000000000000713fb300'
  from: '0xe962eee9a89bd4f8b1927f1bf904fb2abc3524f8'
  is: 0x
  says: the owner can still change the close time
  for:
  - notes
- id: claimable
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: claimable()(bool)
  is: true
  says: claims are switched on
  for:
  - notes
- id: unclaimed
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: totalUnclaimed()(uint256)
  is: 404023893749999959597637
  says: 404,023.89 sale tokens are recorded as unclaimed
  for:
  - notes
- id: salebal
  call: '0xa7f3508cfcf054cc9cf1440580b78784e07382db'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  is: 0
  says: the pool holds none of the sale token
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  is: 896600000
  says: the pool holds 896.6 USDT
  for:
  - what
- id: refundend
  call: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: refundTokens(address,address,uint256,bytes)()
  args:
  - '0x1d97c289916ba9aa845a3e277f753419d22d3d92'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1000
  - '0x1df530c63c571441df7f9d4b0b9e324bd2d597719b0cd241001ee3f20d763ca36aeb48a8349896cae9f4faf4f349204c16057bf4f3e4f557225fa6b9aeb2af891c'
  from: '0x1d97c289916ba9aa845a3e277f753419d22d3d92'
  reverts_with: POOL:REFUND_ENDED
  says: refunds have ended
  for:
  - notes
- id: no1271
  selector: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call selector
  for:
  - notes
- id: no1271old
  selector: '0xaefcf0171403deb760a2c3a2326cb492094dc4fc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aefcf017, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: an INFORMATIONAL migration notice, not LOW. Nothing breaks unless the
    key holder moves its own account to code.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim path loads slot 4 signer (claimsig), wrong signature refused (notsigner), owner-only setNewSigner writes slot 4 and succeeds from the live owner (setcall, setother)"
  claims: "d658911cc576f67d045942d3fb9ed746d3ec3f902de20ab5b9b9d08231c0a3e2"
related: []
---

## What happens

Buyers purchase and claim from this sale pool with a permission signed by its stored signer key. If that key's account takes real code, they fail; an EIP-7702 delegation keeps working. The owner can set a new signer. The sale closed in May 2024; the pool holds 896.6 USDT, none of the sale token.

## Evidence

- The pool's [code](https://etherscan.io/address/0xaefcf0171403deb760a2c3a2326cb492094dc4fc#code) checks a claim's signature against the stored signer, which the owner can replace.
- A [purchase](https://etherscan.io/tx/0xc0488a162d1f956dd0c447db37353a11130857c1fa549eb70dc77bcbe61c686d) on 2 May 2024 carried a permission signed by the current signer.

## Reviewer notes

### Mechanism

Unverified code (bytecode, no decompiler used). Slot 4 holds the signer, read by signer(). claimTokens (0x49e80422) requires claimable, then at 0x3f5d requires msg.sender == candidate and at 0x3fb4 loads slot 4 and passes it with candidate, amount and signature to the claim signature check (0x3737), reverting POOL::NOT_ALLOW_TO_CLAIM on a mismatch; the token transfer of the sale token (slot 2) follows. The purchase functions with permission check a signature over (buyer, max amount, min amount); verify() returns true for the signer and the signature of a May 2024 purchase. setNewSigner (0x0f9c5d9e, body at 0x1642) requires CALLER == slot 0 (the owner), requires the new signer to differ from the current one (POOL::SIGNER_INVALID), and writes slot 4. The owner is an EOA with 117 transactions; the signer is an EOA that has sent none. State at the block: openTime 2024-05-02 14:00 UTC, closeTime 2024-05-03 11:00 UTC, finalized, claimable, refunds revert POOL:REFUND_ENDED, 404,023.89 sale tokens recorded as unclaimed (totalUnclaimed) while the pool holds none, and 896.6 USDT held. The owner can move closeTime (setCloseTime succeeds from the owner).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: path closed for good: the owner can still change the close time and the signer, and claims stay switched on; claims would need sale tokens sent to the pool, which holds none.
- Ruled out: unused implementation: this address was initialized itself (owner, signer, token and times set) and ran 86 signed purchases in 2024; the two other addresses with this code are not read here.
- Ruled out: a direct path without the signer's permission: a claim with a signature that is not the signer's reverts POOL::NOT_ALLOW_TO_CLAIM.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
