---
id: contract-85b3cd26-wallets-fixed-signers
format: 2
title: BitGo-style wallet proxy locks its ETH if all three signers take real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code can still call; funds lock only once all three signers have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9'
  code: decompiled
  code_url: code/0xb6dbc907b2e694d145e031137bed3963ab0924131bcce5665c1e959069829c06.sol
  copies: 23
  family: f0776e9b07d4e69e22ccc1ed3919cdbc
value:
  usd: 148
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the funds to a wallet with replaceable signers before all three signer accounts take
  real code.
evidence_level: bytecode
checks:
- id: callergate
  bytecode: '0x4a94d2a45374e3c071df1db39c9d206b45412be1'
  has: 61078933610fef565b151561079457600080fd
  says: the paying functions require the caller to be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: loop
  bytecode: '0x4a94d2a45374e3c071df1db39c9d206b45412be1'
  has: 600080549050811015611087578273ffffffffffffffffffffffffffffffffffffffff16600082815481101515
  says: the signer test loops over the signers array in slot 0 and compares plain addresses
  for:
  - justification
  - what
- id: ecrec
  bytecode: '0x4a94d2a45374e3c071df1db39c9d206b45412be1'
  has: 60206040516020810390808403906000865af1
  says: the second signature is recovered by a call to the precompile forwarding the remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x4a94d2a45374e3c071df1db39c9d206b45412be1'
  has: 61163881610fef565b151561164357600080fd5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561167c57600080fd
  says: the recovered address must be a signer and must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: fixedsigners
  storage: '0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds 3 entries
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271a
  selector: '0x4a94d2a45374e3c071df1db39c9d206b45412be1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: isValidSignature(bytes32,bytes) is not in the code
  for:
  - what
- id: no1271b
  selector: '0x4a94d2a45374e3c071df1db39c9d206b45412be1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: isValidSignature(bytes,bytes) is not in the code
  for:
  - what
- id: nosetter
  selector: '0x4a94d2a45374e3c071df1db39c9d206b45412be1'
  fn: setSigners(address[])
  absent: true
  says: setSigners(address[]) is not in the code
  for:
  - notes
- id: s0
  call: '0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x33b35c665496ba8e71b22373843376740401f106'
  says: signer 0 at the block
  for:
  - action
  - evidence-2
- id: c0
  code: '0x33b35c665496ba8e71b22373843376740401f106'
  is: empty
  says: signer 0 has no code
  for:
  - action
  - evidence-2
- id: n0
  nonce: '0x33b35c665496ba8e71b22373843376740401f106'
  is: 789
  says: signer 0 has sent 789 transactions
  for:
  - evidence-2
- id: s1
  call: '0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x5b8fce37cd787e8a55dfc8db87e732aab119eb2a'
  says: signer 1 at the block
  for:
  - action
  - evidence-2
- id: c1
  code: '0x5b8fce37cd787e8a55dfc8db87e732aab119eb2a'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-2
- id: n1
  nonce: '0x5b8fce37cd787e8a55dfc8db87e732aab119eb2a'
  is: 2
  says: signer 1 has sent 2 transactions
  for:
  - evidence-2
- id: s2
  call: '0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xe3c4e792d77066a09886e035b3e6c967bab62a36'
  says: signer 2 at the block
  for:
  - action
  - evidence-2
- id: c2
  code: '0xe3c4e792d77066a09886e035b3e6c967bab62a36'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-2
- id: n2
  nonce: '0xe3c4e792d77066a09886e035b3e6c967bab62a36'
  is: 1299
  says: signer 2 has sent 1299 transactions
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9'
  is: '82000000000000000'
  says: the wallet holds 0.082 ETH
  for:
  - evidence-2
- id: proxy
  bytecode: '0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9'
  has: 734a94d2a45374e3c071df1db39c9d206b45412be15af4
  says: the proxy delegatecalls a fixed implementation address
  for:
  - justification
  - what
- id: noinit
  call: '0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9'
  fn: initialize(address[3],address,address,address)
  args:
  - - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000002'
    - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000004'
  - '0x0000000000000000000000000000000000000005'
  - '0x0000000000000000000000000000000000000006'
  from: '0x0000000000000000000000000000000000000009'
  reverts: true
  says: an outside account cannot re-initialise the signers
  for:
  - action
  - what
- id: inited
  call: '0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9'
  fn: initialized()(bool)
  is: true
  says: the wallet is initialised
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
- who: r-85b3cd26, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 58-byte proxy to fixed BitGo-style code (0.082 ETH): a signer calls and a different signer''s
    ECDSA signature is recovered; three fixed signers. Re-rated HIGH to INFORMATIONAL, PQ-17: locks only once all
    three have real code. The 22 other addresses with this code are not covered. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; sendMultiSig and sendMultiSigToken require the caller to be a signer and recover one other signer's signature, so a signer sends the transaction and has the co-signer's wallet vouch first; the payout goes to the signed destination with the remaining gas."
related: []
---

## What happens

This wallet pays out when one of three fixed signers calls it and a second, different signer's ECDSA signature approves. A signer whose account takes real code can still call but no longer signs; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x4a94d2a45374e3c071df1db39c9d206b45412be1) requires the caller to be a signer and recovers a second signer's ECDSA signature, which must differ from the caller.
- [The three signers](https://etherscan.io/address/0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9) hold no code; two have sent 789 and 1,299 transactions. The wallet holds 0.082 ETH.

## Reviewer notes

### Mechanism

The address is a 58-byte proxy that delegatecalls a hard-coded implementation 0x4a94d2a45374e3c071df1db39c9d206b45412be1 (a BitGo WalletSimple-style wallet). The paying functions (sendMultiSig 0x39125215, sendMultiSigToken 0x0dcd7a6c) first run isSigner(msg.sender), a loop over the signers array in slot 0 comparing plain addresses, so a signer with real code still qualifies as caller. They then recover a second signature with ecrecover (a CALL to the precompile forwarding remaining gas), require the recovered address to be a signer and to differ from msg.sender. The signers array in this proxy's storage holds 3 entries at the block. The implementation's dispatcher has no signer setter; initialize(address[3],address,address,address) reverts for an outside caller and initialized() returns true. The proxy's implementation is a constant in its code, so no upgrade exists. Under EIP-8151 a signer with real code is no longer recovered; while one signer still signs by ECDSA, a signer with real code can call and that signer approves, so the wallet locks only once all three have real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: PQ-19: every payout needs one recovered ECDSA signature besides the caller, so the wallet locks once all three signers have real code; a direct call alone is never enough.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's code.
- Ruled out: re-initialising to replace the signers: initialize from an outside account reverts at the block, and initialized() returns true.
- Ruled out: breaks by itself: the recovery forwards the remaining gas; no fixed gas amount.
- Ruled out: a signer already with real code: all three signer accounts are empty at the block.
- Ruled out: the dossier's example recovery (tx 0x4d16d5fb…) failed and recovered an address that is not a signer; it is not cited.
- Ruled out: the 22 other proxies with the same code have their own signers and balances; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
