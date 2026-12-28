---
id: bettinardi-8f263869-fixed-signer
format: 2
title: 'Bettinardi: the fixed signer must not take real code if the mint reopens'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  name: Bettinardi
  code: verified
  code_url: https://etherscan.io/address/0x8f2638695197ee2c23e888f3d2feb7663ca690c9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x84e8158d31a1051f823df0da76167a976fbaaae5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 74
impact: liveness
unfixed: third-party
action: Raise max_nft with setMaxSupply only when the fixed signer is known to stay free of real code, or deploy a
  replacement first.
evidence_level: source
checks:
- id: recover
  source: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  file: contracts/golf.sol
  line: 114
  has: return bypass == ECDSA.recover(hash, signature);
  says: matchSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  file: contracts/golf.sol
  line: 25
  has: address public bypass = 0xE3ab0D7eec24FA0D08a8b0E6c5C61BE5aaD00D1C;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cap-check
  source: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  file: contracts/golf.sol
  line: 55
  has: require(totalSupply + amount <= max_nft, "Max Supply");
  says: the signed branch requires totalSupply plus the amount to stay under max_nft
  for:
  - evidence-1
  - notes
  - what
- id: sold-out
  call: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  fn: totalSupply()(uint256)
  is: '777'
  says: the collection stands at 777 at the block
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: cap
  call: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  fn: max_nft()(uint256)
  is: '777'
  says: the cap is 777, so the signed mint cannot mint any amount
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: sale-gate-on
  call: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  fn: sale_gate()(uint256)
  is: '1'
  says: the sale flag is on; the cap, not the flag, is what blocks the signed mint
  for:
  - notes
- id: setter
  source: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  file: contracts/golf.sol
  lines: [133, 135]
  has: function setMaxSupply(uint256 max) external onlyOwner
  says: setMaxSupply raises the cap; only the owner can call it
  for:
  - action
  - evidence-2
  - notes
- id: gift-no-cap
  source: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  lines: [39, 46]
  file: contracts/golf.sol
  has: function gift(uint256 amount, address wallet) external onlyOwner
  says: gift mints without the cap but needs gift_gate
  for:
  - notes
- id: gift-gate-off
  call: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  fn: gift_gate()(uint256)
  is: '0'
  says: gift is closed at the block, so it does not move the collection past the cap today
  for:
  - notes
- id: signer
  call: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  fn: bypass()(address)
  is: '0xe3ab0d7eec24fa0d08a8b0e6c5c61be5aad00d1c'
  says: the signer fixed at deployment is 0xe3ab0d7eec24fa0d08a8b0e6c5c61be5aad00d1c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe3ab0d7eec24fa0d08a8b0e6c5c61be5aad00d1c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-role
  call: '0x8f2638695197ee2c23e888f3d2feb7663ca690c9'
  fn: owner()(address)
  is: '0x84e8158d31a1051f823df0da76167a976fbaaae5'
  says: the owner is 0x84e8158d31a1051f823df0da76167a976fbaaae5 at the block
  for:
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x84e8158d31a1051f823df0da76167a976fbaaae5'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - notes
- id: owner-nonce
  nonce: '0x84e8158d31a1051f823df0da76167a976fbaaae5'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
  - what
- id: "who-sends"
  source: "0x8f2638695197ee2c23e888f3d2feb7663ca690c9"
  file: "contracts/golf.sol"
  line: 65
  has: "_safeMint(msg.sender, totalSupply + j + 1);"
  says: "regularMint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: the signed mint is sold out (totalSupply 777 at max_nft 777) with the sale flag on, and the owner without code can raise the cap with setMaxSupply, so the path is dormant, not closed."
  claims: "d267c43791834136a8dc0104ca3860d7d2383882e388b82a2262727f712687b1"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "2d8b80a80e4a0a92ab8679ceb92c2ce24e50101bf2c0ca9e1e8ebf73ab7150b5"
related: []
---

## What happens

The signed mint is closed: totalSupply has reached max_nft, 777, so regularMint reverts Max Supply. The owner can raise the cap with setMaxSupply; then mints need the fixed signer's ECDSA signature, which fails if that signer takes real code. Minters cannot make it vouch.

## Evidence

- [regularMint](https://etherscan.io/address/0x8f2638695197ee2c23e888f3d2feb7663ca690c9#code) checks the supply cap and reverts Max Supply; the collection stands at 777 of a 777 cap at the block.
- [setMaxSupply](https://etherscan.io/address/0x8f2638695197ee2c23e888f3d2feb7663ca690c9#code) raises the cap and only the owner can call it; gift mints without the cap but is closed (gift_gate 0).
- The signer is fixed at [deployment](https://etherscan.io/address/0x8f2638695197ee2c23e888f3d2feb7663ca690c9#code): 0xe3ab…0d1c, an account without code. The owner is 0x84e8…aAE5, without code, that has sent transactions.

## Reviewer notes

### Mechanism

matchSigner (contracts/golf.sol, line 109) recovers a signer on line 114 and tests it on line 114 against the signer fixed at deployment (bypass() returns 0xe3ab0d7eec24fa0d08a8b0e6c5c61be5aad00d1c, written on line 25; no function writes it afterwards). Neither isValidSignature selector is in the code, so that account is never asked. The only path that asks it is regularMint (line 48): after the sale flag (line 54, sale_gate 1) it requires totalSupply + amount <= max_nft (line 55), and totalSupply is 777 of max_nft 777, so every call reverts Max Supply. setMaxSupply (lines 133-135, onlyOwner) raises the cap, so a live owner can reopen the path; gift (lines 39-46) mints without the cap but needs gift_gate (0). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: regularMint's supply check (line 55) cannot pass with totalSupply 777 at max_nft 777, although the sale flag is on (sale_gate 1). The owner (0x84e8…aAE5, without code, nonce 59) can raise the cap with setMaxSupply (lines 133-135, onlyOwner); gift (lines 39-46) mints without the cap but needs gift_gate (0). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sold-out cap and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
