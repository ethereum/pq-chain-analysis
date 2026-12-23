---
id: apemadness-741f319d-rotate-signer-before-migrating
format: 2
title: Ape Madness mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint stops accepting a signer whose account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x741f319d2d0ee184c609b7a8d1d245acf7810f7f'
  name: ApeMadness
  code: verified
  code_url: https://etherscan.io/address/0x741f319d2d0ee184c609b7a8d1d245acf7810f7f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x79a20cf7331f37432e078d923074e42512e3585a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before its holder moves that account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x741f319d2d0ee184c609b7a8d1d245acf7810f7f'
  file: contracts/ApeMadness.sol
  line: 68
  has: if (hash.toEthSignedMessageHash().recover(_signature) != signer) {
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x741f319d2d0ee184c609b7a8d1d245acf7810f7f'
  file: contracts/ApeMadness.sol
  lines:
  - 115
  - 119
  has: function setSigner(
  says: setSigner, owner only, replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: edit-windows
  source: '0x741f319d2d0ee184c609b7a8d1d245acf7810f7f'
  file: contracts/ApeMadness.sol
  lines:
  - 43
  - 46
  has: external onlyOwner {
  says: editWindows, owner only, sets the mint window
  for:
  - what
- id: window-check
  source: '0x741f319d2d0ee184c609b7a8d1d245acf7810f7f'
  file: contracts/ApeMadness.sol
  line: 61
  has: if(block.timestamp < windowOpens || block.timestamp > windowCloses) {
  says: mint reverts outside the window
  for:
  - what
- id: window-slot
  storage: '0x741f319d2d0ee184c609b7a8d1d245acf7810f7f'
  slot: '0x9'
  is: '0x00000000000000000000000062e2f8d000000000000000000000000062d9af7f'
  says: windowCloses is 0x62e2f8d0 (28 July 2022) and windowOpens 0x62d9af7f
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is 18 November 2026, after the window closed
  for:
  - what
- id: signer
  storage: '0x741f319d2d0ee184c609b7a8d1d245acf7810f7f'
  slot: '0x8'
  is: '0x000000000000000000000000749cfb0b1793976c6280c4332c9a5615238d1aac'
  says: the stored signer is 0x749cfb0b1793976c6280c4332c9a5615238d1aac
  for:
  - evidence-1
  - what
- id: signer-nocode
  code: '0x749cfb0b1793976c6280c4332c9a5615238d1aac'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner
  call: '0x741f319d2d0ee184c609b7a8d1d245acf7810f7f'
  fn: owner()(address)
  is: '0x79a20cf7331f37432e078d923074e42512e3585a'
  says: the owner that can call setSigner and editWindows
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x79a20cf7331f37432e078d923074e42512e3585a'
  fn: getThreshold()(uint256)
  is: 1
  says: the owner is a Safe that needs one signature
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-741f319d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ape Madness mint signer must rotate its key before its account takes real code. Ape Madness mints
    one token to a wallet that presents a signature from its stored signer key. If that key''s account takes real
    code, the mint refuses it; an EIP-7702 delegation keeps working. The mint window closed in July 2022; the owner
    can reopen it. Replace the signer with setSigner before its holder moves that account to real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Ape Madness mints one token to a wallet that presents a signature from its stored signer key. If that key's account takes real code, the mint refuses it; an EIP-7702 delegation keeps working. The mint window closed in July 2022; the owner can reopen it.

## Evidence

- [mint](https://etherscan.io/address/0x741f319d2d0ee184c609b7a8d1d245acf7810f7f#code) recovers the signature with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x741f319d2d0ee184c609b7a8d1d245acf7810f7f#code) lets the owner, a Safe with threshold 1, replace the signer.

## Reviewer notes

### Mechanism

mint (ApeMadness.sol, lines 58-79) reverts outside the window, hashes msg.sender, recovers the signature with ECDSA (line 68) and requires the result to equal the stored signer (storage slot 8, an EOA with no code and nonce 0 at the block). setSigner (lines 115-119) is onlyOwner and replaces it. Under EIP-8151 recover returns nothing for a signer account with real code, so the mint would refuse every signature until the owner calls setSigner. The owner is a Safe proxy (masterCopy 0xd9db...9552, threshold 1, nonce 75). windowCloses is 1659042000 (28 July 2022), the block time is 18 Nov 2026; editWindows (lines 43-51) is onlyOwner and can reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mint has only the ECDSA comparison (line 68).
- Ruled out: a direct path without a signature: ownerMint (lines 89-95) lets the owner mint, but a user has none.
- Ruled out: a fixed gas amount or a failure under EIP-8151 alone: the source has no low-level precompile call and the dossier lists no replay.
- Ruled out: the two transactions in the last 90 days: not read as calls to mint, so not cited.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
