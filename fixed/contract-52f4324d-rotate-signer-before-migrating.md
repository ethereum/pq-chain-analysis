---
id: contract-52f4324d-rotate-signer-before-migrating
format: 2
title: Creators' fee payouts stop if the platform's backend signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the backend signer's account takes real code; the same key owns the router and can
  set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52f4324d248b6c9264b6d076a2c2240ad4c71754'
  code: bytecode
  code_url: https://etherscan.io/address/0x52f4324d248b6c9264b6d076a2c2240ad4c71754#code
  proxy_of: '0xbdfcfc87a126793d07f86cf666151f38da6f0e0d'
  copies: 5
  family: e0770a9a7e87562c5ee3e375ddc67450
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Call setSigner on the router to install a new backend signer before moving the current signer's account
  to real code.
evidence_level: bytecode
checks:
- id: impl
  call: '0xce3b0320ec740eefee5066bc9088a642f9f3deb0'
  fn: vaultImpl()(address)
  is: '0xbdfcfc87a126793d07f86cf666151f38da6f0e0d'
  says: the router's vault implementation is 0xbdfcfc87a126793d07f86cf666151f38da6f0e0d, the code this clone runs
  for:
  - evidence-3
- id: sigsrc
  source: '0xce3b0320ec740eefee5066bc9088a642f9f3deb0'
  file: src/FeeVault.sol
  line: 125
  has: if (ECDSA.recover(digest, signature) != router.signer()) revert BadSignature();
  says: claim accepts a signature only when ECDSA recovers the router's signer
  for:
  - evidence-1
  - justification
  - what
- id: pullsrc
  source: '0xce3b0320ec740eefee5066bc9088a642f9f3deb0'
  file: src/FeeVault.sol
  lines:
  - 103
  - 108
  has: creatorBalance[asset] += toCreator; if (cut > 0) _send(asset, router.treasury(), cut);
  says: pull sends the platform's cut to the treasury and credits the rest to the creator's balance
  for:
  - what
  - whose
