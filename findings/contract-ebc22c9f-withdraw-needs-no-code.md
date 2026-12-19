---
id: contract-ebc22c9f-withdraw-needs-no-code
format: 2
title: "Depositors who move their account to code can never pick up their NFT"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a depositor moves its account to code; then the pickup function refuses it."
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
action: "Tell depositors to pick up their NFTs before they move their accounts to code; the proxy can be upgraded."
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
sources:
- who: "skylenet:T-01a28e9c-0aac-7284-945a-3e59b7d059ee, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gate 333b and reason in the implementation; pickup of token 2 succeeds from the depositor, reverts from WETH and with code on the depositor; token 2 held"
  claims: "bebe6d1ae55789a1023f4346b0b54fddb73d12a01aee548bf129a39cdb4da23c"
related: []
---

## What happens

This unverified NFT contract keeps a depositor's token after the deposit period and returns it in its pickup function, which refuses a caller that has code. A depositor whose account moves to code can never pick up the token it deposited, and the token stays in the contract.

## Evidence

- The [implementation bytecode](https://etherscan.io/address/0x13df817c52222e38e8d87c82dff976258d79a682#code) reads the caller's code size and reverts with "the player can not be a contract".
- [This depositor](https://etherscan.io/address/0xcc71bdfc79f5691aa31c619380774b8712672401) picks up its deposited token 2 today; with code on the same account the call reverts with "the player can not be a contract".

## Reviewer notes

### Mechanism

The proxy at 0xebc22c9f is a verified TransparentUpgradeableProxy that delegates to the unverified implementation 0x13df817c. The implementation's runtime code reads EXTCODESIZE of CALLER (333b) in the deposit function 0x1fc8741d and the pickup function 0x2d29299a, and reverts with "the player can not be a contract" when the caller has code. pickup returns the deposited token to its depositor: it requires msg.sender to be the depositor recorded for the token, the pickup time to have passed, and the contract to own the token, then moves the ERC721 to msg.sender. Token 2 is held by the contract, deposited by 0xcc71bdfc… on 2022-10-24, due back since 2022-10-31. The only ETH out is transferOut, owner-only. An account that adopts code under EIP-8298 keeps it for good, so the token stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: pickup of token 2 from 0xcc71bdfc79f5691aa31c619380774b8712672401 (no code, 56 transactions) succeeds; from WETH it reverts with "the player can not be a contract"; with a state override that gives the depositor one byte of code it reverts the same. ownerOf(2) is the contract; assets(2) gives the depositor and the pickup time 2022-10-31. transferOut from the owner succeeds and from another account reverts with "Ownable: caller is not the owner". The proxy admin is 0x04946deaedb7396b8d3f0ca653ed3638f253287a.

### Questions

- The implementation is unverified: does any other function return a deposited token, or let the owner or proxy admin move it?

### History

- 2026-12-19: read from its decompilation and filed from #3691.
