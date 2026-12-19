---
id: bridgeablereceipttoken-ef866bfb-signed-shortcut-lost
format: 2
title: wildUSD permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the permit; a direct approve works until
  the owner locks it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  name: BridgeableReceiptToken
  code: verified
  code_url: https://etherscan.io/address/0xd04a99c403c350461cc596644e266a53713b3c00#code
  proxy_of: '0xd04a99c403c350461cc596644e266a53713b3c00'
  copies: 1
  upgradeable: 'yes'
  admin: '0x55588e4b681d08378e5ccbb3d07e16f9ef18ce0d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; approve works while they are unlocked.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd04a99c403c350461cc596644e266a53713b3c00'
  says: the proxy's implementation slot holds the BridgeableReceiptToken code address
  for:
  - notes
- id: token-name
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  fn: name()(string)
  is: Upshift Wildcat USD
  says: the token at this address is named Upshift Wildcat USD
  for:
  - evidence-3
- id: symbol
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  fn: symbol()(string)
  is: wildUSD
  says: the token's symbol at this address is wildUSD
  for:
  - evidence-3
  - what
- id: supply
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  fn: totalSupply()(uint256)
  is: '719016501747'
  says: the token's supply at this address is 719,016.501747 wildUSD
  for:
  - evidence-3
  - what
