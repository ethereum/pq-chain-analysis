---
id: tonbridgev2-c9a50dc3-rotate-signer-before-migrating
format: 2
title: TON bridge signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the owner can then register a replacement signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5'
  name: TONBridgeV2
  code: verified
  code_url: https://etherscan.io/address/0xb721ed5149831d99bbcacd7c47ccfab6d24a5093#code
  proxy_of: '0xb721ed5149831d99bbcacd7c47ccfab6d24a5093'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbd0ad9b399ffe8afa2df1e9a278901713b495aa1'
value:
  usd: 36
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Add a replacement with addSigner and revoke the old key before a signer moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb721ed5149831d99bbcacd7c47ccfab6d24a5093'
  file: contracts/TONBridgeV2.sol
  line: 107
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(msghash), sign.v, sign.r, sign.s)
  says: the signer is recovered with ECDSA and looked up in the registered signers
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xb721ed5149831d99bbcacd7c47ccfab6d24a5093'
  file: contracts/TONBridgeV2.sol
  line: 124
  has: _token_usdt.transfer(req.destination, req.amount - fee);
  says: swapToERC pays USDT after checkAllowed passes
  for:
  - what
- id: add
  source: '0xb721ed5149831d99bbcacd7c47ccfab6d24a5093'
  file: contracts/TONBridgeV2.sol
  line: 158
  has: function addSigner(address signer) external onlyOwner {
  says: the owner registers a signer
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xb721ed5149831d99bbcacd7c47ccfab6d24a5093'
  file: contracts/TONBridgeV2.sol
  line: 165
  has: function revokeSigner(address signer) external onlyOwner {
  says: the owner revokes a signer
  for:
  - action
- id: owner-eoa
  call: '0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5'
  fn: owner()(address)
  is: '0xbd0Ad9B399FFe8afA2Df1e9a278901713b495AA1'
  says: the owner at the block
  for:
  - justification
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5'
  is: '36200000'
  says: the bridge holds 36.2 USDT
  for:
  - what
  - whose
- id: fee-balance
  call: '0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5'
  fn: _feeBalance()(uint256)
  is: '4250000'
  says: 4.25 USDT of it is accrued fees the owner can withdraw
  for:
  - what
  - whose
- id: idle-usdt-early
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5'
  at: 24438999
  is: '36200000'
  says: same USDT balance 2,000,000 blocks earlier
  for:
  - what
- id: idle-fee-early
  call: '0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5'
  fn: _feeBalance()(uint256)
  at: 24438999
  is: '4250000'
  says: same fee balance 2,000,000 blocks earlier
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
- who: r-c9a50dc3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card must say the bridge is idle (balance and fee balance unchanged since at least
    block 24,438,999); replacement checks idle-usdt-early, idle-fee-early (the card was edited after this answer)'
- who: reader-44, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TON bridge (TONBridgeV2 behind an EIP-1967 proxy): swapToERC pays USDT when the ECDSA signer
    of the transfer is a signer the owner registered; no ERC-1271 path, the owner only manages signers, fees and
    the token. PQ-17, INFORMATIONAL (a signer moves its own account to code); fix: owner calls addSigner and revokeSigner
    first. The signers are not listed (registered signers need NewSigner logs), so the card states no count. The
    refuter objected that the card did not say the bridge is dormant: accepted, I added the two earlier-block checks
    (USDT 36.2 and fee balance 4.25 unchanged since block 24,438,999) and one sentence; draft corrected, refute.json
    kept as refute-before-edit.json.'
- who: "reader-44"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkAllowed (TONBridgeV2.sol:107) recovers the signer with ECDSA only, gates swapToERC; owner-only addSigner/revokeSigner (158,165) let a replacement be registered; no pause or ERC-1271."
  claims: "9d524f42bc4210b902750a0d270b8a8a0c60f2cc2b1f9caa57bdc7c4447ffb76"
related: []
---

## What happens

The bridge pays out USDT when a signature on the transfer recovers to an address the owner registered as a signer. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its USDT and fee balances have not changed since block 24,438,999.

## Evidence

- [checkAllowed](https://etherscan.io/address/0xb721ed5149831d99bbcacd7c47ccfab6d24a5093#code) recovers the signer with ECDSA and requires it to be registered.

## Reviewer notes

### Mechanism

checkAllowed (lines 87-113) recovers the signer of the transfer hash with ECDSA.recover and looks it up in _signers; swapToERC pays USDT after that check. Only the owner calls addSigner and revokeSigner. No ERC-1271 path exists. The number of registered signers is not read here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: checkAllowed has none (lines 87-113).
- Ruled out: a direct owner call doing what the signed transfer does: the owner functions only manage signers, fees and the token, not payouts (lines 158-204).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
