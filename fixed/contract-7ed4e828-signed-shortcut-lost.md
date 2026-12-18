---
id: contract-7ed4e828-signed-shortcut-lost
format: 2
title: Test wrapped-ether holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder with real code; approve from the account still sets the
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  code: bytecode
  code_url: https://etherscan.io/address/0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set allowances with approve from the holder's own account instead of permit once that account takes real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  fn: name()(string)
  is: DAOfi Test ERC20
  says: the token names itself DAOfi Test ERC20
  for:
  - what
- id: symbol
  call: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  fn: symbol()(string)
  is: WETHtest
  says: its symbol is WETHtest
  for:
  - what
- id: deposit-sel
  selector: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  fn: deposit()
  says: it wraps ETH through deposit
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  is: 1100000000
  says: the token holds 1.1 gwei of ETH
  for:
  - notes
- id: supply
  call: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  fn: totalSupply()(uint256)
  is: 1100000000
  says: totalSupply is 1.1 gwei
  for:
  - notes
- id: permit-sel
  selector: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: approve-sel
  selector: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  has: 6020604051602081039080840390855afa
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: cmp
  bytecode: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  has: 8b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-str
  bytecode: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  has: 574554483a3a7065726d69743a20696e76616c6964207065726d6974
  says: 'the code holds the revert reason WETH::permit: invalid permit'
  for:
  - evidence-1
  - what
- id: deadline
  bytecode: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  has: 8342111561310c
  says: permit first checks the deadline against the block time
  for:
  - what
- id: nonce-inc
  bytecode: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  has: 600160008f73ffffffffffffffffffffffffffffffffffffffff
  says: permit reads the owner's nonce from mapping slot 1
  for:
  - what
- id: no1271-sel
  selector: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: no final ERC-1271 call
  for:
  - evidence-1
  - what
- id: no1271-bytes
  bytecode: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector bytes are absent
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector bytes are absent
  for:
  - what
- id: permit-ok
  call: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b80253382f5d0cf2a014ef7f3e5fe52cc5c4a641f434e9836c8fe6cb6868b95e978327ae98a7945cd8cbe75b6ec039627a3892b64a23756d55cf37e22e30ff2ce'
  is: 0x
  says: 'a permit signed by the owner''s key (test key 1) for 1000 passes at the block: the path is open'
  for:
  - justification
  - what
- id: permit-bad
  call: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e9ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b80253382f5d0cf2a014ef7f3e5fe52cc5c4a641f434e9836c8fe6cb6868b95e978327ae98a7945cd8cbe75b6ec039627a3892b64a23756d55cf37e22e30ff2ce'
  reverts_with: 'WETH::permit: invalid permit'
  says: the same signature for another value recovers another address and is refused
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: the holder sets the same allowance by calling approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ed4e828, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified DAOfi test wrapped-ether token (WETHtest): permit accepts only ECDSA, no ERC-1271; a holder
    whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live. Refuter agreed;
    no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok passes and permit-bad reverts with the invalid-permit reason, no 1271 selector is in the code, and approve-ok sets the same allowance directly; the card says the path is live"
  claims: "2e472c0ad3500a8dad0f3b3836ad99f122f6fa7bd402f0e0d5568b69dd02d20c"
related: []
---

## What happens

This test wrapped-ether token grants an allowance by ECDSA permit only if the recovered address is the owner, with no ERC-1271 path. Only the holder's deadline and nonce guard it: it is live. A holder whose account takes real code loses permit, keeps approve; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb#code) reverts with "WETH::permit: invalid permit" unless the recovered address is the owner; the code has no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x7ed4e8280a93e5c25bdfcb8b494ae9b2bac310cb#code) sets the same allowance by a direct call from the holder's account.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) first requires the deadline to be at or after the block time, builds the EIP-712 digest with the owner's nonce from slot 1 (incremented on use), and calls the ecrecover precompile with all remaining gas. It then requires the recovered address to be non-zero and equal to the owner argument, else reverts with WETH::permit: invalid permit, and writes the allowance. No ERC-1271 selector appears in the code. A permit signed by a test key for itself passes at the block, and the same signature with a changed value reverts with that reason. approve (0x095ea7b3) sets the allowance for the caller with no signature. The token's name() is DAOfi Test ERC20 and symbol() WETHtest; it holds 1.1 gwei of ETH, which equals totalSupply().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: a pause or a cap on permit: a permit for a fresh key passes at the block.

### Questions

- Which team runs this token: the on-chain name says DAOfi, but no verified source or team record names the project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
