---
id: contract-ebc22c9f-withdraw-needs-no-code
format: 2
title: "Depositors who move their account to code cannot pick up their NFT"
status: candidate
severity: INFORMATIONAL
justification: "Only a depositor that moves its account to code is refused by pickup; the owner can still move deposited tokens."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  name: "MetainboxNFT"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7#code
  proxy_of: "0x13df817c52222e38e8d87c82dff976258d79a682"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x04946deaedb7396b8d3f0ca653ed3638f253287a"
value:
  usd: 156
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell depositors to pick up their NFTs before they move to code; the owner, approved for all, can return one with transferFrom."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x13df817c52222e38e8d87c82dff976258d79a682"
  has: "333b15"
  says: "the implementation reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for: [what, evidence-1]
- id: gate-reason
  bytecode: "0x13df817c52222e38e8d87c82dff976258d79a682"
  has: "74686520706c617965722063616e206e6f74206265206120636f6e7472616374"
  says: "the implementation carries the revert reason the player can not be a contract"
  for: [what, evidence-1]
- id: pickup-selector
  bytecode: "0x13df817c52222e38e8d87c82dff976258d79a682"
  has: "632d29299a"
  says: "the dispatcher pushes the selector 0x2d29299a of the pickup function"
  for: [what, evidence-1]
- id: deposit-selector
  bytecode: "0x13df817c52222e38e8d87c82dff976258d79a682"
  has: "631fc8741d"
  says: "the dispatcher pushes the selector 0x1fc8741d of the deposit function"
  for: [notes]
- id: name
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "name()(string)"
  is: "MetainboxNFT"
  says: "the token contract answers the name MetainboxNFT"
  for: [name, notes]
- id: caller-with-code
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  data: "0x2d29299a0000000000000000000000000000000000000000000000000000000000000002"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "the player can not be a contract"
  says: "pickup called from an address with code reverts at the code-size check"
  for: [what, evidence-2, justification]
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for: [evidence-2]
- id: caller-without-code
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  data: "0x2d29299a0000000000000000000000000000000000000000000000000000000000000002"
  from: "0xcc71bdfc79f5691aa31c619380774b8712672401"
  is: "0x"
  says: "pickup of token 2 called from the depositor, which has no code, succeeds"
  for: [evidence-2, justification]
- id: depositor-code
  code: "0xcc71bdfc79f5691aa31c619380774b8712672401"
  is: "empty"
  says: "the depositor's account has no code today"
  for: [evidence-2]
- id: depositor-nonce
  nonce: "0xcc71bdfc79f5691aa31c619380774b8712672401"
  is: 56
  says: "the depositor's key has sent transactions"
  for: [notes]
- id: depositor-given-code
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  data: "0x2d29299a0000000000000000000000000000000000000000000000000000000000000002"
  from: "0xcc71bdfc79f5691aa31c619380774b8712672401"
  override:
    "0xcc71bdfc79f5691aa31c619380774b8712672401":
      code: "0x00"
  reverts_with: "the player can not be a contract"
  says: "the same call reverts at the code-size check once the same account has code"
  for: [what, evidence-2, justification, action]
- id: token-owner
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "ownerOf(uint256)(address)"
  args:
  - 2
  is: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  says: "token 2 is held by the contract as a deposit"
  for: [evidence-2, notes]
- id: deposit-assets
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "assets(uint256)(uint256,string,uint256,uint256,address,uint256)"
  args:
  - 2
  is:
  - 2
  - "https://metainbox.mypinata.cloud/ipfs/QmboP5HEgj3x33xu9tZxp12aCKQeC7VBq1LAce7Dr3eq8F"
  - 1666580027
  - 1667184827
  - "0xcc71bdfc79f5691aa31c619380774b8712672401"
  - 30
  says: "token 2 was deposited by 0xcc71… on 2022-10-24 and is due back since 2022-10-31"
  for: [evidence-2, notes]
- id: transfer-out-owner
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  data: "0x76890c58000000000000000000000000cc71bdfc79f5691aa31c619380774b87126724010000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcc71bdfc79f5691aa31c619380774b8712672401"
  is: "0x"
  says: "the owner can move the contract's ETH out with transferOut"
  for: [whose, notes]
- id: transfer-out-other
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  data: "0x76890c58000000000000000000000000cc71bdfc79f5691aa31c619380774b87126724010000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Ownable: caller is not the owner"
  says: "another account cannot move the contract's ETH out"
  for: [whose, notes]
- id: erc721
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "supportsInterface(bytes4)(bool)"
  args:
  - "0x80ac58cd"
  is: "true"
  says: "the contract answers as an ERC721 token"
  for: [notes]
- id: held
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  is: 1
  says: "the contract holds one deposited token"
  for: [what, evidence-2, notes]
- id: held-token
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "tokenOfOwnerByIndex(address,uint256)(uint256)"
  args:
  - "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  - 0
  is: 2
  says: "the one token it holds is token 2"
  for: [what, evidence-2, notes]
