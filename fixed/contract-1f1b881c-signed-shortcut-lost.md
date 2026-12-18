---
id: contract-1f1b881c-signed-shortcut-lost
format: 2
title: FreeCity Meta pass operators lose signed mints if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only signed mints stop for an operator whose account takes real code; it can still mint by calling
  mint itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f#code
  proxy_of: '0x3dc6d0ddc7c69ece48bcfbb1f3a5f53de6258441'
  copies: 2
  family: 6cab839a255610ebada27adb64ec8f77
  upgradeable: 'yes'
  admin: '0xa5c6b15e52c1c79876408c5811034ccbd0db4a16'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Mint by a direct call from an operator account once it has real code, or have the admin grant the operator
  role to a new key first.
evidence_level: bytecode
checks:
- id: sigpath
  bytecode: '0x3dc6d0ddc7c69ece48bcfbb1f3a5f53de6258441'
  has: 5b604080516001600160a01b038816602082015290810186905284906060016040516020818303038152906040528051906020012014610d5c5760405162461bcd60e51b81526020600482015260026024820152616e3160f01b6044820152606401610692565b610d7a6000805160206139b88339815191526104e18686868661178a565b610dab5760405162461bcd60e51b8152602060048201526002602482015261371960f11b6044820152606401610692565b610847868661168556
  says: in airdrop the hash of (to, id) must match and the recovered address must hold the role constant at 0x39b8
    before the mint
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x3dc6d0ddc7c69ece48bcfbb1f3a5f53de6258441'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x3dc6d0ddc7c69ece48bcfbb1f3a5f53de6258441'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation's code
  for:
  - what
- id: badsig
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x5ee228dd00000000000000000000000000000000000000000000000000000000c0de81510000000000000000000000000000000000000000000000000000000000000001b05a7ca7cbaace05c6be41d6c9283b2b1a6913ad365569e659b4e43c8e276c94000000000000000000000000000000000000000000000000000000000000001b1ae028e8745c27e5d10160794e0ac4715afa96bd53e2d5883d09a0b9ebd0b6ed77d840380ef409757d904863a527f276f29c2c7b70e3de77bff9634aa625a6a0'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000026e32'
  says: airdrop with a valid signature by a key without the role (0xb741...4e47) reverts with 'n2'
  for:
  - evidence-1
  - justification
  - what
- id: oksig
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x5ee228dd00000000000000000000000000000000000000000000000000000000c0de81510000000000000000000000000000000000000000000000000000000000000001b05a7ca7cbaace05c6be41d6c9283b2b1a6913ad365569e659b4e43c8e276c94000000000000000000000000000000000000000000000000000000000000001b1ae028e8745c27e5d10160794e0ac4715afa96bd53e2d5883d09a0b9ebd0b6ed77d840380ef409757d904863a527f276f29c2c7b70e3de77bff9634aa625a6a0'
  override:
    '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f':
      stateDiff:
        '0xd4fd2d0f9ee53ab693f66cfa3e9a32f19e0bbcbd01e8b717a98c4f4d4b150aa9': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the same call succeeds once the signing key holds OPERATOR_ROLE (its role slot set by override), so the
    path is open
  for:
  - evidence-1
  - what
- id: opcount
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0xca15c87397667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: getRoleMemberCount(OPERATOR_ROLE) is 4
  for:
  - evidence-3
  - what
- id: signerrole
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x91d1485497667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b9290000000000000000000000008daa2fded830088715520ceb49723dd84f7c4c56'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: hasRole(OPERATOR_ROLE, 0x8daa...4c56) is true
  for:
  - evidence-2
  - evidence-3
  - what
- id: signercode
  code: '0x8daa2fded830088715520ceb49723dd84f7c4c56'
  is: empty
  says: the operator account has no code, so a key signs for it
  for:
  - evidence-3
  - what
- id: directmint
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x40c10f1900000000000000000000000000000000000000000000000000000000c0de81510000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8daa2fded830088715520ceb49723dd84f7c4c56'
  is: 0x
  says: mint(address,uint256) called by the operator itself succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opadmin
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x248a9ca397667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  says: getRoleAdmin(OPERATOR_ROLE) is ADMIN_ROLE, whose holders grant and revoke the operator role
  for:
  - action
- id: admin0
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x9010d07ca49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c217750000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000009513dd143609bf73ed2fe88f1052c392141f8e3e'
  says: getRoleMember(ADMIN_ROLE, 0) is 0x9513...8e3e, which can grant the operator role
  for:
  - action
- id: f-admin0-code
  code: '0x9513dd143609bf73ed2fe88f1052c392141f8e3e'
  is: empty
  says: 0x9513...8e3e, which holds ADMIN_ROLE, has no code
  for:
  - action
  - what
- id: f-operator-0
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x9010d07c97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b9290000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000009513dd143609bf73ed2fe88f1052c392141f8e3e'
  says: getRoleMember(OPERATOR_ROLE, 0) is 0x9513...8e3e
  for:
  - what
- id: f-operator-1
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x9010d07c97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b9290000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000008daa2fded830088715520ceb49723dd84f7c4c56'
  says: getRoleMember(OPERATOR_ROLE, 1) is 0x8daa...4c56
  for:
  - what
