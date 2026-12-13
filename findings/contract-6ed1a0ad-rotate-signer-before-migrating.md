---
id: contract-6ed1a0ad-rotate-signer-before-migrating
format: 2
title: Trading contract's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  code: bytecode
  code_url: https://etherscan.io/address/0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662#code
  copies: 4
  family: ae1f0ddb552b679097be2ba7205f9df3
value:
  usd: 0
  basis: held
activity:
  txs_90d: 275
impact: liveness
action: Replace the stored signer through the owner's setter before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 606082015282805260015afa1561022157
  says: the code calls the ecrecover precompile (address 1) with all remaining gas and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 6136f3565b16908115918215612a8c575b5050612a7d57600190565b633f811e3960e11b5f5260045ffd5b1415
  says: the recovered address must be non-zero and equal to the stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: fields
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 5b6080810161ffff81511615801590612acd575b8015612abc575b1561
  says: the signature is checked only when one of three 16-bit order fields is non-zero
  for:
  - what
- id: signer-load
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 6002546001600160a01b0316928315
  says: the expected signer is read from storage slot 2
  for:
  - evidence-1
- id: signer
  storage: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  slot: '0x2'
  is: '0x00000000000000000000000057ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  says: the stored signer is 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: setter
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 5b5f546001600160a01b0316330361016a576001600160a01b0316801561015b576bffffffffffffffffffffffff60a01b60025416176002555f80f3
  says: function 0xfffac7ed stores a new non-zero signer in slot 2, and only the address in slot 0 may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 63fffac7ed0361000f57
  says: the dispatcher routes selector 0xfffac7ed to that setter
  for:
  - notes
- id: owner
  storage: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  slot: '0x0'
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: slot 0 holds owner 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 and the trading byte set to 1
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  min: 192
  says: the owner has sent at least 192 transactions
  for:
  - action
- id: gate
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 60ff5f5460a01c161561022c57
  says: the trade functions revert unless the byte at bit 160 of slot 0 is set
  for:
  - what
- id: flag
  storage: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  slot: '0x0'
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: that byte is 1 at the block, so trading is on
  for:
  - what
- id: route-a
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 6339ecce49146105f257
  says: selector 0x39ecce49 is a function of the contract
  for:
  - what
- id: route-a2
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 6106858161292c56
  says: function 0x39ecce49 runs the signature check
  for:
  - what
- id: route-b
  bytecode: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  has: 6110cb6101605161292c56
  says: function 0x1165bb46 runs the same signature check
  for:
  - what
- id: uni-callback
  selector: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  fn: uniswapV3SwapCallback(int256,int256,bytes)
  says: the contract takes Uniswap V3 swap callbacks
  for:
  - what
- id: disable
  selector: '0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662'
  fn: disableTrading()
  says: the contract has a disableTrading function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6ed1a0ad, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading contract: some orders need an ECDSA signature by the slot-2 signer; only the
    owner (live EOA) can replace it. PQ-17 INFORMATIONAL candidate on bytecode. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover compared to the slot-2 signer and an owner-only setter; owner is a live code-less account. Candidate on bytecode evidence; PQ-17 INFORMATIONAL fits."
  claims: "d9a7fc9eb245166528bdedb69f2008f7efc547907ac5dc0b8609f60a92488834"
related: []
---

## What happens

This unverified trading contract takes DEX swap callbacks, and its trading is switched on. Its two trade functions accept some orders only with an ECDSA signature by one stored signer key. If that key's account moves to real code, those orders are refused until the owner sets a new key.

## Evidence

- The [contract's code](https://etherscan.io/address/0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662#code) recovers the signer with ECDSA and reverts unless it equals the stored signer key.
- The [same code](https://etherscan.io/address/0x6ed1a0ad2ada9801531e27a5369f8d17fb08a662#code) lets only the owner, an ordinary account at the block, store a new signer key.

## Reviewer notes

### Mechanism

Selectors 0x39ecce49 (entry 0x05f2) and 0x1165bb46 (entry 0x1024) both require the byte at bit 160 of slot 0 to be set (0x0654), then jump to an internal check at 0x292c. That check returns without a signature when three 16-bit order fields (offsets 0x80, 0xa0, 0xe0) are all zero; otherwise it requires an address field to be non-zero, loads the signer from slot 2 (reverting if unset), hashes the order fields with the caller, chain id and this address, applies the Ethereum Signed Message prefix (requiring a 65-byte signature), calls the ecrecover precompile with all remaining gas (0x3790), and reverts with 0x7f023c72 unless the recovered address is non-zero and equal to slot 2 (0x2a66-0x2a8b). Selector 0xfffac7ed writes a non-zero address into slot 2 and is callable only by the address in the low 160 bits of slot 0. At block 26,438,999 slot 0 holds owner 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 with the trading byte set to 1; slot 2 holds signer 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05. Both are accounts without code; the owner has sent 192 transactions, the signer none. Judged from the disassembly of the runtime code, not the decompiler's output.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the check goes straight from the recovery to the equality test and the revert (0x2a66-0x2a8b).
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x378f), so the higher recovery price breaks nothing by itself.
- Ruled out: an unset or contract signer: slot 2 holds a non-zero address with no code at the block.
- Ruled out: a dead owner: the owner is an account without code that has sent 192 transactions.
- Ruled out: the earlier note (a Legion sale whose signer comes from a registry): that describes other code; this address runs a trading contract whose signer is set by its owner.
- Ruled out: orders without the three signed fields do not need the signature at all, so plain trades keep working; the card speaks only of the signed orders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
