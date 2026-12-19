---
id: contract-1278787e-wallets-fixed-signers
format: 2
title: Wallet with three fixed signers stops paying if all take real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code can still approve by calling; payouts stop once all three signers have real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1278787e804e76f760c47c300b224a9b0320a229'
  code: bytecode
  code_url: https://etherscan.io/address/0x1278787e804e76f760c47c300b224a9b0320a229#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before all three signers take real code, move any funds this wallet receives to a wallet whose signers can
  be changed.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x1278787e804e76f760c47c300b224a9b0320a229'
  has: 608060405260043610610099576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101335780632079fb9a146101fa5780632da034091461026757806339125215146102ca5780637df73e27146103b7578063a0b7967b14610412578063a68a76cc1461043d578063abe3219c14610494578063fc0f392d146104c3575b
  says: the dispatcher lists the wallet's nine functions; none sets signers or upgrades
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x1278787e804e76f760c47c300b224a9b0320a229'
  has: 6000865af1158015610e07573d6000803e3d6000fd
  says: the recovery is a call to the precompile that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: callergate
  bytecode: '0x1278787e804e76f760c47c300b224a9b0320a229'
  has: 5b600080610e2833610ad5565b1515610e3357600080fd
  says: the sequence-id step reverts unless the caller is a stored signer
  for:
  - justification
  - what
- id: othersigner
  bytecode: '0x1278787e804e76f760c47c300b224a9b0320a229'
  has: 5b610cfe81610ad5565b1515610d0957600080fd
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x1278787e804e76f760c47c300b224a9b0320a229'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610d4257600080fd
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x1278787e804e76f760c47c300b224a9b0320a229'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: no1271b
  selector: '0x1278787e804e76f760c47c300b224a9b0320a229'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - justification
  - what
- id: s0
  call: '0x1278787e804e76f760c47c300b224a9b0320a229'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xbedbb3a66ea83f3fb87b92b871af5895c6f43bf8'
  says: stored signer 0
  for:
  - action
- id: s1
  call: '0x1278787e804e76f760c47c300b224a9b0320a229'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xec348e4a854784668e1bbf0a990dcae072105258'
  says: stored signer 1
  for:
  - action
- id: s2
  call: '0x1278787e804e76f760c47c300b224a9b0320a229'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x7ee7654bdffb668414463b75c56e5e7b3ddd7e63'
  says: stored signer 2
  for:
  - action
- id: s3
  call: '0x1278787e804e76f760c47c300b224a9b0320a229'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0xbedbb3a66ea83f3fb87b92b871af5895c6f43bf8'
  is: empty
  says: signer 0 has no code
  for:
  - action
  - evidence-2
- id: c1
  code: '0xec348e4a854784668e1bbf0a990dcae072105258'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-2
- id: c2
  code: '0x7ee7654bdffb668414463b75c56e5e7b3ddd7e63'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1278787e804e76f760c47c300b224a9b0320a229'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-2
  - what
- id: seq
  call: '0x1278787e804e76f760c47c300b224a9b0320a229'
  fn: getNextSequenceId()(uint256)
  is: '1'
  says: 'no sequence id has been used: the wallet has made no payout'
  for:
  - evidence-2
  - what
- id: safemode
  call: '0x1278787e804e76f760c47c300b224a9b0320a229'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: wnonce
  nonce: '0x1278787e804e76f760c47c300b224a9b0320a229'
  is: 1
  says: the wallet has created no forwarder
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
- who: r-1278787e, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo WalletSimple-style wallet (judged from bytecode): three signers fixed at deployment,
    no setter, no upgrade, no ERC-1271. A payout needs one signer as caller and a different signer''s ECDSA signature
    recovered with all remaining gas, so nothing breaks at activation; payouts stop only once all three signers
    have real code, a migration notice (PQ-17, INFORMATIONAL), re-rated from the study''s HIGH. Dormant at the block:
    no ETH, sequence id 1, no forwarder created. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show a caller signer plus a different recovered stored signer, fixed signers with no setter, no ERC-1271; all-gas recovery so only migration matters"
  claims: "c8ba802cca46006022988896369ade79afab7c81b53b65cdff6a8d8348da4ded"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature is recovered. A signer whose account takes real code can no longer sign; an EIP-7702 delegation still works. It holds no ETH and has never made a payout.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x1278787e804e76f760c47c300b224a9b0320a229#code) recovers the second signer with ECDSA, requires a stored signer other than the caller, and cannot change signers.
- [The wallet](https://etherscan.io/address/0x1278787e804e76f760c47c300b224a9b0320a229) holds no ETH and has used no sequence id; its three signers hold no code.

## Reviewer notes

### Mechanism

Unverified code in the BitGo WalletSimple layout, read from the disassembly and checked by calls. The dispatcher has nine functions: sendMultiSig (0x39125215), sendMultiSigToken (0x0dcd7a6c), signers, isSigner, getNextSequenceId, safeMode, activateSafeMode, createForwarder, flushForwarderTokens; none writes the signer list. Both send functions jump to one verification routine (0x0ca4). It recovers a signer from a 65-byte signature through the precompile at address 1, forwarding all remaining gas; checks safe mode; checks the expiry; inserts the sequence id, which first requires the caller to be a stored signer; requires the recovered address to be a stored signer; and reverts when it equals the caller. signers(0..2) answer three addresses and signers(3) reverts. Under EIP-8151 a signer whose account has real code recovers to nothing, which fails the stored-signer check. Such a signer can still be the caller if its code can make the call, with another signer signing, so the wallet stops paying only when no pair of a caller and a different ECDSA signer is left, at the latest when all three have real code. At the block the wallet holds no ETH, its next sequence id is 1 (no payout yet), its account nonce is 1 (no forwarder created), safe mode is off, and the three signers are accounts with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself: the recovery call forwards all remaining gas (GAS CALL), so the higher price alone does not fail it; no replay exists for this address.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace signers or upgrade: the dispatcher has no setter, no delegatecall and no admin.
- Ruled out: the same act by a direct call: the caller must be a signer and a second, different signer's recovered ECDSA signature is always needed, so a direct call alone moves nothing.
- Ruled out: signers already with code: all three stored signers are accounts with no code at the block; safe mode is off.
- Ruled out: copies: the dossier lists no other address with this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
