---
id: contract-58f2c9ee-rotate-signer-before-migrating
format: 2
title: Message verifier rejects its signer once that key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  code: bytecode
  code_url: https://etherscan.io/address/0x58f2c9ee48b086539181512a79750a49a9ba433c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb19f00e095b1387061d73751c772bba848d196b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  has: 60015afa1561096c5782516001600160a01b03168015610be35783546001600160a01b031603610bd157
  says: the code calls precompile 1 with all gas, rejects a zero result and requires the recovered address to equal
    the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  fn: signer()(address)
  is: '0x592bcc953f683c4b0a42b0950af1da18aaff55e3'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: slot0
  storage: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  slot: '0x0'
  is: '0x000000000000000000000000592bcc953f683c4b0a42b0950af1da18aaff55e3'
  says: slot 0 holds the signer
  for:
  - notes
- id: signercode
  code: '0x592bcc953f683c4b0a42b0950af1da18aaff55e3'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: setter
  bytecode: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  has: 7f000000000000000000000000b19f00e095b1387061d73751c772bba848d196b1163303
  says: setSigner requires the caller to be the fixed owner 0xb19f...96b1
  for:
  - action
  - evidence-1
  - justification
- id: store
  bytecode: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  has: 81546001600160a01b03191681178255
  says: setSigner writes the new address into the signer slot
  for:
  - notes
- id: setsel
  selector: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  fn: setSigner(address)
  says: the setter's selector is in the code
  for:
  - notes
- id: owner
  call: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  fn: owner()(address)
  is: '0xb19f00e095b1387061d73751c772bba848d196b1'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: ownernonce
  nonce: '0xb19f00e095b1387061d73751c772bba848d196b1'
  min: 108
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: bypass
  bytecode: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  has: 6105cf336110ea565b15610b07
  says: the signature check runs only when the caller is not authorised by the executor check
  for:
  - what
- id: exec
  bytecode: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  has: 604460405180948193632474521560e21b83527fa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: the executor check asks hasRole(ADMIN_ROLE, caller) on the executor
  for:
  - what
- id: execaddr
  call: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  fn: executor()(address)
  is: '0x173272739bd7aa6e4e214714048a9fe699453059'
  says: the executor whose admins can call directly
  for:
  - notes
- id: verify
  bytecode: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  has: 604051630111a9b760e11b8152606060048201528481806106a76064820186611005565b60248201889052604482018790520381837f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c26001600160a01b03165af1
  says: after the check the code calls the receive library 0xc02a...24c2
  for:
  - what
- id: no1271
  selector: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: tx
  tx: '0x23ab13b31a61c61bb82a777f9ab2b34be90d3a96681a9791f7c6ea58d15695f9'
  to: '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  ok: true
  says: a signed submission to this contract succeeded
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x58f2c9ee48b086539181512a79750a49a9ba433c'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-58f2c9ee, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified cross-chain message verifier: accepts a message only when the all-gas recovery matches
    the stored signer, with no ERC-1271 path; the immutable owner (account without code, 108 transactions) replaces
    it with setSigner. The executor and holders of its admin role submit without a signature. Migration notice,
    PQ-17, INFORMATIONAL (from LOW); candidate (bytecode, open questions on the role holders and key holder). Refuter
    agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec and signer show the all-gas recovery compared with slot 0, replaceable by the owner's setSigner; the card names the executor's unsigned path beside it"
  claims: "4d4e7cb8324097a9cc810fbf64fbec22de25690e7cd541e2424ef5c12877631c"
related: []
---

## What happens

It passes cross-chain messages to a receive library when a stored signer key signs them with ECDSA, or when its executor or an account with the executor's admin role calls it directly. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x58f2c9ee48b086539181512a79750a49a9ba433c#code) recovers the signature and requires it to equal the stored signer; the owner can replace that signer.
- A relayer [submitted](https://etherscan.io/tx/0x23ab13b31a61c61bb82a777f9ab2b34be90d3a96681a9791f7c6ea58d15695f9) a signed message to this contract, and it succeeded.

## Reviewer notes

### Mechanism

Unverified code. Function 0x6c64cbfc(bytes,bytes) first asks whether the caller is the executor (immutable 0x1732...3059) or holds ADMIN_ROLE on it (hasRole staticcall); if so it skips the signature. Otherwise it checks the signature form (v 27/28, low s), calls precompile 1 with all remaining gas, requires a non-zero result equal to storage slot 0 (the signer, also returned by signer()), else reverts 0x61330e93. It then calls the receive library (immutable 0xc02a...24c2, also receiveUln()) with selector 0x0223536e and then 0x0894edf1 to record the verification. setSigner(address) 0x6c19e783 requires the caller to equal the immutable owner 0xb19f...96b1, rejects zero, writes slot 0 and emits an event.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selectors 0x1626ba7e and 0x20c13b0b are absent from the code.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS before STATICCALL to address 1), so nothing breaks with nobody migrating.
- Ruled out: a dead owner: the owner is an account without code with nonce 108 at the block, so setSigner can still be called.
- Ruled out: the relayer of the latest transaction using the direct path: 0xfc3f91be... does not hold the executor's ADMIN_ROLE at the block, so it relied on the signature.

### Questions

- Who holds the signer key 0x592bcc953f683c4b0a42b0950af1da18aaff55e3 (nonce 0, no code at the block), and which team runs this verifier?
- Which accounts hold ADMIN_ROLE on the executor 0x173272739bd7aa6e4e214714048a9fe699453059 and could submit messages without a signature (needs the executor's RoleGranted logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
