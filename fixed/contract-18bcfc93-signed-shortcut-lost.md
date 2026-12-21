---
id: contract-18bcfc93-signed-shortcut-lost
format: 2
title: Owners' signatures for this contract stop counting once they take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves to real code, and owners keep a direct call that does what a signature
  would.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f#code
  copies: 2
  family: f3e1909218bd6a211a11bf8f91599534
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Before an owner's account takes real code, have that owner act through arbitraryCalls instead of signatures.
evidence_level: bytecode
checks:
- id: erc1271
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 631626ba7e
  says: the code dispatches the ERC-1271 isValidSignature selector
  for:
  - what
- id: recover
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 60015afa
  says: the code staticcalls the ecrecover precompile with all remaining gas
  for:
  - what
- id: rec-owner
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 61198391506129ab56
  says: isValidSignature sends the recovered address to the owner routine at 0x29ab
  for:
  - evidence-1
  - justification
  - what
- id: caller-owner
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 336129ab
  says: owner functions send CALLER to the same owner routine
  for:
  - action
  - evidence-1
  - what
  - whose
- id: own-315b
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e20
  says: owner 0x315b47a8 is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: own-1739
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 7f0000000000000000000000001739b308d2232f9987975298c4459b5e51fa272e
  says: owner 0x1739b308 is a constant in the code
  for:
  - notes
- id: own-49bc
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 7f00000000000000000000000049bcbc58848ac642b48f3d824d8b728a1045d08b
  says: owner 0x49bcbc58 is a constant in the code
  for:
  - notes
- id: own-1d80
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 7f0000000000000000000000001d80acdcae2257329557ae12c1d1fc21361def30
  says: owner 0x1d80acdc is a constant in the code
  for:
  - notes
- id: own-5678
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 7f0000000000000000000000005678a6dd39b288aa9ef8f3f445ba4b7ac36664d2
  says: owner 0x5678a6dd is a constant in the code
  for:
  - notes
- id: own-0f52
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 7f0000000000000000000000000f521a9a31bb593eba448891e53f0490b2b16220
  says: owner 0x0f521a9a is a constant in the code
  for:
  - notes
- id: own-a47b
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 7f000000000000000000000000a47be2bd9e8a69bba338a9a490550b9da8159699
  says: owner 0xa47be2bd is a constant in the code
  for:
  - notes
- id: own-1179
  bytecode: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  has: 7f00000000000000000000000011799622f4d98a24514011e8527b969f7488ef47
  says: owner 0x11799622 is a constant in the code
  for:
  - evidence-1
  - what
- id: isowner-315b
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x2f54bf6e000000000000000000000000315b47a8c3780434b153667588db4ca628526e20'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x315b47a8 is an owner
  for:
  - what
- id: isowner-1739
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x2f54bf6e0000000000000000000000001739b308d2232f9987975298c4459b5e51fa272e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1739b308 is an owner
  for:
  - notes
- id: isowner-49bc
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x2f54bf6e00000000000000000000000049bcbc58848ac642b48f3d824d8b728a1045d08b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x49bcbc58 is an owner
  for:
  - notes
- id: isowner-1d80
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x2f54bf6e0000000000000000000000001d80acdcae2257329557ae12c1d1fc21361def30'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1d80acdc is an owner
  for:
  - notes
- id: isowner-5678
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x2f54bf6e0000000000000000000000005678a6dd39b288aa9ef8f3f445ba4b7ac36664d2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x5678a6dd is an owner
  for:
  - notes
- id: isowner-0f52
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x2f54bf6e0000000000000000000000000f521a9a31bb593eba448891e53f0490b2b16220'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0f521a9a is an owner
  for:
  - notes
- id: isowner-a47b
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x2f54bf6e000000000000000000000000a47be2bd9e8a69bba338a9a490550b9da8159699'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xa47be2bd is an owner
  for:
  - notes
- id: isowner-1179
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x2f54bf6e00000000000000000000000011799622f4d98a24514011e8527b969f7488ef47'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x11799622 is an owner
  for:
  - notes
- id: code-315b
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: owner 0x315b47a8 has no code at the block
  for:
  - what
- id: code-1739
  code: '0x1739b308d2232f9987975298c4459b5e51fa272e'
  is: empty
  says: owner 0x1739b308 has no code at the block
  for:
  - notes
- id: code-49bc
  code: '0x49bcbc58848ac642b48f3d824d8b728a1045d08b'
  is: empty
  says: owner 0x49bcbc58 has no code at the block
  for:
  - notes
- id: code-1d80
  code: '0x1d80acdcae2257329557ae12c1d1fc21361def30'
  is: empty
  says: owner 0x1d80acdc has no code at the block
  for:
  - notes
