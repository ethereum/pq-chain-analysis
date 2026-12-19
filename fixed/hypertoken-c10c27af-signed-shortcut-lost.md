---
id: hypertoken-c10c27af-signed-shortcut-lost
format: 2
title: Holders of this dormant HYPER whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  name: HyperToken
  project: hyperlane
  code: verified
  code_url: https://etherscan.io/address/0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c#code
  proxy_of: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb6d532e635aed90efe6844e3a58a5eb11da18f4f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders of this HYPER whose accounts will take real code to call approve directly instead of signing
  a permit.
evidence_level: source
checks:
- id: symbol
  call: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  fn: symbol()(string)
  is: HYPER
  says: the token's symbol is HYPER
  for:
  - what
- id: impl
  storage: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  says: the proxy runs HyperToken 0xb935...1c3c
  for:
  - evidence-1
  - what
- id: permit
  source: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer, requires it to equal owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remote
  source: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  file: contracts/token/libs/TokenRouter.sol
  lines:
  - 54
  - 61
  has: _transferRemote(_destination, _recipient, _amountOrId, msg.value);
  says: transferRemote bridges tokens out on the caller's own call
  for:
  - evidence-2
- id: remote-burn
  source: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  file: contracts/token/HypERC20.sol
  lines:
  - 66
  - 71
  has: _burn(msg.sender, _amount);
  says: bridging out burns the caller's own balance, no signature
  for:
  - evidence-2
- id: mint-path
  source: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  file: contracts/token/HypERC20.sol
  lines:
  - 77
  - 83
  has: _mint(_recipient, _amount);
  says: a message from an enrolled router mints to the recipient
  for:
  - notes
- id: sel-permit
  selector: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - what
- id: no-1271
  bytecode: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: supply-then
  call: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  fn: totalSupply()(uint256)
  at: 23678667
  is: '862191398656035821880982088'
  says: supply was 862,191,398.66 HYPER right after the 2025-10-28 bridge mint
  for:
  - what
- id: supply-now
  call: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  fn: totalSupply()(uint256)
  is: '862191398656035821880982088'
  says: supply is the same 862,191,398.66 HYPER at the block
  for:
  - evidence-3
  - what
- id: supply-later
  call: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  fn: totalSupply()(uint256)
  at: 26538999
  is: '862191398656035821880982088'
  says: supply is still unchanged at block 26,538,999
  for:
  - evidence-3
- id: last-mint
  logs: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  topic: '0xba20947a325f450d232530e5f5fce293e7963499d5309a07cee84a269f2f15a6'
  from: 23678666
  to: 23678666
  count: 1
  says: a bridge mint (ReceivedTransferRemote) at block 23,678,666, the last event found
  for:
  - what
- id: last-tx
  tx: '0x8b23c903c0b6522e10f8e595c00b3f7bae994ad484e8429545d53d98a4ba16d0'
  to: '0xc005dc82818d67af737725bd4bf75435d065d239'
  ok: true
  says: that mint came through the Hyperlane mailbox 0xc005...d239
  for:
  - notes
- id: last-ts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  at: 23678666
  is: '1761687851'
  says: block 23,678,666 is dated 2025-10-28
  for:
  - what
- id: no-transfer
  logs: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no HYPER Transfer here in the last 2,000 blocks before the block
  for:
  - notes
- id: initial-mint
  logs: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 22246943
  to: 22246943
  count: 1
  has: a7eccdb9be08178f896c26b7bbd8c3d4e844d9ba
  says: the 1,000,000,000 HYPER initial mint went to 0xa7ec at deployment
  for:
  - evidence-3
- id: bal-admin
  call: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  is: '494336580810442568193445187'
  says: 0xa7ec holds 494,336,580.81 HYPER
  for:
  - evidence-3
- id: bal-safe
  call: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  fn: balanceOf(address)(uint256)
  args:
  - '0x87fcecb180e0275c22cef213ff301816bb24e74b'
  is: '298813411892000000000000000'
  says: contract 0x87fc...e74b holds 298,813,411.89 HYPER
  for:
  - notes
- id: admin-role
  call: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  is: 'true'
  says: 0xa7ec holds DEFAULT_ADMIN_ROLE on this proxy and can grant MINTER_ROLE
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  min: 9816
  says: '0xa7ec has a nonce of at least 9,816: a live key'
  for:
  - notes
- id: admin-7702
  code: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  is: delegation
  says: 0xa7ec is an EIP-7702-delegated account, whose permits still recover
  for:
  - notes