- id: f-operator-2
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x9010d07c97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b9290000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000451874e32adef74aebe26a481071f781a727e2c9'
  says: getRoleMember(OPERATOR_ROLE, 2) is 0x4518...e2c9
  for:
  - what
- id: f-operator-3
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x9010d07c97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b9290000000000000000000000000000000000000000000000000000000000000003'
  is: '0x0000000000000000000000004e22eba6da868a8756de534ce10a56d68de43998'
  says: getRoleMember(OPERATOR_ROLE, 3) is 0x4e22...3998
  for:
  - what
- id: f-operator-2-code
  code: '0x451874e32adef74aebe26a481071f781a727e2c9'
  is: contract
  says: the operator 0x4518...e2c9 is a contract, so it cannot sign
  for:
  - what
- id: f-operator-3-code
  code: '0x4e22eba6da868a8756de534ce10a56d68de43998'
  is: empty
  says: the operator 0x4e22...3998 has no code, so a key signs for it
  for:
  - what
- id: name
  call: '0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f'
  data: '0x06fdde03'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000124672656543697479204d65746120706173730000000000000000000000000000'
  says: name() returns the string FreeCity Meta pass
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f1b881c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A FreeCity Meta pass contract that mints on an operator''s ECDSA signature (airdrop) and also lets
    an operator mint by a direct call. Moved from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19)
    and re-rated from LOW to INFORMATIONAL: only the signed mint stops for an operator whose account takes real
    code, and the direct mint does the same act. Four operators hold the role; one is a contract. Fix: mint directly,
    or have the admin grant the role to a new key. Candidate at bytecode level. The refuter agreed; no correction
    by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: airdrop's ECDSA operator check (sigpath, badsig, oksig) and the direct operator mint (directmint) hold; four operators read, admin a key"
  claims: "efa76e38d855b82dd6ca9148e73fb110c7f09a0c3eca3edadb646fe237a4f7bc"
related: []
---

## What happens

This FreeCity Meta pass contract mints a pass to an account when an operator signed that account and pass id, checked with ECDSA. Three of its four operators are keys. One whose account takes real code stops counting; an EIP-7702 delegation keeps working. It can still mint by calling mint itself.

## Evidence

- [airdrop](https://etherscan.io/address/0x3dc6d0ddc7c69ece48bcfbb1f3a5f53de6258441#code) recovers the signer with ECDSA and reverts unless that account holds the operator role.
- [mint](https://etherscan.io/address/0x1f1b881ccc12ba3f82845229b8b46269caa9ff9f#code) lets the operator mint the same pass by a direct call, with no signature.
- [0x8daa...4c56](https://etherscan.io/address/0x8daa2fded830088715520ceb49723dd84f7c4c56) is one of four holders of the operator role and has no code.

## Reviewer notes

### Mechanism

Unverified implementation (solc 0.8.9) behind a verified OpenZeppelin transparent proxy, read from the bytecode. airdrop(address,uint256,bytes32,uint8,bytes32,bytes32) (0x5ee228dd, body 0x0cf6) requires keccak256(abi.encode(to, id)) == hash ('n1'), recovers hash with v, r, s (0x178a, 0x20e1; STATICCALL to address 1 with all gas at 0x2184; a zero result reverts 'ECDSA: invalid signature'), requires hasRole(OPERATOR_ROLE, recovered) ('n2'; roles at slot 0x97), then mints one token of id to `to` and records id for `to` (slot 0x196). The transfer hook (0x1bd7) requires 0 < id < 6 ('id error') and, on a mint, that `to` has no recorded id ('already an card'). airdrop has no pause, window, cap, payment or caller check. mint(address,uint256) (0x40c10f19, body 0x0b74) and batchMint(address[],uint256[]) require OPERATOR_ROLE of the caller and run the same internal mint. grantRole and revokeRole require the role's admin role; initialize makes ADMIN_ROLE the admin of OPERATOR_ROLE; setRoleAdmin requires ADMIN_ROLE. At the block four accounts hold OPERATOR_ROLE: 0x9513...8e3e, 0x8daa...4c56 and 0x4e22...3998 have no code; 0x4518...e2c9 is a contract (2,141 bytes) and cannot sign. 0x9513...8e3e, with no code, holds ADMIN_ROLE and can grant or revoke the operator role. With the test key's role slot set, a signature mints to an account without a pass: the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the stored-signer notice (rotate before migrating): mint is a direct twin of the signed act for the same role, with the same internal mint and guards, so the signature is a shortcut.
- Ruled out: an ERC-1271 path: the code's only calls are the two ERC-1155 receiver hooks and the precompile; 0x1626ba7e and its shifted form 0x0b135d3f are not in the code.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL); the dossier lists no replay.
- Ruled out: a closed path: a signature by a test key given the role by a storage override mints at the block to an account with no pass.
- Ruled out: a gate on the caller's code or tx.origin in mint: none in the code.
- Ruled out: a signature rechecked later: it is checked in the call that uses it.
- Ruled out: the study's 1,907 recoveries of 0x8daa...4c56 (to block 19,749,544): a lead, no transaction is cited.
- Ruled out: the other address of this code family: the dossier names none; its state is not read here.

### Questions

- When was airdrop last used through this proxy? The study's table ends at block 19,749,544 for it and does not cover blocks 24,700,000 to 26,339,000; the three latest transactions call setApprovalForAll. Only traces or logs show it.
- Which is the other address of this code family? If it is in use it needs its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
