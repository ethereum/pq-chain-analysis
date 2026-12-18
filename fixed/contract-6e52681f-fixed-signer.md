---
id: contract-6e52681f-fixed-signer
format: 2
title: BitGo wallet locks funds only once all three fixed signers get real code
status: candidate
severity: INFORMATIONAL
justification: A real-code signer still approves by calling the wallet; funds lock only once all three signers have
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  code: decompiled
  code_url: code/0x6402b30062ebab7219e5ca08153b78bba7b62963519fcc65ae06d8e4ce70acdb.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 2485
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have a signer move the funds to a wallet with replaceable signers before the last of the three signer accounts
  takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  has: 60806040526004361061008a5760003560e01c8063a0b7967b11610059578063a0b7967b14610425578063a68a76cc1461044c578063abe3219c14610454578063c210737014610469578063fc0f392d1461063957610112565b80632079fb9a146101175780632da034091461015d578063305d405f146101985780637df73e27146103de57
  says: the dispatcher lists nine functions; none sets signers
  for:
  - action
  - what
- id: callergate
  bytecode: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  has: 7f33610b45565b6110c757
  says: a send function passes msg.sender to the isSigner routine and reverts unless it is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  has: 20604051602081039080840390855afa15801561106157
  says: the second signature is recovered by a STATICCALL to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  bytecode: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  has: 610f5781610b4556
  says: after recovering the second signature, the code checks the recovered address is a signer too
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  has: 600160a01b038116331415610f7657600080
  says: the recovered address is compared with msg.sender and must differ
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: fixedsigners
  storage: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xe6e433e1f4f252b4825efb296b91c6c12f4827e1'
  says: signer 0 at the block
  for:
  - action
- id: s1
  call: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xee25cb1ca07dd9e75b9fe095b055be7416fcb67e'
  says: signer 1 at the block
  for:
  - action
- id: s2
  call: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xabcba492b8abc560eef7c508875462322f7b4ac4'
  says: signer 2 at the block
  for:
  - action
- id: s3
  call: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
- id: c0
  code: '0xe6e433e1f4f252b4825efb296b91c6c12f4827e1'
  is: empty
  says: signer 0 has no code
  for:
  - evidence-2
- id: c1
  code: '0xee25cb1ca07dd9e75b9fe095b055be7416fcb67e'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-2
- id: c2
  code: '0xabcba492b8abc560eef7c508875462322f7b4ac4'
  is: empty
  says: signer 2 has no code
  for:
  - evidence-2
- id: n0
  nonce: '0xe6e433e1f4f252b4825efb296b91c6c12f4827e1'
  is: 71
  says: signer 0 has sent 71 transactions
  for:
  - evidence-2
- id: payout
  tx: '0x67c4d5e1fbd131e9408483e6c5c88e7f38e635516402705a771911f8c4e512cd'
  to: '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  ok: true
  says: a signed send on this wallet succeeded
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6e52681fe40fb0778b387e5d75646afcf0e9496c'
  is: '455170100000000000'
  says: the wallet holds 0.455 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-6e52681f, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo-style wallet: a signer approves by calling, a second signer by ECDSA signature; signers
    fixed. Sweep: filed first as PQ-19, now PQ-17, INFORMATIONAL: every payout still needs a recovered signature
    and the wallet locks once all signers have real code, which PQ-19 (''nothing is locked'') excludes (the PR #36
    verifier''s reading, applied by the reader to the whole family). Mechanism and lock point unchanged; the refuter
    had agreed with them.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose and a signer sends: the send functions 0x305d405f/0xc2107370 require msg.sender to be a signer (code/0x6402b30062ebab7219e5ca08153b78bba7b62963519fcc65ae06d8e4ce70acdb.sol:62,160) and recover a second signer; that co-signer's wallet vouches, called first in the sending signer's transaction; recipients are arguments (:64,99), so no fixed payee locks the ETH."
related: []
---

## What happens

This wallet pays out when a fixed signer calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; a delegation keeps working. Its 0.455 ETH locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x6e52681fe40fb0778b387e5d75646afcf0e9496c#code) requires a signer as caller, recovers a second signer with ECDSA and requires it to differ from the caller.
- [A signed payout](https://etherscan.io/tx/0x67c4d5e1fbd131e9408483e6c5c88e7f38e635516402705a771911f8c4e512cd) succeeded; the three signers hold no code at the block.

## Reviewer notes

### Mechanism

Unverified code in the BitGo WalletSimple layout (signers array in slot 0, safeMode flag in slot 1), read from the disassembly; the decompiler's output was used as a lead. The dispatcher has nine functions: signers(uint256), flushForwarderTokens, two batch send functions (0x305d405f for ETH, 0xc2107370 for tokens, up to ten recipients), isSigner, getNextSequenceId, createForwarder, safeMode and activateSafeMode. The send functions first call isSigner(msg.sender) (internal routine at 0x0b45, a loop over the signers array) and revert 'Sender is not signer' otherwise. They then hash the operation, recover the second signature with a STATICCALL to precompile 1 forwarding all remaining gas, require the recovered address to pass isSigner, and require it to differ from msg.sender. The caller test is a plain address comparison, so a signer whose account has real code still qualifies as the caller; only its own signature stops recovering. With one or two signers on real code, a real-code signer calls and a remaining EOA signer signs, so the wallet still pays; with all three on real code no signature recovers and nothing moves. The only storage writes in the wallet's own code are the safeMode flag and the sequence ids; no function sets signers, and the contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19 (the same act open by a direct call): a signer with real code can still be the caller, but every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code, which PQ-19 ('nothing is locked') excludes; PQ-17 by the patterns' step 3.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector appears in the runtime code.
- Ruled out: a way to replace a signer or upgrade: the dispatcher's nine selectors include no signer setter; slot 0 (signers length) is 3 and signers(3) reverts; not a proxy.
- Ruled out: breaks by itself: the recovery forwards all remaining gas, no fixed amount; the dossier lists no replays for this code.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
