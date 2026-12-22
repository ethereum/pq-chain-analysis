---
id: contract-21719167-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks its ETH only once all three signers take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once all three signers move to real code; a signer with code still approves by calling
  in.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  code: decompiled
  code_url: code/0x5472bd44a478e30089e438daec473fec7b6f49cb17e5ad654b9dc79484cb584d.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts
  takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  has: 0dcd7a6c81146100e25780632079fb9a146101025780632da0340914610138578063687be797146101585780637df73e2714610178578063a0b7967b146101a5578063a68a76cc146101c7578063abe3219c146101dc578063fc0f392d146101f157
  says: the wallet's function list; none replaces a signer or upgrades the code
  for:
  - what
- id: callergate
  bytecode: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  has: 600080610841336105df565b151561084c57
  says: the sequence-id step passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  has: 60206040516020810390808403906000865af115
  says: the second signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  has: '600186828585'
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - what
- id: issigner
  bytecode: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  has: 610764816105df565b151561076f57
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  has: 600160a060020a03811633141561078557600080fd
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  bytecode: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: slen
  storage: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xa6e532657fea10124140bc019de6f180da75fde7'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x2b2b62d08414308a9f85330873564a3fcd1718bf'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x60379ef6998f09dbce0914e5a0de503ad73c8aba'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0xa6e532657fea10124140bc019de6f180da75fde7'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0x2b2b62d08414308a9f85330873564a3fcd1718bf'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0x60379ef6998f09dbce0914e5a0de503ad73c8aba'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: safe
  call: '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21719167efe23e99c9fec8e6d72e5058a6240cc7'
  is: '2371850000000000'
  says: the wallet holds 0.00237185 ETH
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
- who: r-21719167, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo WalletSimple (0.00237 ETH): three fixed signers (signers(3) reverts); one calls,
    a different one signs with ECDSA. Re-rated HIGH to INFORMATIONAL, PQ-17: locks only once all three have real
    code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0024 ETH locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x21719167efe23e99c9fec8e6d72e5058a6240cc7#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

Unverified code in the BitGo WalletSimple layout (signers array at slot 0), read from the disassembly. The ETH send (0x687be797) and the token send (0x0dcd7a6c) both enter the verify routine, which checks the expiry, inserts the sequence id through a routine that first requires isSigner(msg.sender), recovers the second signature by a call to precompile 1 forwarding all remaining gas, then requires the recovered address to pass isSigner and to differ from msg.sender. The signers array holds three addresses at the block; signers(3) reverts. The runtime's SSTOREs write only safe mode (slot 1) and the sequence-id window (slot 2+); the CALLER SSTORE at 0xe60 is in the embedded forwarder init code. No delegatecall. Safe mode is off at the block. The ETH payout call forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: the stores in the runtime write only safe mode and sequence ids; no delegatecall.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas; the ETH payout call forwards all gas, not 2,300.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
