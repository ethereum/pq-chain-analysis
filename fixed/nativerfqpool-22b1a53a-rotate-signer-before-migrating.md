---
id: nativerfqpool-22b1a53a-rotate-signer-before-migrating
format: 2
title: Native RFQ pool refuses a signer's quotes once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  name: NativeRfqPool
  code: verified
  code_url: https://etherscan.io/address/0x7aeac7eb68e3a7726dfa5de34995d5ba7e484ac2#code
  proxy_of: '0x7aeac7eb68e3a7726dfa5de34995d5ba7e484ac2'
  copies: 2
  family: 39afe1e34fc86ffb5b0cd74a0ddfa777
  upgradeable: 'no'
  admin: '0x30ec9aad2fd30f5c7226f1d279932be7995c6cb6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer key with updateSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: signer-set-check
  source: '0x7aeac7eb68e3a7726dfa5de34995d5ba7e484ac2'
  file: contracts/NativeRfqPool.sol
  lines:
  - 196
  - 199
  has: if (!isSigner[quote.signer])
  says: the quote's signer must be a key in the pool's signer set
  for:
  - evidence-1
  - what
- id: ecdsa-recover
  source: '0x7aeac7eb68e3a7726dfa5de34995d5ba7e484ac2'
  file: contracts/NativeRfqPool.sol
  lines:
  - 219
  - 220
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, quote.signature);
  says: the quote's signature is recovered with ECDSA and must equal the quote's signer
  for:
  - evidence-1
  - justification
  - what
