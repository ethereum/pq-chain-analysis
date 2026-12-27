---
id: teafipaymaster-9e98911f-rotate-signer-before-migrating
format: 2
title: TeaFi paymaster refuses operator keys that move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an operator account moves to real code; the live admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e98911f5083ca67fece3df35c677298349e8664'
  name: TeaFiPaymaster
  project: teafi
  code: bytecode
  code_url: https://etherscan.io/address/0x9e98911f5083ca67fece3df35c677298349e8664#code
  copies: 2
  family: d8b534c4339a7f0d34f59cf2bc747021
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the operator role to a new key and revoke the old one before an operator's account moves to real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the contract is an ERC-4337 paymaster with validatePaymasterUserOp
  for:
  - what
- id: ec
  bytecode: '0x9e98911f5083ca67fece3df35c677298349e8664'
  has: 6001888888886040516000815260200160405260405161279a9493929190613ff9565b6020604051602081039080840390855afa158015
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0x9e98911f5083ca67fece3df35c677298349e8664'
  has: 50509050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16148061236657506123647f97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b92960001b8261118f565b155b156123785760019750505050506123a2565b
  says: after the recovery, a zero signer or one without the operator role makes validation return failure
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x9e98911f5083ca67fece3df35c677298349e8664'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0x9e98911f5083ca67fece3df35c677298349e8664'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
- id: opmembers
  call: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is:
  - '0xbf529dd6bf805234954a6fba81f781e90357b819'
  - '0xcd51f772e745ba62fb7a6531984b1c147ee39040'
  says: two accounts hold the operator role
  for:
  - what
- id: op1code
  code: '0xbf529dd6bf805234954a6fba81f781e90357b819'
  is: empty
  says: the first operator account has no code
  for:
  - notes
- id: op2code
  code: '0xcd51f772e745ba62fb7a6531984b1c147ee39040'
  is: empty
  says: the second operator account has no code
  for:
  - notes
- id: opadmin
  call: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the operator role
  for:
  - action
  - justification
- id: admins
  call: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - '0x600d8e467b5df99bc9090edb928eb6cae69f5f82'
  says: one account holds the default admin role
  for:
  - action
  - justification
- id: admincode
  code: '0x600d8e467b5df99bc9090edb928eb6cae69f5f82'
  is: empty
  says: the admin is an account without code that can call grantRole directly
  for:
  - notes
- id: adminnonce
  nonce: '0x600d8e467b5df99bc9090edb928eb6cae69f5f82'
  is: 58
  says: 'the admin account has sent transactions: it is live'
  for:
  - notes
- id: grant
  selector: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: grantRole(bytes32,address)
  says: grantRole is in the code
  for:
  - action
  - justification
- id: revoke
  selector: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the code
  for:
  - action
- id: paused
  call: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: paused()(bool)
  is: false
  says: the paymaster is not paused
  for:
  - what
- id: ep
  call: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the paymaster serves EntryPoint v0.8
  for:
  - what
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e98911f5083ca67fece3df35c677298349e8664'
  is: 0
  says: the paymaster has no deposit at the EntryPoint to pay gas with
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9e98911f5083ca67fece3df35c677298349e8664'
  is: 0
  says: the paymaster holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e98911f5083ca67fece3df35c677298349e8664'
  is: 0
  says: the paymaster holds no USDC
  for:
  - notes
- id: name
  call: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - TeaFiPaymaster
  - '1'
  - 1
  - '0x9e98911f5083ca67fece3df35c677298349e8664'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's signing domain names it TeaFiPaymaster
  for:
  - name
  - project
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: grantRole(bytes32,address)()
  args: &id001
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x600d8e467b5df99bc9090edb928eb6cae69f5f82'
  is: []
  says: the admin can grant the operator role with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x9e98911f5083ca67fece3df35c677298349e8664'
  fn: grantRole(bytes32,address)()
  args: *id001
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9e98911f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified TeaFiPaymaster (its signing name on chain), read from bytecode: it sponsors a user
    operation only when ecrecover returns an account with the operator role (two holders); no ERC-1271. The live
    admin 0x600d... (58 txs) alone grants the role, so operators can be rotated first: migration notice, LOW to
    INFORMATIONAL, same pattern. The card states it is not paused but idle, with no EntryPoint deposit and $0 held
    (the row''s $13 is not supported at this address). Refuter agreed; no corrections. Copies 0x8a216d28 and 0xd9af4ce3
    have their own cards. Candidate: bytecode evidence; whose open.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode returns failure unless the ecrecover signer holds OPERATOR_ROLE (ec, role), with no 1271 selector; the live sole admin administers the role and grantRole/revokeRole exist"
  claims: "441224e5c14c9b2a2e78bb3d3227324f6da8cac566cd2ca6a368270150384ccb"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "1cdba5dbfa2401e2862ed7f5d89f45ba97e6ba2c87245438f2c4493c07b9a41e"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: the live default admin (nonce 58) grants and revokes the operator role by direct calls behind the role check; owner call returns empty, a stranger reverts (new checks ok)."
  claims: "5e6d87ebc031d59ec4bf0eec39ffa0d6a3c44f0dc0801bb72c1385e9eef33244"
related: []
---

## What happens

This TeaFi paymaster sponsors a user operation only with an ECDSA signature from one of its two operator-role accounts; it has no deposit, so it is idle until funded. An operator whose account moves to real code is refused: the recovery runs before any code of the signer.

## Evidence

- The [code](https://etherscan.io/address/0x9e98911f5083ca67fece3df35c677298349e8664#code) recovers the operator signature with ecrecover, requires the operator role, and never asks ERC-1271.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. validatePaymasterUserOp (0x52b7512c, EntryPoint v0.8 layout) builds an EIP-712 digest and recovers the signer through the ecrecover precompile with all remaining gas (GAS STATICCALL right after the 0x01 push, OpenZeppelin tryRecover). It then returns 1 (signature failure) when the recovered address is zero or hasRole(OPERATOR_ROLE, signer) is false (PUSH32 of the role, jump to the role read at 0x118f), before a per-operator user nonce check. OPERATOR_ROLE members at the block: 0xbf529dd6bf805234954a6fba81f781e90357b819 and 0xcd51f772e745ba62fb7a6531984b1c147ee39040, both without code and nonce 0 (they only sign). The role admin is DEFAULT_ADMIN_ROLE, held only by 0x600d8e467b5df99bc9090edb928eb6cae69f5f82, an account without code that has sent 58 transactions; grantRole and revokeRole are in the code. paused() is false. entryPoint() is 0x4337084d9e255ff0702461cf8895ce9e3b5ff108 and the paymaster's deposit there is 0; it holds 0 ETH and 0 USDC, so it sponsors nothing until funded.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an operator already with code: both operators have empty code at the block.
- Ruled out: a pause or closed path: paused() is false and the admin key is live; the missing deposit is the only reason it is idle.
- Ruled out: unused implementation: the address is not a proxy target, and its roles are set at the block.
- Ruled out: copies: the same mechanism runs at 0x8a216d289e3b7bda9a72eecf13bd0b75d882955d and 0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143, each with its own card.

### Questions

- Whose money would be at stake once funded is not established: the paymaster holds nothing at the block, and the withdraw functions were not read to show who can move funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: #5704 ruling (AGENTS.md ruling 1 of 2026-12-23): the live default admin replaces an operator signer by a direct call behind the role check, so the card is covered; unfixed dropped.
