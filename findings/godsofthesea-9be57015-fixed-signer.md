---
id: godsofthesea-9be57015-fixed-signer
format: 2
title: GodsOfTheSea minting ends for good if its minter moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9be570157b9014449b14f3496b1f5067287975c9'
  name: GodsOfTheSea
  code: verified
  code_url: https://etherscan.io/address/0x9be570157b9014449b14f3496b1f5067287975c9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Redeem every voucher still wanted before moving the minter account to real code; no function can add a new
  minter.
evidence_level: source
checks:
- id: redeem
  source: '0x9be570157b9014449b14f3496b1f5067287975c9'
  file: contracts/GodsOfTheSea.sol
  lines:
  - 44
  - 55
  has: _mint(redeemer, voucher.tokenId);
  says: redeem verifies the voucher, requires the minter role for its signer, then mints; it asks no payment
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x9be570157b9014449b14f3496b1f5067287975c9'
  file: contracts/GodsOfTheSea.sol
  line: 83
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher's signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0x9be570157b9014449b14f3496b1f5067287975c9'
  file: contracts/GodsOfTheSea.sol
  line: 48
  has: require(hasRole(MINTER_ROLE, signer), "Signature invalid or unauthorized");
  says: the recovered signer must hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x9be570157b9014449b14f3496b1f5067287975c9'
  file: contracts/GodsOfTheSea.sol
  lines:
  - 25
  - 29
  has: _setupRole(MINTER_ROLE, minter);
  says: the constructor grants only the minter role, to its argument
  for:
  - action
  - evidence-2
  - what
- id: grant-src
  source: '0x9be570157b9014449b14f3496b1f5067287975c9'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: granting a role needs that role's admin role
  for:
  - justification
  - what
- id: admin-role
  call: '0x9be570157b9014449b14f3496b1f5067287975c9'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin is the default admin role 0x00
  for:
  - evidence-2
  - what
- id: minter
  call: '0x9be570157b9014449b14f3496b1f5067287975c9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195'
  is: true
  says: 0x8bbb...6195 holds the minter role at the block
  for:
  - evidence-2
  - what
- id: no-admin
  call: '0x9be570157b9014449b14f3496b1f5067287975c9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195'
  is: false
  says: the minter, also the owner, does not hold the admin role 0x00
  for:
  - evidence-2
  - what
- id: grant-try
  call: '0x9be570157b9014449b14f3496b1f5067287975c9'
  fn: grantRole(bytes32,address)()
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: the minter's own attempt to grant the minter role to another account reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter-code
  code: '0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195'
  is: empty
  says: the minter account has no code at the block
  for:
  - what
- id: used
  tx: '0xd380714a2dd6239509f2b3fb6c9e511e9bee7458fc52faa13f1b1124dfbfe92e'
  to: '0x9be570157b9014449b14f3496b1f5067287975c9'
  ok: true
  says: a call to this contract succeeded; the explorer decodes it as redeem
  for:
  - notes
- id: "who-sends"
  source: "0x9be570157b9014449b14f3496b1f5067287975c9"
  file: "contracts/GodsOfTheSea.sol"
  line: 44
  has: "function redeem(address redeemer, NFTVoucher calldata voucher) public payable returns (uint256) {"
  says: "redeem doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9be57015, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: fixed-signer: minter role''s admin 0x00 is held by nobody, so the voucher signer cannot be replaced;
    mint live; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem mints only for an ECDSA voucher from a MINTER_ROLE holder (lines 44-55, 83); no account holds role 0x00 and the minter's grantRole attempt reverts"
  claims: "45ac5a12fcd3c726ece35a003adc04a9cc87236315fd6f731c1bba4e3a22b221"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Voucher mint only; the minter role is granted once at deployment with no admin, so no direct call replaces the key; no funds behind it; 12 checks ok."
  claims: "af6b243963eafbf0e439bf67e8b1d4ffe68fa058e61d1ee1b1ab3c4eff7b515a"
related: []
---

## What happens

This NFT mints a token only for a voucher signed with ECDSA by an account holding the minter role. One account holds it; nothing pauses this path, so it is live. No function can grant the role, so if that account moves to real code, minting stops for good. Minters cannot make it vouch.

## Evidence

- [redeem](https://etherscan.io/address/0x9be570157b9014449b14f3496b1f5067287975c9#code) recovers the voucher's signer with ECDSA and mints only if that signer holds the minter role.
- The [minter](https://etherscan.io/address/0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195) was set at deployment; granting the role needs an admin role no account holds, and its own attempt reverts.

## Reviewer notes

### Mechanism

redeem (GodsOfTheSea.sol lines 44-55) calls _verify, which hashes the voucher with EIP-712 and returns ECDSA.recover (line 83); line 48 requires hasRole(MINTER_ROLE, signer), then _mint. redeem is the only caller of _mint in the source. The constructor (lines 25-29) grants MINTER_ROLE to its argument, 0x8bbb...6195, and grants no other role. MINTER_ROLE's admin is role 0x00 (getRoleAdmin), and grantRole and revokeRole need that admin role (AccessControl line 142); since the constructor never grants role 0x00 and only a holder of it can grant it, no account can grant or revoke MINTER_ROLE. A simulated grantRole from the minter reverts as missing role 0x00. The minter can only renounce its own role (line 173). At the block the minter holds MINTER_ROLE, does not hold role 0x00, and has no code. The contract is not upgradeable. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a minter with real code: _verify uses ECDSA.recover only (line 83), which reverts on a failed recovery (ECDSA.sol line 102-104).
- Ruled out: A rated voucher finding: redeem asks no payment (lines 44-55), so no check shows a holder of an unredeemed voucher paid or acted on it.
- Ruled out: A direct mint by the minter without a signature: redeem is the only function that mints, and it always checks the recovered signer (line 48).
- Ruled out: The signed path was used: a redeem call by 0xd335...5752 succeeded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
