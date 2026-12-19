---
id: contract-62329ced-wallets-fixed-signers
format: 2
title: 2-of-3 wallet locks if all its signers move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when every signer moves its account to real code; the three signers can never be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  code: bytecode
  code_url: https://etherscan.io/address/0x62329cede0591cef812b4c51b3b690c78c09a814#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the wallet's funds out before the last of its three signers moves its account to real code; signers
  cannot be replaced.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  has: 63ffffffff7c01000000000000000000000000000000000000000000000000000000006000350416630dcd7a6c81146100e25780632079fb9a146101025780632da0340914610138578063687be797146101585780637df73e2714610178578063a0b7967b146101a5578063a68a76cc146101c7578063abe3219c146101dc578063fc0f392d146101f157
  says: the dispatcher lists nine functions, none of which adds, removes or replaces a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-signer-send
  bytecode: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  has: 5b606060008061041833610652565b151561042357600080fd
  says: the ETH send path reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: only-signer-token
  bytecode: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  has: 610652565b151561021d57600080fd
  says: the token send path reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  has: 600186828585604051600081526020016040526040516108de9493929190610f07565b60206040516020810390808403906000865af1
  says: the signature is recovered by a call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: other-signer
  bytecode: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  has: 61083e83610918565b61084781610652565b151561085257600080fd5b600160a060020a03811633141561086857600080fd
  says: the recovered address must be a signer and must differ from the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: is-signer
  bytecode: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  has: 5b6000805b6000548110156106a55782600160a060020a031660008281548110151561067957fe5b
  says: isSigner compares an address with each entry of the signer array stored at slot 0
  for:
  - evidence-1
  - what
- id: signer-count
  storage: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  slot: '0x0'
  is: 3
  says: the signer array holds three signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: s0
  call: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xCD0260f7ac0FCC21EC6F1e0870Da221D147A462b'
  says: the first signer
  for:
  - evidence-2
- id: s1
  call: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x62f4A9605d34Ac215e37d6253F434eEF8ac76dFB'
  says: the second signer
  for:
  - evidence-2
- id: s2
  call: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xBd1286A41E62ED739c5bc399fA7Bb703B2E65AA5'
  says: the third signer
  for:
  - evidence-2
- id: s0-code
  code: '0xcd0260f7ac0fcc21ec6f1e0870da221d147a462b'
  is: empty
  says: the first signer has no code
  for:
  - evidence-2
- id: s1-code
  code: '0x62f4a9605d34ac215e37d6253f434eef8ac76dfb'
  is: empty
  says: the second signer has no code
  for:
  - evidence-2
- id: s2-code
  code: '0xbd1286a41e62ed739c5bc399fa7bb703b2e65aa5'
  is: empty
  says: the third signer has no code
  for:
  - evidence-2
- id: safe-mode
  storage: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  slot: '0x1'
  is: 0
  says: safe mode is off
  for:
  - notes
- id: s1-nonce
  nonce: '0x62f4a9605d34ac215e37d6253f434eef8ac76dfb'
  is: 0
  says: the second signer has sent no transaction
  for:
  - notes
- id: s2-nonce
  nonce: '0xbd1286a41e62ed739c5bc399fa7bb703b2e65aa5'
  is: 0
  says: the third signer has sent no transaction
  for:
  - notes
