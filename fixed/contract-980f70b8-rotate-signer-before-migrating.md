---
id: contract-980f70b8-rotate-signer-before-migrating
format: 2
title: Vault's quote signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the quote signer moves to real code; the guardian can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  code: bytecode
  code_url: https://etherscan.io/address/0x980f70b80fc960ea66ac76a8a828e16a55c004fc#code
  copies: 3
  family: 0983df002f5ba931d81652670725dda6
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the guardian set a new quote signer with setQuoteSigner before the current signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  has: 363d3d373d3d3d363d73f20a2646a7d77d43d561194b8f0b0daf4c18c4f75af4
  says: the address is a minimal clone that delegates every call to 0xf20a2646
  for:
  - evidence-1
- id: recover
  bytecode: '0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7'
  has: 82805260015afa15
  says: the implementation calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: cmp-1
  bytecode: '0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7'
  has: 5b61044a91613305565b6003546001600160a01b0390811691160361
  says: after recovery, the first signed function compares the recovered address with the address in slot 3
  for:
  - evidence-1
  - justification
  - what
- id: cmp-2
  bytecode: '0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7'
  has: 5b90929192613305565b6003546001600160a01b0390811691160361
  says: after recovery, the second signed function compares the recovered address with the address in slot 3
  for:
  - evidence-1
  - justification
  - what
- id: mismatch-revert
  bytecode: '0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7'
  has: 5b63af61069360e01b8a5260048afd
  says: a mismatch jumps to a revert with error 0xaf610693
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: oz-ecdsa
  bytecode: '0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7'
  has: 63f645eedf
  says: the OpenZeppelin 5.x ECDSAInvalidSignature error is in the code
  for:
  - notes
- id: signer-slot
  storage: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  slot: 3
  is: '0x9bc97dd82ef89a914fe50608aee7ec3b77008ffe'
  says: slot 3 holds the quote signer, with the pause byte above it at zero
  for:
  - what
- id: signer-call
  call: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  fn: quoteSigner()(address)
  is: '0x9bc97dd82ef89a914fe50608aee7ec3b77008ffe'
  says: the stored quote signer
  for:
  - what
- id: signer-code
  code: '0x9bc97dd82ef89a914fe50608aee7ec3b77008ffe'
  is: empty
  says: the quote signer has no code
  for:
  - what
- id: paused
  call: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - notes
- id: setter-sel
  selector: '0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7'
  fn: setQuoteSigner(address)
  says: the implementation has setQuoteSigner
  for:
  - notes
- id: setter-guard
  bytecode: '0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7'
  has: 5b337f000000000000000000000000cebf6f64e5f0d6308508202dd5cf21af02b172e9
  says: setQuoteSigner compares the caller with the guardian constant
  for:
  - action
  - evidence-2
- id: setter-store
  bytecode: '0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7'
  has: 6001600160601b0360a01b6003541617600355
  says: setQuoteSigner writes the new address into slot 3, keeping the pause byte
  for:
  - justification
  - what
- id: rotate-guardian
  call: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  data: '0x56ce180a000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xcebf6f64e5f0d6308508202dd5cf21af02b172e9'
  is: 0x
  says: the guardian can call setQuoteSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  data: '0x56ce180a000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x1a2f0c3aec1137a67bcef58087cf767b7ffed8fa'
  reverts_with: '0xaf610693'
  says: another caller, the vault's creator, is refused
  for:
  - evidence-2
- id: guardian-call
  call: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  fn: guardian()(address)
  is: '0xcebf6f64e5f0d6308508202dd5cf21af02b172e9'
  says: the guardian address
  for:
  - notes
- id: guardian-code
  code: '0xcebf6f64e5f0d6308508202dd5cf21af02b172e9'
  is: empty
  says: the guardian has no code
  for:
  - action
  - evidence-2
- id: guardian-nonce
  nonce: '0xcebf6f64e5f0d6308508202dd5cf21af02b172e9'
  is: 3
  says: the guardian has a nonce of 3
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  is: 0
  says: the vault holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  is: 0
  says: the vault holds no WETH
  for:
  - what
- id: token-bal
  call: '0x20616af971a1456c693239de23fa1ea437470a84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  is: 0
  says: the vault holds none of its token
  for:
  - what
