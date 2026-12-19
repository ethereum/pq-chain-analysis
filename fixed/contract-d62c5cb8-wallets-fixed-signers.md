---
id: contract-d62c5cb8-wallets-fixed-signers
format: 2
title: Empty wallet locks only if all three fixed signers take real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code still approves by calling; payouts stop only once all three signers have
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  code: bytecode
  code_url: https://etherscan.io/address/0xd62c5cb8c2a474379ce38687cf15ec16436f94e6#code
  copies: 4
  family: f7fe07a44b298a1801726b6a6502271b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Before all three signers take real code, move anything this wallet receives to a wallet with changeable
  signers.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  has: 606060405260043610610099576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101335780632079fb9a146101e95780632da034091461024c57806339125215146102a45780637df73e271461037e578063a0b7967b146103cf578063a68a76cc146103f8578063abe3219c1461044d578063fc0f392d1461047a57
  says: the dispatcher lists the wallet's nine functions; none sets signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  has: 601b810190505b600186828585604051600081526020016040526040518085
  says: the code recovers an address with the ecrecover precompile (address 1) after adjusting v by 27
  for:
  - evidence-1
  - justification
  - what
- id: gateno
  call: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a signer-only function reverts for a non-signer caller
  data: '0xfc0f392d'
  for:
  - what
- id: gateyes
  call: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  from: '0x82dab27ef586c98f6ba6ad4f23ba4d7bb18986d1'
  is: 0x
  says: the same function passes for stored signer 0, by its address alone
  data: '0xfc0f392d'
  for:
  - justification
  - what
- id: no1271a
  selector: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: seq
  call: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  fn: getNextSequenceId()(uint256)
  is: '1'
  says: no signed payout has ever used a sequence id
  for:
  - what
- id: safemode
  call: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-2
  - what
- id: s3
  call: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - what
- id: s0
  call: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x82dab27ef586c98f6ba6ad4f23ba4d7bb18986d1'
  says: stored signer 0 at the block
  for:
  - action
- id: c0
  code: '0x82dab27ef586c98f6ba6ad4f23ba4d7bb18986d1'
  is: empty
  says: signer 0 has no code
  for:
  - action
  - evidence-2
- id: n0
  nonce: '0x82dab27ef586c98f6ba6ad4f23ba4d7bb18986d1'
  is: 135
  says: signer 0 has sent 135 transactions
  for:
  - notes
- id: s1
  call: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xa78ad9298efed4dca0edd2c954ecb537e562b4d8'
  says: stored signer 1 at the block
  for:
  - action
- id: c1
  code: '0xa78ad9298efed4dca0edd2c954ecb537e562b4d8'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-2
- id: n1
  nonce: '0xa78ad9298efed4dca0edd2c954ecb537e562b4d8'
  is: 3
  says: signer 1 has sent 3 transactions
  for:
  - notes
- id: s2
  call: '0xd62c5cb8c2a474379ce38687cf15ec16436f94e6'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xd675f62eefd415cd3ee9e48df8dfe8a81c3d2225'
  says: stored signer 2 at the block
  for:
  - action
- id: c2
  code: '0xd675f62eefd415cd3ee9e48df8dfe8a81c3d2225'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-2
- id: n2
  nonce: '0xd675f62eefd415cd3ee9e48df8dfe8a81c3d2225'
  is: 7
  says: signer 2 has sent 7 transactions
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
- who: r-d62c5cb8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo WalletSimple-style wallet: three signers fixed with no setter; a payout needs
    one signer to call and another''s ECDSA signature, so it locks only once all three signers'' accounts take real
    code. Re-rated from HIGH to INFORMATIONAL PQ-17; holds no ETH, never paid out. Stays a candidate (unverified
    code). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Dispatcher shows no signer setter, ecrecover with no ERC-1271, signer-only call gate passes by address; three code-free signers, zero ETH, sequence id 1 all read on node."
  claims: "e00fca9a516872858ac7b35ed98588f7018c6f8873d46e1e3ccedf5ea5752cb3"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three fixed signers lose, and one of them sends the transaction: the payout functions require the caller to be a signer (CALLER into the signer check, disassembly 0x06a0/0x0769 -> 0x0a5d; checks gateno/gateyes) and recover a different signer, whose wallet the sending signer calls first so it vouches; the payout CALL forwards all gas to any address (0x08f3 GAS CALL), so nothing else locks."
related: []
---

## What happens

This wallet pays out when one of three fixed signers calls it and a second signer's ECDSA signature is recovered. A signer whose account takes real code can still call, but its signature fails; an EIP-7702 delegation still works. It holds no ETH and has never made a signed payout.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xd62c5cb8c2a474379ce38687cf15ec16436f94e6#code) recovers a co-signer with ecrecover and has no function that changes its three signers.
- [The wallet](https://etherscan.io/address/0xd62c5cb8c2a474379ce38687cf15ec16436f94e6) holds no ETH; its three signers hold no code at the block.

## Reviewer notes

### Mechanism

Unverified code in the BitGo WalletSimple layout, read from the disassembly and checked by calls. The dispatcher lists nine functions (sendMultiSig, sendMultiSigToken, signers, flushForwarderTokens, isSigner, getNextSequenceId, createForwarder, safeMode, activateSafeMode); none writes the signers array (three entries, slot 0). Signer-only functions check msg.sender against the stored signers: activateSafeMode reverts from a non-signer and passes from stored signer 0. The payout routines rebuild a hash over ETHER/ERC20, recover an address from a 65-byte signature with the ecrecover precompile, forwarding all gas, and require it to be a stored signer. Under EIP-8151 a signer whose account has real code recovers to nothing, so it can only be the caller; once all three have real code no payout passes.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a way to replace signers or upgrade: the dispatcher has no setter, and the facts show no proxy, no delegatecall and no admin.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: breaks by itself: the recovery forwards all gas (GAS before CALL); no real transaction exists to replay (no sequence id used, no calls in 90 days).
- Ruled out: signers already with code: all three stored signers are empty accounts at the block; safe mode is off.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
