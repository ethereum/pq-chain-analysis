---
id: contract-a39e2c4c-rotate-signer-before-migrating
format: 2
title: Withdrawal signing key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from a commit-role key stop counting once its account takes real code; roles can be regranted
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa39e2c4c287fd09be07501316474cbf7ec1a5dc3'
  code: bytecode
  code_url: https://etherscan.io/address/0xa39e2c4c287fd09be07501316474cbf7ec1a5dc3#code
  proxy_of: '0xd3f68c6e8aee820569d58adf8d85d94489315192'
  copies: 2
  family: 0c177466c4c9622b97ab47551a52283f
  upgradeable: 'yes'
value:
  usd: 1205
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Grant the commit role to a new key with grantRole and revoke the old key before its account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xd3f68c6e8aee820569d58adf8d85d94489315192'
  has: 600060018888888860405160008152602001604052604051611a9194939291906126ed565b6020604051602081039080840390855afa15
  says: the signature is recovered by calling precompile 1 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0xd3f68c6e8aee820569d58adf8d85d94489315192'
  has: 9050610d217f7ea3a5c4de0ff9e8ab2527638400dbea8fc3189c9d94621f830007e0cca4cd1482610a52565b610d57576040517f8baa579f
  says: the recovered address must hold the role 0x7ea3…cd14 (COMMIT_ROLE), otherwise the call reverts
  for:
  - evidence-1
  - what
- id: pay-token
  bytecode: '0xd3f68c6e8aee820569d58adf8d85d94489315192'
  has: 63a9059cbb33
  says: an ERC-20 payout calls transfer to the caller
  for:
  - what
- id: pay-eth
  bytecode: '0xd3f68c6e8aee820569d58adf8d85d94489315192'
  has: 60003373ffffffffffffffffffffffffffffffffffffffff1687604051610621906123fa565b60006040518083038185875af1
  says: an ETH payout sends value to the caller with all gas
  for:
  - what
- id: withdraw-fn
  selector: '0xd3f68c6e8aee820569d58adf8d85d94489315192'
  fn: withdraw(address,address,uint256,uint256,bytes)
  says: the implementation has the withdrawal function
  for:
  - evidence-2
- id: withdraw-tx
  tx: '0x09992d532437f14678b40b0a36bcf485e098690ea3606cd3a449521216982d93'
  to: '0xa39e2c4c287fd09be07501316474cbf7ec1a5dc3'
  ok: true
  says: a call to the withdrawal function succeeded
  for:
  - evidence-2
- id: commit-role
  call: '0xa39e2c4c287fd09be07501316474cbf7ec1a5dc3'
  fn: COMMIT_ROLE()(bytes32)
  is: '0x7ea3a5c4de0ff9e8ab2527638400dbea8fc3189c9d94621f830007e0cca4cd14'
  says: COMMIT_ROLE is 0x7ea3…cd14
  for:
  - notes
- id: holder
  call: '0xa39e2c4c287fd09be07501316474cbf7ec1a5dc3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7ea3a5c4de0ff9e8ab2527638400dbea8fc3189c9d94621f830007e0cca4cd14'
  - '0x704877a400847bd2700440acda5b215f7ad812b1'
  is: true
  says: the account that signed recent withdrawals holds the commit role
  for:
  - what
- id: holder-code
  code: '0x704877a400847bd2700440acda5b215f7ad812b1'
  is: empty
  says: that account holds no code at the block
  for:
  - what
- id: holder-nonce
  nonce: '0x704877a400847bd2700440acda5b215f7ad812b1'
  is: 0
  says: it has never sent a transaction
  for:
  - notes
- id: grant
  selector: '0xd3f68c6e8aee820569d58adf8d85d94489315192'
  fn: grantRole(bytes32,address)
  says: the implementation has grantRole
  for:
  - action
  - justification
- id: revoke
  selector: '0xd3f68c6e8aee820569d58adf8d85d94489315192'
  fn: revokeRole(bytes32,address)
  says: the implementation has revokeRole
  for:
  - action
  - justification
- id: role-admin
  call: '0xa39e2c4c287fd09be07501316474cbf7ec1a5dc3'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7ea3a5c4de0ff9e8ab2527638400dbea8fc3189c9d94621f830007e0cca4cd14'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the commit role is administered by the default admin role
  for:
  - action
  - justification
- id: no-1271
  bytecode: '0xd3f68c6e8aee820569d58adf8d85d94489315192'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a39e2c4c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Withdrawal signing key must be replaced before its account takes real code. A withdrawal pays the
    caller when the signature on it comes from an account that holds the commit role. That account is a plain key
    today. If it takes real code, its signatures stop counting. An EIP-7702 delegation keeps working. Filed INFORMATIONAL
    PQ-17 (rotate-signer-before-migrating), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers via ecrecover and requires hasRole(COMMIT_ROLE); holder is a code-less account, grant/revoke exist, no ERC-1271; admin question stays open as a candidate."
  claims: "8ec5ab4e691097f20806c2296536c87e33449fb32e91c0d055b5183f09cbfd16"
related: []
---

## What happens

A withdrawal pays the caller when the signature on it comes from an account that holds the commit role. That account is a plain key today. If it takes real code, its signatures stop counting. An EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0xd3f68c6e8aee820569d58adf8d85d94489315192#code) recovers the signer with ecrecover and requires that it holds the commit role.
- [A call to the withdrawal function](https://etherscan.io/tx/0x09992d532437f14678b40b0a36bcf485e098690ea3606cd3a449521216982d93) succeeded.

## Reviewer notes

### Mechanism

Unverified; read from the bytecode of the implementation 0xd3f68c6e8aee820569d58adf8d85d94489315192 behind the proxy (EIP-1967 slot). withdraw(address,address,uint256,uint256,bytes) (0x074540da) hashes its arguments with chain id and this address, wraps the hash as an Ethereum signed message, recovers the signer with precompile 1 and requires hasRole(COMMIT_ROLE, signer), else reverts. A failed recovery gives the zero address, which holds no role. It then pays the caller: ERC-20 transfer, or ETH with all gas. The only STATICCALLs in the code are the precompile and the UUPS proxiableUUID check on upgrade; no ERC-1271 selector. Role admin of COMMIT_ROLE is the default admin role. Under EIP-8151 a role holder with real code recovers nothing, so its signed withdrawals revert until another key holds the role.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: none, the isValidSignature selector is absent and the only external staticcall besides ecrecover is the UUPS upgrade check.
- Ruled out: a signature-free way for the signer to do the same act: withdraw needs a signature, and the role holder's own address is only recovered, never checked as caller.
- Ruled out: an implementation that is unused: this proxy is in use, a withdrawal call succeeded.

### Questions

- Who holds the default admin role (0x00..00) and the upgrader role? Only RoleGranted/RoleRevoked logs on the proxy show it (topic 0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d); so the card cannot say who can regrant the commit role, or whether other accounts hold the commit role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
