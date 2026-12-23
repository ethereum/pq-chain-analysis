---
id: contract-3f093ed7-rotate-signer-before-migrating
format: 2
title: Paymaster signer key must rotate before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Approvals from a signer stop counting once its account takes real code; a role holder can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  code: bytecode
  code_url: https://etherscan.io/address/0x3f093ed7e851ddac90b7f77e6580f7343e209d3c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: no-vouch
action: Replace a signer with addSigner and removeSigner before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: validate-fn
  selector: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the code has the ERC-4337 paymaster validation function
  for:
  - what
- id: ecdsa
  bytecode: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (staticcall with all gas), the only signature check it has
  for:
  - evidence-1
  - justification
  - what
- id: signer-map
  bytecode: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  has: 5f90815260016020526040812054
  says: the recovered address is looked up in the mapping at storage slot 1
  for:
  - evidence-1
  - justification
  - what
- id: signer-on
  call: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  fn: signers(address)(bool)
  args:
  - '0xb1e54d793e6bd63574ed5232af9080625eebf3d8'
  is: true
  says: the address 0xb1e5... is a stored signer
  for:
  - what
- id: no-1271
  bytecode: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: add-fn
  selector: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  fn: addSigner(address)
  says: the code has addSigner
  for:
  - action
  - justification
  - what
- id: remove-fn
  selector: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  fn: removeSigner(address)
  says: the code has removeSigner
  for:
  - action
  - justification
  - what
- id: gate
  bytecode: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  has: 5b610cf55f3361089e565b158015610d165750610d145f516020612ac15f395f51905f523361089e565b
  says: addSigner passes only if the caller holds role 0 or a second role read from the code's constants
  for:
  - action
  - justification
  - what
- id: manager-role
  bytecode: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  has: 241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08
  says: the second role is MANAGER_ROLE, whose constant is in the code
  for:
  - what
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  is: 19960002402780195
  says: the paymaster has about 0.02 ETH deposited at the EntryPoint to pay sponsored gas
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0x3f093ed7e851ddac90b7f77e6580f7343e209d3c'
  has: 'f465c77e'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3f093ed7, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paymaster signer key must rotate before its account moves to real code. This paymaster sponsors gas
    for user operations that a stored signer key approves with an ECDSA signature. A signer whose account takes
    real code stops counting; an EIP-7702 delegation keeps working. Admin or manager role holders can replace signers.
    Replace a signer with addSigner and removeSigner before that signer''s account moves to real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer key in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "474265096bfe90a5f25c5261c1b6759aae9034943512560bb2795089270df1f7"
related: []
---

## What happens

This paymaster sponsors gas for user operations that a stored signer key approves with an ECDSA signature; admin or manager role holders can replace signers. If a signer's account takes real code it stops counting; the check runs in the bundler's transaction, so no vouch can be set.

## Evidence

- The [unverified code](https://etherscan.io/address/0x3f093ed7e851ddac90b7f77e6580f7343e209d3c#code) recovers each approval with ECDSA and looks the address up in a signers list.
- The paymaster has about 0.02 ETH [deposited at the EntryPoint](https://etherscan.io/address/0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789#readContract) to pay for sponsored gas.

## Reviewer notes

### Mechanism

The code is unverified; this is read from the bytecode (OpenZeppelin-style ECDSA). validatePaymasterUserOp recovers the signer of the hash with ecrecover (staticcall to address 1 with all gas, malleable-s guard 0x7fff..20a0), then reads the mapping at storage slot 1 (keccak(signer . 1)) and flags the operation as failed when the entry is false. The code holds no ERC-1271 selector and makes only two staticcalls: EntryPoint balanceOf and ecrecover. addSigner and removeSigner require hasRole(DEFAULT_ADMIN_ROLE, caller) or hasRole(MANAGER_ROLE, caller). The stored signer 0xb1e5...d3f8 is true in the map, has no code and has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the bytecode has neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a signer set that nothing can change: addSigner and removeSigner exist, gated by two roles; who holds them is not established (see questions).
- Ruled out: the bundler allowlist (isBundlerAllowed) compares the transaction sender, not a recovered signature, so it is not this issue.

### Questions

- Who holds DEFAULT_ADMIN_ROLE (0x00..00) and MANAGER_ROLE (0x241ecf16...1b08) on 0x3f093ed7e851ddac90b7f77e6580f7343e209d3c at block 26,438,999? Needs the RoleGranted and RoleRevoked logs of this address from its deployment; hasRole on the transaction sender 0x433702256B464248DcbE403C1334757BE4eD9F26 and the signer is false for both roles. With no live holder nobody can replace the signer and the issue is fixed-signer, not rotate-signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
