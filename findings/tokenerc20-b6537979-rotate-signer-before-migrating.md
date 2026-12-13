---
id: tokenerc20-b6537979-rotate-signer-before-migrating
format: 2
title: Signed mints stop if this token's minter moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the minter's account takes real code, and the admin can grant the role to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0xb653797907a17e29c38be0cf09de4f7dcc1bfde9#code
  copies: 861
  family: dda37296f4df2b8ced2887924907383f
  upgradeable: 'no'
  admin: '0xadae07eddb2d754bb43f6734561501e85f91b78e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to another key with grantRole before the minter's account moves to real code.
evidence_level: source
checks:
- id: clone-code
  code: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  is: contract
  bytes: 44
  says: the address runs 44 bytes of code, a fixed-target clone
  for:
  - upgradeable
- id: clone-bytes
  bytecode: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  has: 3d3d3d3d363d3d37363d73071b36bce6a1e1693a864b933275fc3775fc7cc9
  says: the 44 bytes fix 0x071b36bce6a1e1693a864b933275fc3775fc7cc9 as the delegate target
  for:
  - upgradeable
- id: impl-slot
  storage: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so no stored target can be changed
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - upgradeable
- id: impl-name
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 42
  has: contract TokenERC20 is
  says: the verified implementation's source declares contract TokenERC20
  for:
  - name
- id: sigmint
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 180
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature mints only after verifyRequest accepts the signed request
  for:
  - what
- id: recover
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 269
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the request's signer is recovered with ECDSA from its EIP-712 hash
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, which gets all the gas forwarded
  for:
  - evidence-1
  - what
- id: verify
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 175
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: the recovered address must hold the minter role for the request to pass
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 167
  - 168
  has: require(hasRole(MINTER_ROLE, _msgSender()), "not minter.");
  says: a minter can mint with a direct call to mintTo, without a signature
  for:
  - evidence-2
  - what
- id: grant
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can grant that role to another account
  for:
  - action
  - evidence-2
  - what
- id: roleadmin
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is the default admin role
  for:
  - action
  - justification
  - what
- id: mintercount
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: one account holds the minter role
  for:
  - what
- id: minter
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0xadae07eddb2d754bb43f6734561501e85f91b78e'
  says: that one minter is 0xadae07eddb2d754bb43f6734561501e85f91b78e
  for:
  - justification
  - what
- id: admin
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xadae07eddb2d754bb43f6734561501e85f91b78e'
  says: the only default admin is the same account as the minter
  for:
  - action
  - admin
  - justification
  - what
- id: keycode
  code: '0xadae07eddb2d754bb43f6734561501e85f91b78e'
  is: empty
  says: the minter's account has no code at the block
  for:
  - action
  - what
- id: keynonce
  nonce: '0xadae07eddb2d754bb43f6734561501e85f91b78e'
  is: 49
  says: the minter's account has sent 49 transactions, so its key is live
  for:
  - notes
- id: supply
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply is zero at the block
  for:
  - what
- id: verify-call
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  data: '0xc1b606e2000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400c15da4273fbee1ee3731754c0b86fee9143b445411530f4d9885717bcbf1c64800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041bfad57a5c0dd23ff4b98938fe8f43ef7e3c2e9202418d5586159f4959d0c3f1849d719b17c6718b865d0c02836e9437fde593e2b45d1197d4ab10dbe4f8b7aa01b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: 'verify answers with the test signature''s own signer and false: that signer holds no minter role'
  for:
  - evidence-3
- id: mint-revert
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  data: '0x8f0fefbb000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400c15da4273fbee1ee3731754c0b86fee9143b445411530f4d9885717bcbf1c64800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041bfad57a5c0dd23ff4b98938fe8f43ef7e3c2e9202418d5586159f4959d0c3f1849d719b17c6718b865d0c02836e9437fde593e2b45d1197d4ab10dbe4f8b7aa01b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature
  says: mintWithSignature refuses the same signed request
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector either
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: hasrole
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xadae07eddb2d754bb43f6734561501e85f91b78e'
  is: true
  says: the one minter holds the minter role at the block
  for:
  - what
- id: name
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: name()(string)
  is: 'Robinhood CEO: Tokenization Solves Liquidity Problem Token'
  says: name() at this address returns the token name set at initialization
  for:
  - notes
