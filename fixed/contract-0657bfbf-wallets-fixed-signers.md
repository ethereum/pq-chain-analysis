---
id: contract-0657bfbf-wallets-fixed-signers
format: 2
title: Wallet with five fixed owners locks its funds if three move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  code: decompiled
  code_url: code/0x0fc51758d4e5290b69e0a1a322bea1d1fe3396f6fe4c382fab3aefd9e47c4f4d.sol
  copies: 11
  family: 57cab33ff3ab173b982556f15eae59f1
  upgradeable: 'no'
value:
  usd: 11035
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
action: Before a third owner moves its account to real code, have three owners sign a transfer of the funds to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  has: 60806040526004361061006d576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff16806342cde4e81461006f5780639a8a05921461009a578063a0ab9653146100c5578063aa5df9e21461024b578063affed0e0146102b8575b
  says: the dispatcher lists exactly five functions (threshold, chainId, execute, ownersArr, nonce); none sets owners
  for:
  - what
- id: execsel
  selector: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: execute is the only paying function
  for:
  - notes
- id: executor
  bytecode: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168873ffffffffffffffffffffffffffffffffffffffff16148061038c5750600073ffffffffffffffffffffffffffffffffffffffff168873ffffffffffffffffffffffffffffffffffffffff16145b151561039757600080fd5b
  says: execute compares msg.sender only with the executor argument (or accepts a zero executor)
  for:
  - what
- id: ecrec
  bytecode: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  has: 206040516020810390808403906000865af11580156106cf573d
  says: each signature is recovered by a call to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: order
  bytecode: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  has: 73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1611801561075f5750600260008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff165b15
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: nonce()(uint256)
  is: 119
  says: 119 signed payouts have run
  for:
  - evidence-2
- id: payout
  tx: '0xdd7eba5528438c7d6cf2ef3b68a5f320a66b8b1d1fc937ef97a7f09ada6d014e'
  to: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  ok: true
  says: a signed execute on this wallet succeeded
  for:
  - evidence-2
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  is: '1815014546624795094'
  says: the wallet holds 1.82 ETH
  for:
  - what
- id: no1271a
  selector: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: s0
  call: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x53480b5718276e779943f7b58eb2f55d019bfa03'
  says: owner 0 at the block
  for:
  - action
- id: s1
  call: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x543b7f10784203ffea4e706447bb8d9f5e0e2652'
  says: owner 1 at the block
  for:
  - action
- id: s2
  call: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0x92a95954a26ecfb3fa51e94ad979d16c974e5b6d'
  says: owner 2 at the block
  for:
  - action
- id: s3
  call: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  is: '0xcd6ef883b613055edc4667f2e36a7dcce2289f5e'
  says: owner 3 at the block
  for:
  - action
- id: s4
  call: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0xe86c336dfe5c511911f4215cdbfcb7abe2810331'
  says: owner 4 at the block
  for:
  - action
  - what
- id: s5
  call: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: ownersArr(uint256)(address)
  args:
  - 5
  reverts: true
  says: 'there is no sixth owner: the wallet has five'
  for:
  - what
- id: c0
  code: '0x53480b5718276e779943f7b58eb2f55d019bfa03'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c1
  code: '0x543b7f10784203ffea4e706447bb8d9f5e0e2652'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c2
  code: '0x92a95954a26ecfb3fa51e94ad979d16c974e5b6d'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c3
  code: '0xcd6ef883b613055edc4667f2e36a7dcce2289f5e'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c4
  code: '0xe86c336dfe5c511911f4215cdbfcb7abe2810331'
  is: empty
  says: owner 4 has no code
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 3-of-5 SimpleMultiSig (1.82 ETH): owners fixed, ECDSA only, no ERC-1271; locks once
    three owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Candidate: whose money it is stays open.
    The address''s sender-gas-limits card is separate. Refuter checked the mechanism; unsure only on whose, which
    the card leaves open.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet pays out only when three of its five fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once three owners take real code, the 1.82 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [A signed payout](https://etherscan.io/tx/0xdd7eba5528438c7d6cf2ef3b68a5f320a66b8b1d1fc937ef97a7f09ada6d014e) succeeded; the wallet has made 119, and its five owners hold no code.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout (nonce slot 0, threshold slot 1, isOwner mapping slot 2, ownersArr slot 3, EIP-712 domain separator slot 4, chainId slot 5); read from the disassembly. The dispatcher has five functions: threshold(), chainId(), execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256), ownersArr(uint256), nonce(). execute requires the signature arrays to match, requires the executor argument to be msg.sender or zero (a restriction on who sends, not an approval), hashes the typed transaction with the nonce, then for threshold signatures calls precompile 1 with all remaining gas and requires each recovered address to exceed the previous one and be flagged in isOwner. It then increments the nonce (the only SSTORE) and calls the destination with the signed gas limit. No function writes owners or threshold; no delegatecall, no proxy. Threshold is 3 of 5 owners, so three owners with real code leave only two possible signers and nothing can move the funds.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the only caller check compares msg.sender with the executor argument; it never replaces a signature.
- Ruled out: a way to replace owners or upgrade: the dispatcher has five functions and none sets owners or threshold; the only storage write is the nonce increment; no delegatecall.
- Ruled out: owners already with code: all five owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount; a real execute (0xdd7eba55…) fails under EIP-8151 alone on its sender's gas limit, which is the separate sender-gas-limits finding on this address (0657bfbf-sender-gas-limits).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
