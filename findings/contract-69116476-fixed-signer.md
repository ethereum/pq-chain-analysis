---
id: contract-69116476-fixed-signer
format: 2
title: Hash Shifters mint stops if its fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  code: bytecode
  code_url: https://etherscan.io/address/0x69116476d97cb112216ff130655e92174b4e1b1d#code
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
action: Keep the mint signer's account free of real code until the sale ends; the contract cannot replace that key.
evidence_level: bytecode
checks:
- id: name
  call: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  fn: name()(string)
  is: Hash Shifters
  says: the token's name
  for:
  - what
- id: supply
  call: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  fn: TOTAL_SUPPLY()(uint256)
  is: '333'
  says: the collection is capped at 333 tokens
  for:
  - what
- id: minted
  call: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  fn: totalMinted()(uint256)
  is: '0'
  says: no token has been minted at the block
  for:
  - what
- id: paused
  call: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  fn: paused()(bool)
  is: 'false'
  says: the mint is not paused
  for:
  - what
- id: mint-sel
  selector: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  fn: mint(uint256,uint256,uint256,bytes32,bytes)
  says: the mint function that takes a voucher signature
  for:
  - what
- id: signer
  call: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  fn: signer()(address)
  is: '0x1724bf5899be860973029bbe63ae3273b1413b73'
  says: the voucher signer the code fixes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x1724bf5899be860973029bbe63ae3273b1413b73'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - justification
- id: recover
  bytecode: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  has: 7f0000000000000000000000001724bf5899be860973029bbe63ae3273b1413b73831690831603611993
  says: the recovered address is compared with the constant signer, and a mismatch jumps to 0x1993
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  has: 5b8851635cd5d23360e01b81528a90fd
  says: 0x1993 reverts with BadSignature()
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x69116476d97cb112216ff130655e92174b4e1b1d'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: "who-sends"
  call: "0x69116476d97cb112216ff130655e92174b4e1b1d"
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
- who: r-69116476, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Hash Shifters NFT: mint takes a voucher only when the recovered signer equals a constant
    0x1724...3b73 (no code, nonce 0), full-gas ecrecover, no setter, no ERC-1271; 0 of 333 minted, not paused. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed; no correction by the reader. Candidate
    (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Hash Shifters NFT: mint takes a voucher only when the recovered signer equals a constant 0x1724...3b73 (no code, nonce 0), full-gas ecrecover, no setter, no ERC-1271; 0 of 333 minted, no..."
  claims: "911752015f5ef07d86be8820b435c753df0364f97a96784d16d4eaf5cd940f2e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "dcae9bcf2fe743582e8f702454fa4a43615431db19c15baa358f8328f9187e6e"
related: []
---

## What happens

Hash Shifters sells up to 333 NFTs through a mint that needs a voucher signed by one address fixed in the code. If that account takes real code, every mint reverts. Minters cannot make it vouch; an EIP-7702 delegation keeps working. No token is minted yet and the mint is not paused.

## Evidence

- The [mint code](https://etherscan.io/address/0x69116476d97cb112216ff130655e92174b4e1b1d#code) recovers the voucher's signer and reverts with BadSignature unless it equals a constant address.
- [signer()](https://etherscan.io/address/0x69116476d97cb112216ff130655e92174b4e1b1d#readContract) returns that constant, 0x1724bf5899be860973029bbe63ae3273b1413b73, an account with no code today.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly with a decompiler as a guide. mint(uint256,uint256,uint256,bytes32,bytes), selector 0x04d12e05, checks round (1-3), position (1-111), price, an unused mint code and the caller, builds an Ethereum signed message hash over these and the caller, and recovers the signer with the ecrecover precompile, forwarding all gas (PUSH1 1, GAS, STATICCALL at 0x259a). At 0x1648 the recovered address is compared with a PUSH32 constant 0x1724bf5899be860973029bbe63ae3273b1413b73; when they differ it jumps to 0x1993, which reverts with BadSignature() (0x5cd5d233). The same constant is returned by signer() (0x238ac933). The contract is not a proxy, so only a new deployment changes the signer. Under EIP-8151 a signer account with real code recovers nothing, so every voucher fails. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code contains neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so the higher price alone breaks nothing.
- Ruled out: a mint without a voucher: the only selector that mints in the dispatch table is mint (0x04d12e05); owner functions are pause, unpause, withdraw, URI setters, reveal and ownership transfer.
- Ruled out: a closed path: paused() is false and totalMinted() is 0 of 333, so the sale is open at the block though nothing has been minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
