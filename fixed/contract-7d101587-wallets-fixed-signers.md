---
id: contract-7d101587-wallets-fixed-signers
format: 2
title: Old BitGo-style wallet locks its ETH only if all three signers move to real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code still calls the spend itself; funds lock only once all three signers have
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  code: decompiled
  code_url: code/0xf8fb6f18bdfca09a706f65b17f190a14005e44befc57ec254ffb2c5c0c0fccde.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before all three signers take real code, have one signer send the ETH, with another's signature, to a wallet
  with changeable signers.
evidence_level: bytecode
checks:
- id: onlysigner
  bytecode: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  has: 076e33610a5d565b151561077957600080fd5b
  says: the spend reverts unless the caller is a signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  has: 206040516020810390808403906000865af11515
  says: the second signature is recovered by a precompile call with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610f0c57600080fd
  says: a recovered signer equal to the caller is rejected
  for:
  - action
  - evidence-1
  - justification
  - what
- id: s0
  call: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15'
  says: signer 1
  for:
  - action
  - justification
  - what
- id: s1
  call: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x5effc6eb47d9848a56a6eb4ff5c7edfe30488f22'
  says: signer 2
  for:
  - action
  - justification
  - what
- id: s2
  call: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xc3944407e287cf1a5bb5c67116606da9a019a5be'
  says: signer 3
  for:
  - action
  - justification
  - what
- id: s3
  storage: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array has three entries
  for:
  - what
- id: c0
  code: '0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: c1
  code: '0x5effc6eb47d9848a56a6eb4ff5c7edfe30488f22'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: c2
  code: '0xc3944407e287cf1a5bb5c67116606da9a019a5be'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  is: '10000000000000000'
  says: the wallet holds 0.01 ETH
  for:
  - action
  - what
- id: no1271a
  bytecode: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: onlysigner2
  bytecode: '0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe'
  has: 049b33610a5d565b15156104a657600080fd5b
  says: the token spend also reverts unless the caller is a signer
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7d101587, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Old BitGo-style wallet locks its ETH only if all three signers move to real code. This wallet
    holds 0.01 ETH and pays out when one of three fixed signers calls and a different signer''s ECDSA signature
    approves. A signer with real code can still be the caller, so funds lock only once all three signers take real
    code. An EIP-7702 delegation still works. Before all three signers take real code, have one signer send the
    ETH, with another''s signature, to a wallet INFORMATIONAL PQ-17 (candidate), re-rated from the old HIGH entry.
    Refuter agreed.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet holds 0.01 ETH and pays out when one of three fixed signers calls and a different signer's ECDSA signature approves. A signer with real code can still be the caller, so funds lock only once all three signers take real code. An EIP-7702 delegation still works.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

Unverified code with BitGo WalletSimple's selectors, read from the disassembly. sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) start by checking isSigner(CALLER) (a loop over the signers array, slot 0) and revert otherwise. The verification recovers one 65-byte signature through the precompile with all remaining gas, requires the recovered address to be a signer and to differ from CALLER, and records the sequence ID (itself behind isSigner(CALLER)). The ETH payout forwards all remaining gas. The runtime's two SSTOREs write slot 1 (the safe-mode flag) and slots 2 to 11 (the sequence-ID window); nothing writes the signers array and there is no DELEGATECALL, CALLCODE or SELFDESTRUCT. signers(0..2) return three addresses and signers(3) reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by direct call alone: every spend still needs a recovered signer different from the caller.
- Ruled out: an ERC-1271 path: neither ERC-1271 selector is in the code.
- Ruled out: a replaceable signer set: the only SSTOREs write the safe-mode flag and the sequence IDs (disassembly).
- Ruled out: signers already with real code: all three are empty accounts at the block.
- Ruled out: a 2,300-gas payout: the ETH send forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