- id: permit-fn
  source: '0xd04a99c403c350461cc596644e266a53713b3c00'
  file: BridgeableReceiptToken.sol
  line: 4111
  has: function permit(
  says: permit approves a spender from a signature, without a transaction from the holder
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xd04a99c403c350461cc596644e266a53713b3c00'
  file: BridgeableReceiptToken.sol
  line: 4138
  has: address signer = _recover(h, v, r, s);
  says: permit recovers the signer from the signature before approving
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0xd04a99c403c350461cc596644e266a53713b3c00'
  file: BridgeableReceiptToken.sol
  line: 4139
  has: if (signer != holderAddr) revert InvalidSigner();
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd04a99c403c350461cc596644e266a53713b3c00'
  file: BridgeableReceiptToken.sol
  line: 4246
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile only
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd04a99c403c350461cc596644e266a53713b3c00'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd04a99c403c350461cc596644e266a53713b3c00'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c9ac52008dc9dbeaeeebf1e0f17ea6baa8a230a35459700d6d4d151d39dccec942f2ea5c199d93ca307d1363cc30aada57c85b3cdc78380966ecce0cec0807d9c'
  is: 0x
  says: a permit signed by a code-less holder succeeds at this address at the block
  for:
  - notes
- id: permit-holder-only
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c9ac52008dc9dbeaeeebf1e0f17ea6baa8a230a35459700d6d4d151d39dccec942f2ea5c199d93ca307d1363cc30aada57c85b3cdc78380966ecce0cec0807d9c'
  reverts_with: '0x815e1d64'
  says: the same signature presented for another holder reverts with InvalidSigner
  for:
  - what
- id: approve-call
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a holder's direct approve call returns true at this address
  for:
  - evidence-2
- id: approve-body
  source: '0xd04a99c403c350461cc596644e266a53713b3c00'
  file: BridgeableReceiptToken.sol
  lines:
  - 1878
  - 1882
  has: _approve(owner, spender, value);
  says: approve sets the allowance of the caller with no signature
  for:
  - evidence-2
  - what
- id: approve-override
  source: '0xd04a99c403c350461cc596644e266a53713b3c00'
  file: BridgeableReceiptToken.sol
  lines:
  - 4454
  - 4459
  has: return super.approve(spender, amount);
  says: the token's own approve forwards to the standard approve for the caller
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: proxy-owner
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  fn: owner()(address)
  is: '0x12ffe932e800539cc8e5623998014e49a3444955'
  says: the token's owner at this address is 0x12FfE932E800539Cc8E5623998014E49a3444955
  for:
  - notes
- id: admin-owner
  call: '0x55588e4b681d08378e5ccbb3d07e16f9ef18ce0d'
  fn: owner()(address)
  is: '0x12ffe932e800539cc8e5623998014e49a3444955'
  says: the proxy admin's owner is the token's owner too
  for:
  - notes
- id: approve-guard
  source: '0xd04a99c403c350461cc596644e266a53713b3c00'
  file: BridgeableReceiptToken.sol
  lines:
  - 4454
  - 4459
  has: ifTokensNotLocked(msg.sender)
  says: approve reverts for a caller whose tokens are locked
  for:
  - justification
- id: approve-locked
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376':
      stateDiff:
        '0x583df24ae5f067350bec755ccf610c73eb8e791b23d1af79450dc5acf1a91798': '0x0000000000000000000000000000000000000000000000000000000077359400'
  reverts_with: '0xde1af48d'
  says: with the holder's lock set in the future, approve reverts TokensLocked
  for:
  - justification
  - what
- id: permit-locked
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c9ac52008dc9dbeaeeebf1e0f17ea6baa8a230a35459700d6d4d151d39dccec942f2ea5c199d93ca307d1363cc30aada57c85b3cdc78380966ecce0cec0807d9c'
  override:
    '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376':
      stateDiff:
        '0x583df24ae5f067350bec755ccf610c73eb8e791b23d1af79450dc5acf1a91798': '0x0000000000000000000000000000000000000000000000000000000077359400'
  is: 0x
  says: under the same lock the same holder's permit still succeeds, so the lock does not close the permit path
  for:
  - what
- id: lock-setter
  source: '0xd04a99c403c350461cc596644e266a53713b3c00'
  file: BridgeableReceiptToken.sol
  lines:
  - 4416
  - 4422
  has: ifConfigured onlyOwner
  says: the owner alone can lock a holder's tokens until an epoch
  for:
  - notes
- id: approve-open
  call: '0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: the same holder's direct approve returns true while no lock is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ef866bfb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-3: ''a direct approve still works'' holds only while the holder is unlocked — approve
    has ifTokensNotLocked(msg.sender) (4454-4459), permit has no lock guard (4119).; what-3: with _lock[holder]
    set, approve reverts TokensLocked (0xde1af48d) while the holder''s permit still succeeds; a locked holder has
    no direct fallback.; justification/action: the notice and the team''s advice rest on that fallback and lockTokens
    (4416-4422, onlyOwner) can close it, so the card must state the lock condi (the card was edited after this answer)'
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: wildUSD''s permit approves by ECDSA only, while the direct approve still sets the caller''s allowance
    for an unlocked holder. PQ-19 and INFORMATIONAL fit: only the signed shortcut is lost. Reader correction after
    the refuter disagreed: the direct approve carries a lock guard that permit lacks, so a locked holder''s approve
    reverts while its permit still passes; the card now says the fallback holds while the holder is unlocked and
    that the owner''s Safe can lock, and cites the lock checks. Refuter agreed with the corrected text.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit approves by ECDSA only while the direct approve works for an unlocked holder, and a locked holder's approve reverts while its permit still passes. PQ-19 and INFORMATIONAL fit; the lock condition is in the card after a refuter raised it."
  claims: "71c08eaa68158edbd90da221db9d7748a4b58e3e37041d509971e2e51a8ac99d"
related: []
---

## What happens

wildUSD approves a spender by signed permit or, while unlocked, by a direct approve. The permit checks only an ECDSA signature, so a holder with real code loses it. An EIP-7702 delegation still works; approve works while unlocked, and a locked holder's approve reverts.

## Evidence

- [permit](https://etherscan.io/address/0xd04a99c403c350461cc596644e266a53713b3c00#code) recovers the signer with ecrecover and requires it to equal the holder; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xd04a99c403c350461cc596644e266a53713b3c00#code) sets the caller's own allowance with no signature.
- [the token](https://etherscan.io/address/0xef866bfbd0eec6d6b42c37d8acc0d5fd26828376#code) has 719,016.501747 wildUSD in supply at this address.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy (admin 0x55588e4b681d08378e5ccbb3d07e16f9ef18ce0d, whose owner is the token's owner 0x12FfE932E800539Cc8E5623998014E49a3444955) to BridgeableReceiptToken 0xd04a99c403c350461cc596644e266a53713b3c00, a LayerZero OFT ERC-20 initialized as Upshift Wildcat USD (wildUSD), 6 decimals, with 719,016.501747 in supply at the block. permit (lines 4111-4146) builds the EIP-712 digest from the stored domain separator, the holder's nonce and the deadline, calls _recover (4231-4250), which rejects a high s and calls ecrecover (4246), and reverts InvalidSigner unless the recovered address equals holderAddr (4139); it then increments the nonce and calls _approve (4145). There is no ERC-1271 path: neither isValidSignature selector is in the implementation's code. approve (4454-4459) checks the caller's lock and calls ERC20Upgradeable.approve (1878-1882), which sets the allowance of msg.sender with no signature. A holder whose account takes real code therefore loses permit only; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the implementation's code holds neither isValidSignature selector, and permit compares the recovered address with the holder argument only (lines 4138-4139).
- Ruled out: a fixed gas amount on the way to the precompile: the source calls the ecrecover builtin with no gas limit (line 4246); the dossier holds no replay of a transaction at this address, so no gas change was measured here.
- Ruled out: approve blocked while the owner has locked a holder's tokens (ifTokensNotLocked, line 4457) but permit not: transferFrom is blocked for that holder too (line 4450), so an allowance set by permit is of no use until the lock ends.
- Ruled out: an unused address: the proxy is initialized and the token has 719,016.501747 wildUSD in supply at the block; it is the live wildUSD token.
- Ruled out: the implementation 0xd04a99c403c350461cc596644e266a53713b3c00 runs this code but is not in use on its own; it is a separate row and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
