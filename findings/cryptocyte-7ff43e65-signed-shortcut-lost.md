---
id: cryptocyte-7ff43e65-signed-shortcut-lost
format: 2
title: CryptoCyte holders whose accounts take code lose permit and transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to code; permit then stops and transfers need the admin's
  whitelist.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  name: CryptoCyte
  code: verified
  code_url: https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code
  copies: 3
  family: 38cb4dbd88c6d78e39cdcff24f1cf5f7
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Tell holders to move their tokens before their accounts take code, or whitelist those accounts first.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  lines:
  - 4747
  - 4748
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  lines:
  - 698
  - 700
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
  - what
- id: mint-fn
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  line: 5763
  has: function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) nonReentrant {
  says: a holder of the minter role can mint new tokens
  for:
  - evidence-3
  - what
- id: minter-live
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: true
  says: the initial owner still holds the minter role at this address
  for:
  - evidence-3
  - what
- id: init-ran
  storage: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: this address's own initialized version is 1, so initialize ran here
  for:
  - notes
- id: impl-supply
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at this address yet
  for:
  - evidence-3
  - what
- id: impl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  is: '0'
  says: this address holds no ETH
  for:
  - what
- id: gate-from
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  line: 5861
  has: sender contract not whitelisted
  says: a sender with code must be on the admin's contract whitelist
  for:
  - action
  - justification
  - what
- id: gate-to
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  line: 5866
  has: recipient contract not whitelisted
  says: a recipient with code must be on the admin's contract whitelist
  for:
  - action
  - what
- id: is-code
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  line: 5876
  has: return account.code.length > 0;
  says: any account with code counts, a delegated account included
  for:
  - justification
  - what
- id: wl-admin
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  line: 5807
  has: function addContractToWhitelist(address contractAddress) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: only the admin role adds an account to the contract whitelist
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ff43e65, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification and action: a holder whose account takes code loses more than permit. _update (CryptoCyte.sol
    5860-5866, 5876) refuses transfers from and to any account with code, a 7702 delegation included, unless a DEFAULT_ADMIN_ROLE
    holder whitelists it. ''approve still works'' is no way out. The card should say this, and the action should
    tell holders to move tokens before migrating or have the admin whitelist the account (addContractToWhitelist,
    which accepts only an address that already has co (the card was edited after this answer)'
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CryptoCyte implementation, initialized once at its own address: permit is ECDSA only; transfers
    from or to any account with code need the admin role''s whitelist; supply is zero, but the initial owner 0x06cd2a24
    still holds MINTER_ROLE, so the token can be used here. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; confirmed. Proposed as a removal first; the first refuter disagreed (the minter role is live), and per
    the coordinator''s ruling the row became a dormant notice. The fresh refuter disagreed: the card said approve
    still works, but a holder with code cannot move tokens unless whitelisted. Correction by the reader: title,
    what, justification and action now say permit stops and transfers need the whitelist; impact funds-locked; four
    source checks added.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only (permit-ecdsa); a sender or recipient with code needs the admin whitelist (gate-from, gate-to, is-code, wl-admin); supply 0 and the minter role is live (impl-supply, minter-live, mint-fn)"
  claims: "5cf65473bef961399f34a138db033d928aab51e116a16ea10ca086c535d88878"
related: []
---

## What happens

This CryptoCyte token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit, and its tokens move only if the admin whitelists it. It has no supply and no ETH, but its minter can still mint here.

## Evidence

- [permit](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) sets the caller's own allowance without a signature.
- [mint](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) is open to the minter role, which the initial owner still holds; the supply is zero.

## Reviewer notes

### Mechanism

CryptoCyte is an OpenZeppelin v5 upgradeable ERC-20 (UUPS) with permit. permit (lines 4730-4753) recovers the signer with ECDSA.recover and requires it to equal owner, then approves; approve (line 698) sets the caller's own allowance with no signature. initialize (line 5678) grants every role, MINTER_ROLE included, to initialOwner, and no constructor locks it. At the block this address's Initializable slot reads 1, so initialize ran here, and 0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c holds MINTER_ROLE. totalSupply is 0 and it holds no ETH, so the token is dormant here, but that minter can mint (line 5763) and holders could then use permit. _update (lines 5860-5867) also requires any sender or recipient with code, a delegated account included (line 5876), to be on the contract whitelist that only the admin role fills (line 5807).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: not-affected as an unused implementation: this address was initialized itself and a live minter holds the role here, so it can be used as a token on its own.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4730-4753).
- Ruled out: the proxy that points at this code has its own row; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
