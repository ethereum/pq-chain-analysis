---
id: nova-ec747daf-signed-shortcut-lost
format: 2
title: Nova (USDN) holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec747daf41a4ca4ebe72356592f8301924132907'
  name: Nova
  code: verified
  code_url: https://etherscan.io/address/0xd6daf91924854533574158e7031ccb72d99ff6e5#code
  proxy_of: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 12
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell USDN holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: executed
checks:
- id: impl
  storage: '0xec747daf41a4ca4ebe72356592f8301924132907'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d6daf91924854533574158e7031ccb72d99ff6e5'
  says: the proxy runs implementation 0xd6daf919
  for:
  - what
- id: initialized
  storage: '0xec747daf41a4ca4ebe72356592f8301924132907'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '2'
  says: the proxy is initialized to version 2 (initializeV2 ran)
  for:
  - notes
- id: impl-supply
  call: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation address itself has no token supply
  for:
  - notes
- id: disable-init
  source: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  file: src/v2/Nova.sol
  line: 22
  has: _disableInitializers();
  says: the implementation's constructor disables its own initializers
  for:
  - notes
- id: name
  call: '0xec747daf41a4ca4ebe72356592f8301924132907'
  fn: name()(string)
  is: Nova
  says: the token's name is Nova
  for:
  - what
- id: symbol
  call: '0xec747daf41a4ca4ebe72356592f8301924132907'
  fn: symbol()(string)
  is: USDN
  says: the token's symbol is USDN
  for:
  - what
- id: decimals
  call: '0xec747daf41a4ca4ebe72356592f8301924132907'
  fn: decimals()(uint8)
  is: '6'
  says: the token has 6 decimals
  for:
  - what
- id: supply
  call: '0xec747daf41a4ca4ebe72356592f8301924132907'
  fn: totalSupply()(uint256)
  is: '720000000000'
  says: 720,000 USDN are in supply
  for:
  - what
  - whose
- id: hold-0472
  call: '0xec747daf41a4ca4ebe72356592f8301924132907'
  fn: balanceOf(address)(uint256)
  args:
  - '0x047223b0f9429f865c3a1f1fa1302ee02b44c15f'
  is: '160093735388'
  says: 0x047223b0 holds 160,093.74 USDN
  for:
  - whose
- id: code-0472
  code: '0x047223b0f9429f865c3a1f1fa1302ee02b44c15f'
  is: empty
  says: 'that holder has no code: a key holder'
  for:
  - whose
- id: no-transfers
  logs: '0xec747daf41a4ca4ebe72356592f8301924132907'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no USDN Transfer was logged in blocks 26,437,000 to 26,438,999
  for:
  - notes
- id: permit
  source: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _approve(owner, spender, value);
  says: permit recovers the signer, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 153
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xec747daf41a4ca4ebe72356592f8301924132907'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a plain address can approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-good
  call: '0xec747daf41a4ca4ebe72356592f8301924132907'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x2222222222222222222222222222222222222222'
  - '1000000'
  - '4102444800'
  - '27'
  - '0xcb8fe431a0b64cbaa2210a96bb4257471c7d8a9c85728c4fb804d9cb244dda30'
  - '0x4c6e18b0767da266ac9bff9efc66e5d259aa047f18db4849d4ec0864b93c7431'
  is: []
  says: a permit signed by test key 1 for its own address passes
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xec747daf41a4ca4ebe72356592f8301924132907'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '1000000'
  - '4102444800'
  - '27'
  - '0xcb8fe431a0b64cbaa2210a96bb4257471c7d8a9c85728c4fb804d9cb244dda30'
  - '0x4c6e18b0767da266ac9bff9efc66e5d259aa047f18db4849d4ec0864b93c7431'
  reverts_with: '0x4b800e46'
  says: the same signature naming another owner reverts with ERC2612InvalidSigner
  for:
  - evidence-1
- id: upgrade-role
  source: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  file: src/v2/Nova.sol
  line: 58
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(ADMIN_ROLE) {}
  says: upgrades need ADMIN_ROLE
  for:
  - notes
- id: no-1271
  bytecode: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: mint-role
  source: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  file: src/v2/Nova.sol
  line: 45
  has: function mint(address to, uint256 amount) external onlyRole(AUTHORIZED_CONTRACT_ROLE) {
  says: mint is role-gated with no signature
  for:
  - notes
- id: mint-op-role
  source: '0xd6daf91924854533574158e7031ccb72d99ff6e5'
  file: src/v2/Nova.sol
  line: 38
  has: function mintByOperator(address to, uint256 amount) external onlyRole(OPERATOR_ROLE) {
  says: mintByOperator is role-gated with no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ec747daf, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nova (USDN) proxy running a verified implementation: permit goes only through ECDSA.recover,
    no ERC-1271, and approve works directly: INFORMATIONAL migration notice (PQ-19), re-rated from LOW. Executed:
    a test key''s permit passes and the same signature naming another owner reverts ERC2612InvalidSigner. Supply
    720,000 USDN (6 decimals); the 12 USDT held at the address is separate. Project and role holders not established.
    Author and refuter agree; no corrections by the reader.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (lines 66-71), permit-good/permit-wrong-owner and no-1271 show owner-only ECDSA; approve-call keeps the direct path; hold-0472 and code-0472 back whose users."
  claims: "a0ddc119fdf7133246706a5e5fb14050dfc01e0a6998aac755ffe50fcb9d609f"
related: []
---

## What happens

The Nova (USDN) token, with 720,000 USDN in supply, lets holders grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xd6daf91924854533574158e7031ccb72d99ff6e5#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xd6daf91924854533574158e7031ccb72d99ff6e5#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The EIP-1967 proxy runs the UUPS implementation 0xd6daf919 (Nova: OpenZeppelin 5.1 ERC20PermitUpgradeable with AccessControl). permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with ECDSA.recover (plain ecrecover with all gas, ECDSA.sol line 148) and reverts with ERC2612InvalidSigner unless it equals owner, then sets the allowance. A permit signed at the block by a test key passes as an eth_call, and the same signature naming another owner reverts with ERC2612InvalidSigner. approve (ERC20Upgradeable.sol lines 149-153) sets the caller's own allowance with no signature, and a plain address can call it. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. The implementation holds no isValidSignature selector. A key holder 0x047223b0 holds 160,093.74 USDN at the block. Mint is role-gated (mintByOperator, mint) with no signature; upgrades need ADMIN_ROLE (Nova.sol line 58). No USDN Transfer was logged in blocks 26,437,000 to 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all gas, no fixed amount (ECDSA.sol line 148).
- Ruled out: a signature another party holds and the contract checks later: a permit takes effect when it is submitted; nothing re-checks it.
- Ruled out: a locked balance: a holder with real code keeps transfer and approve as direct calls.
- Ruled out: the implementation 0xd6daf919 as the address in use: its totalSupply is 0 and its constructor disables initializers; this proxy is the token (initialized to version 2).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
