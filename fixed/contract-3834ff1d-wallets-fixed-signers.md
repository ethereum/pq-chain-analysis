---
id: contract-3834ff1d-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks only once all three fixed signers take real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code can still call; it locks only once all three signers have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  code: decompiled
  code_url: code/0x22ff61ce8a4acf8fe140e8ddd628daa8a58c147f2ed388320182b79e2b8113ec.sol
  copies: 4
  family: 41447cf228b83caac831d35f17535080
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Before the last signer gains real code, have two signers move the wallet's funds to a wallet whose signers
  can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  has: 630dcd7a6c146101335780632079fb9a146101fa5780632da034091461026757806339125215146102ca5780637df73e27146103b7578063a0b7967b14610412578063a68a76cc1461043d578063abe3219c14610494578063fc0f392d146104c357
  says: the dispatcher lists nine selectors, none of which sets a signer
  for:
  - action
  - justification
  - what
- id: onlysigner
  bytecode: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  has: 60008061092133610ce2565b1515610995
  says: sendMultiSig checks isSigner(caller) and reverts unless it is true
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  has: 60206040516020810390808403906000865af1
  says: the co-signer is recovered through the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561115c57
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271legacy
  bytecode: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
- id: s0
  call: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x8365c63000b5ed2a545d96e1a19e524315847ed7'
  says: signer 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: s1
  call: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x104464276b222a36e5f2834b5b12be3aee28438e'
  says: signer 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: s2
  call: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x75994abb849db112c69a5b90c1029352b718e4c2'
  says: signer 3
  for:
  - action
  - justification
  - what
- id: s3
  call: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x8365c63000b5ed2a545d96e1a19e524315847ed7'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - what
- id: c1
  code: '0x104464276b222a36e5f2834b5b12be3aee28438e'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - what
- id: c2
  code: '0x75994abb849db112c69a5b90c1029352b718e4c2'
  is: empty
  says: signer 3 has no code
  for:
  - action
  - what
- id: safemode
  call: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: lasttx
  tx: '0xeab02ccc7351406bccef85c8f7ab135f87a8b072273fce6a2d51a290cb40e431'
  to: '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  ok: true
  says: a sendMultiSig sent by signer 1 with signer 2's signature succeeded at block 25,864,023
  for:
  - action
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3834ff1dbfa896c474b626ea461c415eb00e023e'
  is: '0'
  says: the wallet holds no ETH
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
- who: r-3834ff1d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style wallet: three stored signers (slot 0 = 3), none with code; a co-signer''s
    ECDSA signature is always recovered and must differ from the caller; no setter. Re-rated HIGH to INFORMATIONAL,
    PQ-17: locks only once all three have real code. Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet, last used in August 2026 and holding no ETH, pays out when one of three fixed signers calls and a different signer's ECDSA signature approves. A signer with real code can still call but not sign; a delegation keeps working. Funds lock once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x3834ff1dbfa896c474b626ea461c415eb00e023e#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
- [Its last payout](https://etherscan.io/tx/0xeab02ccc7351406bccef85c8f7ab135f87a8b072273fce6a2d51a290cb40e431) was sent by one signer with another signer's signature.

## Reviewer notes

### Mechanism

Unverified code (heimdall decompiled.sol as a lead, checked on the raw bytecode). The dispatcher has nine selectors: sendMultiSigToken, signers, flushForwarderTokens, sendMultiSig, isSigner, getNextSequenceId, createForwarder, safeMode, activateSafeMode; none writes a signer. sendMultiSig (body at 0x915) first calls isSigner(CALLER) at 0x91c and reverts unless true (jump to 0x995, a JUMPDEST); sendMultiSigToken (0x4e1), flushForwarderTokens (0x7e1), activateSafeMode (0xe22) and tryInsertSequenceId (0x12a6) do the same. sendMultiSig then jumps to verifyMultiSig (0xf1a), which recovers the signer through the ecrecover precompile (PUSH1 0x01 at 0x1214, CALL at 0x1279), requires it to be a signer, and reverts when it equals CALLER (0x10bb; the not-equal branch goes to 0x115c, a JUMPDEST) before the payout CALL at 0xb10, which forwards all gas. No CALLER branch skips the recovery. signers(0..2) are three EOAs; signers(3) reverts. Under EIP-8151 a signer with real code can no longer be the recovered co-signer but can still be the caller if its code makes calls, so a payout stays possible while one signer still has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: The same act by a direct call alone: every payout runs verifyMultiSig, which needs a recovered signer other than the caller (0x10bb); the other CALLER reads are isSigner checks, event fields (0xbaa, 0xed7) and the embedded forwarder's code (0x153d onward).
- Ruled out: An ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime.
- Ruled out: A replaceable signer set or an upgrade: the nine-selector dispatcher has no setter, and the tool reads no proxy.
- Ruled out: Safe mode limiting payouts: safeMode() is false at the block.
- Ruled out: Breaks by itself: the payout forwards all gas and the dossier lists no replays; the three other addresses running this code are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
