---
id: contract-1874c949-wallets-fixed-signers
format: 2
title: Old BitGo-style wallet locks its ETH if all three signers move to real code
status: candidate
severity: INFORMATIONAL
justification: A migrated signer still approves by calling directly; funds lock only once all three signers have
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  code: decompiled
  code_url: code/0x0fa9a1a09eca8137d3b60453ae3432448beb1e2234d6f9697657eb1824c37f9e.sol
  copies: 50
  family: aeecb6b6e0d60668511a290a930edf06
  upgradeable: 'no'
value:
  usd: 8045
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have any signer move the funds to a wallet with changeable signers before all three signer accounts take
  real code.
evidence_level: bytecode
checks:
- id: callergate
  bytecode: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  has: 5b6000805b60005481101561062f57826001600160a01b03166000828154811061060257fe5b6000918252602090912001546001600160a01b03161415610627576001915050610635565b6001016105e1565b50
  says: the signer loop compares msg.sender against each stored signer and reverts with signer permission only if
    none matches
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  has: 5160019260a0808401939192601f1981019281900390910190855afa15801561122c57
  says: a second signature is recovered by a call to the precompile forwarding remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  has: 5b6001600160a01b03811633141561101b57
  says: the recovered address is compared with the caller and must differ
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  call: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: no such function exists; the call returns no data
  for:
  - what
- id: no1271b
  selector: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: fixedsigners
  storage: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds exactly 3 entries, and no dispatcher selector sets it
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xe38e473a5d8c4f03bf3ff9503053b051e22a1c42'
  says: signer 0 at the block
  for:
  - action
  - evidence-2
- id: s1
  call: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xf13f011e247b0b63a667beb7b6176bc6ce72f942'
  says: signer 1 at the block
  for:
  - action
  - evidence-2
- id: s2
  call: '0x1874c949e78174dd11e9881da35af86590cd7b32'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x10f304637c14fb68e21f7319eb03a068612266d0'
  says: signer 2 at the block
  for:
  - action
  - evidence-2
- id: c0
  code: '0xe38e473a5d8c4f03bf3ff9503053b051e22a1c42'
  is: empty
  says: signer 0 has no code
  for:
  - evidence-2
- id: c1
  code: '0xf13f011e247b0b63a667beb7b6176bc6ce72f942'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-2
- id: c2
  code: '0x10f304637c14fb68e21f7319eb03a068612266d0'
  is: empty
  says: signer 2 has no code
  for:
  - evidence-2
- id: n2
  nonce: '0x10f304637c14fb68e21f7319eb03a068612266d0'
  is: 48
  says: signer 2 has sent 48 transactions
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1874c949e78174dd11e9881da35af86590cd7b32'
  is: '4458000000000000000'
  says: the wallet holds 4.458 ETH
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

This wallet pays out when one of three fixed signers calls it directly and a second signer's ECDSA signature approves. A signer whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x1874c949e78174dd11e9881da35af86590cd7b32) gates sends on the caller being a listed signer and checks a second signer's ECDSA signature, requiring it to differ from the caller.
- [The three signers](https://etherscan.io/address/0x1874c949e78174dd11e9881da35af86590cd7b32) hold no code; one has sent 48 transactions. The wallet holds 4.46 ETH.

## Reviewer notes

### Mechanism

The decompiled code (BitGo WalletSimple layout: signers array slot 0, safeMode flag) gates the paying functions (sendMultiSig variants, selectors 894737ef, a071bdf4, ca3b21e3, cfb2d043, 812dfcaa) on an onlySigner check that loops the signers array and requires msg.sender to be one of them (a plain address comparison, so a signer whose account has real code still qualifies as the caller). It then recovers a second approving signature with ecrecover, requires the recovered address to be a signer, and requires it to differ from the caller (CALLER EQ at offset 0xfd3). The signers array (slot 0, length 3 at the block) has no setter in the 11-function dispatcher; it is fixed at construction. Under EIP-8151 a signer whose account has real code is no longer recovered (an EIP-7702 delegation still is), so it can only act as the caller. A payout needs one caller and one differing recovered signer among the three, so it locks only once all three signers have real code: while one signer has none, it signs and a signer with code calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 50 addresses run this code.
- Ruled out: PQ-19 (the same act open by a direct call): a signer with real code can still be the caller, but every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code, which PQ-19 ('nothing is locked') excludes; PQ-17 by the patterns' step 3.
- Ruled out: an ERC-1271 path for a signer with code: calling isValidSignature(bytes32,bytes) and the legacy isValidSignature(bytes,bytes) both return empty (no such function), and neither selector's bytes appear in the runtime code.
- Ruled out: a way to replace or add a signer, or an upgrade: the dispatcher's 11 selectors include no signer-setting function; storage slot 0 (the signers array length) is 3 and the contract is not a proxy.
- Ruled out: breaks by itself: the recovery is a call to the precompile forwarding remaining gas; no fixed gas amount.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
