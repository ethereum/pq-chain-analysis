---
id: contract-531f18ef-signed-shortcut-lost
format: 2
title: Tokenized Apple share permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x531f18ef892fa89e842afa3b9b8ba0ba870809d8'
  label: DShare
  code: bytecode
  code_url: https://etherscan.io/address/0x531f18ef892fa89e842afa3b9b8ba0ba870809d8#code
  proxy_of: '0xf50def9ba2807f6e9a7ad921c53a29131d73ab75'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by direct call, not permit, once their account runs real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xf50def9ba2807f6e9a7ad921c53a29131d73ab75'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code carries the EIP-2612 permit selector
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  selector: '0xf50def9ba2807f6e9a7ad921c53a29131d73ab75'
  fn: approve(address,uint256)
  says: the implementation's code carries approve's selector, the direct path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xf50def9ba2807f6e9a7ad921c53a29131d73ab75'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no ERC-1271 selector
  for:
  - evidence-1
- id: code
  code: '0xf50def9ba2807f6e9a7ad921c53a29131d73ab75'
  is: contract
  bytes: 13304
  says: the implementation is 13,304 bytes of code
  for:
  - what
- id: supply
  call: '0x531f18ef892fa89e842afa3b9b8ba0ba870809d8'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: name
  call: '0x531f18ef892fa89e842afa3b9b8ba0ba870809d8'
  fn: name()(string)
  args: []
  is: Apple Inc. Common Stock
  says: the token names itself Apple Inc. Common Stock
  for:
  - what
  - whose
- id: impl
  call: '0x1c1f692b06960c72c1956b97fd9689407bf2436c'
  fn: implementation()(address)
  args: []
  is: '0xF50Def9Ba2807f6E9a7aD921c53A29131D73aB75'
  says: the proxy's beacon returns this implementation
  for:
  - proxy_of
- id: beacon
  storage: '0x531f18ef892fa89e842afa3b9b8ba0ba870809d8'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000001c1f692b06960c72c1956b97fd9689407bf2436c'
  says: the proxy's beacon slot names the beacon at 0x1c1f692b
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-531f18ef-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The DShare beacon proxy 0x531f18ef runs the unverified implementation 0xf50def9b, whose runtime code
    carries the EIP-2612 permit selector beside approve''s and no ERC-1271 selector; the refuters exercised permit
    through the proxy (a valid signature sets the allowance, another owner reverts InvalidPermit) and approve by
    direct call, and totalSupply is 0 at the block. PQ-19 migration notice, INFORMATIONAL, a candidate because the
    implementation has no verified source; refuter agrees on the corrected text, card check accepted.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999 as far as the unverified implementation allows: the beacon 0x1c1f692b returns 0xf50def9b, whose runtime code carries the EIP-2612 permit selector (0xd505accf) and approve's (0x095ea7b3) and no ERC-1271 selector; the refuters exercised permit through the proxy (a valid signature sets the allowance, another owner reverts InvalidPermit) and approve returns true, and totalSupply is 0, so the card states the dormancy correctly. The card is a candidate, which is right for bytecode evidence."
  claims: "918fc7854baae9e3a1757116b81e2ab683dc7971b20ac5685c88556d107c4b4c"
related: []
---

## What happens

This token runs an unverified implementation behind a beacon proxy and offers an EIP-2612 permit beside approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No shares exist at the block, and the token names itself Apple Inc. Common Stock.

## Evidence

- The [runtime code](https://etherscan.io/address/0xf50def9ba2807f6e9a7ad921c53a29131d73ab75#code) carries the EIP-2612 permit selector 0xd505accf and approve's 0x095ea7b3, and no ERC-1271 selector.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin BeaconProxy (verified) whose beacon 0x1c1f692b returns the implementation 0xf50def9b, 13,304 bytes of unverified code. The dispatcher carries the EIP-2612 permit selector (0xd505accf) and approve's (0x095ea7b3), and no ERC-1271 selector (0x1626ba7e). The implementation is unverified, so this card rests on the selectors and the standard permit names: an approval signed with ECDSA and recovered by ecrecover. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder cannot use permit; approve is a direct call. The token answers name Apple Inc. Common Stock and totalSupply 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation's code lacks 0x1626ba7e.
- Ruled out: a dead proxy: the beacon answers implementation() and the proxy's code is the standard BeaconProxy.
- Ruled out: a supply to lose: totalSupply is 0 at the block, so this is a notice about the code's path, not about held value.

### Questions

- The implementation 0xf50def9b has no verified source in Sourcify, Blockscout or Routescan, so the permit's body was not read line by line; a reader with Etherscan's verified source, or a decompiler that succeeds on it, can confirm the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
