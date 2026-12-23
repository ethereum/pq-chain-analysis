---
id: contract-df13477c-wallets-fixed-signers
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
  address: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  code: bytecode
  code_url: https://etherscan.io/address/0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b#code
  copies: 1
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
  bytecode: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  has: 6080604052600436106100c45763ffffffff7c01000000000000000000000000000000000000000000000000000000006000350416630dcd7a6c81146101295780632079fb9a146101a55780632da03409146101d9578063391252151461020057806373bb0cb5146102b45780637df73e27146102de578063a0b7967b14610313578063a275425914610328578063a68a76cc1461039a578063abe3219c146103a2578063d258967b146103b7578063ed9989c1146103e8578063fc0f392d14610400575b
  says: the dispatcher lists the wallet's thirteen functions; none sets signers or upgrades
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  has: 865af1158015611965573d6000803e3d6000fd
  says: the recovery is a call to the precompile that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: callergate
  bytecode: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  has: 5b60008061169333610cf5565b15156116d7
  says: the sequence-id step reverts unless the caller is a stored signer
  for:
  - justification
  - what
- id: othersigner
  bytecode: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  has: 5b6115b183611687565b6115bb8686611888565b90506115c681610cf5565b151561161c57
  says: after the sequence-id step, the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  has: 5b600160a060020a03811633141561167d57
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: no1271b
  selector: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - justification
  - what
- id: s0
  call: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  says: stored signer 0
  for:
  - action
- id: s1
  call: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  says: stored signer 1
  for:
  - action
- id: s2
  call: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  says: stored signer 2
  for:
  - action
- id: s3
  call: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  is: empty
  says: signer 0 has no code
  for:
  - action
  - evidence-2
- id: c1
  code: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-2
- id: c2
  code: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-2
  - what
- id: seq
  call: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  fn: getNextSequenceId()(uint256)
  is: '1'
  says: 'no sequence id has been used: the wallet has made no payout'
  for:
  - evidence-2
  - what
- id: safemode
  call: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: wnonce
  nonce: '0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b'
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
- who: r-df13477c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo WalletSimple-style wallet (bytecode): three fixed signers, a payout needs a
    signer as caller and a different signer''s ECDSA signature recovered with all gas, no ERC-1271, no signer setter.
    Dormant (no ETH, sequence id 1, no forwarder, safe mode off). Payouts stop only once all three signers have
    real code: migration notice PQ-17 INFORMATIONAL, re-rated from HIGH. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks: caller signer plus different ECDSA co-signer with all gas, fixed signers, no 1271"
  claims: "760a7195ac359b1bec37aa5db5d61378bb72f014ae0317bba011e6c81e341bdb"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three fixed signers lose, and one of them sends the transaction: the payout's verify routine requires the caller to be a stored signer (check callergate; CALLER into the signer loop at 0x168e -> 0x0cf5) and recovers a different signer (checks othersigner, notself), whose wallet the sending signer calls first so it vouches; the payout CALL forwards all gas to any address (0x0ab1 GAS CALL), so nothing else locks."
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature is recovered. A signer whose account takes real code can no longer sign; an EIP-7702 delegation still works. It holds no ETH and has never made a payout.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b#code) recovers the second signer with ECDSA, requires a stored signer other than the caller, and cannot change signers.
- [The wallet](https://etherscan.io/address/0xdf13477ceaaa7c13fd8eb84eac24fdb1b9d2817b) holds no ETH and has used no sequence id; its three signers hold no code.

## Reviewer notes

### Mechanism

Unverified code in the BitGo WalletSimple layout, read from the disassembly and checked by calls. The dispatcher has thirteen functions: sendMultiSig, sendMultiSigToken, signers, isSigner, getNextSequenceId, safeMode, activateSafeMode, createForwarder, flushForwarderTokens and four views that hash operations; none writes the signer list. A payout runs one verification routine (0x14de, reached from two places): it checks safe mode and the expiry, inserts the sequence id, which first requires the caller to be a stored signer (0x1687, via the signer loop at 0x0cf5), recovers an address from a 65-byte signature through the precompile at address 1 forwarding all remaining gas (0x1952), requires that address to be a stored signer (Could not verify other signature) and reverts when it equals the caller (Cannot self approve transaction). signers(0..2) answer three addresses and signers(3) reverts. Under EIP-8151 a signer whose account has real code recovers to nothing and fails the stored-signer check; it can still be the caller if its code can make the call, so payouts stop only when no pair of a caller and a different ECDSA signer is left, at the latest when all three have real code. At the block the wallet holds no ETH, its next sequence id is 1, its nonce is 1 (no forwarder created), safe mode is off, and the three signers have no code (nonces 59, 0, 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself: the recovery call forwards all remaining gas (GAS CALL), so the higher price alone does not fail it; the dossier lists no replay.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace signers or upgrade: the dispatcher has no setter and no admin; the only DELEGATECALL byte lies in trailing metadata, not in reachable code; no proxy slot is set.
- Ruled out: the same act by a direct call: the caller must be a signer and a different signer's recovered ECDSA signature is always needed.
- Ruled out: signers already with code: all three stored signers hold no code at the block.
- Ruled out: copies: the dossier lists no other address with this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
