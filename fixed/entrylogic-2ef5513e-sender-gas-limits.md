---
id: entrylogic-2ef5513e-sender-gas-limits
format: 2
title: Tight-limit Highway Bridge transfers run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real bridge call left less spare gas than the fee check's recovery adds; its sender can raise the
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d'
  name: EntryLogic
  code: verified
  code_url: https://etherscan.io/address/0x90d4d7753a5d7d623f25927b4d30ff34b9246551#code
  proxy_of: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  copies: 2
  family: 4ccd8b345d2dcbbaea1cfccf0d05342b
  upgradeable: 'yes'
  admin: '0x9c968a4007979040a2c3dbcdbc8e78bb2d0a4ad2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 903
impact: liveness
action: Re-estimate the gas limits of bridge calls to this contract under EIP-8151, as sender 0xd2bf...2443 sets
  them today.
evidence_level: executed
checks:
- id: calls
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  line: 572
  has: _validateFeeQuote(
  says: emitMessageToken checks the fee quote
  for:
  - what
- id: getsigner
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  line: 199
  has: address feeSigner = fc.getFeeSigner();
  says: the fee signer is read from the FeeCollector
  for:
  - evidence-1
- id: recover
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  line: 238
  has: address recovered = ECDSA.recover(digest, feeQuote.signature);
  says: the quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  lines:
  - 239
  - 240
  has: revert BridgeErrors.InvalidFeeSignature();
  says: the call reverts unless the recovered address is the fee signer
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: gas-all
  bytecode: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  has: 5282805260015afa
  says: 'the call to the recovery precompile takes GAS: no fixed gas amount'
  for:
  - justification
  - what
- id: fc-slot
  storage: '0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d'
  slot: '0x4'
  is: '0x000000000000000000000000a42011b424b5bfd6781e16c5cf72d2f0873754bf'
  says: the FeeCollector at proxy slot 4 is 0xa420...54bf
  for:
  - what
- id: signer
  call: '0xa42011b424b5bfd6781e16c5cf72d2f0873754bf'
  fn: getFeeSigner()(address)
  is: '0x80dff35fFb88eE93Fa98Bedb4063C9d6Fd015895'
  says: the fee signer is set at the block, so the check runs
  for:
  - what
- id: signer-then
  call: '0xa42011b424b5bfd6781e16c5cf72d2f0873754bf'
  fn: getFeeSigner()(address)
  at: 26355974
  is: '0x363Cf5c721A69A6cA6506701f058Cc6263e6f35d'
  says: the fee signer when the replayed call ran
  for:
  - what
- id: signer-then-code
  code: '0x363cf5c721a69a6ca6506701f058cc6263e6f35d'
  is: empty
  says: that signer has no code, so EIP-8151 still recovers it, at a higher cost
  for:
  - what
- id: impl-then
  storage: '0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  at: 26355974
  is: '0x00000000000000000000000090d4d7753a5d7d623f25927b4d30ff34b9246551'
  says: the replayed call ran the same implementation
  for:
  - what
- id: paused
  call: '0x9047d3093777adb3cb3406ba4a18a65310f030b5'
  fn: paused()(bool)
  is: 'false'
  says: the bridge's Authorization contract is not paused
  for:
  - what
- id: tx
  tx: '0x82b7743ef592e01bdb8557a992103293b395069d7f8371b731eaa2fbf82f355d'
  to: '0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d'
  ok: true
  says: 'the bridge call to this proxy succeeded: limit 203,061, used 200,304'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: today
  replay: '0x82b7743ef592e01bdb8557a992103293b395069d7f8371b731eaa2fbf82f355d'
  run: today
  ok: true
  says: the engine reproduces its success today
  for:
  - evidence-2
  - justification
  - what
- id: eip8151
  replay: '0x82b7743ef592e01bdb8557a992103293b395069d7f8371b731eaa2fbf82f355d'
  run: eip8151
  ok: false
  says: under EIP-8151 with the same limit it reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xd2bf3cd6a36ef2ec0329d4c3ab313008d0db2443'
  is: empty
  says: the sender is a plain account that sets its own gas limit
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ef5513e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Highway Bridge entry proxy: the replayed bridge call 0x82b7...355d had 2,757 gas spare and reverts
    under EIP-8151 at the same limit; the fee-quote recovery forwards all gas, so the sender''s own limit decides:
    LOW PQ-18, kept as a candidate because no eip8151_more_gas replay exists. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and compare (EntryLogic.sol:238-240) with gas-all show no fixed gas; the bridge call had 2,757 gas spare and the study's replay reverts under EIP-8151"
  claims: "eb11ff2b34ff5f006e290b44db5e5f43de94e25b4d4c664567eebc3b3268a869"
related: []
---

## What happens

Highway Bridge's entry contract checks an ECDSA fee quote from the fee signer on each bridge call. The recovery gets all remaining gas. A real call that passes today fails under EIP-8151 on its sender's gas limit, as the recovery costs more. The bridge is not paused.

## Evidence

- [_validateFeeQuote](https://etherscan.io/address/0x90d4d7753a5d7d623f25927b4d30ff34b9246551#code) recovers the quote's signer with ECDSA and reverts unless it is the fee signer.
- [This bridge call](https://etherscan.io/tx/0x82b7743ef592e01bdb8557a992103293b395069d7f8371b731eaa2fbf82f355d) succeeds today and reverts when replayed under EIP-8151 with the same gas limit.

## Reviewer notes

### Mechanism

emitMessage, emitMessagePayload and emitMessageToken (EntryLogic.sol, lines 419, 503, 572) call _validateFeeQuote, which reads the fee signer from the FeeCollector at proxy slot 4 (line 199), skips the check when it is zero (line 202), and otherwise recovers the EIP-712 quote with OpenZeppelin ECDSA (line 238) and reverts unless it equals the fee signer (lines 239-240). OpenZeppelin's ecrecover call forwards all gas (STATICCALL with GAS in the implementation's bytecode). Transaction 0x82b7...355d (block 26,355,975) from 0xd2bf...2443 calls emitMessageToken through the proxy with a 203,061 gas limit and used 200,304, leaving 2,757 spare; the recovered fee signer 0x363c...f35d has no code, so EIP-8151 still recovers it but charges up to 3,100 more, and the replay reverts. The same sender's 0xe6df...050b (block 26,399,621) had limit 185,825 and used 183,204. At the block the fee signer is 0x80df...5895, also an account without code, so every bridge call still runs the recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery's STATICCALL takes GAS in the implementation's bytecode, so this is the sender's limit, not the code.
- Ruled out: another signed step in the replayed call: the sender is a plain account calling the proxy directly, and the only signature checked is the fee quote.
- Ruled out: a paused bridge: the Authorization contract at proxy slot 0 answers paused() false at the block.
- Ruled out: the fee signer's own migration notice (it can be replaced through the FeeCollector) is a separate row of this address and is not folded in here.

### Questions

- The dossier has no replay of 0x82b7...355d with 300,000 more gas; that a higher limit makes it pass rests on the recovery receiving all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
