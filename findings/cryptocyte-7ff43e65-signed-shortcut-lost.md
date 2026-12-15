---
id: cryptocyte-7ff43e65-signed-shortcut-lost
format: 2
title: CryptoCyte holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for a holder whose account takes real code; a direct approve call still works.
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
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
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
  - action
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
  - action
  - evidence-2
  - justification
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
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CryptoCyte implementation, initialized at its own address with a live minter: permit is ECDSA
    only, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    Reopened after filing: the merged card folded the transfer gate into PQ-19; per the coordinator''s ruling it
    now covers only the lost permit, impact liveness, and the gate is filed as its own PQ-26 triage entry.'
- who: "reader-95"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the owner (permit-ecdsa); approve direct (approve-direct); supply 0 and a live minter (impl-supply, minter-live)"
  claims: "0a87c8fd899a469f406ba05a948b3d98b5e925b5abad715c6106672648bd7f48"
related: []
---

## What happens

This CryptoCyte token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; a direct approve call keeps working. It has no supply and no ETH, but its minter can still mint here.

## Evidence

- [permit](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) sets the caller's own allowance without a signature.
- [mint](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) is open to the minter role, which the initial owner still holds; the supply is zero.

## Reviewer notes

### Mechanism

CryptoCyte is an OpenZeppelin v5 upgradeable ERC-20 (UUPS) with permit. permit (lines 4730-4753) recovers the signer with ECDSA.recover and requires it to equal owner, then approves; approve (line 698) sets the caller's own allowance with no signature. initialize (line 5678) grants every role, MINTER_ROLE included, to initialOwner, and no constructor locks it. At the block this address's Initializable slot reads 1, so initialize ran here, and 0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c holds MINTER_ROLE. totalSupply is 0 and it holds no ETH, so the token is dormant here, but that minter can mint (line 5763) and holders could then use permit. _update (lines 5860-5867) also requires any sender or recipient with code, a delegated account included (line 5876), to be on the contract whitelist that only the admin role fills (line 5807). A separate root issue, filed on its own row: _update (lines 5860-5876) refuses transfers from or to any account with code unless the admin role whitelists it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: not-affected as an unused implementation: this address was initialized itself and a live minter holds the role here, so it can be used as a token on its own.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4730-4753).
- Ruled out: the proxy that points at this code has its own row; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
