---
id: sponsoredcctpsrcperiphery-78c10059-rotate-signer-before-migrating
format: 2
title: Sponsored CCTP deposits stop if the quote signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path breaks only if the quote signer takes real code; a deposit as sent already fails
  on gas (separate row).
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78c10059037e245425fa28cf101cdb8c45cca76c'
  name: SponsoredCCTPSrcPeriphery
  code: verified
  code_url: https://etherscan.io/address/0x78c10059037e245425fa28cf101cdb8c45cca76c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c45f70b1d9a7a6d1984daccad74d0e973b73f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 246
impact: liveness
action: Replace the quote signer with setSigner before its account takes real code, unless the new code answers
  ERC-1271.
evidence_level: source
checks:
- id: src-validate
  source: '0x78c10059037e245425fa28cf101cdb8c45cca76c'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPSrcPeriphery.sol
  line: 84
  has: if (!SponsoredCCTPQuoteLib.validateSignature($.signer, quote, signature)) revert InvalidSignature();
  says: depositForBurn checks the quote against the stored signer and reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: src-quotelib
  source: '0x78c10059037e245425fa28cf101cdb8c45cca76c'
  file: contracts/libraries/SponsoredCCTPQuoteLib.sol
  line: 223
  has: return SignatureChecker.isValidSignatureNow(signer, typedDataHash, signature);
  says: the quote hash is checked with SignatureChecker against the signer
  for:
  - evidence-1
  - what
- id: ec-first
  source: '0x78c10059037e245425fa28cf101cdb8c45cca76c'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/SignatureChecker.sol
  lines:
  - 25
  - 27
  has: (error == ECDSA.RecoverError.NoError && recovered == signer) ||
  says: an ECDSA recovery equal to the signer is accepted first
  for:
  - justification
  - what
- id: erc1271
  source: '0x78c10059037e245425fa28cf101cdb8c45cca76c'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/SignatureChecker.sol
  line: 28
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: otherwise the signer is asked through ERC-1271, which only code answering isValidSignature passes
  for:
  - justification
  - what
- id: src-setsigner
  source: '0x78c10059037e245425fa28cf101cdb8c45cca76c'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPSrcPeriphery.sol
  lines:
  - 156
  - 158
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner, for the owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x78c10059037e245425fa28cf101cdb8c45cca76c'
  fn: owner()(address)
  is: '0x4c45f70b1d9a7a6d1984daccad74d0e973b73f01'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x4c45f70b1d9a7a6d1984daccad74d0e973b73f01'
  is: contract
  says: the owner is a contract, so a live admin exists
  for:
  - action
  - evidence-2
- id: owner-safe
  call: '0x4c45f70b1d9a7a6d1984daccad74d0e973b73f01'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner answers as a Safe, version 1.4.1
  for:
  - evidence-2
- id: owner-threshold
  call: '0x4c45f70b1d9a7a6d1984daccad74d0e973b73f01'
  fn: getThreshold()(uint256)
  is: 3
  says: three signatures are needed to act for the owner
  for:
  - evidence-2
- id: owner-count
  call: '0x4c45f70b1d9a7a6d1984daccad74d0e973b73f01'
  fn: getOwners()(address[])
  is:
  - '0x837219d7a9c666f5542c4559bf17d7b804e5c5fe'
  - '0x2b9cac7a18c70cbb6f6639571785b70a41b8ae03'
  - '0x996267d7d1b7f5046543fede2c2db473ed4f65e9'
  - '0xe767c1fcbec2f9b3a229b82bbc8aa21bac09bdb4'
  - '0x4851ec4e5a5b392328b825ecd94af1ca93fd609e'
  says: the owner has five signing owners
  for:
  - evidence-2
- id: signer
  call: '0x78c10059037e245425fa28cf101cdb8c45cca76c'
  fn: signer()(address)
  is: '0xddb199ca909901299adcab370c3c8212cea80afe'
  says: the stored quote signer at the block
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: empty
  says: the quote signer has no code at the block, so it signs with ECDSA today
  for:
  - evidence-2
  - what
- id: deposit-logs
  logs: '0x78c10059037e245425fa28cf101cdb8c45cca76c'
  topic: '0xea13ffabfd15f5cd4925423116c7a022f5173777ce2b2e8f0dfc6802effe2bba'
  from: 26437000
  to: 26438999
  count: 3
  says: three quote-signed deposits in the hours before the block, the last in block 26,437,604
  for:
  - evidence-3
- id: deposit-tx
  tx: '0x40595c0e3377c30613707e58e4602ebbfdf86b2218b4b9f125d18b1a88b6a63b'
  ok: true
  says: the transaction that emitted the last deposit succeeded
  for:
  - evidence-3
