---
id: contract-c2c6795b-rotate-signer-before-migrating
format: 2
title: Signature check fails if its signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signatures of the stored signer stop passing once its account takes real code; a manager can replace
  the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  code: bytecode
  code_url: https://etherscan.io/address/0xc2c6795bb8621970577ec593b89c9f925872cca0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 38
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner from a manager account to name a new signer before the current signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: sel1271
  bytecode: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  has: 1626ba7e
  says: the code holds the ERC-1271 isValidSignature selector
  for:
  - what
- id: cmp
  bytecode: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  has: 600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415
  says: the code loads the stored address from slot 1 and compares it with the recovered address; a mismatch skips
    the success return
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  has: 60006001878787876040516000815260200160405260405161193b94939291906125b1565b6020604051602081039080840390855afa
  says: the code calls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  fn: signer()(address)
  is: '0x369d63d5fbdcc18d149b51fc0ec4b56230b478d2'
  says: the stored signer at the block is 0x369d63d5fbdcc18d149b51fc0ec4b56230b478d2
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x369d63d5fbdcc18d149b51fc0ec4b56230b478d2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x369d63d5fbdcc18d149b51fc0ec4b56230b478d2'
  is: 153
  says: the signer's account has sent 153 transactions
  for:
  - evidence-2
- id: setter-sel
  bytecode: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  has: 6c19e783
  says: the code holds the setSigner(address) selector
  for:
  - action
  - justification
- id: setter-role
  bytecode: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  has: af290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c
  says: the code holds the manager role id, keccak256('MANAGER'), that gates the setter
  for:
  - action
  - justification
- id: setter-closed
  call: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  fn: setSigner(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'AccessControl: account 0x000000000000000000000000000000000000dead is missing role 0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  says: an account without the manager role cannot call setSigner
  for:
  - action
  - evidence-3
- id: setter-ok
  call: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  fn: setSigner(address)()
  args:
  - '0x369d63d5fbdcc18d149b51fc0ec4b56230b478d2'
  from: '0x33171f49bd4f0f0a276dc93d4257f5c8089e0790'
  says: the deployer's call to setSigner does not revert
  is: []
  for:
  - action
- id: mgr-deployer
  call: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0x33171f49bd4f0f0a276dc93d4257f5c8089e0790'
  is: true
  says: the deployer holds the manager role
  for:
  - evidence-3
- id: mgr-signer
  call: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0x369d63d5fbdcc18d149b51fc0ec4b56230b478d2'
  is: true
  says: the signer holds the manager role
  for:
  - evidence-3
  - whose
- id: admin
  call: '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x33171f49bd4f0f0a276dc93d4257f5c8089e0790'
  is: true
  says: the deployer holds the default admin role, which administers the manager role
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2c6795bb8621970577ec593b89c9f925872cca0'
  is: 20800000000000000
  says: the contract holds 0.0208 WETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2c6795b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract (read from the bytecode): signatures are checked against one stored signer
    with no code; a manager replaces it with setSigner first. A migration notice (PQ-17), re-rated from the old
    LOW to INFORMATIONAL; a candidate. The refuter agreed. The card makes no dormancy claim. The dossier names no
    other copy.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 isValidSignature compares ecrecover with the stored signer (cmp, ecrec, signer checks ok); setSigner is manager-gated and the signer has no code today"
  claims: "e0d2165e955f87ccd4ed0c3fcee983396df4105cf84115546135b59de86ad1f5"
related: []
---

## What happens

This contract answers ERC-1271 signature checks: it accepts a signature when ECDSA recovers its stored signer, 0x369d63…78d2. If that signer's account moves to real code, EIP-8151 stops the recovery and no signature of it passes; an EIP-7702 delegation keeps working.

## Evidence

- [Unverified code](https://etherscan.io/address/0xc2c6795bb8621970577ec593b89c9f925872cca0#code) compares the recovered address with the stored signer.
- [The signer](https://etherscan.io/address/0x369d63d5fbdcc18d149b51fc0ec4b56230b478d2) is an account with no code that has sent 153 transactions.
- [The setter](https://etherscan.io/address/0xc2c6795bb8621970577ec593b89c9f925872cca0#readContract) is closed to non-managers; the deployer and the signer hold the manager role.

## Reviewer notes

### Mechanism

The code (unverified; read from bytecode and a decompiler) implements isValidSignature(bytes32,bytes): it recovers the signer with OpenZeppelin ECDSA (a STATICCALL to precompile 0x01 with all remaining gas), reads the stored signer from the low 20 bytes of storage slot 1 and returns 0x1626ba7e when they are equal, else 0xffffffff. setSigner(address) (0x6c19e783) is restricted to holders of the role keccak256('MANAGER'). Roles are OpenZeppelin AccessControl; the manager role's admin is DEFAULT_ADMIN_ROLE. The contract is not a proxy and not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Gas: the recovery forwards all remaining gas (5a fa), so no fixed-gas fault (PQ-14).
- Ruled out: An ERC-1271 call to the signer: the code makes only two STATICCALLs, one to precompile 0x01 and one to a token's balanceOf; no ERC-1271 path keeps a signer with real code working.
- Ruled out: The ETH and token exits (manager-only functions) need no signature, so the held WETH stays reachable by the managers; they are direct calls by managers, not signed paths.
- Ruled out: Dormancy: the registry sees no call in the 90 days before the block; this was not proved by a state check, so the card does not call it dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