- id: paused
  selector: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  fn: paused()
  absent: true
  says: the implementation has no paused() function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6537979, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A thirdweb TokenERC20 EIP-1167 clone at this address (44 bytes, target 0x071b…7cc9, verified implementation)
    with its own state: one MINTER_ROLE and one DEFAULT_ADMIN_ROLE member, both 0xadae07ed…b78e, a codeless EOA
    with nonce 49; totalSupply 0. Mint requests recover with ECDSA and must be signed by a MINTER_ROLE holder, and
    the signed request collects a price mintTo cannot, so PQ-17 and not PQ-19. grantRole and mintTo both succeed
    in eth_call from that account at the block, so the rotation and the direct mint exist; no ERC-1271 selector,
    no pause, no upgrade. PQ-17, INFORMATIONAL, liveness: only the minter''s own migration breaks it, and another
    key can be granted the role first. The clone is unverified, so contract.code is bytecode and every source line
    is the implementation''s; the refuter re-checked the target code hash and the clone''s own state. Zero supply
    and 0 calls in 90 days: the finding rests on the open mint path, not on holders'' money. Permit and delegateBySig
    are this address''s separate signed-shortcut-lost row.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 44-byte clone fixes the verified TokenERC20 (code hash re-checked); its verify recovers with ecrecover and checks a minter role held by one codeless EOA that is also admin, and grantRole plus mintTo succeed at the block."
  claims: "0e7d88bcb5677e5d00b9a0a95bfacc9dd016525516326da9ebf485f04665829d"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the minter-role signer's ECDSA recovery is read in the verified implementation, the direct mintTo alternative exists, and the code-less live minter is checked"
  claims: "9e89c69e9a8d1f4a6fb77f348d6921ca17ef701a77bd14aa3adad145a9251629"
related: [tokenerc20-b6537979-signed-shortcut-lost]
---

## What happens

This token mints against a request signed by a holder of its minter role, recovered with ECDSA. One account holds that role and the admin role that can grant it. If it takes real code its signed requests stop; an EIP-7702 delegation keeps working. It can still mint directly; no tokens exist.

## Evidence

- [verify](https://etherscan.io/address/0x071b36bce6a1e1693a864b933275fc3775fc7cc9#code) recovers a mint request's signer with ecrecover and accepts it only for a minter; it never asks that account.
- [mintTo](https://etherscan.io/address/0x071b36bce6a1e1693a864b933275fc3775fc7cc9#code) lets a minter mint without a signature, and grantRole lets the admin hand the role to another key.
- [This address](https://etherscan.io/address/0xb653797907a17e29c38be0cf09de4f7dcc1bfde9#code) answers a test signature with its own signer and false, and refuses the same request in mintWithSignature.

## Reviewer notes

### Mechanism

The address is a 44-byte clone that delegate-calls the fixed implementation 0x071b36bce6a1e1693a864b933275fc3775fc7cc9; no storage slot holds that target and the implementation has no upgrade function. mintWithSignature (TokenERC20.sol line 179) calls verifyRequest (line 251), which calls verify (lines 173-175): recoverAddress (line 268) recovers the EIP-712 request's signer with OpenZeppelin ECDSA (ECDSAUpgradeable.sol line 139, the ecrecover builtin with all gas), and the request passes only when that address holds MINTER_ROLE. Under EIP-8151 ecrecover returns nothing for an account with real code, so the request is refused. MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE, and grantRole (AccessControlUpgradeable.sol line 151) lets a holder of it add a minter. At the block one account, 0xadae07eddb2d754bb43f6734561501e85f91b78e, holds both roles; it has no code and nonce 49. mintTo (lines 167-169) lets a minter mint directly. The supply is zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 861 addresses run this code.
- Ruled out: an ERC-1271 path for a minter with code: verify has no such branch, and neither isValidSignature selector is in the implementation's code.
- Ruled out: an unused clone: this address is initialized (name, symbol, contract URI and one admin set at the block) and answers verify and mintWithSignature.
- Ruled out: an unset or dead key: the minter and admin is an account with no code and nonce 49 at the block.
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin with all gas forwarded, so nothing fails at activation with nobody migrating.
- Ruled out: the same account's permit and delegateBySig: a separate signed path, this address's signed-shortcut-lost row, not this card.
- Ruled out: ERC-2771 relayed calls: the trusted forwarders set at initialization cannot be listed without logs, and a forwarder's signature is checked outside this code.
- Ruled out: 860 other addresses run this code: each has its own state and keys and is not described here.
- Ruled out: the 44-byte code at this address is a proxy shell; every source line read is the verified implementation's.
- Ruled out: a replay: the study's record lists no replay for this family, so none was run.
- Ruled out: a signature checked later, after others relied on it: the mint request is verified in the call that mints, so no step is re-checked after a party acted.
- Ruled out: a direct path that removes the issue: the minter can mint to any address itself, but a buyer can only mint with the minter's signature.
- Ruled out: a closed or dormant path: the implementation has no pause and no supply cap, and the minted flag is per request id, so a fresh signed request can still be minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