- id: delegated
  replay: '0x7ba8384141f5fbe2e62c1e2669fb00a023e514cccaa78029b07b9f601063a234'
  run: eip8151_signer_delegated
  ok: true
  says: the same deposit bundle succeeds with an EIP-7702 delegation at the signer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78c10052, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Nothing breaks unless the quote signer''s account takes real code'' is false
    — the dossier''s replay of real deposit tx 0x637e… (kind tight) succeeds today and reverts under EIP-8151 alone
    with no code at the signer, so a rated PQ-18 sender-gas-limits finding for this address is missing or the card
    must say a deposit as sent already fails. (the card was edited after this answer)'
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: SponsoredCCTPSrcPeriphery''s depositForBurn checks the quote against the stored
    signer (SponsoredCCTPSrcPeriphery.sol 84 through SponsoredCCTPQuoteLib.validateSignature), and setSigner is
    onlyOwner, callable by the live 3-of-5 Safe 0x4c45f70b...; the signer 0xddb1...0afe has no code at the block.
    SignatureChecker 4.9 tries ECDSA first and asks ERC-1271 only as a fallback, so a signer whose new code does
    not answer isValidSignature is refused. The signed path was live: three quote-signed deposits in the hours before
    the block. The refuter agreed on the mechanism but objected that the justification said nothing breaks, while
    the real bundle 0x637e1c8a... already fails under EIP-8151 as sent on its sender''s gas limit; I corrected the
    justification to say the signed path breaks only if the signer takes real code and that a deposit as sent already
    fails on gas, a separate row settled as not affected because its cold recovery belongs to the wrapper 0x26cc007e.
    The card names that row in ruled_out.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositForBurn checks the quote against the stored signer (SponsoredCCTPSrcPeriphery.sol 84), setSigner is onlyOwner on a live 3-of-5 Safe, and SignatureChecker 4.9 asks ERC-1271 only when ECDSA fails."
  claims: "9c9fb1afb3f7718773de08f4aecb2f20c7cacbf58362d0dd78c8d843d3a0eee4"
related: []
---

## What happens

Deposits here need a quote signed by one stored key, checked with ECDSA first and then with that account's ERC-1271. If that key's account takes real code that does not answer ERC-1271, every deposit here reverts until the owner replaces the key. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x78c10059037e245425fa28cf101cdb8c45cca76c#code) checks each quote against the stored signer and reverts with InvalidSignature when it fails.
- Only the owner, a 3-of-5 Safe, can replace the key with [setSigner](https://etherscan.io/address/0x78c10059037e245425fa28cf101cdb8c45cca76c#code); the quote signer has no code at the block.
- A [real deposit](https://etherscan.io/tx/0x40595c0e3377c30613707e58e4602ebbfdf86b2218b4b9f125d18b1a88b6a63b) took the signed path; three such deposits landed in blocks 26,437,212 to 26,437,604.

## Reviewer notes

### Mechanism

depositForBurn (SponsoredCCTPSrcPeriphery lines 82-150) first checks the quote with SponsoredCCTPQuoteLib.validateSignature on the stored signer (line 84) and reverts InvalidSignature when it returns false. The library hashes the quote (lines 188-222) and calls OpenZeppelin 4.9.0 SignatureChecker.isValidSignatureNow (line 223), which accepts an ECDSA recovery equal to the signer (lines 24-27) and otherwise asks the signer through ERC-1271 (lines 38-48). Under EIP-8151 a signer whose account holds real code no longer recovers, so its quotes pass only if the new code answers isValidSignature for the quote hash; a 7702 delegation still recovers. setSigner (lines 156-158, onlyOwner) replaces the key; at the block the owner is a Safe 1.4.1 with 3 of 5 owners, and the signer is an account with no code. Both branches of depositForBurn need the signature, and the nonce is consumed in the same call (lines 85-89), so no signature is rechecked later. Three quote-signed deposits were emitted in the hours before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path that would make this not affected: SignatureChecker 4.9 tries ECDSA first and asks ERC-1271 only as a fallback (lines 24-28), so a signer whose new code does not answer isValidSignature is refused; the signer has no code at the block, so the change does reach it.
- Ruled out: a fixed gas amount: the library calls ecrecover with no gas limit and the scanner found no gas constant, so nothing here fails on activation day by itself.
- Ruled out: the sender-gas row on this address: the real bundle 0x637e1c8a... fails under EIP-8151 as sent; that row was settled as not affected because the failing cold recovery belongs to the wrapper 0x26cc007e, not this contract, so it is not cited here.
- Ruled out: the replay 0x7ba83841...: it fails only with real code at the signer, and the bundle recovers the same signer in the wrapper before it calls this contract, so the failure does not isolate this contract's check; evidence_level stays source.
- Ruled out: a signature rechecked later (a rated finding): the quote is used once, in the call that checks it, and its nonce is consumed (lines 85-89).
- Ruled out: a direct path without a signature: depositForBurn is the only function that moves tokens, and it checks the quote first (line 84).
- Ruled out: copies and proxies: the dossier lists none, and the code at the block is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