- id: no-forwarder
  nonce: '0x62329cede0591cef812b4c51b3b690c78c09a814'
  is: 1
  says: the wallet has created no forwarder contract
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x62329cede0591cef812b4c51b3b690c78c09a814'
  is: 10000000
  says: the wallet holds 10,000,000 wei (0.00000000001 ETH)
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-62329ced, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the wallet holds 10,000,000 wei = 0.00000000001 ETH, not 0.00000001 ETH; the card
    should state 0.00000000001 ETH (and the eth check''s ''says'' should match) (the card was edited after this
    answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet whose three signers are set at creation and can never be replaced. A
    send needs one signer as caller plus an ECDSA signature from another, so it locks only once the signers'' accounts
    take real code. That is a migration notice, INFORMATIONAL (was HIGH), PQ-17. It holds 10,000,000 wei. Correction:
    the refuter found the card stated 0.00000001 ETH, 1,000 times too much; I corrected evidence-3 and the eth check
    to 0.00000000001 ETH and resubmitted. The card stays a candidate on bytecode evidence; the reading of send 0x687be797,
    which uses only its first signature, deserves a second look.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only-signer-send/token, recover and other-signer show caller plus a second signer's ECDSA signature; dispatch lists no signer setter and slot 0 holds three fixed signers"
  claims: "951505b415efec2c5cf825a1a8c3cc306c655763885333404ec35a3cbc2c9261"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This 2-of-3 wallet sends ETH or tokens when one of its three fixed signers calls it with an ECDSA signature from another signer. A signer whose account takes real code, not an EIP-7702 delegation, can still call but no longer sign; once all three have, the wallet is locked.

## Evidence

- The [deployed code](https://etherscan.io/address/0x62329cede0591cef812b4c51b3b690c78c09a814#code) requires a signer as caller and an ECDSA signature that recovers to a different signer.
- The [code](https://etherscan.io/address/0x62329cede0591cef812b4c51b3b690c78c09a814#code) has no function to add or replace signers; it keeps three, none of which holds code today.
- The [wallet](https://etherscan.io/address/0x62329cede0591cef812b4c51b3b690c78c09a814) holds 0.00000000001 ETH and no priced tokens.

## Reviewer notes

### Mechanism

Unverified code (solc 0.4, ABIEncoderV2), a BitGo WalletSimple variant. The dispatcher has nine functions: sendMultiSigToken (0x0dcd7a6c), a sendMultiSig variant taking bytes[] (0x687be797, only the first signature is used), signers(uint256), isSigner, getNextSequenceId, createForwarder, flushForwarderTokens, safeMode, activateSafeMode. Both send paths require isSigner(msg.sender) (0x40a, 0x20e), hash 'ETHER' or 'ERC20' with the call's fields, then verifyMultiSig (0x786): recover the signer of a 65-byte signature by a CALL to precompile 0x01 with all remaining gas (0x8bc-0x8f2); if safeMode is on, the destination must be a signer; expireTime must not have passed; the sequence id must fit the 10-slot window (0x918); the recovered address must be a signer and differ from msg.sender (0x836-0x868). isSigner (0x652) loops over the storage array at slot 0. Runtime SSTOREs write only slot 1 (safeMode, 0x74c) and slots 2-11 (sequence ids, 0x9d4); the SSTORE at 0x1087 is in the forwarder's creation code. So the three signers set at construction never change. Under EIP-8151 a signer whose account has real code still passes the caller check but its signature no longer recovers; the wallet works while at least one signer other than the caller can sign with ECDSA, so with three signers it locks only once all three have real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery CALL takes GAS (all remaining gas), bytecode 0x8bc-0x8f2.
- Ruled out: an ERC-1271 or code-size path for signers with code: verifyMultiSig has none (0x786-0x871).
- Ruled out: a setter, upgrade or proxy: the dispatcher lists nine selectors and none adds, removes or replaces signers; no DELEGATECALL; EIP-1967 slots empty (tool).
- Ruled out: a path closed for good: safeMode is off (slot 1 = 0) and none of the three signer addresses holds code at the block; two have sent no transaction and are presumed live.
- Ruled out: an implementation used by proxies: the address holds its own initialized state (three signers, a used sequence id) and has no initializer; the dossier lists no dependents or copies.
- Ruled out: a direct path without a signature: every send needs both a signer caller and another signer's ECDSA signature; flushForwarderTokens only moves tokens from forwarders to this wallet, and the contract's nonce of 1 shows it created no forwarder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
