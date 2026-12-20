---
id: contract-ba01249b-7702-own-key-only
format: 2
title: "Fee collector's funds lock if it takes this logic as real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xba01249b727d26a74a15410bfba4e1813af5238f#code
  proxy_of: 
  copies: 1
  family: '0x677a3ee9ead11f8e2d2ee2cf345b425044c0d9d00a24008bcebae89f3639c418'
  upgradeable: 
  admin: 
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: bytecode
checks:
- id: "deleg"
  code: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  is: "delegation"
  target: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  is: "contract"
  bytes: 9002
  says: "the delegate is a 9002-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  has: "30610957565b936001600160a01b031690565b6001600160a01b0384161490816112d457"
  says: "the initializer compares the recovered signer with the account itself"
  for:
  - what
  - evidence-1
- id: "role-call"
  call: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  data: "0x1a695230000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xe2517d3f"
  says: "transfer(token) from another address reverts with the AccessControl error"
  for:
  - what
  - evidence-1
- id: "admins"
  call: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "1"
  says: "one address holds the admin role"
  for:
  - what
  - notes
- id: "admin-self"
  call: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0"
  is: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  says: "the admin is the account itself"
  for:
  - what
  - notes
- id: "sel-change-admin"
  bytecode: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  has: "638f283970"
  says: "the delegate dispatches changeAdmin(address), which only an admin can call"
  for:
  - notes
- id: "sel-transfer"
  selector: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  fn: "transfer(address)"
  says: "the delegate moves tokens through transfer(address)"
  for:
  - what
  - notes
- id: "sel-ether"
  selector: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  fn: "transferEther()"
  says: "the delegate moves ETH through transferEther()"
  for:
  - what
  - notes
- id: "sel-init"
  selector: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  fn: "initialize(address,uint256,bytes)"
  says: "the delegate has the signed initializer"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xba01249b727d26a74a15410bfba4e1813af5238f"
  is: "7141867559244976"
  says: "the account holds 0.007142 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  is: 18
  says: "the account has sent 18 transactions"
  for:
  - evidence-2
- id: "eip"
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for:
  - action
  - justification
  - what
- id: "eip3607"
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for:
  - what
sources:
- who: "skylenet:T-01a28ea5-ff0c-74e0-843d-6f6cf644e3f1, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the initializer recovery is compared with ADDRESS (own); transfer and transferEther are role-gated, another caller reverts (role-call), and the admin role's only member is the account"
  claims: "3db1214f5d54ad8d0f21e267ffd2b3ffdb2b4863b6cbfaa87d16d288d44411bc"
related: []
---

## What happens

This account delegates through EIP-7702 to fee-collector logic whose initializer recovers the account itself and makes it the admin role's only member; the admin pays out only to the stored fee collector. As real code its key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x98ac531df680f5354e0242f59862f298ccf8e775#code) compares the recovered initializer with the account itself and, at initialization, gives the admin role to the account.
- This [account](https://etherscan.io/address/0xba01249b727d26a74a15410bfba4e1813af5238f) delegates to that code, has sent 18 transactions and holds 0.007142 ETH.

## Reviewer notes

### Mechanism

The delegate (9,002 bytes, no verified source) initializes once: it recovers the signer of the initialization data through the 0x01 precompile and requires it to equal ADDRESS, then grants DEFAULT_ADMIN_ROLE to address(this) only. transfer(address) and transferEther() are onlyRole(DEFAULT_ADMIN_ROLE) and send the whole token or ETH balance to the stored fee collector. Every role change (grantRole, changeAdmin) is itself onlyRole(DEFAULT_ADMIN_ROLE), and at the block the role's only member is the account itself. A call to transfer(token) from another address reverts AccessControlUnauthorizedAccount. No stored key and no ERC-1271 path stand beside the account's own recovery. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot run its initializer or move the funds.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (1) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
- 2026-12-19: #3776: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call; the admin role's members read at the block (one, the account itself), now two checks, with changeAdmin named; the payout goes only to the stored fee collector; `copies` is the finder's scan count and stays unconfirmed until its list is published.
