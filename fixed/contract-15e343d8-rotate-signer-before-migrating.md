---
id: contract-15e343d8-rotate-signer-before-migrating
format: 2
title: Trading contract's oracle key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the oracle key's account takes real code; the admin can grant the oracle role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  code: bytecode
  code_url: https://etherscan.io/address/0x15e343d8cebb2d9b17feb7271bb26e127aa2e537#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2983
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the oracle role to a new key and revoke the old one before the oracle key's account takes real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  has: '600181868686604051600081526020016040526040518085815260200184'
  says: the signature is passed to precompile 1 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  has: 80840390855afa15
  says: the recovery call is given all remaining gas
  for:
  - notes
- id: oracle-sell
  bytecode: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  has: 610e387f68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1826112aa565b
  says: the recovered signer of the first trade function is checked against the oracle role
  for:
  - evidence-1
  - justification
  - what
- id: oracle-buy
  bytecode: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  has: 6115747f68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1826112aa565b
  says: the recovered signer of the second trade function is checked against the oracle role
  for:
  - what
- id: not-oracle
  bytecode: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  has: 7369676e6572206973206e6f7420616e206f7261636c65
  says: a signer outside the role is refused with 'signer is not an oracle'
  for:
  - evidence-1
  - what
- id: role-const
  call: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  data: '0x07e2cea5'
  is: '0x68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1'
  says: the role checked is the contract's ORACLE_ROLE
  for:
  - what
- id: oracle-count
  call: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1'
  is: '1'
  says: the oracle role has one member
  for:
  - evidence-2
- id: oracle-member
  call: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1'
  - '0'
  is: '0x7fee4da20a6aa9d10934f415395bf5911e427847'
  says: the oracle role's member
  for:
  - evidence-2
- id: oracle-code
  code: '0x7fee4da20a6aa9d10934f415395bf5911e427847'
  is: empty
  says: the oracle key's account has no code
  for:
  - evidence-2
- id: role-admin
  call: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the oracle role is managed by the default admin role
  for:
  - action
  - justification
  - what
- id: admin
  call: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x4bed4d66b1a17855d60b3cba81905d16d645a817'
  says: the default admin role is held by this account
  for:
  - action
  - justification
  - what
- id: admin-eoa
  nonce: '0x4bed4d66b1a17855d60b3cba81905d16d645a817'
  min: 833
  says: the admin account has sent transactions, so it is live
  for:
  - action
- id: grant
  selector: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  fn: grantRole(bytes32,address)
  says: the contract has grantRole
  for:
  - action
  - justification
  - what
- id: revoke
  selector: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  fn: revokeRole(bytes32,address)
  says: the contract has revokeRole
  for:
  - action
- id: no-1271
  selector: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no-1271-legacy
  selector: '0x15e343d8cebb2d9b17feb7271bb26e127aa2e537'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through legacy ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15e343d8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2 and path-closed: trading is already impossible because the DEUS Time Token denies
    this contract its minter and burner roles (buy and sell revert today). The card must say the contract is dormant
    and that the token''s admin, the same live account 0x4bed...a817, could restart it by granting those roles back.
    It should stay an INFORMATIONAL notice. (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified DEUS trade contract: buy and sell accept a trade only when the oracle-role key
    signs it, ECDSA only; the default admin (a live account) can give the role to a new key: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. The refuter objected that trading is stopped because the fixed DEUS token
    gives the contract no minter/burner role; the card was first corrected that way, but verify_card showed from
    the bytecode that buy and sell mint and burn the token named in the signed order, not that fixed token, so the
    dormancy wording was removed again and the mechanism says which token is used. Resubmitted (accepted). Bytecode
    evidence, a candidate.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both 0x686e44ae and 0xad43973e recover packed(a0,a3,a2,a4) via precompile 1 and require ORACLE_ROLE (one EOA member); grantRole/revokeRole under live admin 0x4bed"
  claims: "af5e1a3984b7c79b9aad7961954ee15e0a09ee9f3a051443cad69f88b972df94"
related: []
---

## What happens

Both trade functions accept a trade only if the key in its oracle role signs it. If the oracle key's account takes real code, its signatures stop counting; an EIP-7702 delegation still works. The admin account can grant the role to a new key.

## Evidence

- The [contract code](https://etherscan.io/address/0x15e343d8cebb2d9b17feb7271bb26e127aa2e537#code) recovers the signer with ecrecover and refuses it unless it holds the oracle role.
- The oracle role has one member, [0x7fee…7847](https://etherscan.io/address/0x7fee4da20a6aa9d10934f415395bf5911e427847), an account without code.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x686e44ae jumps to 0x0d85: it reverts with 'signature expired' when the block is past a signed block number ; 0x2091 hashes (address, uint, uint, uint), prefixes it with the Ethereum Signed Message header and calls precompile 1 with all gas (GAS STATICCALL); the result goes to 0x12aa, AccessControl's hasRole over the role's member set, with ORACLE_ROLE (keccak of 'ORACLE_ROLE', returned by 0x07e2cea5); on failure it reverts with 'signer is not an oracle'. It then calls burn(caller, amount) (0x9dc29fac at 0xf33) on its first argument, the token address the oracle signs, and transfers a token to the caller (0xa9059cbb). Selector 0xad43973e jumps to 0x14c1, which runs the same expiry, recovery and oracle-role check (0x154b), then calls mint(caller, amount) (0x40c10f19 at 0x1a6f) on its first argument too (DUP13 at 0x1a58 with five locals over the eight arguments, as DUP11 with three locals in the sell path). The role admin of ORACLE_ROLE is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0), whose one member is 0x4bed4d66b1a17855d60b3cba81905d16d645a817, an account without code with 833 transactions; grantRole and revokeRole are present. The oracle role's one member, 0x7fee4da20a6aa9d10934f415395bf5911e427847, has no code and has never sent a transaction; it signs off chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a proxy or an upgrade: the tool reads no proxy and upgradeable no; the code has no delegatecall.
- Ruled out: a gas amount fixed in the code: the recovery gets all remaining gas (GAS STATICCALL at 0x213e), so nothing breaks with nobody migrating.
- Ruled out: an unset or code-holding key: the oracle role has one member with no code, and its admin has no code.

### Questions

- Whose is the DAI the contract holds: buyers' deposits that sellers redeem, or the operator's reserve? A DaiCollector role guards a function whose effect the bytecode reading did not settle.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
