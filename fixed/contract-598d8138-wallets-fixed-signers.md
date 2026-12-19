---
id: contract-598d8138-wallets-fixed-signers
format: 2
title: Empty 2-of-3 multisig with fixed owners locks once two move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; owners are fixed, and two of three must sign every payout.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  code: bytecode
  code_url: https://etherscan.io/address/0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign anything sent here out to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  has: 60806040526004361061009c5760003560e01c806342cde4e81161006457806342cde4e8146101855780639e4e73181461019a578063a0ab9653146101af578063a0e67e2b1461040c578063affed0e014610471578063ba9a91a5146104865761009c565b806304622c2e146100d85780631279991b146100ff5780631ed23c8c146101145780632f54bf6e146101295780633644e5151461017057
  says: the dispatcher lists eleven functions (getters, execute); none sets owners or threshold
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thr
  bytecode: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  has: 5b60015487511461055b57600080fd
  says: execute reverts unless the number of signatures equals the stored threshold (slot 1)
  for:
  - justification
  - what
- id: exec
  bytecode: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  has: 5b6001600160a01b03821633148061059457506001600160a01b038216155b61059d57600080fd
  says: msg.sender is only compared with the executor argument (or the executor is zero); it is not counted as a
    signer
  for:
  - what
- id: rec
  bytecode: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  has: 6001548110156107595760006001848e84815181
  says: for each of threshold signatures the code calls precompile 1 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: ord
  bytecode: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  has: 826001600160a01b0316816001600160a01b031611801561074657506001600160a01b03811660009081526002602052604090205460ff165b61074f57600080fd
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2), else
    execute reverts
  for:
  - evidence-1
  - what
- id: thrv
  call: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: owners
  call: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  data: '0xa0e67e2b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000354bf419e0b910cb0e79e55c097bf9d41b0b88d40000000000000000000000004c9950b2cdf6c462f305a8758a7582d92afbfdf400000000000000000000000091e6adeb41f1dcc5330ba19c34d4a632cddc45c1'
  says: getOwners returns three owners
  for:
  - action
  - justification
  - what
- id: nonce
  call: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: no1271a
  bytecode: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not occur in the code
  for:
  - what
- id: no1271b
  bytecode: '0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector does not occur in the code
  for:
  - what
- id: c0
  code: '0x354bf419e0b910cb0e79e55c097bf9d41b0b88d4'
  is: empty
  says: owner 0 has no code
  for:
  - notes
- id: c1
  code: '0x4c9950b2cdf6c462f305a8758a7582d92afbfdf4'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: c2
  code: '0x91e6adeb41f1dcc5330ba19c34d4a632cddc45c1'
  is: empty
  says: owner 2 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-598d8138, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified SimpleMultiSig v2 wallet: a payout needs exactly two ECDSA signatures, each recovering
    to one of three owners fixed at deployment, in rising order; no ERC-1271 path, and the only storage write is
    the nonce, so no owner can be replaced. The recovery gets all remaining gas. Re-rated from HIGH to INFORMATIONAL
    (PQ-17, migration notice): payouts stop only once two owners move their accounts to real code. It holds 0 ETH,
    nonce 1. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The wallet's owners or signers are fixed at creation with no setter and no ERC-1271 path, they have no code, and the recovery is not gas-capped, so nothing breaks until enough key holders move their accounts to real code: a migration notice (INFORMATIONAL, PQ-17), as AGENTS.md rules. Holdings match the reads."
  claims: "39ed75d0c9656f96a843d9e6f8215bb8078e1d60bf4cc0cf730bd9112bd127be"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; an owner sends execute (the signed executor argument names the sender, or zero for anyone) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet pays out only when exactly two of its three fixed owners sign with ECDSA, in increasing order. The caller never replaces a signature. An owner whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. It holds no ETH and has run one payout.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x598d8138b0a73211c3ea04d4bf16b3673e9c86aa#code) recovers each signature with ecrecover and requires owners in increasing order; it has no owner setter.

## Reviewer notes

### Mechanism

Unverified SimpleMultiSig v2 (EIP-712) code, read from the disassembly. Storage: nonce slot 0, threshold slot 1, isOwner mapping slot 2. execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) requires sigR.length to equal threshold (2) and the three signature arrays to have equal length, then requires msg.sender to equal the executor argument or the executor to be zero (the caller is not a signer). It builds the EIP-712 hash with the nonce, and for each signature STATICCALLs precompile 1 with all remaining gas, requires the recovered address to be greater than the previous one and flagged in isOwner, else reverts. It then increments the nonce (the only storage write in the runtime code) and calls the destination. The dispatcher has eleven selectors: threshold, getOwners, isOwner, nonce, execute, DOMAIN_SEPARATOR and five EIP-712 constant getters; none sets owners or threshold. Owners at the block: 0x354bf419..., 0x4c9950b2..., 0x91e6adeb...; none has code. Once two owners' accounts have real code, only one owner can still sign and execute can never pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b occurs in the runtime code.
- Ruled out: a direct-call path for an owner: msg.sender is only compared with the executor argument (offset 0x576); signatures are still required.
- Ruled out: a way to replace owners or upgrade: the dispatcher's eleven selectors include no setter; the only SSTORE increments the nonce; no proxy slots, no DELEGATECALL.
- Ruled out: breaks by itself: the recovery forwards all remaining gas (GAS before STATICCALL), no fixed amount; the dossier lists no replays.
- Ruled out: unused address: nonce() is 1 and owners and threshold are set, so this wallet was initialized and executed once.
- Ruled out: owners already with code: none of the three has code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