- id: only-router
  source: '0x7aeac7eb68e3a7726dfa5de34995d5ba7e484ac2'
  file: contracts/NativeRfqPool.sol
  line: 108
  has: function tradeRFQT(RFQTQuote memory quote) external override onlyRouter {
  says: only the router the pool names can ask it to fill a quote
  for:
  - what
- id: rotate
  source: '0x7aeac7eb68e3a7726dfa5de34995d5ba7e484ac2'
  file: contracts/NativeRfqPool.sol
  lines:
  - 160
  - 163
  has: function updateSigner(address signer, bool value) external onlyOwner
  says: the owner replaces a key in the signer set with updateSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-upgrade
  source: '0x7aeac7eb68e3a7726dfa5de34995d5ba7e484ac2'
  file: contracts/NativeRfqPool.sol
  lines:
  - 39
  - 41
  has: revert("no upgrades allowed");
  says: no upgrade can change the signature check
  for:
  - upgradeable
- id: pay-from-treasury
  source: '0x7aeac7eb68e3a7726dfa5de34995d5ba7e484ac2'
  file: contracts/NativeRfqPool.sol
  lines:
  - 186
  - 193
  has: IERC20(token).safeTransferFrom(treasury, receiver, value);
  says: a trade pays the buyer from the treasury the pool names
  for:
  - notes
- id: owner
  call: '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  fn: owner()(address)
  is: '0x30ec9aad2fd30f5c7226f1d279932be7995c6cb6'
  says: the owner that can replace a signer key at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-in-set
  call: '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  fn: isSigner(address)(bool)
  args:
  - '0x6a32cc044dd6359c27bb66e7b02dce6dd0fda247'
  is: true
  says: the signer that filled the pool's trades is still in its signer set
  for:
  - evidence-2
- id: signer-eoa
  code: '0x6a32cc044dd6359c27bb66e7b02dce6dd0fda247'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - evidence-2
- id: trades
  logs: '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  topic: '0x32f38ef2842789f9cd8fd5ae2497e7acfd3ca27d341fa0878305c3072b63a06d'
  from: 21993849
  to: 21995849
  count: 11
  has: '0x6a32cc044dd6359c27bb66e7b02dce6dd0fda247'
  says: eleven trades in this pool in that window carry the signer's address
  for:
  - evidence-2
- id: not-paused
  call: '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  fn: paused()(bool)
  is: false
  says: the pool is not paused at the block
  for:
  - notes
- id: router
  call: '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  fn: router()(address)
  is: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  says: the router that can call the pool's trade function
  for:
  - notes
- id: treasury
  call: '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  fn: treasury()(address)
  is: '0xbad9ada0e9633ed27fa183dbdeceef76712a6ee1'
  says: the treasury that pays the buyer side of a trade
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  is: 0
  says: the pool holds no ETH at the block
  for:
  - notes
- id: initialized
  storage: '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  slot: 0
  is: 1
  says: the proxy's initializer slot holds 1, so initialize cannot run again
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
- who: r-22b1a53a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NativeRfqPool behind an EIP-1967 proxy fills a quote only when its router brings a signature
    that ECDSAUpgradeable.recover returns as a key in the stored isSigner set (contracts/NativeRfqPool.sol lines
    196-221, onlyRouter tradeRFQT at 108). The study filed the row LOW; a notice that breaks only when a key holder
    moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part. The fix
    is updateSigner from the owner 0x30ec9aad before that signer''s account takes real code; the refuter confirmed
    the owner can still act (its admin''s window has expired but the admin author can re-enable it), and that no
    upgrade can replace the check since _authorizeUpgrade reverts. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the pool takes a quote only from a key in its stored signer set, recovers the quote with ECDSA, and the owner replaces a key with updateSigner."
  claims: "1cb38471ace5d7915d3a502c1349393b78d734fd80c2ecd3a0bcb2d923250b4f"
related: []
---

## What happens

The pool fills a trade only when its router brings a quote signed by a key in its signer set, which it checks with ECDSA. If that signer's account takes real code, its signatures stop recovering and the pool refuses its quotes until the owner replaces the key. An EIP-7702 delegation still recovers.

## Evidence

- The [verified source](https://etherscan.io/address/0x7aeac7eb68e3a7726dfa5de34995d5ba7e484ac2#code) takes a quote only from a signer in its set and recovers its signature with ECDSA.
- Eleven trades in this pool in blocks 21,993,849 to 21,995,849 carry signer [0x6a32…d247](https://etherscan.io/address/0x6a32cc044dd6359c27bb66e7b02dce6dd0fda247), an account with no code that is still in the signer set.
- Only the owner, [0x30Ec…](https://etherscan.io/address/0x30ec9aad2fd30f5c7226f1d279932be7995c6cb6), can replace a signer key with updateSigner.

## Reviewer notes

### Mechanism

tradeRFQT (lines 108-121) is onlyRouter: the router passes an RFQ quote and the pool rejects it while paused. verifySignature (lines 196-221) requires isSigner[quote.signer], rebuilds the EIP-712 digest over the quote, recovers it with ECDSAUpgradeable.recover and compares the result with quote.signer. Under EIP-8151 the precompile returns empty output for a signer whose account holds real code, so recover reverts and the trade fails; an account holding a 7702 delegation indicator is still permitted. updateSigner (lines 160-163) is onlyOwner and writes the signer set; the owner at the block is 0x30ec9aad2fd30f5c7226f1d279932be7995c6cb6. _authorizeUpgrade (lines 39-41) reverts for every caller, so no upgrade can replace the check. The study filed this row LOW; a notice that breaks only when a key holder moves its account to real code is INFORMATIONAL.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path: verifySignature is the contract's only signature check and it calls ECDSAUpgradeable.recover and compares with the quote's signer (lines 196-221); the quote's widgetFeeSignature field is never read here.
- Ruled out: No other function moves funds: _transferFromTreasury is private and only tradeRFQT calls it; updateSigner, setTreasury, setPostTradeCallback, setPause, setPendingOwner and acceptOwner only set state.
- Ruled out: The first signer is set by initialize, which cannot run again: the proxy's initializer slot holds 1 at the block.
- Ruled out: Not closed for good: paused is false, the owner is a contract with 8,331 bytes of code, and the signer 0x6a32cc044dd6359c27bb66e7b02dce6dd0fda247 is still in the set at the block.
- Ruled out: No upgrade can replace the check: _authorizeUpgrade reverts for every caller (lines 39-41), and the proxy's EIP-1967 admin slot is empty.
- Ruled out: The tool reads 0 ETH and no priced tokens at this address; the balance of every token it ever received was not read, so the card makes no claim that it holds nothing.
- Ruled out: Dormancy: the pool filled trades in blocks 21,993,849-21,995,849 and emitted no trade event in the two 2,000-block windows read near the block (26,400,000-26,401,999 and 26,437,000-26,438,999); the whole range cannot be scanned, so the card claims neither dormancy nor recent use.
- Ruled out: No replay of this pool's transactions is in the dossier; the recovery is an ordinary Solidity call that forwards the gas it is given, and three of the trades used 297,647 to 508,189 gas against limits of 413,295 to 712,236, so nothing is claimed about gas limits.
- Ruled out: An EIP-7702 delegation at the signer is still permitted by the change (EIP-8151, Account Code Check), so only an account that adopts real code loses its quotes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
