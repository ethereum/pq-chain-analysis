---
id: contract-8bde7555-rotate-signer-before-migrating
format: 2
title: Swap router's stored signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer moves to real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bde7555329e96d22a733b506f31e796ca46feb8'
  code: bytecode
  code_url: https://etherscan.io/address/0x8bde7555329e96d22a733b506f31e796ca46feb8#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 202
impact: liveness
action: Set a new signer with the owner's setter (selector 0xfffac7ed) before the stored signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0x8bde7555329e96d22a733b506f31e796ca46feb8'
  has: 6020935f93608093604051938452868401526040830152606082015282805260015afa15610221575f519056
  says: the signature is recovered by a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x8bde7555329e96d22a733b506f31e796ca46feb8'
  has: 6002546001600160a01b031692831561015b57
  says: the auth routine loads the signer from slot 2 and reverts if it is unset
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x8bde7555329e96d22a733b506f31e796ca46feb8'
  has: 5b16908115918215612a66575b5050612a5757600190565b633f811e3960e11b5f5260045ffd5b141590505f80612a4c56
  says: a recovered address that is zero or not the stored signer reverts with InvalidAuthSignature (0x7f023c72)
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x8bde7555329e96d22a733b506f31e796ca46feb8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter
  bytecode: '0x8bde7555329e96d22a733b506f31e796ca46feb8'
  has: 5b5f546001600160a01b0316330361016a576001600160a01b0316801561015b576bffffffffffffffffffffffff60a01b60025416176002555f80f3
  says: the setter behind selector 0xfffac7ed requires the slot 0 owner as caller and writes a non-zero signer into
    slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  bytecode: '0x8bde7555329e96d22a733b506f31e796ca46feb8'
  has: 60ff5f5460a01c161561022c57
  says: trade entry points revert (TradingDisabled) when the flag at bit 160 of slot 0 is zero
  for:
  - what
- id: owner-slot
  storage: '0x8bde7555329e96d22a733b506f31e796ca46feb8'
  slot: '0x0'
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: the owner is 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 and the trading flag is set
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  min: 192
  says: the owner has sent at least 192 transactions
  for:
  - action
  - what
- id: owner-code
  code: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: signer-slot
  storage: '0x8bde7555329e96d22a733b506f31e796ca46feb8'
  slot: '0x2'
  is: '0x00000000000000000000000057ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  says: the stored signer is 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05
  for:
  - evidence-2
- id: signer-code
  code: '0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  is: empty
  says: the stored signer's account has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8bde7555, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap router: fee-carrying trades need an ECDSA signature from the signer in slot 2
    (no code), no ERC-1271; the live owner replaces it through selector 0xfffac7ed; fee-free trades skip the check.
    PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers via precompile 1 and reverts 0x7f023c72 unless slot-2 signer; 0xfffac7ed owner-only setter writes slot 2; owner (nonce 192) and signer have no code, flag set."
  claims: "5af591bd51957583fd3948c516db83a9f803e73c1c6dd2629e1cec2e58068272"
related: []
---

## What happens

This swap router checks an ECDSA signature against a signer it stores and reverts the trade when they differ. If that signer's account takes real code, these signed trades revert; an EIP-7702 delegation keeps working. Trading is on, and the owner, an account in use, can set a new signer.

## Evidence

- [The code](https://etherscan.io/address/0x8bde7555329e96d22a733b506f31e796ca46feb8#code) recovers a 65-byte signature with ecrecover and reverts with InvalidAuthSignature unless it is the stored signer.
- [The stored signer](https://etherscan.io/address/0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05) is an account without code; only the owner can replace it.

## Reviewer notes

### Mechanism

Unverified code. The internal auth routine (from 0x2941) loads the signer from storage slot 2 and reverts if it is zero, hashes the trade settings with the caller, chain id and this address, then recovers the signature (0x3767: 65 bytes required, eth_sign prefix, v 27/28, STATICCALL to precompile 1 with all gas). If the recovered address is zero or differs from the slot 2 signer it reverts with InvalidAuthSignature (0x7f023c72). Selector 0xfffac7ed(address) checks the caller against the owner in slot 0 (OnlyOwner otherwise), refuses zero, and writes the new signer into slot 2. Slot 0 also holds a flag at bit 160; the trade entry points revert with TradingDisabled when it is zero; it is 1 at the block. 0x17700f01 lets the owner clear it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old note's Legion sale template: this code is a swap router with DEX callbacks (uniswapV3SwapCallback, unlockCallback) and no Legion configuration; the root issue still fits, a stored signer the owner can replace.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e does not occur in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks under the change by itself.
- Ruled out: a closed path: trading is enabled at the block (slot 0 flag set) and the signer is set.

### Questions

- Which team runs this router? It has no verified source and no public label, and the owner 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 is an unnamed account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
