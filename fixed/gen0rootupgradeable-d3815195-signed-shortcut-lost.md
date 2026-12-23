---
id: gen0rootupgradeable-d3815195-signed-shortcut-lost
format: 2
title: 'Never-started Gen0Root: the signed mint stops for accounts taking real code'
status: confirmed
severity: INFORMATIONAL
justification: The signed relay is lost only when a user's account takes real code; direct calls stay. The token
  has no supply yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  name: Gen0RootUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xd3815195b44035dd69e1efc705fe5c6eec757e25#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the token is ever started, tell its holders the signed relay stops once their account takes real code;
  direct calls stay.
evidence_level: source
checks:
- id: code-live
  code: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  is: contract
  bytes: 16177
  says: the address holds contract code, 16,177 bytes, at the block
  for:
  - notes
- id: code-metx
  selector: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed bytecode holds the relayed-call entry point the verified source shows
  for:
  - evidence-1
  - what
- id: no-erc1271
  selector: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the bytecode holds no ERC-1271 isValidSignature
  for:
  - evidence-3
  - what
- id: slot-zero
  storage: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  slot: '0x0'
  is: 0
  says: 'Initializable''s _initialized flag (first base, first state variable, slot 0) is false at the block: the
    one-shot initializer guard is open'
  for:
  - evidence-2
  - what
- id: base-order
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/root/Gen0RootUpgradeable.sol
  line: 14
  has: contract Gen0RootUpgradeable is Initializable, ERC721Upgradeable
  says: Initializable is the first base, so its two flags hold the first two storage slots
  for:
  - notes
- id: init-flag
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/shared/Initializable.sol
  line: 24
  has: bool private _initialized;
  says: the first base's first state variable is the initialized flag that slot 0 holds
  for:
  - notes
- id: no-name
  call: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  fn: name()(string)
  is: ''
  says: the token's name is empty
  for:
  - what
- id: no-symbol
  call: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  fn: symbol()(string)
  is: ''
  says: the token's symbol is empty
  for:
  - what
- id: no-domain
  call: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  fn: getDomainSeperator()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-712 domain separator is zero, so the initializer that always sets it never ran
  for:
  - evidence-2
  - what
- id: no-admin-role
  call: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: nobody holds the default admin role
  for:
  - evidence-2
  - what
- id: no-predicate-role
  call: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x12ff340d0cd9c652c747ca35727e68c547d0f0bfa7758d2e77f75acef481b4f2'
  is: 0
  says: nobody holds the predicate role that minting needs
  for:
  - evidence-2
  - what
- id: no-supply
  call: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  fn: totalSupply()(uint256)
  is: 0
  says: the token supply is zero at the block
  for:
  - evidence-2
  - justification
  - what
- id: init-roles
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/root/Gen0RootUpgradeable.sol
  lines:
  - 25
  - 27
  has: _setupRole(DEFAULT_ADMIN_ROLE, _msgSender()); _setupRole(PREDICATE_ROLE, _msgSender()); _initializeEIP712(name_);
  says: the public initializer grants both roles to its caller and sets the EIP-712 domain, the only place in this
    code that grants a role outright
  for:
  - what
- id: grant-needs-admin
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/shared/AccessControlUpgradeable.sol
  line: 144
  has: 'require(hasRole(_roles[role].adminRole, _msgSender()), "AccessControl: sender must be an admin to grant")'
  says: granting a role any other way needs a holder of that role's admin role, which only the initializer could
    have created
  for:
  - notes
- id: mint-gated
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/root/Gen0RootUpgradeable.sol
  line: 30
  has: function mint(address user, uint256 tokenId) external override only(PREDICATE_ROLE)
  says: the first mint function is open only to the predicate role
  for:
  - notes
- id: mint-meta-gated
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/root/Gen0RootUpgradeable.sol
  line: 41
  has: function mint(address user, uint256 tokenId, bytes calldata metaData) external override only(PREDICATE_ROLE)
  says: the second mint function is also open only to the predicate role
  for:
  - notes
