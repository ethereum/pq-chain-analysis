---
id: exileddissident-be98eb1d-fixed-signer
format: 2
title: Exiled Dissident allowlist signer is fixed and must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the ten-free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  name: ExiledDissident
  code: verified
  code_url: https://etherscan.io/address/0xbe98eb1dfc252d231305ca44ded8e5560e0703d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x22ac5cfc70f6d6e2a628c576a4749b555cd07ceb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the allowlist signer's account free of real code while allowlist mints are still offered.
evidence_level: source
checks:
- id: recover
  source: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  file: contracts/ExiledDissident.sol
  lines:
  - 62
  - 63
  has: if (acturalSigner != allowListSigner) {
  says: the recovered address must equal allowListSigner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: immutable
  source: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  file: contracts/ExiledDissident.sol
  line: 123
  has: address immutable public allowListSigner;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ten
  source: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  file: contracts/ExiledDissident.sol
  lines:
  - 103
  - 107
  has: checkSignature(v, r, s, ALLOWLIST_TEN_FREEMINT_HASH_TYPE, msg.sender);
  says: the ten-free mint always checks the signer, with no end time
  for:
  - justification
  - what
- id: public
  source: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  file: contracts/ExiledDissident.sol
  line: 89
  has: function publicMint(uint256 amount) external payable commonCheck(amount) {
  says: publicMint takes no signature
  for:
  - justification
- id: signer
  call: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  fn: allowListSigner()(address)
  is: '0x44b40b38b27d7e2282701b8b114723a1dbcf06a5'
  says: the signer at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x44b40b38b27d7e2282701b8b114723a1dbcf06a5'
  is: empty
  says: the allowlist signer has no code
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: no-1271
  bytecode: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: ed-onefree
  source: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  file: contracts/ExiledDissident.sol
  lines:
  - 93
  - 101
  has: if ( block.timestamp < endTime && remain > 0 ) {
  says: the one-free mint checks the signer only before endTime; otherwise it mints from the public pool
  for:
  - what
- id: ed-endtime
  call: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  fn: endTime()(uint48)
  is: 1659195000
  says: endTime is July 2022, long past at the block
  for:
  - what
- id: ed-settime-call
  call: '0xbe98eb1dfc252d231305ca44ded8e5560e0703d0'
  data: '0xdb25fe340000000000000000000000000000000000000000000000000000000062e547700000000000000000000000000000000000000000000000000000ffffffffffff'
  from: '0x22ac5cfc70f6d6e2a628c576a4749b555cd07ceb'
  is: 0x
  says: the owner can reset the window with setTime
  for:
  - what
- id: "who-sends"
  source: "0xbe98eb1dfc252d231305ca44ded8e5560e0703d0"
  file: "contracts/ExiledDissident.sol"
  line: 106
  has: "_mint(msg.sender, MAX_MINT_PER_ACCOUNT_WB);"
  says: "allowListTenFreeMint acts for its sender: allowlisted buyers send it with the signature"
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
  rating: HIGH
reviews:
- who: r-be98eb1d-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Exiled Dissident: allowListTenFreeMint needs the immutable signer''s signature and has no end
    time, so it is open and stops if the signer takes code; allowListOneFreeMint checks the signature only before
    its passed endTime (unless the owner resets it). A migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17.
    The first refuter''s objection (scope) was applied; a second round agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignature compares ecrecover to immutable allowListSigner (lines 123, 62-63); allowListTenFreeMint open with no end time; publicMint unsigned; signer no code; allowlisted buyers lose, unfixed third-party"
  claims: "a1626169457de0adda13a30c3d93d748e9e74a4d933711ceb807bae1f9bd95a6"
related: []
---

## What happens

Exiled Dissident's open ten-free allowlist mint needs an ECDSA signature from a signer fixed at deployment. If that account takes real code, the ten-free mint is refused and allowlisted buyers can't make it vouch; public minting needs no signature. A 7702 delegation still works.

## Evidence

- [checkSignature](https://etherscan.io/address/0xbe98eb1dfc252d231305ca44ded8e5560e0703d0#code) recovers with ecrecover and reverts unless it equals the immutable allowListSigner.
- The [allowlist signer](https://etherscan.io/address/0x44b40b38b27d7e2282701b8b114723a1dbcf06a5) is an account without code.

## Reviewer notes

### Mechanism

checkSignature (lines 61-67) recovers an EIP-712 digest with ecrecover and reverts unless it equals allowListSigner, an immutable set in the constructor (lines 123, 148). allowListTenFreeMint (lines 103-107) always checks it; it has no end time, the start time has passed and supply is below the cap, so it is open at the block. allowListOneFreeMint checks it only before endTime while free allowlist mints remain (none remain at the block); otherwise it mints as the public mint. publicMint needs no signature. No function changes the signer and the code holds no isValidSignature selector. Amended text: allowlisted buyers need the key's signature and lose the ten-free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither selector is in the code.
- Ruled out: a path closed for good: allowListTenFreeMint has no end time.
- Ruled out: locked funds: the contract holds no ETH and withdraw is open to anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
