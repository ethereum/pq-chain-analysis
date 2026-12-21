---
id: tokenerc20-b677d6cd-rotate-signer-before-migrating
format: 2
title: Token's signed mints stop if its minter's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the minter moves its account to real code, and the admin can grant the role
  to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0x21bdba30afc2b8205e8a173626346868077572fb#code
  proxy_of: '0x21bdba30afc2b8205e8a173626346868077572fb'
  copies: 1110
  family: d15b20cd574e159d0ebf5f0771653cc8
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to another key with grantRole before the minter's account moves to real code.
evidence_level: source
checks:
- id: sigmint
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 174
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature mints only after verifyRequest accepts the signature
  for:
  - what
- id: recover
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 168
  has: address signer = recoverAddress(_req, _signature);
  says: verify recovers the request's signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 256
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the signer is recovered with ECDSA from the EIP-712 hash
  for:
  - evidence-1
  - what
- id: match
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 169
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: the recovered address must hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 161
  - 162
  has: require(hasRole(MINTER_ROLE, _msgSender()), "not minter.");
  says: a minter can mint directly with mintTo
  for:
  - what
- id: no-1271
  bytecode: '0x21bdba30afc2b8205e8a173626346868077572fb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x21bdba30afc2b8205e8a173626346868077572fb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: grant
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can grant that role
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: minters
  call: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: one account holds the minter role
  for:
  - evidence-2
  - what
- id: minter
  call: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0x7a4a7fb09e406e3633919290e5b1222738dd87dc'
  says: the one minter
  for:
  - evidence-2
  - what
- id: admin
  call: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x7a4a7fb09e406e3633919290e5b1222738dd87dc'
  says: the minter is also the default admin
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: keycode
  code: '0x7a4a7fb09e406e3633919290e5b1222738dd87dc'
  is: empty
  says: the minter's account has no code today
  for:
  - action
  - what
- id: supply
  call: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  fn: totalSupply()(uint256)
  is: '52000000000000000000'
  says: the token's supply is 52 tokens
  for:
  - whose
- id: bal
  call: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a4a7fb09e406e3633919290e5b1222738dd87dc'
  is: '52000000000000000000'
  says: the admin holds the whole supply
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b677d6cd, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A minimal clone of thirdweb''s verified TokenERC20 (on chain GGHY, supply 52, all held by one
    account with no code). mintWithSignature mints only when ECDSA recovers a holder of the minter role; the one
    minter is also the admin. If it takes real code, signed mints stop; it can still mint directly and grant the
    role to another key first: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness.
    The row''s explorer label (a different token) does not match this address and is not on the card. The refuter
    agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (TokenERC20.sol:167-170) accepts only an ECDSA-recovered MINTER_ROLE holder; node shows one codeless minter that is also DEFAULT_ADMIN and can grantRole"
  claims: "37a46ac2e88cb9b97e4982388acb959bec018974ad91ddb2df363c6a1c068763"
related: []
---

## What happens

The token mints to a buyer by signature only when a holder of its minter role signed the request. If its one minter, also its admin, gives its account real code, signed mints stop; an EIP-7702 delegation keeps working, and it can still mint directly.

## Evidence

- [verify](https://etherscan.io/address/0x21bdba30afc2b8205e8a173626346868077572fb#code) recovers the mint request's signer with ECDSA and accepts it only if that address holds the minter role.
- [grantRole](https://etherscan.io/address/0x21bdba30afc2b8205e8a173626346868077572fb#code) lets the admin, today the same account as the one minter, give the role to another key.

## Reviewer notes

### Mechanism

This address is a minimal clone of TokenERC20 (thirdweb). mintWithSignature (line 173) calls verifyRequest (line 174), which calls verify (lines 167-170): recoverAddress (line 256) recovers the EIP-712 mint request's signer with OpenZeppelin ECDSA (ecrecover, all gas forwarded), and the request passes only if that address holds MINTER_ROLE (line 169). Under EIP-8151 a minter whose account has real code recovers no address, so its requests are refused. MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE; grantRole (AccessControlUpgradeable line 151) lets a holder of it add a minter. At the block one account, an EOA with no code and nonce 4, holds both roles and all 52 tokens of the supply. mintTo (lines 161-163) lets a minter mint directly, without a signature, but it collects no price.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,110 addresses run this code.
- Ruled out: an ERC-1271 path for a minter with code: verify has none (lines 167-170), and neither isValidSignature selector is in the implementation's code.
- Ruled out: unused clone: the address is initialized (one admin, one minter, a supply of 52 tokens at the block).
- Ruled out: unset or dead key: the minter and admin is an account with no code and nonce 4 at the block.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call with all gas; no replay of this family is listed.
- Ruled out: the address's permit and delegateBySig are a separate row (signed-shortcut-lost), not this card.
- Ruled out: the explorer label in the row (Vitreus: wVTRS Token) does not match this token's name (GGHY at the block), so it is not used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
