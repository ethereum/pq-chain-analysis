---
id: dragonbridgeminter-1a288128-signed-shortcut-lost
format: 2
title: Signed Dragon mints stop if the signer takes real code; it can mint directly
status: confirmed
severity: INFORMATIONAL
justification: The signed mint stops only if the key's account takes real code, and that key can mint on the token
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  name: DragonBridgeMinter
  code: verified
  code_url: https://etherscan.io/address/0x1a288128936107478144fbd925c1bf60e7b11d80#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signer key's account takes real code, grant SIGNER_ROLE to a new key, or mint on the token directly.
evidence_level: source
checks:
- id: recover
  source: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  file: DragonBridgeMinter.sol
  line: 237
  has: address recoveredSigner = digest.recover(signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  file: DragonBridgeMinter.sol
  line: 238
  has: 'require(hasRole(SIGNER_ROLE, recoveredSigner), "DragonBridgeMinter: Invalid signer");'
  says: a mint reverts unless the recovered signer holds SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  file: DragonBridgeMinter.sol
  line: 251
  has: usdToken.mintFromSettlement(request.beneficiary, request.amount, settlementHash);
  says: after the checks the contract mints the token to the beneficiary
  for:
  - what
- id: zero-reverts
  source: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when no address is recovered
  for:
  - what
- id: tokname
  call: '0xeefce30915683dcbaf0c376572a5fceb87aef5a4'
  fn: name()(string)
  is: Dragon USD
  says: the token this contract mints is Dragon USD
  for:
  - what
- id: usdtoken
  call: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  fn: usdToken()(address)
  is: '0xeefce30915683dcbaf0c376572a5fceb87aef5a4'
  says: the minter points at the Dragon USD token
  for:
  - notes
- id: tokminter
  call: '0xeefce30915683dcbaf0c376572a5fceb87aef5a4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1a288128936107478144fbd925c1bf60e7b11d80'
  is: true
  says: the Dragon USD token has granted this contract its MINTER_ROLE
  for:
  - what
- id: paused
  call: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  fn: paused()(bool)
  is: false
  says: the minter is not paused at the block
  for:
  - what
- id: ops
  call: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  fn: totalMintOperations()(uint256)
  is: '0'
  says: the minter has made no mint at the block
  for:
  - what
- id: grant
  source: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the admin of a role can grant it to a new key
  for:
  - action
  - evidence-2
  - what
- id: revoke
  source: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the admin of a role can revoke it from the old key
  for:
  - evidence-2
- id: roleadmin
  call: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: signer-holds
  call: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x9a90db1d73517b84dcbbce7f196b39348a558c90'
  is: true
  says: 0x9a90db1d holds SIGNER_ROLE at the block
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x9a90db1d73517b84dcbbce7f196b39348a558c90'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: admin-holds
  call: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9a90db1d73517b84dcbbce7f196b39348a558c90'
  is: true
  says: the same account holds DEFAULT_ADMIN_ROLE, the admin of SIGNER_ROLE
  for:
  - action
- id: admin-nonce
  nonce: '0x9a90db1d73517b84dcbbce7f196b39348a558c90'
  is: 77
  says: the admin account has sent 77 transactions, so it is live
  for:
  - notes
- id: s-operator
  call: '0x1a288128936107478144fbd925c1bf60e7b11d80'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x9a90db1d73517b84dcbbce7f196b39348a558c90'
  is: true
  says: the signer key also holds OPERATOR_ROLE
  for:
  - what
- id: tok-minter
  call: '0xeefce30915683dcbaf0c376572a5fceb87aef5a4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1a288128936107478144fbd925c1bf60e7b11d80'
  is: true
  says: the token lets the minter mint
  for:
  - what
- id: s-tok-minter
  call: '0xeefce30915683dcbaf0c376572a5fceb87aef5a4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x9a90db1d73517b84dcbbce7f196b39348a558c90'
  is: true
  says: the signer key itself holds the token's MINTER_ROLE
  for:
  - justification
  - what
- id: direct-mint
  call: '0xeefce30915683dcbaf0c376572a5fceb87aef5a4'
  data: '0x40c10f190000000000000000000000009a90db1d73517b84dcbbce7f196b39348a558c9000000000000000000000000000000000000000000000003635c9adc5dea00000'
  from: '0x9a90db1d73517b84dcbbce7f196b39348a558c90'
  is: 0x
  says: the signer key can mint 1,000 Dragon USD directly on the token, no signature
  for:
  - action
  - justification
  - what
- id: dead-mint-reverts
  call: '0xeefce30915683dcbaf0c376572a5fceb87aef5a4'
  data: '0x40c10f190000000000000000000000009a90db1d73517b84dcbbce7f196b39348a558c9000000000000000000000000000000000000000000000003635c9adc5dea00000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same mint from an account without MINTER_ROLE reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1a288128, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the signer key is also the operator and holds MINTER_ROLE on Dragon USD, and its direct
    mint(address,uint256) succeeds at the block; after migrating it keeps the same act by a direct call, so this
    is PQ-19 (a signed path lost beside a direct one), and What happens should say the key can still mint on the
    token directly (the card was edited after this answer)'
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DragonBridgeMinter: an operator''s mintWithSignature needs an ECDSA signature of a SIGNER_ROLE holder,
    no ERC-1271; not paused, never minted. The refuter objected that the signer key 0x9a90db1d also holds the operator
    role here and MINTER_ROLE on the Dragon USD token, and that its direct mint succeeds at the block while another
    account''s reverts; the reader agreed and moved the row from rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost
    (PQ-19), adopting the refuter''s checks and rewriting title, justification, action and What happens. INFORMATIONAL.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only signer check (DragonBridgeMinter.sol:237-238) and a direct mint from the signer key succeeding at the block settle it; path is live: unpaused, minter holds the token's MINTER_ROLE"
  claims: "aa126b2b26fa90ad84fcd46b84b171bf483c492ff9b21e803cf38a85463b516f"
related: []
---

## What happens

This contract mints Dragon USD only for a mint request signed by a key holding the signer role, recovered with ECDSA. It is not paused and has never minted. If the signer's account takes real code, signed mints revert, but that key, which holds the token's minter role, can still mint directly.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x1a288128936107478144fbd925c1bf60e7b11d80#code) recovers the request's signer with ECDSA and reverts unless it holds SIGNER_ROLE.
- The [verified source](https://etherscan.io/address/0x1a288128936107478144fbd925c1bf60e7b11d80#code) lets the role admin grant and revoke SIGNER_ROLE, so the signer key can be replaced.

## Reviewer notes

### Mechanism

mintWithSignature (lines 212-286) is callable by an OPERATOR_ROLE holder when not paused. After the hold-id, amount, deadline, currency, price-age and daily-limit checks it builds an EIP-712 digest, recovers the signer with OpenZeppelin ECDSA.recover (no ERC-1271 branch; a zero result reverts ECDSAInvalidSignature) and requires hasRole(SIGNER_ROLE, signer), then calls mintFromSettlement on the Dragon USD token, which has granted this contract its MINTER_ROLE. Under EIP-8151 a SIGNER_ROLE holder whose account has real code recovers nothing and every mint reverts. SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE through grantRole/revokeRole. At the block 0x9a90db1d (no code, nonce 77) holds every role here (default admin, admin, signer, operator, emergency); since grantRole checks msg.sender, it can still grant the signer role to a new key after moving to code. totalMintOperations is 0 and Dragon USD's total supply is 0. The signer key 0x9a90db1d also holds OPERATOR_ROLE here and MINTER_ROLE on Dragon USD (0xeefce309), and a direct mint from it succeeds at the block while the same call from another account reverts, so the act stays open by a direct call (PQ-19).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintWithSignature (lines 235-238) and ECDSA.recover have none.
- Ruled out: a paused or retired contract: paused() is false at the block and its admin account has sent 77 transactions.
- Ruled out: another mint path without a signature: of the functions in the source, only mintWithSignature calls the token.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas to the precompile.
- Ruled out: the price oracle address has no code, but no function of this contract calls it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
