---
id: contract-c6e50432-wallets-fixed-signers
format: 2
title: Wallet holding 623,239 USDC locks only if all three signers take real code
status: confirmed
severity: INFORMATIONAL
justification: A signer with real code still approves by calling; funds lock only once all three signers have real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  code: decompiled
  code_url: code/0xedcabd6bb4ab6f079dc0f57b4dad5f1cf6713f48f120bd4cda81b9c558ac331e.sol
  copies: 2
  family: a3cb30ad17931c09b42a95d4917bba72
  upgradeable: 'no'
value:
  usd: 623082
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
action: Before all three signers take real code, have one call and another sign a transfer of the funds to a wallet
  with changeable signers.
evidence_level: executed
checks:
- id: dispatch
  bytecode: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  has: 6080604052600436106100c5576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101425780632079fb9a146102095780632da034091461027657806339125215146102d957806373bb0cb5146103c65780637df73e2714610413578063a0b7967b1461046e578063a275425914610499578063a68a76cc1461055c578063abe3219c146105a6578063d258967b146105d5578063ed9989c114610672578063fc0f392d146106b357
  says: the dispatcher lists the wallet's functions; none sets signers
  for:
  - what
- id: gateno
  call: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  data: '0x391252150000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signer
  says: sendMultiSig from a non-signer reverts at the caller check
  for:
  - justification
  - what
- id: gateyes
  call: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  data: '0x391252150000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  reverts_with: Transaction has expired
  says: the same call from stored signer 0 passes the caller check by address alone
  for:
  - action
  - justification
  - what
- id: selfstr
  bytecode: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  has: 43616e6e6f742073656c6620617070726f7665207472616e73616374696f6e
  says: the recovered signer must differ from the caller
  for:
  - justification
  - what
- id: replaytx
  tx: '0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516'
  to: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  ok: true
  says: the replayed payout is a direct call to this wallet
  for:
  - evidence-1
  - what
- id: replaytoday
  replay: '0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516'
  run: eip8151
  ok: true
  says: the payout still succeeds under EIP-8151 with nobody migrating
  for:
  - notes
- id: replaycode
  replay: '0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516'
  run: eip8151_signer_code
  ok: false
  says: the payout reverts under EIP-8151 when the recovered signer has real code
  for:
  - evidence-1
  - justification
  - what
- id: replaydeleg
  replay: '0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516'
  run: eip8151_signer_delegated
  ok: true
  says: it still succeeds when that signer only has an EIP-7702 delegation
  for:
  - evidence-1
  - justification
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  is: '623239368280'
  says: the wallet holds 623,239.37 USDC
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-2
- id: safemode
  call: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: no1271a
  selector: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: s0
  call: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  says: stored signer 0 at the block
  for:
  - action
- id: c0
  code: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  is: empty
  says: signer 0 has no code
  for:
  - action
  - evidence-2
- id: n0
  nonce: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  is: 59
  says: signer 0 has sent 59 transactions
  for:
  - notes
- id: s1
  call: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  says: stored signer 1 at the block
  for:
  - action
- id: c1
  code: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-2
- id: n1
  nonce: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  is: 0
  says: signer 1 has sent 0 transactions
  for:
  - notes
- id: s2
  call: '0xc6e50432a79674e9b8ca0c158246302a658a067c'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  says: stored signer 2 at the block
  for:
  - action
- id: c2
  code: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-2
- id: n2
  nonce: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  is: 0
  says: signer 2 has sent 0 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c6e50432, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo-style wallet: a signer approves by calling, a second signer by ECDSA signature; signers
    fixed. Sweep: filed first as PQ-19, now PQ-17, INFORMATIONAL: every payout still needs a recovered signature
    and the wallet locks once all signers have real code, which PQ-19 (''nothing is locked'') excludes (the PR #36
    verifier''s reading, applied by the reader to the whole family). Mechanism and lock point unchanged; the refuter
    had agreed with them.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet pays out when one of three fixed signers calls it and a second signer's ECDSA signature is recovered. A signer whose account takes real code can still call, but its signature fails; a delegation still works. Funds lock once all three take real code.

## Evidence

- [A real USDC payout](https://etherscan.io/tx/0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516) reverts under EIP-8151 when its co-signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0xc6e50432a79674e9b8ca0c158246302a658a067c) holds 623,239 USDC and no ETH; its three signers hold no code.

## Reviewer notes

### Mechanism

Unverified code (BitGo WalletSimple layout); read from the disassembly and checked by calls. sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) first require isSigner(msg.sender): a call from a non-signer reverts 'Invalid signer', the same call from stored signer 0 passes that gate and reverts later on 'Transaction has expired'. The routine then recovers a second signer from a 65-byte ECDSA signature over a prefixed hash, requires it to be a stored signer and reverts 'Cannot self approve transaction' when it equals msg.sender. The signers array (slot 0, three entries) has no setter in the dispatcher. Under EIP-8151 a signer whose account has real code recovers to nothing; the replay of a real token payout fails with real code at the recovered signer and passes with a delegation. That signer can still be the caller of a later payout if its code can make the call, with another signer signing; so the funds lock only when no signer can still produce an ECDSA signature, i.e. all three have real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: breaks by itself: the same payout replayed under EIP-8151 alone succeeds; the recovery forwards all gas.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: PQ-19 (the same act open by a direct call): a signer with real code can still be the caller, but every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code, which PQ-19 ('nothing is locked') excludes; PQ-17 by the patterns' step 3.
- Ruled out: a way to replace signers or upgrade: the dispatcher has no setter, no delegatecall, no admin.
- Ruled out: signers already with code: all three stored signers are empty accounts at the block; safe mode is off.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
