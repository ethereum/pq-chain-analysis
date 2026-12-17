---
id: tidyvault-1fb2901c-rotate-signer-before-migrating
format: 2
title: TidyVault deposits stop if its sign controller key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Deposits stop only if the sign controller moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fb2901c50bf05ec25224a5b8346fd5e132f52a6'
  name: TidyVault
  code: verified
  code_url: https://etherscan.io/address/0x1fb2901c50bf05ec25224a5b8346fd5e132f52a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xebdc053566989c1548726d50b35b8c1990cbb2dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the sign controller with setSignController before that key's account moves to real code.
evidence_level: source
checks:
- id: deposit
  source: '0x1fb2901c50bf05ec25224a5b8346fd5e132f52a6'
  file: TidyVault.sol
  lines:
  - 237
  - 238
  has: verifySign(msg.sender, token, amount, sign);
  says: deposit checks the signature before taking the tokens
  for:
  - what
- id: ecdsa
  source: '0x1fb2901c50bf05ec25224a5b8346fd5e132f52a6'
  file: TidyVault.sol
  lines:
  - 290
  - 304
  has: signController ==
  says: the ecrecover result must equal the stored signController or the deposit reverts
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x1fb2901c50bf05ec25224a5b8346fd5e132f52a6'
  file: TidyVault.sol
  lines:
  - 349
  - 358
  has: function setSignController(address _signController) external onlyOwner {
  says: the owner replaces signController with any non-zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x1fb2901c50bf05ec25224a5b8346fd5e132f52a6'
  fn: signController()(address)
  is: '0xcfE585Fc85AD0cb74FB58Ba3163D6355FA9cCeFb'
  says: the stored sign controller at the block
  for:
  - what
- id: signer-eoa
  code: '0xcfe585fc85ad0cb74fb58ba3163d6355fa9ccefb'
  is: empty
  says: the sign controller has no code at the block
  for:
  - what
- id: owner
  call: '0x1fb2901c50bf05ec25224a5b8346fd5e132f52a6'
  fn: owner()(address)
  is: '0xEBdC053566989c1548726D50b35B8c1990CBb2DC'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0xebdc053566989c1548726d50b35b8c1990cbb2dc'
  is: 11
  says: the owner is a live account that has sent 11 transactions
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xebdc053566989c1548726d50b35b8c1990cbb2dc'
  is: empty
  says: the owner has no code at the block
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1fb2901c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TidyVault: every deposit needs an ECDSA signature of the stored signController (no code, nonce 0,
    presumed live), no ERC-1271; the live owner can replace it with setSignController and withdraws tokens without
    a signature, so nothing locks. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySign (TidyVault.sol:290-304) requires ecrecover == signController with no 1271 branch; onlyOwner setSignController (349-358) rotates it; owner is a live EOA (nonce 11)"
  claims: "2a53cdeece21033c235e7bbac7db4af47f7c68b91a2348fe1dcb7bd55de3f0be"
related: []
---

## What happens

TidyVault takes a user's token deposit only with an ECDSA signature from one stored sign controller key. If that key's account moves to real code, every deposit reverts; an EIP-7702 delegation keeps working. The owner, an ordinary account, can replace the key.

## Evidence

- [verifySign](https://etherscan.io/address/0x1fb2901c50bf05ec25224a5b8346fd5e132f52a6#code) requires the recovered signer to equal signController, which setSignController lets the owner replace.

## Reviewer notes

### Mechanism

deposit (lines 237-268) calls verifySign first (line 238). verifySign (lines 278-305) hashes user, token, amount and nonce, marks the hash used, and requires ecrecover of the eth-signed hash to equal the stored signController (lines 290-304). There is no ERC-1271 or other branch, so a signController with real code makes every deposit revert. setSignController (lines 349-358) is onlyOwner and sets any non-zero address. At the block signController is 0xcfe585fc85ad0cb74fb58ba3163d6355fa9ccefb (no code, nonce 0, a key that signs off chain) and owner is 0xebdc053566989c1548726d50b35b8c1990cbb2dc (no code, nonce 11). Deposits are open: no pause flag exists; the only guards are the used-hash map, MIN_Limit (100000 whole tokens at the block, settable by the owner) and one deposit per user and token. totalUsers is 31 and totalTransfer 49 at the block. withdrawTokens (lines 313-329) lets the owner move any token out without a signature, so nothing is locked by the change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: verifySign has none (lines 290-304).
- Ruled out: a direct deposit path without a signature: deposit is the only function that takes tokens in, and it calls verifySign first (line 238).
- Ruled out: funds locked by the change: withdrawTokens (lines 313-329) is onlyOwner and needs no signature.
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards all gas.
- Ruled out: copies: the dossier lists none; the address is not a proxy and runs its own state (owner and signController set).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
