---
id: contract-acbbfe7c-wallets-fixed-signers
format: 2
title: Old BitGo-style wallet locks its funds if all three signers move to real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code can still call; funds lock only once all three signers have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  code: decompiled
  code_url: code/0x7be420f5ae338aeacb39cfd1fa3a33f6bea87f5ae661bfce8bb78f3cb07ffa90.sol
  copies: 6
  family: a7fda7e5b8e6e16c4195334cd10c2ef8
  upgradeable: 'no'
value:
  usd: 118
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the funds to a wallet with replaceable signers before all three signer accounts take
  real code.
evidence_level: bytecode
checks:
- id: callergate
  bytecode: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  has: 61048d336106f5565b151561049857600080fd
  says: the paying functions require the caller to be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: loop
  bytecode: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  has: 5b6000805b60005481101561
  says: the signer test loops over the signers array in slot 0 and compares plain addresses
  for:
  - justification
  - what
- id: ecrec
  bytecode: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  has: 52925160019360a0808501949193601f19840193928390039091019190865af1
  says: the second signature is recovered by a call to the precompile forwarding the remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  has: 600160a060020a0381163314156108ed57600080fd5b6108f6816106f5565b1515
  says: the recovered address must be a signer and must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: fixedsigners
  storage: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds 3 entries
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271a
  selector: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: isValidSignature(bytes32,bytes) is not in the code
  for:
  - what
- id: no1271b
  selector: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: isValidSignature(bytes,bytes) is not in the code
  for:
  - what
- id: nosetter
  selector: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  fn: setSigners(address[])
  absent: true
  says: setSigners(address[]) is not in the code
  for:
  - notes
- id: s0
  call: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x798cd65c34b9071a9ec415ab501e96499b6af81b'
  says: signer 0 at the block
  for:
  - action
  - evidence-2
- id: c0
  code: '0x798cd65c34b9071a9ec415ab501e96499b6af81b'
  is: empty
  says: signer 0 has no code
  for:
  - action
  - evidence-2
- id: n0
  nonce: '0x798cd65c34b9071a9ec415ab501e96499b6af81b'
  is: 4
  says: signer 0 has sent 4 transactions
  for:
  - notes
- id: s1
  call: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x5fc2ec092eb899a39cecb624241f1e4495f3ca13'
  says: signer 1 at the block
  for:
  - action
- id: c1
  code: '0x5fc2ec092eb899a39cecb624241f1e4495f3ca13'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-2
- id: n1
  nonce: '0x5fc2ec092eb899a39cecb624241f1e4495f3ca13'
  is: 0
  says: signer 1 has sent 0 transactions
  for:
  - notes
- id: s2
  call: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xdea911540ec9684ed83f398db5f8daefe4db7383'
  says: signer 2 at the block
  for:
  - action
- id: c2
  code: '0xdea911540ec9684ed83f398db5f8daefe4db7383'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-2
- id: n2
  nonce: '0xdea911540ec9684ed83f398db5f8daefe4db7383'
  is: 0
  says: signer 2 has sent 0 transactions
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: tx
  tx: '0x7a66ec4178d18c407039270d54a9819de7cbd7ae6decc0d246031b58213342c2'
  to: '0xacbbfe7cc100d49a1b6837c631f7238207872404'
  ok: true
  says: signer 0 called a token send that succeeded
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
- who: r-acbbfe7c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style wallet (no ETH; tokens worth about 118 USD): a signer calls and a different
    signer''s ECDSA signature is recovered; three fixed signers. Re-rated HIGH to INFORMATIONAL, PQ-17: locks only
    once all three have real code. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; sendMultiSig (0x39125215) and the token sends require the caller to be a signer and recover one other signer's signature, so a signer sends the transaction and has the co-signer's wallet vouch first; ETH goes to the signed destination by a call with value, not a 2,300-gas transfer."
related: []
---

## What happens

This wallet pays out when one of three fixed signers calls it and a second, different signer's ECDSA signature approves. A signer whose account takes real code can still call but no longer signs; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xacbbfe7cc100d49a1b6837c631f7238207872404) requires the caller to be a signer and recovers a second signer's ECDSA signature, which must differ from the caller.
- [A token send](https://etherscan.io/tx/0x7a66ec4178d18c407039270d54a9819de7cbd7ae6decc0d246031b58213342c2) by signer 0 succeeded; the three signers hold no code.

## Reviewer notes

### Mechanism

Unverified BitGo WalletSimple-style code (signers array in slot 0). sendMultiSig (0x39125215) and the token sends (0x0dcd7a6c, 0xd2cfed96) first require isSigner(msg.sender), a loop over the signers array comparing plain addresses, so a signer with real code still qualifies as caller. They then recover a second signature with ecrecover (a CALL to the precompile forwarding remaining gas) and require the recovered address to differ from msg.sender and to be a signer. The array holds 3 entries at the block, and the six-function dispatcher has no setter; the contract is not a proxy. Under EIP-8151 a signer with real code is no longer recovered, so the wallet locks only once all three signers have real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: PQ-19: every payout needs one recovered ECDSA signature besides the caller, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a signer setter or upgrade: the dispatcher's six selectors (signers, isSigner, getNextSequenceId and three sends) set no signer; not a proxy.
- Ruled out: breaks by itself: the recovery forwards the remaining gas.
- Ruled out: a signer already with real code: all three signer accounts are empty at the block.
- Ruled out: the five other addresses with this code have their own state; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
