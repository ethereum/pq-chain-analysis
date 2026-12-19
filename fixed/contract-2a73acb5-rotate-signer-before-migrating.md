---
id: contract-2a73acb5-rotate-signer-before-migrating
format: 2
title: Signer of this retired contract must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed calls stop if the stored signer takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a73acb5b9bba54dad6449f823029185c5858f80#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d5d41ae0aeacd591515f442d30759716707337c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 145
impact: liveness
action: Replace the stored signer with the owner's setter (selector 0xa9c09acc) before the signer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: hash
  bytecode: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  has: 5b6040519063231ce8a760e01b
  says: the withdrawal builds the signed message from calldata that includes its own selector 0x231ce8a7
  for:
  - what
- id: recover
  bytecode: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  has: 606082015282805260015afa1561373e57
  says: the signature is recovered by a staticcall to the ECDSA precompile 0x01 with all remaining gas
  for:
  - what
- id: compare
  bytecode: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  has: 5b601f546001600160a01b03918216911614613c5f56
  says: the recovered address is compared with the signer stored in slot 0x1f
  for:
  - evidence-1
  - justification
  - what
- id: reject
  bytecode: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  has: 5b15613c6657565b60405162461bcd60e51b815260206004820152601460248201527314da59db985d1d5c99481a5cc81a5b9d985b1a5960621b
  says: a mismatch reverts with 'Signature is invalid'
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  slot: '0x1f'
  is: '0x000000000000000000000000ddd6c26449617db919519cd6b39a16f28a855231'
  says: the stored signer is 0xddd6c264…5231
  for:
  - evidence-1
  - evidence-2
  - justification
- id: signer-eoa
  code: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: setter
  bytecode: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  has: 5b6014546001600160a01b0316330361049c576001600160a01b031661162c811515613b74565b6bffffffffffffffffffffffff60a01b601f541617601f5580f3
  says: a function callable only by the address in slot 0x14 writes a new non-zero signer into slot 0x1f
  for:
  - action
  - evidence-1
  - justification
- id: setter-sel
  selector: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  fn: setSmartWalletOwner(address)
  says: the signer setter's selector 0xa9c09acc is in the code
  for:
  - action
- id: owner
  storage: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  slot: '0x14'
  is: '0x0000000000000000000000008d5d41ae0aeacd591515f442d30759716707337c'
  says: the setter's caller check reads the owner 0x8d5d41ae…337c from slot 0x14
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x8d5d41ae0aeacd591515f442d30759716707337c'
  min: 53624
  says: the owner has sent tens of thousands of transactions and is live
  for:
  - action
- id: withdraw-tx
  tx: '0xeeda3ef4d8e1a32993d5334c529e5b2870d419144af7cfbfeb1861152189d015'
  to: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  ok: true
  says: a signed call to 0x231ce8a7 succeeded and moved USDT out of this contract
  for:
  - evidence-2
  - what
- id: migrate-tx
  tx: '0x129561584a3e6b9b5cb7a931974d811bc2a3ae38c093312e52f2878ddb559ea5'
  to: '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  ok: true
  says: the owner's migrate call succeeded on 2026-11-07
  for:
  - evidence-3
  - what
- id: own-1
  call: '0x0b2153b9289b71134853c726200cbdeaf5d5dd8c'
  fn: owner()(address)
  is: '0xaca282fbda8eabdcc156d6dbb6e63937823fc212'
  says: a contract this address owned is now owned by the successor
  for:
  - evidence-3
  - what
- id: own-2
  call: '0x26472979fda891c232c79f0cba9cf61a2457e996'
  fn: owner()(address)
  is: '0xaca282fbda8eabdcc156d6dbb6e63937823fc212'
  says: a contract this address owned is now owned by the successor
  for:
  - what
- id: own-3
  call: '0x49a469b831670e6fcb709718963f1ad6d642397a'
  fn: owner()(address)
  is: '0xaca282fbda8eabdcc156d6dbb6e63937823fc212'
  says: a contract this address owned is now owned by the successor
  for:
  - what
- id: own-4
  call: '0xad445e44ae63ca45ee4ec266d1f1e9df3b3dbf49'
  fn: owner()(address)
  is: '0xaca282fbda8eabdcc156d6dbb6e63937823fc212'
  says: a contract this address owned is now owned by the successor
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  is: 0
  says: the contract holds no USDT
  for:
  - evidence-3
  - what