- id: token-call
  call: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  fn: token()(address)
  is: '0x20616af971a1456c693239de23fa1ea437470a84'
  says: the vault's token
  for:
  - what
- id: last-buyback
  call: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  fn: lastBuyback()(uint256)
  is: 0
  says: no signed quote has been executed
  for:
  - what
- id: spent
  call: '0x980f70b80fc960ea66ac76a8a828e16a55c004fc'
  fn: totalSpent()(uint256)
  is: 0
  says: the vault has spent nothing
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-980f70b8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault clone quote signer: OZ 5 ECDSA, guardian can setQuoteSigner; PQ-17 INFORMATIONAL, candidate
    on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Vault clone quote signer: OZ 5 ECDSA, guardian can setQuoteSigner; PQ-17 INFORMATIONAL, candidate on bytecode. Refuter agreed."
  claims: "a8dff70ec62c6ee9a541e7cceef4b37f4c1098446979e5b0d04abab3b994d952"
related: []
---

## What happens

This vault acts on a signed quote only when the signature recovers to its stored quote signer, an account with no code. If that account takes real code, quotes stop counting until the guardian sets a new signer; an EIP-7702 delegation keeps working. It holds nothing, and no quote has been used.

## Evidence

- [The code](https://etherscan.io/address/0xf20a2646a7d77d43d561194b8f0b0daf4c18c4f7#code) compares the recovered address with the stored quote signer, reverts on a mismatch and never asks ERC-1271.
- [setQuoteSigner](https://etherscan.io/address/0x980f70b80fc960ea66ac76a8a828e16a55c004fc#code) lets the guardian, an account with no code, replace the signer; other callers are refused.

## Reviewer notes

### Mechanism

The address is a 109-byte clone that delegates every call to 0xf20a2646 (unverified on Etherscan, Sourcify and Blockscout). Two functions, selectors 0xe85da488 and 0x8b1a173d (dispatched to 0x02e0 and 0x089d), hash a quote, recover it with OpenZeppelin 5.x ECDSA (its custom errors are in the code; one ecrecover call, with all remaining gas), load slot 3 (quoteSigner) and revert with InvalidOrder (0xaf610693) unless the recovered address equals it (bytecode at 0x0441 and 0x096f, revert at 0x05a7 and 0x09e4). There is no ERC-1271 call in the code. setQuoteSigner (0x56ce180a) requires msg.sender to be the guardian constant 0xcebf6f64, rejects the zero address, writes slot 3 and increments nextNonce (slot 9), which voids outstanding quotes. The same guardian toggles a pause flag kept in the byte above the signer in slot 3; it is off at the block. The decompiler reads the signed functions as buybacks (BUYBACK_TYPEHASH, lastBuyback, totalSpent, totalBurned, COOLDOWN 1800, MAX_SPEND_BPS 2500); the card does not state that. The EIP-712 domain name is WitPadVault, and the clone was created by 0xe45b39ee (launchRouter) in transaction 0xdff9c762.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a quote signer with code: the selector 0x1626ba7e is absent from the implementation's code, and the recovery is plain ECDSA (OpenZeppelin 5.x ECDSA, not SignatureChecker).
- Ruled out: a fixed gas amount for the recovery: the ecrecover call passes GAS (all remaining gas), so nothing breaks at activation with nobody migrating.
- Ruled out: a direct path for the signer (patterns.md, Choosing between patterns, step 3): the only CALLER comparisons in the code are with the guardian constant (setQuoteSigner and the pause setter), the vault itself (settleCreator) and the launch router (initializer); no function lets the quote signer act by calling directly, so this is PQ-17, not PQ-19.
- Ruled out: a signature another party already holds and relies on: a quote is checked in the same call that uses it, so this is not PQ-15.
- Ruled out: a closed path: the pause flag is off, the reentrancy slot is 1, and the guardian is an account with no code that can call setQuoteSigner at the block (eth_call from it succeeds).
- Ruled out: other clones of this code: the row's family has 3 addresses; this card is about this address only.

### Questions

- Whose money would this vault spend: fees owed to the token's creator, to its holders, or the platform's? It holds nothing at the block, and the code is unverified.
- Who holds the quote-signer key 0x9bc97dd82ef89a914fe50608aee7ec3b77008ffe (a nonce of 2), and is it the same key across the platform's vaults?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
