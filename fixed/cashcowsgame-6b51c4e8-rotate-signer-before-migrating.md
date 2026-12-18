---
id: cashcowsgame-6b51c4e8-rotate-signer-before-migrating
format: 2
title: CashCowsGame minter must hand its role to a new key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints work until the minter's account takes real code; its admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  name: CashCowsGame
  code: verified
  code_url: https://etherscan.io/address/0x6b51c4e83353e2fcfb30d4d751c13316f834413c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a new key with grantRole before the current minter's account moves to real code.
evidence_level: source
checks:
- id: recover-eth
  source: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  file: contracts/phase4/CashCowsGame.sol
  line: 260
  has: '|| !hasRole(_MINTER_ROLE, ECDSA.recover('
  says: the ETH mint recovers the signer with ECDSA and requires the minter role
  for:
  - evidence-1
  - justification
  - what
- id: recover-token
  source: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  file: contracts/phase4/CashCowsGame.sol
  line: 290
  has: '|| !hasRole(_MINTER_ROLE, ECDSA.recover('
  says: the token mint recovers the signer with ECDSA and requires the minter role
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: grant-setter
  source: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin of a role can grant it
  for:
  - action
  - justification
- id: role-admin
  call: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the minter role
  for:
  - action
- id: minter-holder
  call: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  is: true
  says: 0xbf77…9bb8 holds the minter role at the block
  for:
  - evidence-2
  - justification
- id: admin-holder
  call: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  is: true
  says: 0xbf77…9bb8 holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-code
  code: '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  is: empty
  says: the minter's account has no code at the block
  for:
  - evidence-2
- id: signer-live
  nonce: '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  min: 1
  says: the minter and admin account has sent transactions
  for:
  - action
- id: signed-tx
  tx: '0x438f7d17992e3a85db00c86d027947f4f9ac4fa7c08c5c510104e6c89d7c942e'
  to: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  ok: true
  says: a user's signed token mint to this contract succeeded
  for:
  - evidence-2
  - what
- id: recovered
  call: '0x0000000000000000000000000000000000000001'
  data: '0x796b6f7dd60143d300e06c98ded83f490d4cca0e40f231bcb45b419067ce6868000000000000000000000000000000000000000000000000000000000000001bdfaa4d89e5c400bd33eb916e397dddb8de8d3ee97eefae5a1672cb78bfdf43cc5681364cf019aa9015e5d12d5ea4cfe78761f68fc30036b3398c59a08065e02f'
  is: '0x000000000000000000000000bf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  says: the signature in that mint, over its signed message hash, recovers 0xbf77…9bb8
  for:
  - evidence-2
- id: mint-open
  call: '0x6b51c4e83353e2fcfb30d4d751c13316f834413c'
  from: '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  data: '0x1b2ef1ca00000000000000000000000000000000000000000000000000000000000030390000000000000000000003eaab8939081498301e35685eba998ba8120844a6bd'
  is: 0x
  says: at the block the minter can still mint that item for a new character, so the item mint is open
  for:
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
- who: r-6b51c4e8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): CashCowsGame paid mints and redeem need an ECDSA signature
    from a minter-role account; a real mint signature (tx 0x438f...942e) recovers 0xbf77...9bb8, which holds the
    minter and admin roles, has no code and has sent transactions, so it can grant the role to a new key first.
    Not an unused copy. The refuter notes redeem is gated by the same signature; the same fix covers it. No correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "1bc97d02f9b1ce600f78473ca41023218d1d0af915cf1e65eeb18ebf5f92c518"
related: []
---

## What happens

CashCowsGame mints game items for users who bring a mint signature from a holder of its minter role, recovered with ECDSA. Once the minter's account takes real code its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x6b51c4e83353e2fcfb30d4d751c13316f834413c#code) recovers the signature with ECDSA and accepts only a holder of the minter role; it never asks that account.
- A [user's signed mint](https://etherscan.io/tx/0x438f7d17992e3a85db00c86d027947f4f9ac4fa7c08c5c510104e6c89d7c942e) carries a signature of the minter 0xbf77…9bb8, an account with no code that also holds the admin role.

## Reviewer notes

### Mechanism

mint(uint256,uint256,uint256,bytes) (CashCowsGame.sol, lines 249-274), mint(address,uint256,uint256,uint256,bytes) (lines 280-317) and redeem (lines 322-365) recover the signer of a message hash with OpenZeppelin ECDSA.recover (ecrecover) and revert unless it holds the minter role (lines 260, 290, 330). Neither ERC-1271 selector is in the code. Under EIP-8151 a minter whose account has real code recovers nothing, so its signatures are refused; a delegation still recovers. The minter role's admin is the default admin role (getRoleAdmin), held at the block by 0xbf77…9bb8, which also holds the minter role, has no code and has sent transactions; grantRole (AccessControl.sol line 130) lets it give the role to another key. A user's token mint (tx 0x438f…942e, sent by 0x6868…d374) carries a signature that the ecrecover precompile recovers to 0xbf77…9bb8. At the block the minter's direct mint of the same item for a new character still succeeds, so the item mint downstream is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a minter with code: neither isValidSignature selector is in the code, and the three recovering functions have no such branch (lines 260, 290, 330).
- Ruled out: signature-rechecked: each mint or redeem signature is checked in the same call that uses it; the user pays at that call and loses nothing earlier.
- Ruled out: a direct path for the same act: the minter can mint an item itself with mint(uint256,uint256) (lines 434-439), but that call takes no payment from the user, so it does not replace the paid, signed mint or redeem.
- Ruled out: a closed path: at the block the minter's direct mint of item 1002 of the item collection for a new character returns without revert, so the item collection still lets this contract mint.
- Ruled out: proxy or implementation-only use: the code is not a proxy, it was called directly by users, and 0xbf77…9bb8 holds the minter role here.
- Ruled out: recent use: not established; the latest signed mint read is the one cited, and no check covers the span since then.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