- id: bct
  call: '0x5c523d6abe17e98eaa58c2df62a6ec9162f3b9a1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  is: 0
  says: the contract holds none of the BCT token it migrated
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a73acb5b9bba54dad6449f823029185c5858f80'
  is: 0
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a73acb5-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: Removal is wrong: the signed withdrawal is still live at block 26,438,999 (the signer''s real
    signature passes, only the zero balance stops it), so the path is dormant, not closed.; Holdings do not decide
    whether a finding exists (AGENTS.md); a dormant contract with a live owner and set signer stays a migration
    notice (INFORMATIONAL) that states it moved its funds to the successor on 2026-11-07 and holds nothing now.
    (the card was edited after this answer)'
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Withdrawals need the ECDSA signature of the signer in slot 0x1f; the live owner replaces it via 0xa9c09acc;
    INFORMATIONAL PQ-17, candidate on bytecode. The owner migrated its tokens and four contracts to 0xaca282fb on
    2026-11-07 and it holds nothing. Reader first sent it back as a retired copy (AGENTS.md); the second author
    wrote not-affected, but its refuter showed the signed path still passes at the block (a replayed real signature
    fails only on the zero balance), and the first refuter had agreed with the notice. Reader kept the notice with
    a question for the lead on retired copies. Check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the ecrecover result with the signer in slot 0x1f and reverts 'Signature is invalid'; owner 0x8d5d (live) replaces it via 0xa9c09acc; migrate tx and zero balances back the retirement sentence"
  claims: "93c20ca3c81bfb5170ae6bb34df1cf4171860a78ad1ac78967d538aa0429f7b5"
related: []
---

## What happens

Its signed functions, such as a token withdrawal, need an ECDSA signature from one stored signer. If that signer's account takes real code, they fail; an EIP-7702 delegation keeps working. On 2026-11-07 its owner moved its tokens and owned contracts to a new contract; its ETH, USDT and BCT are zero.

## Evidence

- The [contract code](https://etherscan.io/address/0x2a73acb5b9bba54dad6449f823029185c5858f80#code) compares the recovered address with one stored signer, which the owner can replace.
- A [signed withdrawal](https://etherscan.io/tx/0xeeda3ef4d8e1a32993d5334c529e5b2870d419144af7cfbfeb1861152189d015) paid USDT out of this contract on a signature of the stored signer.
- Its owner [migrated](https://etherscan.io/tx/0x129561584a3e6b9b5cb7a931974d811bc2a3ae38c093312e52f2878ddb559ea5) its tokens and owned contracts to a new contract on 2026-11-07.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode with a disassembler, decompiler output as a lead only. The withdrawal 0x231ce8a7(token,to,amount,signature) hashes calldata that includes its own selector (0x38b6), hashes it as an eth-signed message, recovers it with the OpenZeppelin ECDSA routine (staticcall to 0x01 forwarding all gas, 0x469b) and at 0x08a6 compares the result with storage slot 0x1f; at 0x3c5f a mismatch reverts with 'Signature is invalid'. The same check (jump to 0x0899/0x08a6) is reached from three more selectors (0x299b9749, 0x9ba3e24c, 0xed9d4e51). Slot 0x1f holds 0xddd6c26449617db919519cd6b39a16f28a855231, an account with no code and nonce 5,835. Selector 0xa9c09acc (resolves to setSmartWalletOwner(address)) at 0x1606 requires the caller to equal slot 0x14 (owner(), 0x8d5d41ae0aeacd591515f442d30759716707337c, an EIP-7702 delegated account with nonce 53,624) and writes its argument to slot 0x1f. migrate (0xce5494bb), called by the owner at block 26,363,851, handed ownership of four contracts and the USDT and BCT balances to 0xaca282fbda8eabdcc156d6dbb6e63937823fc212, which runs other code, has the same owner and the same signer in its slot 0x1f.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS before STATICCALL to 0x01), so EIP-8151 breaks nothing by itself.
- Ruled out: path closed for good: the contract is retired and holds no ETH, USDT or BCT (only token dust), but the signer is still set and the owner is live and could fund it again, so the notice stands with the dormancy stated.
- Ruled out: the successor 0xaca282fbda8eabdcc156d6dbb6e63937823fc212 runs different code with the same stored signer; it is not a copy and needs its own row.

### Questions

- Its owner moved its USDT, BCT and four owned contracts to 0xaca282fb on 2026-11-07, and the signed withdrawal still passes its signature check at the block. Is it a retired copy (AGENTS.md: not affected) or a dormant path that keeps its notice (the owner, 2026-12-07: file everything)? Two refuters favour the notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
