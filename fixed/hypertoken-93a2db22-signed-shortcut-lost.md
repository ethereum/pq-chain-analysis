---
id: hypertoken-93a2db22-signed-shortcut-lost
format: 2
title: HYPER holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  name: HyperToken
  project: hyperlane
  code: verified
  code_url: https://etherscan.io/address/0x6ea7a6ae662f20a19723acb4d9b25244185873b2#code
  proxy_of: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x478f23b60d1ec4cffe45a7d6a586dba66868cce8'
value:
  usd: 176
  basis: held
activity: {}
impact: liveness
action: Tell HYPER holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: symbol
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: symbol()(string)
  is: HYPER
  says: the token's symbol is HYPER
  for:
  - what
- id: decimals
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
- id: supply
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: totalSupply()(uint256)
  is: '592065638977318177779353852'
  says: 592,065,638.98 HYPER are in supply on this chain
  for:
  - what
- id: impl
  storage: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006ea7a6ae662f20a19723acb4d9b25244185873b2'
  says: the proxy runs HyperToken 0x6ea7...73b2
  for:
  - evidence-1
  - what
- id: hyperlane
  source: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  file: contracts/token/extensions/HyperToken.sol
  lines:
  - 10
  - 13
  has: The Hyperlane protocol's token contract.
  says: the verified source names it the Hyperlane protocol's token
  for:
  - project
  - what
- id: permit
  source: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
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
  source: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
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
  source: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  file: contracts/token/libs/TokenRouter.sol
  lines:
  - 54
  - 61
  has: _transferRemote(_destination, _recipient, _amountOrId, msg.value);
  says: transferRemote bridges tokens out on the caller's own call
  for:
  - evidence-2
  - what
- id: remote-burn
  source: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  file: contracts/token/HypERC20.sol
  lines:
  - 66
  - 71
  has: _burn(msg.sender, _amount);
  says: bridging out burns the caller's own balance, no signature
  for:
  - evidence-2
  - what
- id: sel-permit
  selector: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - what
- id: no-1271
  bytecode: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: hold-1
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcffad3200574698b78f32232aa9d63eabd290703'
  is: '1162280995905998355050751'
  says: 0xcffa...0703 holds 1,162,281.00 HYPER
  for:
  - evidence-3
- id: code-1
  code: '0xcffad3200574698b78f32232aa9d63eabd290703'
  is: empty
  says: 'that holder has no code: a key holder that can still sign'
  for:
  - evidence-3
- id: hold-2
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9642b23ed1e01df1092b92641051881a322f5d4e'
  is: '605856048804525609629216'
  says: 0x9642...5d4e holds 605,856.05 HYPER
  for:
  - evidence-3
- id: code-2
  code: '0x9642b23ed1e01df1092b92641051881a322f5d4e'
  is: empty
  says: 'that holder has no code: a key holder that can still sign'
  for:
  - evidence-3
- id: transfers
  logs: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 2
  says: 2 HYPER transfers in the last 2,000 blocks before the block
  for:
  - evidence-3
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
- who: r-93a2db22, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Row added in this review (HYPER proxy on HyperToken 0x6ea7, the family''s richest in use): permit
    recovers ECDSA only and must equal the named owner (no ERC-1271); approve and transferRemote need no signature;
    592M HYPER held by others, transfers in the last 2,000 blocks. INFORMATIONAL PQ-19, liveness. Refuter agreed.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team hyperlane rests on `hyperlane`: contracts/token/extensions/HyperToken.sol lines 10-13: /// @title HyperToken - The Hyperlane protocol's token contract. /// ..."
  claims: "0f412891c15d9da9558fa8014ec221233b19dabd3eaaf0f09b3ed37a31499c45"
related: []
---

## What happens

Hyperlane's HYPER token lets holders grant an allowance by an ECDSA-signed permit or by calling approve (592,065,638.98 HYPER in supply here). A holder whose account takes real code loses permit; approve and bridging out still work, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6ea7a6ae662f20a19723acb4d9b25244185873b2#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x6ea7a6ae662f20a19723acb4d9b25244185873b2#code) sets the caller's own allowance with no signature; transferRemote burns the caller's own tokens to bridge them.
- Holders such as [0xcffa...0703](https://etherscan.io/address/0xcffad3200574698b78f32232aa9d63eabd290703) (1,162,281 HYPER) have no code today, and transfers continue.

## Reviewer notes

### Mechanism

The proxy (ERC-1967, admin 0x478f...cce8) runs HyperToken 0x6ea7...73b2, which inherits HypERC20 (OpenZeppelin ERC20PermitUpgradeable plus Hyperlane's TokenRouter). permit (ERC20PermitUpgradeable.sol lines 56-75) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (plain ecrecover, ECDSAUpgradeable.sol line 139, no fixed gas amount) and requires it to equal owner, then sets the allowance. approve (ERC20Upgradeable.sol lines 141-145) sets the caller's own allowance with no signature. transferRemote (TokenRouter.sol lines 54-61) bridges the caller's tokens out by burning them (HypERC20.sol lines 66-71), no signature. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount; no replays are listed for this code.
- Ruled out: another signed path in this token: permit is the only recovery in the source; incoming bridge messages are verified by the mailbox's security module, another contract; mint and burn need MINTER_ROLE and BURNER_ROLE, no signature.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve and transferRemote.
- Ruled out: the held value as the exposure: the $176 the tool counts is a token held by the HYPER contract itself; holders' money is the HYPER supply, which is not priced.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: the other HYPER proxy 0xc10c27af...1190 on the same code (implementation 0xb935...1c3c) is idle: its last event found is on 2025-10-28 and it is proposed not affected; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
