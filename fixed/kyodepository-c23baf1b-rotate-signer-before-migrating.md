---
id: kyodepository-c23baf1b-rotate-signer-before-migrating
format: 2
title: Depository refuses its settlement signer once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  name: KyoDepository
  code: verified
  code_url: https://etherscan.io/address/0xc23baf1bbd6fb7942da64ea42f662007ebe504cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with no code via setSettlementSigner, then remove the current one, before the owner's account
  moves to real code.
evidence_level: source
checks:
- id: dn
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  lines:
  - 185
  - 187
  has: if (!settlementSigners[signer]) revert InvalidSigner();
  says: depositNative accepts the recovered address only if it is a stored settlement signer
  for:
  - evidence-1
  - what
- id: de
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  lines:
  - 214
  - 216
  has: if (!settlementSigners[signer]) revert InvalidSigner();
  says: depositERC20 accepts the recovered address only if it is a stored settlement signer
  for:
  - evidence-1
  - what
- id: wd
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  lines:
  - 253
  - 255
  has: if (!settlementSigners[signer]) revert InvalidSigner();
  says: withdraw accepts the recovered address only if it is a stored settlement signer
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  lines:
  - 308
  - 329
  has: return ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: len65
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  line: 309
  has: if (signature.length != 65) {
  says: only a 65-byte signature can pass
  for:
  - evidence-1
  - what
- id: onlyrouter
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  lines:
  - 86
  - 89
  has: if (msg.sender != settlementRouter) revert Unauthorized();
  says: the signed functions accept calls only from the stored router
  for:
  - evidence-3
  - what
- id: setsigner
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  lines:
  - 137
  - 139
  has: if (signer.code.length != 0) revert SignerMustBeEOA();
  says: the owner sets signers, and an account with any code cannot be added
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lastsigner
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  lines:
  - 147
  - 149
  has: revert LastSignerRemovalForbidden();
  says: the last signer cannot be removed, so a new one is added first
  for:
  - action
- id: setrouter
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  line: 160
  has: function setSettlementRouter(address newRouter) external onlyOwner {
  says: the owner can set another router
  for:
  - notes
- id: emnative
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  lines:
  - 269
  - 276
  has: external onlyOwner nonReentrant {
  says: the owner can send out ETH without a signature
  for:
  - evidence-2
- id: emerc20
  source: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  file: KyoDepository.sol
  lines:
  - 280
  - 287
  has: _safeTransfer(token, to, value);
  says: the owner can send out any token without a signature
  for:
  - evidence-2
- id: owner
  call: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  fn: owner()(address)
  is: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: empty
  says: the owner and signer account has no code
  for:
  - notes
- id: ownernonce
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 42
  says: the owner account has sent 42 transactions
  for:
  - justification
- id: count
  call: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  fn: settlementSignerCount()(uint256)
  is: '1'
  says: there is one settlement signer
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  fn: settlementSigners(address)(bool)
  args:
  - '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 'true'
  says: the owner's account is that settlement signer
  for:
  - action
  - evidence-2
  - what
- id: dpaused
  call: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  fn: paused()(bool)
  is: 'false'
  says: the depository itself is not paused
  for:
  - what
- id: router
  call: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  fn: settlementRouter()(address)
  is: '0x2e5b29c08b87135139da673f7e3f51bf61b732a4'
  says: the router allowed to call the signed functions
  for:
  - evidence-3
  - what
- id: rpaused
  call: '0x2e5b29c08b87135139da673f7e3f51bf61b732a4'
  fn: paused()(bool)
  is: 'true'
  says: the router is paused
  for:
  - evidence-3
  - what
- id: rowner
  call: '0x2e5b29c08b87135139da673f7e3f51bf61b732a4'
  fn: owner()(address)
  is: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  says: the router's owner is the same account
  for:
  - evidence-3
  - what
- id: rdep
  call: '0x2e5b29c08b87135139da673f7e3f51bf61b732a4'
  fn: DEPOSITORY()(address)
  is: '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  says: the router forwards to this depository
  for:
  - what
- id: rsetpaused
  source: '0x2e5b29c08b87135139da673f7e3f51bf61b732a4'
  file: KyoSettlementRouter.sol
  line: 195
  has: function setPaused(bool value) external onlyOwner {
  says: the router's owner can unpause it
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  is: '0'
  says: it holds no ETH
  for:
  - notes
- id: b1
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  is: '0'
  says: balance of token 0xa0b8...eb48
  for:
  - notes
- id: b2
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  is: '0'
  says: balance of token 0xdac1...1ec7
  for:
  - notes
- id: b3
  call: '0x163f8c2467924be0ae7b5347228cabf260318753'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  is: '2209592983579719'
  says: balance of token 0x163f...8753
  for:
  - notes
- id: b4
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  is: '5'
  says: balance of token 0x2260...c599
  for:
  - notes
- id: b5
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  is: '100000000'
  says: balance of token 0x2b59...eb39
  for:
  - notes
- id: b6
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  is: '664394984327'
  says: balance of token 0x4580...af78
  for:
  - notes
- id: b7
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  is: '852154521640167'
  says: balance of token 0x6b17...1d0f
  for:
  - notes
- id: b8
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc23baf1bbd6fb7942da64ea42f662007ebe504cf'
  is: '64'
  says: balance of token 0xcbb7...33bf
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c23baf1b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to rotate-signer-before-migrating, PQ-17 INFORMATIONAL: deposits and withdrawals need the
    stored settlement signer''s ECDSA signature, and that signer is the owner''s own account; refuter agrees.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer gate at KyoDepository.sol 185-187/214-216/253-255 via ecrecover-only _recoverEOASigner (308-329); node: owner is sole signer, no code; router paused, owner-held setPaused"
  claims: "9852f9bacdcffa264e5c61fa67f09882da2bd6b3c81dc5c8e58439ad9d2dc15f"
related: []
---

## What happens

Deposits and withdrawals need an ECDSA signature from a stored settlement signer; the only signer is the owner's account. If it takes real code, they stop until the owner adds a signer with no code. Dormant: the only allowed caller, a router, is paused; the owner can unpause it.

## Evidence

- The [verified source](https://etherscan.io/address/0xc23baf1bbd6fb7942da64ea42f662007ebe504cf#code) recovers a 65-byte ECDSA signature and accepts it only from a stored settlement signer.
- The [owner](https://etherscan.io/address/0x7b99bed47a9faba58a431d5456d5edfde012d3a3) is the one signer; it sets signers and can withdraw ETH and tokens without a signature.
- The [router](https://etherscan.io/address/0x2e5b29c08b87135139da673f7e3f51bf61b732a4#code) that alone may call these functions is paused, and the same account owns it.

## Reviewer notes

### Mechanism

depositNative, depositERC20 and withdraw are onlySettlementRouter and whenNotPaused. Each hashes an EIP-712 message, calls _recoverEOASigner (lines 308-329: 65 bytes only, low s, v 27 or 28, then ecrecover) and requires settlementSigners[signer]. There is no ERC-1271 path. setSettlementSigner (owner only) refuses an account with code, even a delegation, and refuses to remove the last signer, so a new signer is added before the old is removed. setSettlementRouter (owner only) can point to another router. emergencyWithdrawNative and emergencyWithdrawERC20 (owner only) move ETH and any token out with no signature. At the block the owner 0x7b99...d3a3 has no code and nonce 42, and is the one settlement signer. The router 0x2e5b...32a4 names this address as DEPOSITORY, is paused, and its setPaused is owner only, held by the same account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch for the signer: _recoverEOASigner has none (lines 308-329).
- Ruled out: a fixed gas amount: the source calls the ecrecover builtin, which forwards all gas; the dossier lists no replay.
- Ruled out: a signature checked later: each signature is checked in the call that uses it and the request id is then spent.
- Ruled out: a user's own signature: users sign nothing here; the signer key is the operator's, so this is not a signed shortcut of a user.
- Ruled out: path closed for good: the depository itself is not paused, and the owner can unpause the router or set another router.
- Ruled out: holdings: at the block it holds no ETH and 0 of tokens 0xa0b8...eb48 and 0xdac1...1ec7; balances of 0x163f...8753, 0x2260...c599, 0x2b59...eb39, 0x4580...af78, 0x6b17...1d0f and 0xcbb7...33bf are small but not zero, and the owner's emergency functions move them out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
