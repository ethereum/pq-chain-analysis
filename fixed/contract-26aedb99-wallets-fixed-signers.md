---
id: contract-26aedb99-wallets-fixed-signers
format: 2
title: BitGo clone wallet locks its ETH only once all three signers get real code
status: candidate
severity: INFORMATIONAL
justification: Every payout needs one signer's ECDSA signature and no signer can be replaced; it locks once all
  three have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  code: decompiled
  code_url: code/0xf64912b997bbf25a6ebba8983c6560064eee9aa0387c466a202467f4436b7cb2.sol
  copies: 50
  family: b1a23d141e0499d879dff6f093fc57a0
value:
  usd: 1805
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: bytecode
checks:
- id: proxycode
  code: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  is: contract
  bytes: 47
  says: the whole runtime is a 47-byte forwarder delegating to 0x3fcc636dedf7df6357b552076df837667c62e6ae
  for:
  - evidence-1
  - what
- id: dispatch
  bytecode: '0x3fcc636dedf7df6357b552076df837667c62e6ae'
  has: 606060405236156100775760e060020a60003504632079fb9a81146100f1578063391252151461013657806345550a51146101d65780637df73e2714610238578063979f1976146102a4578063a0b7967b146102ba578063a68a76cc146102f9578063abe3219c14610307578063fc0f392d14610313575b
  says: the implementation's dispatcher lists nine functions; none sets signers
  for:
  - action
  - what
- id: callergate
  bytecode: '0x3fcc636dedf7df6357b552076df837667c62e6ae'
  has: 0060006103643361023f565b
  says: sendMultiSig ends by passing msg.sender (CALLER) to the isSigner routine at 0x023f before continuing
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x3fcc636dedf7df6357b552076df837667c62e6ae'
  has: 00866161da5a03f115
  says: the second signature is recovered by a CALL to the precompile with gas reduced by a constant 0x61da, not
    a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  bytecode: '0x3fcc636dedf7df6357b552076df837667c62e6ae'
  has: 042a8161023f565b
  says: after recovering the second signature, the code checks the recovered address is a signer too
  for:
  - justification
  - what
- id: notself
  bytecode: '0x3fcc636dedf7df6357b552076df837667c62e6ae'
  has: 33600160a060020a031681600160a060020a0316141561045457610002565b
  says: the recovered address is compared with msg.sender and must differ
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  call: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  data: '0x1626ba7e'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the ERC-1271 selector comes back as the echoed call data, not a real answer
  for:
  - what
- id: no1271b
  call: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  data: '0x20c13b0b'
  is: '0x20c13b0b00000000000000000000000000000000000000000000000000000000'
  says: the legacy ERC-1271 selector echoes back the same way
  for:
  - what
- id: noop
  call: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  data: '0xdeadbeef'
  is: '0xdeadbeef00000000000000000000000000000000000000000000000000000000'
  says: a junk selector echoes back identically, proving no selector is actually matched
  for:
  - notes
- id: fixedsigners
  storage: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the clone's own signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xd89bb303e3abe03701aaba0cdbf0307c629aebe7'
  says: signer 0 at the block
  for:
  - action
  - evidence-2
- id: s1
  call: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x0909fbdf0ec3584f330212a8871410039423ddf1'
  says: signer 1 at the block
  for:
  - action
  - evidence-2
- id: s2
  call: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xb1790627bde4bd577119fdb44be185644d8c8981'
  says: signer 2 at the block
  for:
  - action
  - evidence-2
- id: s3
  call: '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
- id: c0
  code: '0xd89bb303e3abe03701aaba0cdbf0307c629aebe7'
  is: empty
  says: signer 0 has no code
  for:
  - evidence-2
- id: c1
  code: '0x0909fbdf0ec3584f330212a8871410039423ddf1'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-2
- id: c2
  code: '0xb1790627bde4bd577119fdb44be185644d8c8981'
  is: empty
  says: signer 2 has no code
  for:
  - evidence-2