- id: code-5678
  code: '0x5678a6dd39b288aa9ef8f3f445ba4b7ac36664d2'
  is: empty
  says: owner 0x5678a6dd has no code at the block
  for:
  - notes
- id: code-0f52
  code: '0x0f521a9a31bb593eba448891e53f0490b2b16220'
  is: empty
  says: owner 0x0f521a9a has no code at the block
  for:
  - notes
- id: code-a47b
  code: '0xa47be2bd9e8a69bba338a9a490550b9da8159699'
  is: empty
  says: owner 0xa47be2bd has no code at the block
  for:
  - notes
- id: code-1179
  code: '0x11799622f4d98a24514011e8527b969f7488ef47'
  is: empty
  says: owner 0x11799622 has no code at the block
  for:
  - notes
- id: nonce-315b
  nonce: '0x315b47a8c3780434b153667588db4ca628526e20'
  min: 21740
  says: owner 0x315b47a8 has sent transactions
  for:
  - notes
- id: nonce-1179
  nonce: '0x11799622f4d98a24514011e8527b969f7488ef47'
  min: 1622
  says: owner 0x11799622 has sent transactions
  for:
  - notes
- id: no-upgrade
  selector: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: no-impl
  storage: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
  - whose
- id: direct-ok
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x1f3177ba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: 0x
  says: the direct path succeeds from the key holder (empty target), with no signature
  for:
  - action
  - justification
  - what
- id: direct-other
  call: '0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f'
  data: '0x1f3177ba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: the same call from any other account reverts
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-18bcfc93, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract whose ERC-1271 accepts only an ECDSA signature from one of eight owners fixed
    in the code (no storage writes, no delegatecall, no upgrade). Moved from signer-upgrade-only to signed-shortcut-lost
    (PQ-19), INFORMATIONAL from MEDIUM: an owner keeps arbitraryCalls by direct call. Reader correction under the
    lead''s ruling on patterns.md step 3: the author had PQ-17 citing card cb13e91f; the reader added eth_call checks
    that arbitraryCalls succeeds from owner 0x315b47a8 and reverts with OnlyOwner otherwise, and rewrote the text.
    The old note named one owner; there are eight. Refuter agrees with the PQ-19 card. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 accepts only eight constant owners; arbitraryCalls succeeds from an owner and reverts with OnlyOwner otherwise: the direct path PQ-19 names"
  claims: "a595bfa8ada554116583039ba4e681aef6bb73ffaadeb454c45f3ac81c4c42fd"
related: []
---

## What happens

It answers ERC-1271 only when ECDSA recovers one of eight owners fixed in its code, which has no upgrade function. An owner whose account takes real code stops signing; a delegation keeps working. Owners still act through arbitraryCalls by direct call. It holds no ETH.

## Evidence

- [Runtime code](https://etherscan.io/address/0x18bcfc93e30db323befa50788cdcb7cb0ab50b1f#code) checks the recovered address and callers against the same eight constant owners.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e (isValidSignature) takes a 65-byte or 64-byte signature, recovers it with a STATICCALL to the precompile at 0x1 that forwards all gas (bytes 60015afa), then jumps to the owner routine at 0x29ab (bytes 61198391506129ab56). That routine compares the address with eight PUSH32 constants (0x315b47a8, 0x1739b308, 0x49bcbc58, 0x1d80acdc, 0x5678a6dd, 0x0f521a9a, 0xa47be2bd, 0x11799622) and isValidSignature returns 0x1626ba7e on a match, else 0xffffffff. There is no code-size or ERC-1271 branch for an owner with code. Owner-gated functions (arbitrary calls, approve, unwrap, rescueEther) push CALLER and jump to the same routine (11 sites), so each owner also acts by a direct call. isOwner (0x2f54bf6e) returns true for all eight at the block. The code has no SSTORE, no DELEGATECALL and no upgrade selector, and the EIP-1967 slot is empty, so the owners cannot be replaced. All eight owners are accounts with no code at the block that have sent transactions. The ERC-1271 act (a signature made for this contract that a third party checks) has no direct-call equivalent for that third party, so this is a fixed signer, not a lost shortcut.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas: the recovery forwards GAS to the precompile, so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: after the recovery the code jumps straight to the constant comparison.
- Ruled out: a way to replace an owner: the owners are PUSH32 constants, the code has no SSTORE or DELEGATECALL, no upgradeTo selector and an empty EIP-1967 slot.
- Ruled out: an owner that already has real code: all eight have none at the block and have sent transactions.
- Ruled out: the old note's single owner: the code holds eight owners, and isOwner confirms each.
- Ruled out: what the ERC-1271 signatures are used for, and whether this address still signs: not read; the dossier lists no calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