- id: setter
  source: '0xce3b0320ec740eefee5066bc9088a642f9f3deb0'
  file: src/LaunchRouter.sol
  lines:
  - 198
  - 202
  has: function setSigner(address s) external onlyOwner {
  says: the router's owner can replace the signer with a call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xce3b0320ec740eefee5066bc9088a642f9f3deb0'
  fn: signer()(address)
  is: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  says: the backend signer is 0x31766388dbf990d4b277841409a75f4b8506c6fc
  for:
  - what
- id: signercode
  code: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  is: empty
  says: the signer is a plain account, not a contract and not a delegation
  for:
  - justification
  - what
- id: owner
  call: '0xce3b0320ec740eefee5066bc9088a642f9f3deb0'
  fn: owner()(address)
  is: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  says: the signer key is also the router's owner, the address that may call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  is: 76
  says: the signer account has sent 76 transactions and is a live key
  for:
  - notes
- id: bad
  call: '0x52f4324d248b6c9264b6d076a2c2240ad4c71754'
  data: '0x2ada8a32000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000417c662356d2cc4001bb0311c053812125ad8c90326fea50fecd04476c47cd57e032d59212720d55ef755aaac78bf5431c417c5c7c3ea24c536cad50088a9916a01b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x5cd5d233'
  says: a claim carrying a signature by any other key is refused with BadSignature
  for:
  - evidence-1
  - what
- id: good
  call: '0x52f4324d248b6c9264b6d076a2c2240ad4c71754'
  data: '0x2ada8a32000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000417c662356d2cc4001bb0311c053812125ad8c90326fea50fecd04476c47cd57e032d59212720d55ef755aaac78bf5431c417c5c7c3ea24c536cad50088a9916a01b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xce3b0320ec740eefee5066bc9088a642f9f3deb0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: the same claim succeeds once the router's signer slot holds the key that signed it
  for:
  - action
  - evidence-1
  - what
- id: unpulled
  call: '0x52f4324d248b6c9264b6d076a2c2240ad4c71754'
  fn: unpulled(address)(uint256)
  args:
  - '0x6982508145454Ce325dDbE47a25d4ec3d2311933'
  is: '1850496410630674297418946'
  says: 1,850,496 PEPE of this vault's fees are still waiting in the escrow for it
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code, while an EIP-7702 delegation still recovers
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52f4324d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The fee vault at 0x52f4324d is a minimal proxy; its implementation''s runtime code equals the router
    0xCe3B0320''s exact-match verified source (FeeVault.sol). pull collects a launch''s fees, pays the platform''s
    cut and credits the creator''s share; claim pays it only to a recipient the router''s backend signer signed
    for, checked with ECDSA.recover against the router''s signer. A claim signed by another key reverts BadSignature,
    and the same claim passes once that key is put in the router''s signer slot. setSigner on the router is owner-only
    and the owner is the same live account that holds the signer key. The vault is in use, with 1,850,496 PEPE of
    fees waiting in its escrow, and pull does not need the signer. The row moves from signed-shortcut-lost to fixed-signer
    (PQ-17): a migration notice, INFORMATIONAL; the implementation is unverified at its own address, so the card
    is a candidate.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds. The vault's claim pays a creator only when ECDSA.recover of the claim message returns the router's stored signer; a claim signed by another key reverts BadSignature and the same claim passes once that key is put in the router's signer slot, which the checks show with a state override. setSigner on the router is owner-only and the owner is the same live account that holds the signer key, so the key can be replaced before it moves. The vault is in use, with 1,850,496 PEPE of fees waiting in its escrow, and pull does not depend on the signer. The code is unverified at the implementation but its runtime hash equals the router's exact-match verified source, which the checks cite: PQ-17 migration notice, INFORMATIONAL, a candidate."
  claims: "05f18ec7bfc555454987a2429e276c6b497e14eb18eb472363a8078a55b802c9"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the creators lose claims signed by the router's signer; the router's owner replaces that signer with setSigner, a plain onlyOwner call that recovers no signature (LaunchRouter.sol 198-202, check setter), and the owner is the signer's own live key (checks owner, nonce), so it can act after its account has code."
related: []
---

## What happens

pull collects a launch's fees, pays the platform's cut to the treasury and credits the creator's share here; claim pays it only to a recipient the backend signer signed for. That signer is a plain account and the router's owner; if it takes real code, claims revert until a new signer is set.

## Evidence

- [claim](https://sourcify.dev/server/repo-ui/1/0xCe3B0320ec740eefEE5066Bc9088a642F9f3DEB0) accepts a payout only when ECDSA recovers the router's signer; an EIP-7702 delegation at the signer still recovers, real code does not.
- [setSigner](https://sourcify.dev/server/repo-ui/1/0xCe3B0320ec740eefEE5066Bc9088a642F9f3DEB0) lets the router's owner install a different signer at any time.
- The [vault](https://etherscan.io/address/0x52f4324d248b6c9264b6d076a2c2240ad4c71754) has 1,850,496 PEPE of its fees still waiting in the escrow.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of the router's fee-vault implementation 0xbdfcfc87a126793d07f86cf666151f38da6f0e0d, whose runtime code hash 0xfb4ea07ac93dde8652cb2697500abe51d7010d90d0ae71d8ff7228fb43593887 equals the compiled src/FeeVault.sol of the router's exact-match Sourcify verification (same compiler settings), and the router's immutable vaultImpl is that address. pull() reads the escrow's claimable for this vault, claims it, sends platformShareBps to the treasury and adds the rest to creatorBalance. claim(recipient, deadline, nonce, signature) pulls, then requires ECDSA.recover(router.hashClaim(this, identityType, identityId, recipient, nonce, deadline), signature) == router.signer() (FeeVault.sol line 125), consumes the identity nonce, and pays creatorBalance[quote] and [token] to recipient. The signer 0x31766388dbf990d4b277841409a75f4b8506c6fc has no code and nonce 76; it is also the router's owner, which calls setSigner (onlyOwner). Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so ECDSA.recover reverts and claim reverts for every caller; pull still works, so the creator's share accumulates here until a new signer is set.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: Not PQ-19 (a lost signed shortcut beside a direct call): pull (FeeVault.sol 84-109) only collects fees into creatorBalance, and the only transfer of a creator's balance is _payout, called only from claim (lines 130-131 and 136-141), so the creator has no unsigned way to be paid.
- Ruled out: No ERC-1271 or second signer path: claim's only signature check is ECDSA.recover(...) != router.signer() at line 125, and the router's claimBatch only forwards to FeeVault.claim (LaunchRouter.sol 132-144).
- Ruled out: Not PQ-15: the claim signature is checked in the same call that uses it, so nobody holds it across calls.
- Ruled out: Nothing fails with nobody migrating: every external call forwards all gas (GAS opcode) and the recovery is the ecrecover builtin inside ECDSA.recover, so no gas amount is fixed (not PQ-14).
- Ruled out: The path is live: a claim carrying a key that is not the signer reverts with BadSignature (0x5cd5d233) rather than ClaimsArePaused (0x81e05fe5), and the same claim succeeds when the router's signer slot is overridden to that key.
- Ruled out: The owner is neither zero nor dead: owner() is the same plain account (no code, nonce 76), so setSigner is callable.
- Ruled out: This address is in use, not an unused implementation: its router, token and identity are set, and the escrow owes it fees (the unpulled check).
- Ruled out: The source is the code: the implementation's runtime code hash equals the compiled FeeVault of the router's exact-match verification, and router.vaultImpl() is that address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