- id: n2
  nonce: '0xb1790627bde4bd577119fdb44be185644d8c8981'
  is: 61
  says: signer 2 has sent 61 transactions
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x26aedb99b40466bd5d79d8589898db5e05daa827'
  is: '999999870000000000'
  says: the wallet holds 1.0 ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-26aedb99, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 47-byte clone of a BitGo-style wallet (implementation 0x3fcc636d, fixed; 1.0 ETH): sendMultiSig
    needs a signer as caller and a second signer''s ECDSA signature; signers fixed, no ERC-1271. Re-rated HIGH to
    INFORMATIONAL, PQ-17: locks only once all three signers have real code. First filed as PQ-19; the PR #36 verifier
    rejected that twice (every payout still needs a recovered signature and the wallet locks, which PQ-19 excludes),
    and the reader adopted PQ-17 for this family.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three signers lose; a signer sends sendMultiSig itself (check callergate: isSigner(msg.sender), a plain address comparison that a signer with code passes) after calling the second signer's wallet, which vouches for the one signature recovered (checks ecrec, issigner, notself); the forwarder (code/0xf64912b997bbf25a6ebba8983c6560064eee9aa0387c466a202467f4436b7cb2.sol:19) delegates every call to the fixed implementation."
related: []
---

## What happens

A 47-byte proxy forwards every call to a fixed BitGo implementation holding this wallet's signer list. It pays out when a fixed signer calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; a delegation keeps working.

## Evidence

- [The proxy](https://etherscan.io/address/0x26aedb99b40466bd5d79d8589898db5e05daa827#code) delegates to 0x3fcc636d, whose sendMultiSig gates on isSigner(msg.sender), recovers a second signer and requires it to differ from the caller.
- [Signer 2](https://etherscan.io/address/0xb1790627bde4bd577119fdb44be185644d8c8981) holds no code and has sent 61 transactions; the wallet holds 1.0 ETH.

## Reviewer notes

### Mechanism

A 47-byte proxy (CALLDATACOPY, DELEGATECALL to 0x3fcc636dedf7df6357b552076df837667c62e6ae forwarding gas-50, RETURN of only the first 32 bytes) runs no logic of its own; its signers live in the clone's own storage (slots 0-2), set by the forwarder's creation code, and the shared implementation never writes them. The implementation (read from the disassembly; the decompiler's reading was used as a lead) is the same BitGo WalletSimple layout as other fixed-signer wallets in this study: sendMultiSig (selector 0x39125215) ends by calling an internal isSigner(CALLER) routine (0x023f) and reverting unless msg.sender is one of the three stored signers - a plain address comparison, so a signer whose account has real code still qualifies as caller. It then hashes the operation, recovers a second signature with a CALL to precompile 1 (gas forwarded minus a constant 0x61da, not a fixed stipend), requires the recovered address to also pass isSigner, and requires it to differ from the caller. With one or two signers on real code, a real-code signer calls and a remaining EOA signer signs, so the wallet still pays; with all three on real code no signature recovers and nothing moves. No dispatcher selector sets a signer, and the proxy is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999; 50 addresses run this code.
- Ruled out: PQ-19 (the same act open by a direct call): a signer with real code can still be the caller, but every payout also needs a second signer's recovered ECDSA signature, so no payout is free of a signature and the wallet locks once all three signers have real code, which PQ-19 ('nothing is locked') excludes; PQ-17 by the patterns' step 3.
- Ruled out: an ERC-1271 path for a signer with code: calling either ERC-1271 selector through the proxy returns only the call's own 4 bytes echoed back padded with zero (0x1626ba7e00...00, 0x20c13b0b00...00), identical to a junk selector (0xdeadbeef00...00): the implementation's fallback matches no selector and returns nothing, so the proxy's RETURN reads back the leftover calldata it had copied into memory, not a real answer.
- Ruled out: a way to replace a signer or upgrade: not a storage-backed proxy (no EIP-1967 slots), and the implementation's dispatcher has no signer setter.
- Ruled out: breaks by itself: the recovery's gas is reduced by a constant offset from whatever gas is forwarded, not fixed below 6,100; the dossier lists no replays for this code.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
