---
id: unifiedclaimcontract-300b9a69-rotate-signer-before-migrating
format: 2
title: Custodian key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the custodian's account takes real code; setCustodian can replace the key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x300b9a69811b4388801f887b9603b6c4545b8b11'
  name: UnifiedClaimContract
  code: verified
  code_url: https://etherscan.io/address/0x300b9a69811b4388801f887b9603b6c4545b8b11#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the custodian key with setCustodian before the custodian's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x300b9a69811b4388801f887b9603b6c4545b8b11'
  file: project/contracts/UnifiedClaimContract.sol
  line: 92
  has: require(ECDSA.recover(digest, signature) == custodian, "Invalid signature");
  says: the signature is recovered with ECDSA and must give the stored custodian
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x300b9a69811b4388801f887b9603b6c4545b8b11'
  file: project/contracts/UnifiedClaimContract.sol
  line: 72
  has: function claimBatch(ClaimData calldata claimData, bytes calldata signature) external restricted {
  says: claimBatch is the claim function and takes the custodian's signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x300b9a69811b4388801f887b9603b6c4545b8b11'
  file: project/contracts/UnifiedClaimContract.sol
  lines:
  - 59
  - 64
  has: function setCustodian(address _custodian) external restricted {
  says: setCustodian replaces the stored custodian, for callers the access manager allows
  for:
  - action
  - evidence-3
  - justification
- id: custodian
  call: '0x300b9a69811b4388801f887b9603b6c4545b8b11'
  fn: custodian()(address)
  is: '0xa74037699a1e11b5b201801dc1b9a129efd431fd'
  says: the stored custodian
  for:
  - what
- id: custodian-eoa
  code: '0xa74037699a1e11b5b201801dc1b9a129efd431fd'
  is: empty
  says: the custodian has no code at the block, so its signatures still count
  for:
  - justification
  - what
- id: authority
  call: '0x300b9a69811b4388801f887b9603b6c4545b8b11'
  fn: authority()(address)
  is: '0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc'
  says: the access manager that decides who may call the restricted functions
  for:
  - evidence-3
- id: setter-role
  call: '0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x300b9a69811b4388801f887b9603b6c4545b8b11'
  - '0x403f3731'
  is: 801
  says: setCustodian needs role 801 in the access manager
  for:
  - action
  - evidence-3
  - justification
- id: use-tx
  tx: '0x6055959af968bf74dc4f8649ee16d61b73be34335d65fe0f651965f789a74609'
  to: '0x300b9a69811b4388801f887b9603b6c4545b8b11'
  ok: true
  says: a claimBatch call to this contract succeeded at block 26,129,629
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-300b9a69, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Custodian key must be replaced before its account takes real code. Users claim NFTs and tokens from
    the custodian''s wallet with a batch the custodian has signed with ECDSA. If the custodian''s account takes
    real code, its signatures stop counting and claims revert; an EIP-7702 delegation keeps working. Replace the
    custodian key with setCustodian before the custodian''s account moves to real code. INFORMATIONAL PQ-17 (candidate),
    kept from the old entry. Refuter agree.'
related: []
---

## What happens

Users claim NFTs and tokens from the custodian's wallet with a batch the custodian has signed with ECDSA. If the custodian's account takes real code, its signatures stop counting and claims revert; an EIP-7702 delegation keeps working.

## Evidence

- [claimBatch](https://etherscan.io/address/0x300b9a69811b4388801f887b9603b6c4545b8b11#code) accepts a claim only when ECDSA recovery of the signature gives the stored custodian.
- [A claim](https://etherscan.io/tx/0x6055959af968bf74dc4f8649ee16d61b73be34335d65fe0f651965f789a74609) succeeded at block 26,129,629, so the contract is in use.
- [setCustodian](https://etherscan.io/address/0x300b9a69811b4388801f887b9603b6c4545b8b11#code) replaces the stored key; the contract's access manager decides who may call it.

## Reviewer notes

### Mechanism

claimBatch (UnifiedClaimContract.sol, lines 72-109) builds an EIP-712 digest over the caller, the assets, the expiry and a nonce, and requires ECDSA.recover(digest, signature) == custodian (line 92). There is no ERC-1271 branch and no other path that moves the custodian's assets. The custodian is an ordinary account at the block (no code, nonce 1,055). setCustodian (lines 59-64) replaces it and is `restricted`: the contract's AccessManager (authority) maps it to role 801, whose admin role is 0. Under EIP-8151 an account with real code recovers to nothing, so claimBatch reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a custodian with real code: claimBatch has none (line 92).
- Ruled out: a gas finding: the recovery goes through ECDSA.recover and no fixed gas amount appears in the contract.
- Ruled out: a direct claim without a signature: claimBatch is the only function that pays the custodian's assets out (lines 72-109).
- Ruled out: the custodian already has real code: its code is empty at the block.

### Questions

- Who holds role 801 (and its admin role 0) in the access manager 0xCc44E7F3Bd1b8B50807A4915ca5B7590374b29bc at block 26,438,999? Only RoleGranted/RoleRevoked logs show it; without it, who can call setCustodian is not established. Is the custodian's account the project's own wallet?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