- id: meta-require
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  lines:
  - 44
  - 47
  has: require( verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match" );
  says: the relayed call must be signed by the user the call names
  for:
  - evidence-1
  - what
- id: meta-recover
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  lines:
  - 95
  - 102
  has: signer == ecrecover(
  says: the named signer is recovered with ECDSA and compared, the signed shortcut the row claims
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-path
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/shared/ContextMixinUpgradeable.sol
  lines:
  - 19
  - 21
  has: sender = msg.sender;
  says: on a direct call the contract reads the caller itself, so the same functions stay open without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-transfer
  source: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  file: contracts/collections-upgradeable/shared/ERC721Upgradeable.sol
  line: 237
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transfers authorize the direct caller, not only a signature
  for:
  - what
- id: init-open
  call: '0xd3815195b44035dd69e1efc705fe5c6eec757e25'
  fn: __Gen0Root_init(string,string)()
  args:
  - reopen
  - REOPEN
  reverts: false
  says: 'a read-only call of the public initializer does not revert at the block: its guard is open to anyone'
  is: ''
  for:
  - action
  - evidence-2
  - what
- id: init-mint-open
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000d3815195b44035dd69e1efc705fe5c6eec757e250000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c43d77dfa400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000672656f70656e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000652454f50454e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d3815195b44035dd69e1efc705fe5c6eec757e2500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004440c10f19000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: 'one permissionless Multicall3 transaction simulated at the block initializes the token and mints its first
    token: both subcalls succeed'
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d3815195, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the removal is premature because the contract is one permissionless call from being
    live: the public __Gen0Root_init succeeds in a read-only call and a simulated init plus first mint succeeds
    through Multicall3 at block 26,438,999, so keep the row as a migration notice that states the dormancy (never
    initialized; anyone can initialize it and start the token; its users then lose the signed path when their accounts
    have code), as the registry''s dormancy rule and the confirmed never-start (the card was edited after this answer)'
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as an INFORMATIONAL PQ-19 migration notice: Gen0RootUpgradeable is an upgradeable ERC-721 with
    a NativeMetaTransaction relay whose verify recovers the user the call names with ecrecover; on a direct call
    the contract reads msg.sender, so only the signed relay is lost when a user''s account takes real code. The
    token was never started - initialized flag, domain, both role counts and supply read zero - and anyone can still
    initialize it and start the token, which the card states as its dormancy, on the confirmed never-started BasedToken
    shape. Corrections: the author''s draft removed the row as not affected on the dormancy alone; the refuter objected
    under the dormancy rule and I agreed, corrected the draft to the notice shape and added the refuter''s two checks
    (a read-only call of the public initializer succeeds; a simulated initialize-plus-mint through Multicall3 succeeds);
    review.submit --correct accepted with 22 checks.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 22 checks re-run ok at the block and the card matches them: the relay recovers with ECDSA and compares against the named user, the direct path reads msg.sender, no ERC-1271 selector exists, and the token is dormant but one permissionless call from starting, which the card states."
  claims: "22650987a3666c9253ea13b4d16d6a58e43d4720bac6b8cd632f0c4737fe40ad"
related: []
---

## What happens

A user can act through an ECDSA-signed relayed call or by calling directly. The token was never started: no role is held, the supply is zero, and anyone can still initialize it. A user whose account takes real code loses the signed relay; direct calls stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xd3815195b44035dd69e1efc705fe5c6eec757e25#code) recovers the named signer with ecrecover and reverts unless it is the user the call names; a direct call skips the signature.
- The [contract](https://etherscan.io/address/0xd3815195b44035dd69e1efc705fe5c6eec757e25#code) was never started: its initialized flag, domain, roles and supply read zero at the block, and a simulated initialize-plus-mint through Multicall3 succeeds.
- The [bytecode](https://etherscan.io/address/0xd3815195b44035dd69e1efc705fe5c6eec757e25#code) holds no ERC-1271 isValidSignature selector, so a user account with real code has no contract-wallet path.

## Reviewer notes

### Mechanism

Gen0RootUpgradeable is an upgradeable ERC-721 collection with a NativeMetaTransaction relay. executeMetaTransaction (NativeMetaTransactionUpgradeable.sol lines 44-47) requires verify(userAddress, metaTx, sigR, sigS, sigV) to pass, and verify (lines 95-102) recovers the signer with ecrecover over the typed meta-transaction hash and compares it with the user the call names; on a direct call the contract reads msg.sender instead (ContextMixinUpgradeable.sol lines 19-21), so the same functions stay open without a signature. Minting needs the PREDICATE role (Gen0RootUpgradeable.sol lines 30 and 41). __Gen0Root_init (lines 25-27) grants both roles to its caller and sets the EIP-712 domain; it is public and has never run: the initialized flag in slot 0, the domain separator, both role counts and the supply all read zero at the block, and a simulated Multicall3 transaction that initializes the token and mints its first token succeeds. The 16,177-byte runtime holds no ERC-1271 isValidSignature selector. Under EIP-8151 ecrecover returns nothing for an account with real code, so the relayed call reverts for such a user; the direct call and an EIP-7702 delegation keep working. The study's runner table lists no runner for this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a user with real code: the runtime holds neither isValidSignature selector and the relay recovers with the ecrecover precompile only.
- Ruled out: Another signed function: the only signature recovery in the verified source is the one the relay uses; transfers authorize the direct caller.
- Ruled out: A proxy, clone or EIP-7702 account running this code: the study's runner table lists none and the code is not an implementation behind a proxy at this address.
- Ruled out: A fixed gas amount on the recovery: ecrecover receives all remaining gas; no gas literal is set.
- Ruled out: A signature checked after another party relied on it: the relay verifies in the same call that acts; nothing stores a signature for a later on-chain recheck.
- Ruled out: A started token with holders: the supply is zero and no role is held at the block; the notice states this dormancy, and one permissionless transaction can start the token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
