---
id: mysterypod-3860ab23-rotate-signer-before-migrating
format: 2
title: Mystery Pod's minter key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the minter's account takes real code; the admin can grant the role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  name: MysteryPod
  code: verified
  code_url: https://etherscan.io/address/0x3860ab2305473ba35502a97f5743dad763352b2b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant MINTER_ROLE to a new key and revoke the old one before the minter's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  file: contracts/MysteryPod.sol
  line: 277
  has: signer = ECDSA.recover(_hashTypedDataV4(keccak256(_encodeMintRequest(req))), signature);
  says: the mint request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  file: contracts/MysteryPod.sol
  line: 279
  has: if (!hasRole(MINTER_ROLE, signer)) {
  says: the recovered signer must hold MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: minter
  call: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0xCf3ef7C4547903396A1E23638E47aD28B6A25D6C'
  says: the minter role is held by this account
  for:
  - what
- id: minter-code
  code: '0xcf3ef7c4547903396a1e23638e47ad28b6a25d6c'
  is: empty
  says: the minter account has no code at the block
  for:
  - what
- id: grant
  source: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant a role to a new account
  for:
  - action
  - justification
- id: roleadmin
  call: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin
  call: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x23262A5E3128b86A5c7A99c6F990D9e641600901'
  says: DEFAULT_ADMIN_ROLE is held by a Safe
  for:
  - action
  - what
- id: safe
  call: '0x23262a5e3128b86a5c7a99c6f990d9e641600901'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin Safe needs two signatures
  for:
  - what
- id: paused
  call: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused at the block
  for:
  - what
- id: pausegate
  source: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Pausable.sol'
  line: 34
  has: whenNotPaused
  says: every mint and transfer goes through _update, which is blocked while paused
  for:
  - what
- id: unpause
  source: '0x3860ab2305473ba35502a97f5743dad763352b2b'
  file: contracts/MysteryPod.sol
  line: 166
  has: function unpause() public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can unpause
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
- who: r-3860ab23, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MysteryPod, used alone: its paid mintWithSignature accepts only plain ECDSA signatures from the
    one MINTER_ROLE key, a live account with no code, with no ERC-1271 path. Paused at the block (1,537 of 2,000
    minted); the admin, a 2-of-4 Safe, can unpause and grant MINTER_ROLE to another key. A key whose account takes
    real code stops counting, so it is a PQ-17 migration notice, INFORMATIONAL, re-rated from LOW. The unsigned
    mint is the minter''s own and does not replace the paid path. The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA recover then MINTER_ROLE, paused with a live 2-of-4 Safe admin that can unpause and regrant the role. INFORMATIONAL PQ-17 fits."
  claims: "81ee4736607ca9399d9544b33941effac6e69c7397c4b5eb41374679d9531278"
related: []
---

## What happens

Mystery Pod sells NFTs to buyers who present a mint request signed with ECDSA by an account holding the minter role. If that account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The contract is paused at this date; its admin Safe can unpause it.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x3860ab2305473ba35502a97f5743dad763352b2b#code) recovers the signer with ECDSA and requires it to hold MINTER_ROLE.

## Reviewer notes

### Mechanism

mintWithSignature (MysteryPod.sol 146-155) calls _processRequest (272-290): it recovers the EIP-712 MintRequest signature with ECDSA.recover (277) and reverts unless the signer holds MINTER_ROLE (279), then the buyer pays the price, forwarded to primarySaleRecipient, and a token is minted. MINTER_ROLE has one member at the block, an account with no code; its role admin is DEFAULT_ADMIN_ROLE, held by a Safe 1.4.1 with threshold 2, which can grantRole/revokeRole. Minting goes through _update, which ERC721Pausable guards with whenNotPaused; paused() is true at the block, and unpause is DEFAULT_ADMIN_ROLE only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a minter with code: _processRequest calls ECDSA.recover only (line 277).
- Ruled out: path closed for good: the pause can be lifted by the admin Safe (unpause, line 166), which has a threshold of 2 at the block.
- Ruled out: direct path: an account with MINTER_ROLE can also call mint (line 137) directly without a signature, but that path takes no payment from the buyer, so it does not replace the paid signed mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
