---
id: contract-3b60426e-rotate-signer-before-migrating
format: 2
title: Signed token function stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b60426e4ae4ad7ecb082c31826e43f028ca0365#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f01d0764d30c3d9de10aa353d4a18b83b15e23b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the stored signer before the account holding that key takes real code; the owner can do it (selector
  0x0ba88c98).
evidence_level: bytecode
checks:
- id: erc1155
  selector: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  fn: safeTransferFrom(address,address,uint256,uint256,bytes)
  says: the contract has the ERC-1155 safeTransferFrom selector
  for:
  - what
- id: sign-sel
  says: the dispatcher has an entry for selector 0x4c996e4b, the function that takes the signature
  bytecode: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  has: 634c996e4b14
  for:
  - what
- id: compare
  bytecode: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  has: 5b6006546001600160a01b0316611b35848461351f565b6001600160a01b031614611b8557
  says: the signature is recovered by the ECDSA routine and its address is compared with storage slot 6; a mismatch
    skips the next step
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  slot: '0x6'
  is: '0x00000000000000000000000004724541f658f6c4b58c644f9a3191a60e66092d'
  says: slot 6 holds the signer address 0x0472...092d
  for:
  - evidence-1
  - evidence-2
  - what
- id: signer-code
  code: '0x04724541f658f6c4b58c644f9a3191a60e66092d'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x04724541f658f6c4b58c644f9a3191a60e66092d'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: setter
  bytecode: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  has: 5b60016112cb81336125d7565b6112d457600080fd5b50600680546001600160a01b0319166001600160a01b0392909216919091179055
  says: a function requires hasRole(1, caller) and then writes the address it was given into slot 6
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-sel
  says: the dispatcher has an entry for selector 0x0ba88c98, the signer-replacing function
  bytecode: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  has: 630ba88c9814
  for:
  - action
- id: member
  call: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0'
  is: '0x4f01d0764D30C3d9De10aa353D4a18b83b15E23b'
  says: the first member of role 1 is 0x4f01...e23b
  for:
  - action
  - evidence-3
  - justification
  - what
- id: count
  call: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '1'
  says: role 1 has one member
  for:
  - evidence-3
- id: owner
  call: '0x3b60426e4ae4ad7ecb082c31826e43f028ca0365'
  fn: owner()(address)
  is: '0x4f01d0764D30C3d9De10aa353D4a18b83b15E23b'
  says: the owner is the same account
  for:
  - action
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3b60426e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signed token function stops if its signer''s account takes real code. This ERC-1155 token contract
    has a function that checks a signature from one stored signer address with ECDSA before it acts. If that signer''s
    account takes real code, its signatures stop counting until the owner sets a new signer; an EIP-7702 delegation
    keeps working. Replace the stored signer before the account holding that key takes real code; the owner can
    do it (selector INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This ERC-1155 token contract has a function that checks a signature from one stored signer address with ECDSA before it acts. If that signer's account takes real code, its signatures stop counting until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x3b60426e4ae4ad7ecb082c31826e43f028ca0365#code) recovers the signer with ECDSA and compares it with the address stored in slot 6.
- Slot 6 holds [0x0472...092d](https://etherscan.io/address/0x04724541f658f6c4b58c644f9a3191a60e66092d), an account with no code that has never sent a transaction.
- The same slot is written by one role-gated function; [the owner](https://etherscan.io/address/0x4f01d0764d30c3d9de10aa353d4a18b83b15e23b) is the only holder of that role.

## Reviewer notes

### Mechanism

From bytecode (the code is not verified). Selector 0x4c996e4b takes three words and a bytes signature. After its sale, pack and balance checks, it loads storage slot 6, calls the OpenZeppelin ECDSA.recover routine (revert text 'ECDSA: invalid signature length') and reverts with 'VampyrNft: !signer' unless the recovered address equals slot 6, then calls an internal routine. Slot 6 is 0x0472...092d at the block; slot 6 is written by selector 0x0ba88c98 (takes one address), which first requires hasRole(1, caller) of the contract's AccessControl. Role 1 has one member, 0x4f01...e23b, which is also owner() and the role-0 member. A second ECDSA call (selector 0x7069f0bc) only returns the recovered address. A Dec 2020 transaction calling selector 0x4c996e4b succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: selectors 0x1626ba7e and 0x20c13b0b are absent from the code, and the recovered address goes straight to the comparison with slot 6.
- Ruled out: key-state: slot 6 is set; the signer has no code and nonce 0 at the block, so it is presumed live.
- Ruled out: setter: its bytes write slot 6 behind hasRole(1, caller); the only role-1 member is an account with 446 sent transactions, so the path is open.
- Ruled out: gas: the recovery is a STATICCALL with the GAS opcode (all gas forwarded), no fixed amount; no replay in the dossier; so no PQ-14 or PQ-18 card beside this one.
- Ruled out: unused-implementation, proxies, children: not a proxy and no delegatecall (scan: delegatecalls 0), its own state is set and a transaction in Dec 2020 called its signed function; no copies.
- Ruled out: use: the only call in the last 90 days (tx 0x1726f579...42c2, 2026-09-25) came through an account's execute call and recovered nothing there; the table shows recoveries from Dec 2020 to Jan 2021 only.
- Ruled out: direct-path: other selectors (buy 0xa59ac6dd, an owner-gated mint 0x1b2ef1ca) sell or mint without a signature, but unverified code does not show they do the same act as the signed function; not settled.

### Questions

- Which pack or sale ids are open now? The flags the signed function reads are mappings keyed by ids that are not in the dossier, so the card cannot say whether the signed path is live or dormant.
- Who holds the key of 0x0472...092d? Nothing on chain shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
