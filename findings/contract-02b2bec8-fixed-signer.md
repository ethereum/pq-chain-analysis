---
id: contract-02b2bec8-fixed-signer
format: 2
title: NFT mint stops if its fixed voucher signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896'
  code: bytecode
  code_url: https://etherscan.io/address/0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9ba8bc97b37a1b8c960aa862d07316225c0de32'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the voucher signer's account free of real code until minting ends; an EIP-7702 delegation keeps working.
evidence_level: bytecode
checks:
- id: mintsel
  selector: '0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896'
  fn: mint(uint256,uint256,uint256,bytes32,bytes)
  says: the contract has the voucher mint function
  for:
  - what
- id: rec
  bytecode: '0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896'
  has: 7f0000000000000000000000003ed5ec9c496254781e546429779063282225d1298316908316036119ab57
  says: the recovered address is compared with a signer fixed in the code, and a mismatch jumps to a revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: getter
  call: '0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896'
  fn: signer()(address)
  is: '0x3eD5eC9c496254781e546429779063282225d129'
  says: the signer is 0x3ed5...d129
  for:
  - action
  - what
- id: sigcode
  code: '0x3ed5ec9c496254781e546429779063282225d129'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - what
- id: nouup
  selector: '0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: minted
  call: '0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896'
  data: '0xa2309ff8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: nothing has been minted
  for:
  - what
- id: paused
  call: '0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: "who-sends"
  call: "0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896"
  data: "0x04d12e05000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "0xcd1c8867"
  says: "any account can send mint: a plain one is stopped by the signature check, not by who it is"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-02b2bec8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; it should say: keep the voucher signer
    key without code (an EIP-7702 delegation keeps working) until minting ends (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT contract: it mints only with a voucher that a signer constant in the code signs
    (0x3ed5...d129, plain, nonce 0), recovered with all gas, no ERC-1271, no setter or upgrade; the owner-only 0x437fb84b
    only reveals the base URI (slot 9 is set when the voucher mint reaches 333), so nothing mints without a voucher.
    Re-rated from MEDIUM to INFORMATIONAL PQ-17; nothing minted, not paused, holds $0. The refuter''s one objection
    is corrected: the action now says to keep the signer free of real code until minting ends. Stays a candidate
    (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint compares ecrecover's result with a PUSH32 immutable signer 0x3ed5...d129 (cmp, rec); signer() returns it, it has no code, no upgrade path, nothing minted, not paused"
  claims: "b9c72cfe8016559cc517bc41ef23623747249219b3e6755f79d393832e185d95"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "18bbeae766badd781fa1e6260ff61807ee1580faa87abe45035797cd085e9344"
related: []
---

## What happens

This NFT contract mints only with a voucher that the signer address fixed in its code signs. If that signer's account takes real code, every mint reverts. Minters cannot make it vouch; an EIP-7702 delegation keeps working. Nothing has been minted yet and it is not paused.

## Evidence

- The [contract code](https://etherscan.io/address/0x02b2bec87205fd1f8a6963cb6cf4bbcb708de896#code) recovers the voucher signer and reverts unless it equals the address fixed in the code.

## Reviewer notes

### Mechanism

mint(uint256,uint256,uint256,bytes32,bytes) (selector 0x04d12e05) checks the round, position, unused mint code and price, hashes the voucher, calls the ecrecover precompile with all remaining gas (offset 0x258a), and compares the result with an immutable 0x3ed5ec9c496254781e546429779063282225d129 held as PUSH32 in runtime code (offset 0x162a); a mismatch jumps to a revert. signer() returns that address. Being an immutable, no function can change it, and the contract has no upgrade path. The signer account has no code and nonce 0 at the block. totalMinted() is 0 and paused() is false. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the signer: mint needs the voucher whoever calls it; the owner-only function 0x437fb84b takes no voucher but requires a timestamp in storage that reads 0 (fec710ee) and checks a fixed hash, so it is no general mint path.
- Ruled out: a fixed gas amount: the precompile gets GAS (all remaining), so EIP-8151's price alone breaks nothing.
- Ruled out: an ERC-1271 path for a signer with code: the code compares the recovered address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