- id: proxy-owner
  call: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  fn: owner()(address)
  is: '0xf0b850930ede8807e7f472b610b017c187e0e493'
  says: the token's owner on this proxy is 0xf0b8...e493
  for:
  - notes
- id: domains
  call: '0xc10c27afcb915439c27cae54f5f46da48cd71190'
  data: '0x440df4f4'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000a4b100000000000000000000000000000000000000000000000000000000000021050000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000a'
  says: 'domains() returns 42161, 8453, 56 and 10: four remote routers stay enrolled'
  for:
  - notes
- id: mint-role
  source: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  file: contracts/token/extensions/HyperToken.sol
  lines:
  - 69
  - 72
  has: _checkRole(MINTER_ROLE);
  says: mint needs MINTER_ROLE, which the admin role can grant
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: team
  source: '0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c'
  file: contracts/token/extensions/HyperToken.sol
  line: 10
  has: HyperToken - The Hyperlane protocol's token contract.
  says: 'the verified source names the team: HyperToken - The Hyperlane protocol''s token contract.'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c10c27af-1b, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Row added in this review (HYPER proxy on the removed HyperToken implementation 0xb935): permit
    ECDSA only beside approve and transferRemote; dormant, not retired: last event found a bridge mint on 2025-10-28,
    supply 862M unchanged, 8% with unknown holders, four routers enrolled, a live admin can grant a minter. INFORMATIONAL
    PQ-19, liveness. The removal was redone as a notice on the refuter''s objection; the same refuter agreed.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team hyperlane rests on `team`: contracts/token/extensions/HyperToken.sol lines 10-10: /// @title HyperToken - The Hyperlane protocol's token contract."
  claims: "8ef547a2ef68b41b4fa9b52bd49889e2fd906ce2ab2f44fd62347eb1022a625f"
related: []
---

## What happens

This HYPER token, idle since its last event found (a bridge mint on 2025-10-28), lets holders allow spending by an ECDSA-signed permit or by approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xb935c51d1c3500ac799d43cb8e65a06d4bba1c3c#code) sets the caller's own allowance with no signature; transferRemote burns the caller's own tokens to bridge them.
- Its 862,191,398.66 HYPER supply is unchanged through block 26,538,999; [0xa7ec...d9ba](https://etherscan.io/address/0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba) got the initial mint and holds 494.3M and the admin role.

## Reviewer notes

### Mechanism

The proxy (ERC-1967) runs HyperToken 0xb935...1c3c, which inherits HypERC20 (OpenZeppelin ERC20PermitUpgradeable plus Hyperlane's TokenRouter). permit (ERC20PermitUpgradeable.sol lines 56-75) builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (plain ecrecover, line 139, no fixed gas amount) and requires it to equal owner, then sets the allowance. approve (ERC20Upgradeable.sol lines 141-145) sets the caller's own allowance; transferRemote (TokenRouter.sol 54-61) burns the caller's tokens to bridge them (HypERC20.sol 66-71). Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. Dormancy: read in 2,000-block ranges, the address emitted no log from block 23,678,667 to 26,538,999; the last event found is a ReceivedTransferRemote from domain 10 at block 23,678,666 (2025-10-28). totalSupply is 862,191,398.66 HYPER at 23,678,667, 26,438,999 and 26,538,999. Routers for domains 42161, 8453, 56 and 10 stay enrolled, so a bridge message mints here (HypERC20.sol 77-83), and 0xa7ec, which holds DEFAULT_ADMIN_ROLE, can grant MINTER_ROLE (HyperToken.sol 69-72). The proxy's owner() is 0xf0b8...e493.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: removal as retired: the token is dormant, not retired; routers for four chains stay enrolled and the live admin 0xa7ec (nonce 9,816) can grant a minter; its 862M supply is money in other accounts, 69.0M of it outside 0xa7ec and contract 0x87fc...e74b (298.8M).
- Ruled out: an ERC-1271 path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount; no replays are listed for this code.
- Ruled out: another signed path in this token: permit is the only recovery in the source; incoming bridge messages are verified by the mailbox's security module, another contract; mint and burn need roles, no signature.
- Ruled out: the largest holder: 0xa7ec is an EIP-7702-delegated account, so its own permits still recover.
- Ruled out: the held value: the proxy holds nothing ($0); holders' money is the HYPER supply, which is not priced.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: the other HYPER token 0x93a2db22...10f5 runs a sibling implementation with its own state and holders; it has its own card, and this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
