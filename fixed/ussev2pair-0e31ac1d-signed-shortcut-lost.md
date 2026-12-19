---
id: ussev2pair-0e31ac1d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the holder can still approve directly. No holder exists yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  name: USSEV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x0e31ac1d1751890b188bd8771856c287d120fd7b#code
  copies: 2
  family: 86831db1d06e6625a4ec339e16036530
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: name
  call: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  fn: name()(string)
  is: USSE V2 LP Token
  says: the token's name
  for:
  - what
- id: supply
  call: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP token exists yet, so no holder
  for:
  - justification
  - what
- id: selector
  selector: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - notes
- id: valid
  call: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x2de4b64c87c1d1e48116c0798d350357127b6efc7410db882bbcab8dc12db191'
  - '0x1f7d2666c2873a9c6d9af2f248f2f0d8f5011fc4908dc73d4274c5ee70c5639d'
  says: permit accepts a valid ECDSA signature of an owner whose account has no code
  is: null
  for:
  - evidence-1
  - what
- id: bad
  call: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb'
  - '0x0000000000000000000000000000000000000001'
  - '2'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x2de4b64c87c1d1e48116c0798d350357127b6efc7410db882bbcab8dc12db191'
  - '0x1f7d2666c2873a9c6d9af2f248f2f0d8f5011fc4908dc73d4274c5ee70c5639d'
  says: the same call with a signature that does not match the amount is refused
  reverts_with: INVALID_SIGNATURE
  for:
  - evidence-1
- id: bad-stub
  call: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb'
  - '0x0000000000000000000000000000000000000001'
  - '2'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x2de4b64c87c1d1e48116c0798d350357127b6efc7410db882bbcab8dc12db191'
  - '0x1f7d2666c2873a9c6d9af2f248f2f0d8f5011fc4908dc73d4274c5ee70c5639d'
  says: 'the identical refused call, with ERC-1271-answering code placed at the owner, is refused the same way:
    the owner''s code is never asked'
  reverts_with: INVALID_SIGNATURE
  override:
    '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb'
  override:
    '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the owner whose account has code can still approve by calling directly
  for:
  - justification
  - what
- id: pair
  call: '0xbc2d48d3d43f3598a38958831adfdb3f2650c39a'
  fn: getPair(address,address)(address)
  args:
  - '0x8380EE5E2dB7eB5334E3b0DFb15F837b99991DC4'
  - '0xCc209E72869466c24C12a5F00E1dd649eA801640'
  is: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  says: the factory lists this address as the pair of its two tokens
  for:
  - what
- id: mint
  selector: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  fn: mint(address)
  says: the code has a mint(address) function
  for:
  - what
- id: src-name
  source: '0x0e31ac1d1751890b188bd8771856c287d120fd7b'
  file: contracts/USSEV2Pair.sol
  line: 30
  has: contract USSEV2Pair is USSEV2ERC20 {
  says: the contract's name in verified source
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0e31ac1d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/justification: supply 0 is not dormant; the pair is the factory''s registered pair (getPair
    returns it) and mint is public, so say it has no holders yet but is open; header: Code is shown verified with
    an Etherscan link but the dossier''s facts say verified false; the evidence is bytecode (the card was edited
    after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate): permit accepts only the owner''s ECDSA signature and approve
    works; the author added the contract name with a source check after the gate refused the first card; refuter
    had agreed.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: name via src-name (USSEV2Pair.sol:30); permit ECDSA-only shown by valid/bad/bad-stub (code override only change), approve works, supply 0, getPair lists it, mint selector present"
  claims: "36e0ba1a0b228e70d26c7d7367cd7552314c605c5d7f4ff271a32cad2627e65a"
related: []
---

## What happens

The LP token named USSE V2 LP Token accepts permit by ECDSA recovery only; it never asks the owner's code. A holder whose account takes real code loses permit but can still call approve itself. No holders yet (total supply is 0), but the factory lists it as a pair and it has a mint function.

## Evidence

- [Contract page](https://etherscan.io/address/0x0e31ac1d1751890b188bd8771856c287d120fd7b): permit accepts a valid ECDSA signature, and code answering ERC-1271 at the owner changes nothing.

## Reviewer notes

### Mechanism

valid shows permit executes for a valid signature of an owner without code; bad and bad-stub show the same refusal with and without ERC-1271-answering code at the owner; approve shows the direct call works with such code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: bad-stub shows the stub's answer is not used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
