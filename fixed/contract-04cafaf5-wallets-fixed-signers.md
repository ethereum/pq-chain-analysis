---
id: contract-04cafaf5-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  code: decompiled
  code_url: code/0x0b161f5283b58fb0132cdd6ecd3754aa57ed683a51e31d52dfcc4c1264c1aabc.sol
  copies: 2
  family: 999a1c55a1e8f693bdfcaaf3b1fe4311
  upgradeable: 'no'
value:
  usd: 200
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves to real code, have two owners sign a transfer of the USDT to a wallet whose
  owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  has: 6080604052600436106100595760003560e01c80631398a5f6146100a4578063736a2684146100e6578063a0e67e2b14610106578063c6a2a9f114610128578063d74f8edd1461013d578063ef6ddaaf1461015257600080fd5b
  says: the dispatcher lists six functions, including the spend functions 0x736a2684 and 0xef6ddaaf
  for:
  - what
- id: ecrec
  bytecode: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  has: 6020604051602081039080840390855afa1580
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: reqc
  bytecode: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  has: 00000000000000000000000000000000000000000000000000000000000000028610156107d457600080fd5b
  says: fewer than two signatures revert (the threshold 2 is a constant in the code)
  for:
  - evidence-1
  - what
- id: isown
  bytecode: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  has: 6001600160a01b031682528101919091526040016000205460ff16610a5057506000
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  has: 6001600160a01b031603610ab0575060
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: owners
  call: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  fn: getOwners()(address[])
  is:
  - '0x3aadd944ba3def7af739137e7a3a9f311e183a5f'
  - '0x91489c6a5440c6324c2e0390e394361784ad064c'
  - '0xc732c9cba6bcce190d4c068a98f17bd0159910b6'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x3aadd944ba3def7af739137e7a3a9f311e183a5f'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x91489c6a5440c6324c2e0390e394361784ad064c'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0xc732c9cba6bcce190d4c068a98f17bd0159910b6'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
- id: payout
  tx: '0xfc5ed15073055ed055d3e0d79dd91b04fd6ccd5283bbbb02ae777a930508fec2'
  to: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  ok: true
  says: a signed spend on this wallet succeeded
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  is: 200000000
  says: the wallet holds 200 USDT
  for:
  - what
- id: no1271a
  bytecode: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x04cafaf5e1c318f1f229deea3ed5039a87f1a209'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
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
- who: r-04cafaf5, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Two-of-three wallet (200 USDT): owners fixed at deployment (the code writes storage only to count
    spends), a spend needs two owners'' ECDSA signatures, no ERC-1271; it locks once two owners'' accounts take
    real code. Re-rated HIGH to INFORMATIONAL, PQ-17, funds-locked. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed owners lose; anyone, so a migrated owner itself, sends the spend 0x736a2684 (code/0x0b161f5283b58fb0132cdd6ecd3754aa57ed683a51e31d52dfcc4c1264c1aabc.sol:28; CALLER only hashed, disassembly 0x259) and each migrated owner's wallet vouches for its signature first (card checks ecrec, isown, distinct); ETH leaves by a GAS CALL to the signed destination (0x2ea), tokens by a GAS CALL (0x3b3), no stipend."
related: []
---

## What happens

This wallet spends ETH or tokens only on ECDSA signatures of two of its three owners, fixed in its code; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, its 200 USDT is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x04cafaf5e1c318f1f229deea3ed5039a87f1a209#code) recovers each signature with ecrecover and requires at least two distinct stored owners.
- [A signed spend](https://etherscan.io/tx/0xfc5ed15073055ed055d3e0d79dd91b04fd6ccd5283bbbb02ae777a930508fec2) on this wallet succeeded.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code ('FintochInvestmentAgent' revert strings), read from the disassembly. The spend functions 0x736a2684 (ETH) and 0xef6ddaaf (ERC-20) check a deadline against the block time, then call a validation routine with msg.sender hashed into the message. It requires the signature count to be at least the constant 2 and at most the owner count, recovers each signature with the precompile (all remaining gas) over an eth_sign-prefixed hash, and requires every recovered address to be flagged as an owner and all to be distinct. msg.sender is part of the hash only; it never counts as an owner. getOwners returns three owners; the runtime has no SSTORE opcode at all, so owners and threshold are fixed, and there is no delegatecall. The wallet locks once two of its three owners have real code, since one remaining owner cannot reach the threshold of two.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the caller is only hashed into the signed message, never counted as a signer.
- Ruled out: a way to replace owners or the threshold: the runtime contains no SSTORE opcode and no delegatecall (disassembly).
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: the other address running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
