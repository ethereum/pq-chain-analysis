---
id: contract-fad8ab16-rotate-signer-before-migrating
format: 2
title: Withdrawals stop if the relayer signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the relayer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  code: bytecode
  code_url: https://etherscan.io/address/0xfad8ab162263fe39cf3ad62632085774a3d1e28b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcab64a2e20a7f2155581788057df4d06d85ef35a'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the relayer signer with setRelayerSigner before that account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  has: 5b6001549091506001600160a01b0380831691161461033257604051638baa579f
  says: withdraw loads slot 1 and reverts with InvalidSignature unless the recovered address equals it
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  fn: relayerSigner()(address)
  is: '0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9'
  says: the stored relayer signer
  for:
  - evidence-1
  - what
- id: signerslot
  storage: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  slot: '0x1'
  is: '0x0000000000000000000000007fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9'
  says: slot 1 holds the relayer signer
  for:
  - notes
- id: signereoa
  code: '0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9'
  is: empty
  says: the relayer signer has no code today
  for:
  - notes
- id: setter
  bytecode: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  has: 5b600180546001600160a01b038381166001600160a01b0319831681179093556040519116919082907f
  says: setRelayerSigner writes the new signer into slot 1 and emits RelayerSignerUpdated
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  has: 5b610411610753565b6001600160a01b03811661043857
  says: setRelayerSigner first runs the owner check and refuses the zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercheck
  bytecode: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  has: 5b6000546001600160a01b031633146105385760405163118cdaa7
  says: the owner check compares slot 0 with the caller
  for:
  - notes
- id: owner
  call: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  fn: owner()(address)
  is: '0xcab64a2e20a7f2155581788057df4d06d85ef35a'
  says: the owner that can replace the signer is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0xcab64a2e20a7f2155581788057df4d06d85ef35a'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: paused
  call: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: depositfrom
  bytecode: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  has: 7f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec716333087610868
  says: deposit pulls USDT from the caller into this contract with transferFrom
  for:
  - what
  - whose
- id: usdtheld
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  is: '1000000'
  says: the contract holds 1 USDT deposited by users
  for:
  - whose
- id: no1271
  bytecode: '0xfad8ab162263fe39cf3ad62632085774a3d1e28b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call to a signer with code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fad8ab16, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the USDT deposit contract pays
    a withdrawal only when ecrecover returns the relayer signer in slot 1 (no ERC-1271 path); the owner (no code,
    nonce 0, presumed live) replaces it with setRelayerSigner. Holds 1 USDT from 2 deposits. Refuter agreed; no
    corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing bytecode, storage or call check: the signed path compares the ECDSA-recovered address with one stored key and has no ERC-1271 path, and a live owner can replace that key. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "16ca5d333a53d9585d34c14aedc75e4a24e1b01ede0a7480bf936ba3540da883"
related: []
---

## What happens

This contract takes USDT deposits and pays withdrawals out on an ECDSA signature from one stored relayer signer. If that signer's account takes real code, withdrawals stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xfad8ab162263fe39cf3ad62632085774a3d1e28b#code) recovers the withdrawal signature with ECDSA and reverts unless it equals the stored relayer signer.
- [setRelayerSigner](https://etherscan.io/address/0xfad8ab162263fe39cf3ad62632085774a3d1e28b#code) lets the [owner](https://etherscan.io/address/0xcab64a2e20a7f2155581788057df4d06d85ef35a) replace the signer.

## Reviewer notes

### Mechanism

withdraw(address,uint256,uint256,bytes) (selector 0x0bd0ca9a) builds a digest of recipient, amount, nonce, this address and chain id with the eth-signed-message prefix, recovers the 65-byte signature through the ecrecover precompile with all remaining gas (OpenZeppelin tryRecover), loads slot 1 (relayerSigner) and reverts with InvalidSignature (0x8baa579f) unless they are equal; it then marks the nonce used and transfers USDT to the recipient. deposit (0xf1215d25) pulls USDT from the caller with transferFrom. setRelayerSigner (0x41a1364d) passes onlyOwner (slot 0 compared with CALLER), refuses the zero address and writes slot 1. At block 26,438,999: owner 0xcab6...f35a is an account with no code and nonce 0; relayerSigner 0x7fa8...b6e9 has no code and nonce 3; paused() is false; depositNonce is 2; the contract holds 1 USDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode, and the recovered address is compared with slot 1 only.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so the higher recovery price does not break it by itself.
- Ruled out: a proxy or implementation: the code holds no delegatecall and the tool read no proxy; the address has its own owner, signer and deposits.
- Ruled out: an owner sweep: the selectors are withdraw, deposit, setRelayerSigner, pause, unpause, ownership functions and views; none moves USDT out without the relayer signature. Whether the contract holds unpriced tokens was not read, so the card does not say it holds nothing else.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
