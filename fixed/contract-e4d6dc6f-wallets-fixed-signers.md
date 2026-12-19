---
id: contract-e4d6dc6f-wallets-fixed-signers
format: 2
title: 2-of-3 wallet with fixed signers locks once all three move to real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code can still call; funds lock only once all three signers have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  code: decompiled
  code_url: code/0xe4e31fcdb3fbaa0368af8fcc8c90fe1aec97d45c82896e9103a942ab2eb203a8.sol
  copies: 3
  family: db9d734733a810131e24ab8af9c735c1
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers send the ETH to a wallet whose signers can change before the third signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: callergate
  bytecode: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  has: 600080610860336105fe565b151561086b57600080fd5b
  says: the spend routine reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  has: 60206040516020810390808403906000865af115
  says: the signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: otherchk
  bytecode: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  has: 83816105fe565b151561078e57600080fd5b600160a060020a0381163314156107a457600080fd5b
  says: the recovered address must be a signer and differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: len
  storage: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  fn: signers(uint256)(address)
  args:
  - '0'
  is: '0xfa5d9530eb6e66f2ccd5299f63d969e8a4d7c4e2'
  says: signer 1
  for:
  - action
  - justification
  - what
- id: s1
  call: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  fn: signers(uint256)(address)
  args:
  - '1'
  is: '0x85b8fafb4eac872e9db43efca5edc74edf3ee9e0'
  says: signer 2
  for:
  - action
  - justification
  - what
- id: s2
  call: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  fn: signers(uint256)(address)
  args:
  - '2'
  is: '0x9a797078e4de834c06a34ca9d7304fa7d1d15330'
  says: signer 3
  for:
  - action
  - justification
  - what
- id: c0
  code: '0xfa5d9530eb6e66f2ccd5299f63d969e8a4d7c4e2'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c1
  code: '0x85b8fafb4eac872e9db43efca5edc74edf3ee9e0'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: c2
  code: '0x9a797078e4de834c06a34ca9d7304fa7d1d15330'
  is: empty
  says: signer 3 has no code
  for:
  - action
- id: safemode
  call: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  is: '2640642497900000'
  says: the wallet holds about 0.0026 ETH
  for:
  - what
- id: no1271a
  bytecode: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 path
  for:
  - what
- id: no1271b
  bytecode: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 path
  for:
  - what
- id: spend
  tx: '0x657b1815a3a5bf49076461cd32d9bbfcdd5d3795e20847d6d24b9c47822f619e'
  to: '0xe4d6dc6f51a952216be259c8fbe3221f677be25e'
  ok: true
  says: a signed spend on this wallet succeeded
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
- who: r-e4d6dc6f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style wallet: a signer calls and a different signer''s ECDSA signature is recovered;
    three fixed signers (array length 3), none with code, no ERC-1271. Re-rated HIGH to INFORMATIONAL, PQ-17: locks
    only once all three have real code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but is no longer recovered as the second signer; a delegation keeps working. Once all three have real code, its ETH locks.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xe4d6dc6f51a952216be259c8fbe3221f677be25e#code) checks the caller is a signer and recovers a second, different signer with ecrecover.
- [A signed spend](https://etherscan.io/tx/0x657b1815a3a5bf49076461cd32d9bbfcdd5d3795e20847d6d24b9c47822f619e) on this wallet succeeded.

## Reviewer notes

### Mechanism

Unverified BitGo WalletSimple variant, read from the disassembly. The spend functions (0x687be797 ETH, 0x1af70723 token) run a routine that requires isSigner(CALLER) (offset 0x855), recovers a 65-byte signature by CALL to precompile 0x01 with all remaining gas (0x7f9-0x82e), then requires the recovered address to be a signer (0x77d) and to differ from CALLER (0x78e-0x7a4). isSigner scans the signers array at slot 0, length 3 at the block. The only SSTOREs in the wallet's runtime are at 0x6f9 (activateSafeMode) and 0x911 (the sequence-id window); the SSTORE at 0xe34 is inside the embedded forwarder's creation code. No DELEGATECALL or SELFDESTRUCT opcode appears. The three signers are empty accounts at the block; safeMode is off.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: PQ-19: a signer with real code can still be the caller, but every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path: neither ERC-1271 selector appears in the code.
- Ruled out: a way to replace signers or upgrade: the runtime writes storage only for safeMode and sequence ids; no delegatecall.
- Ruled out: breaks by itself: ecrecover is called with all remaining gas.
- Ruled out: signers already with code: all three are empty accounts at the block.
- Ruled out: other copies (2 more addresses run this code): this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
