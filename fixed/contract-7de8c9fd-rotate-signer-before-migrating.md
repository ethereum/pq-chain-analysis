---
id: contract-7de8c9fd-rotate-signer-before-migrating
format: 2
title: Abstractions NFT claims stop if the signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims break if the signer's account takes real code; the owner can replace the key beforehand.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  code: bytecode
  code_url: https://etherscan.io/address/0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x690614d13a1d256d08d44b9e64e548d84ac8fe33'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the account that holds the signer key takes real code.
evidence_level: bytecode
checks:
- id: claim-fn
  selector: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: claim(uint256,uint256,bytes)
  says: the code has a claim function that takes a signature
  for:
  - evidence-1
  - what
- id: signer
  call: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: signer()(address)
  is: '0xEdaA4c0e0056eD6A17A755493c283296Fe8202Bb'
  says: the contract stores one signer key
  for:
  - justification
  - what
- id: claim-tx
  tx: '0x472099553d7937e80d426dfaf9435beeb653785956482a02e21d4d28d87aad51'
  to: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  ok: true
  says: a claim with a signature succeeded and minted a token
  for:
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  has: 019060a0016020604051602081039080840390855afa15801561
  says: the code pushes the four ecrecover inputs and calls address 1 with all gas (GAS then STATICCALL)
  for:
  - evidence-1
  - what
- id: invalid-sig
  selector: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: InvalidSignature()
  says: the code has an InvalidSignature error for a rejected signature
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: signer-eoa
  code: '0xedaa4c0e0056ed6a17a755493c283296fe8202bb'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - what
- id: setter
  selector: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: setSigner(address)
  says: the code has setSigner
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xdEAD000000000000000000000000000000000000'
  reverts_with: '0x118cdaa7'
  says: a caller that is not the owner cannot call setSigner (OwnableUnauthorizedAccount)
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: owner()(address)
  is: '0x690614D13A1D256d08D44b9e64E548d84aC8fe33'
  says: the owner is this address
  for:
  - action
  - justification
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  is: '354000000000000'
  says: the contract holds 0.000354 ETH, one claim fee
  for:
  - whose
- id: withdraw-owner
  call: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: withdraw()()
  from: '0xdEAD000000000000000000000000000000000000'
  reverts_with: '0x118cdaa7'
  says: only the owner can withdraw what the contract holds
  for:
  - whose
- id: supply
  call: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token exists
  for:
  - evidence-2
- id: paused
  call: '0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7'
  fn: paused()(bool)
  is: 'false'
  says: claiming is not paused
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7de8c9fd, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NFT named Abstractions (second address of this family in this batch, b8515971 the first):
    claim(uint256,uint256,bytes) and batchClaim recover with ecrecover (all gas forwarded, a zero result reverts
    InvalidSignature) and compare with signer() in slot 7, a plain account with 18 transactions; the owner, a plain
    account, replaces it with setSigner (onlyOwner, reverts for others); no ERC-1271 selector; unpaused; 1 of 999
    tokens claimed (February 2026); holds 0.000354 ETH of claim fees only the owner can withdraw: INFORMATIONAL
    PQ-17 notice, candidate (the comparison with signer() is read from bytecode and one successful claim, not from
    source: stated in the card''s notes). Refuter agreed, no objections; it could not run the wrong-signer revert
    as a check (the tool cannot send the claim fee with a call).'
related: []
---

## What happens

Abstractions is an NFT whose claim function mints a token against a signature from a stored signer key. If that key's account takes real code, EIP-8151 makes its signatures fail and claims revert; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner.

## Evidence

- The [unverified code](https://etherscan.io/address/0x7de8c9fd07c89bca6415f442fd32f6e0dd5fb4f7#code) calls the ecrecover precompile and reverts with InvalidSignature when it returns nothing.
- [One claim](https://etherscan.io/tx/0x472099553d7937e80d426dfaf9435beeb653785956482a02e21d4d28d87aad51) minted token 190 in February 2026; total supply is 1 of 999 and claims are not paused.

## Reviewer notes

### Mechanism

claim(uint256,uint256,bytes) and batchClaim(uint256[],uint256[],bytes[]) take a signature. The code recovers an address with the ecrecover precompile (address 1, all gas forwarded, OpenZeppelin tryRecover shape: a zero result reverts with InvalidSignature) and compares it with the stored signer, storage slot 7 (signer()). setSigner(address) is onlyOwner (OwnableUnauthorizedAccount for others) and the owner is an EOA. Under EIP-8151 a signer account with real code recovers nothing, so every claim reverts until the owner calls setSigner. Read from bytecode; the source is not verified.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a signer with code: isValidSignature(bytes32,bytes) and the 0x1626ba7e selector are absent from the bytecode.
- Ruled out: Fixed gas on the recovery: the staticcall forwards all gas (GAS opcode before STATICCALL), so no PQ-14.
- Ruled out: Owner or signer already contract: both have no code at the block; the signer has sent 18 transactions, so it is a live key.
- Ruled out: Pause or closed path: paused() is false, 1 of 999 tokens is claimed, so claiming is open.
- Ruled out: Copies: none in the dossier; no proxies point here.
- Ruled out: Rated issue beside the notice: none found; the single claim transaction in the window ran at its own gas limit.

### Questions

- The compare of the recovered address with signer() is read from bytecode and one successful claim, not from verified source. Verified source, or a replay of a claim under EIP-8151, would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
