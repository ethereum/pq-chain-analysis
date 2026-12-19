---
id: contract-bb091a98-rotate-signer-before-migrating
format: 2
title: Signers of signed calls must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Admins can change the signer list by direct call; it is empty now, so nothing stops working today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb091a98711ed7390533093dc8708dc9a5730dbb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Before a signer's account takes real code, change the signer list with the admin call; an EIP-7702 delegation
  still works.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) and passes it all remaining gas
  for:
  - evidence-1
  - what
- id: member-check
  bytecode: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  has: 5f610cb9600483612a9556
  says: the recovered address is looked up in the set stored from slot 4
  for:
  - evidence-1
  - what
- id: member-revert
  bytecode: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  has: 506117ca816119c0565b6117e9578060405163bf18af43
  says: an address that is not in that set ends in a revert with error 0xbf18af43
  for:
  - evidence-1
  - what
- id: erc1271-absent
  bytecode: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 selector
  for:
  - notes
- id: signers-slot
  storage: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  slot: '0x4'
  is: 0
  says: the length of the signer list is zero
  for:
  - evidence-2
  - what
- id: signers-empty
  call: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  data: '0x7ca548c6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer count reads zero
  for:
  - evidence-2
  - justification
  - what
- id: admins-0
  storage: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563'
  is: '0x57c85328e7640176E2837B45Da6df22f995E6ab2'
  says: the first admin in the admin list
  for:
  - what
- id: admins-1
  storage: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564'
  is: '0xe9c41969d13930347cd54cdcbfdda576d95ebdbd'
  says: the second admin in the admin list
  for:
  - what
- id: add-signer-admin
  call: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  data: '0x31cb610500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x57c85328e7640176E2837B45Da6df22f995E6ab2'
  is: 0x
  says: the first admin can call the signer function with a new address and the add flag
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-signer-other
  call: '0xbb091a98711ed7390533093dc8708dc9a5730dbb'
  data: '0x31cb610500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x351c880f'
  says: any other caller is refused with error 0x351c880f
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bb091a98, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signers of signed calls must be rotated before their accounts take real code. Two admin accounts
    manage a signer list by direct calls. A signed call needs ECDSA signatures from addresses in that list, which
    is empty at this block. A signer whose account takes real code is refused; an EIP-7702 delegation still works.
    Before a signer''s account takes real code, change the signer list with the admin call; an EIP-7702 delegation
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Two admin accounts manage a signer list by direct calls. A signed call needs ECDSA signatures from addresses in that list, which is empty at this block. A signer whose account takes real code is refused; an EIP-7702 delegation still works.

## Evidence

- [The code](https://etherscan.io/address/0xbb091a98711ed7390533093dc8708dc9a5730dbb#code) recovers each signature with ECDSA and refuses any address missing from the signer list.
- [The signer list](https://etherscan.io/address/0xbb091a98711ed7390533093dc8708dc9a5730dbb#readContract) holds no address, and an admin can add one by direct call.

## Reviewer notes

### Mechanism

Unverified code (solc 0.8.24), read from its bytecode. Two address sets are kept: the admins (list at slot 0, membership map at slot 1) and the signers (list at slot 4, map at slot 5). Admin functions (add or remove a signer, set the threshold, pause) check the direct caller against the admin set and do no recovery. The one signed entry point (selector 0x6ff11876) recovers each signature with ECDSA, forwarding all gas to the precompile, and reverts unless the recovered address is in the signer set (slot 4/5) and in ascending order. EIP-8151 makes the recovery return nothing for an account with real code, so that signature is refused. Signers at the block: none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code holds neither selector 0x1626ba7e nor 0x20c13b0b, so a signer with code is not asked another way.
- Ruled out: Direct path: the admin functions are direct calls with no recovery, so the admins' own accounts can take real code without effect; the first admin already holds an EIP-7702 delegation.
- Ruled out: Key unset: the signer list is empty, but an admin can add signers (a call from the first admin succeeds at the block), so the path is not closed for good.
- Ruled out: Fixed gas: the recovery forwards all gas, so no fixed-gas fault; the two calls in the last 90 days were admin calls and recovered nothing.
- Ruled out: Value: the address holds no ETH and no priced token at the block.

### Questions

- The code is unverified: the project team could confirm what a signed call executes, who is meant to sign it, and whose funds the contract holds while it runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