- id: owner
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "owner()(address)"
  is: "0xcc71bdfc79f5691aa31c619380774b8712672401"
  says: "the owner is the same account that deposited token 2"
  for: [what, evidence-2, notes]
- id: owner-approved
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "isApprovedForAll(address,address)(bool)"
  args:
  - "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  - "0xcc71bdfc79f5691aa31c619380774b8712672401"
  is: "true"
  says: "the owner is approved to move every token the contract holds"
  for: [what, evidence-2, action, notes]
- id: owner-transfer-with-code
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "transferFrom(address,address,uint256)()"
  args:
  - "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  - "0xcc71bdfc79f5691aa31c619380774b8712672401"
  - 2
  from: "0xcc71bdfc79f5691aa31c619380774b8712672401"
  override:
    "0xcc71bdfc79f5691aa31c619380774b8712672401":
      code: "0x00"
  is: "0x"
  says: "the owner moves token 2 to itself with transferFrom even when its account has code"
  for: [what, evidence-2, justification, action, notes]
- id: admin-no-fallback
  call: "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  fn: "transferFrom(address,address,uint256)()"
  args:
  - "0xebc22c9f99b4e5b0d4edac552e176ccf3fcb0be7"
  - "0x04946deaedb7396b8d3f0ca653ed3638f253287a"
  - 2
  from: "0x04946deaedb7396b8d3f0ca653ed3638f253287a"
  reverts_with: "TransparentUpgradeableProxy: admin cannot fallback to proxy target"
  says: "the proxy admin cannot call the token's functions; it can only upgrade"
  for: [notes]
sources:
- who: "skylenet:T-01a28e9c-0aac-7284-945a-3e59b7d059ee, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified NFT contract keeps a depositor's token and returns it in its pickup function, which refuses a caller that has code. A depositor whose account moves to code cannot pick it up; the owner, approved for all the contract's tokens, can still move it. The one token held is the owner's own.

## Evidence

- The [implementation bytecode](https://etherscan.io/address/0x13df817c52222e38e8d87c82dff976258d79a682#code) reads the caller's code size and reverts with "the player can not be a contract".
- [Token 2's depositor](https://etherscan.io/address/0xcc71bdfc79f5691aa31c619380774b8712672401) is refused by pickup with code; as the owner, approved for all, it takes it by transferFrom.

## Reviewer notes

### Mechanism

The proxy at 0xebc22c9f is a verified TransparentUpgradeableProxy that delegates to the unverified implementation 0x13df817c. The implementation's runtime code reads EXTCODESIZE of CALLER (333b) in the deposit function 0x1fc8741d and the pickup function 0x2d29299a, and reverts with "the player can not be a contract" when the caller has code. pickup returns the deposited token to its depositor: it requires msg.sender to be the depositor recorded for the token, the pickup time to have passed, and the contract to own the token, then moves the ERC721 to msg.sender. Token 2 is held by the contract, deposited by 0xcc71bdfc… on 2022-10-24, due back since 2022-10-31. The only ETH out is transferOut, owner-only. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too. The contract answers supportsInterface for ERC721, and isApprovedForAll(contract, owner) is true, so the owner can move any token the contract holds with transferFrom, which reads no code size: an administrator who can pay out, which keeps `funds-locked`. The proxy admin's calls are refused by the proxy ("admin cannot fallback to proxy target"); it can only upgrade. The contract holds one token, token 2, and its depositor is the owner itself, so today nobody else's token is held.

### Checks

- At block 26,664,000: pickup of token 2 from 0xcc71bdfc79f5691aa31c619380774b8712672401 (no code, 56 transactions) succeeds; from WETH it reverts with "the player can not be a contract"; with a state override that gives the depositor one byte of code it reverts the same. ownerOf(2) is the contract; assets(2) gives the depositor and the pickup time 2022-10-31. transferOut from the owner succeeds and from another account reverts with "Ownable: caller is not the owner". The proxy admin is 0x04946deaedb7396b8d3f0ca653ed3638f253287a. balanceOf(contract) is 1 and tokenOfOwnerByIndex(contract, 0) is 2. owner() is 0xcc71bdfc…, the depositor of token 2; isApprovedForAll(contract, owner) is true; transferFrom(contract, owner, 2) sent by the owner succeeds, also with a state override that gives the owner one byte of code. The same call from the proxy admin reverts with "TransparentUpgradeableProxy: admin cannot fallback to proxy target". Only standard ERC721 and Ownable selectors were called; the unverified code was not decompiled.

### Questions

- The implementation is unverified: does any other function return a deposited token to its depositor?

### History

- 2026-12-19: read from its decompilation and filed from #3691.
- 2026-12-22: #4564: the owner is approved for all the contract's tokens and moves token 2, its own deposit, with transferFrom even with code; corrected What happens and Evidence; kept a candidate on the narrowed question.
