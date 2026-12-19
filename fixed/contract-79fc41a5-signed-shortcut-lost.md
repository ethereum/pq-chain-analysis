---
id: contract-79fc41a5-signed-shortcut-lost
format: 2
title: Owner key loses the signed withdrawal if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signer is also the owner, who can pay ETH out directly with TakeOutETH, so only the signed withdrawals
  are lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  code: bytecode
  code_url: https://etherscan.io/address/0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
value:
  usd: 10029
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pay out with TakeOutETH from the owner's account once it takes real code; setSigner is optional.
evidence_level: bytecode
checks:
- id: selw
  selector: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  fn: withdrawETH(uint256,string)
  says: the contract has withdrawETH(uint256,string)
  for:
  - what
- id: recover
  bytecode: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  has: 6020604051602081039080840390855afa1580156108ef573d6000803e3d6000fd5b5050506020604051
  says: the withdrawal path calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  has: 6001546001600160a01b03908116911614610503576040
  says: the recovered address must equal the value in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: claimed
  bytecode: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  has: 33600081815260026020526040902054831161045c57505050565b
  says: an amount must be above the caller's recorded claim (slot-2 mapping) before the signature is checked
  for:
  - what
- id: setsigner
  bytecode: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  has: 6001600160a01b031633146102bd5760405162461bcd60e51b81526004016102b49190610bc6565b60405180910390fd5b50600180546001600160a01b0319166001600160a01b0392909216919091179055565b
  says: setSigner(address) reverts unless the caller is the address in slot 0, then writes slot 1
  for:
  - notes
- id: owner
  call: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  fn: owner()(address)
  is: '0xB0c71e33690601d85F581b64B4f2E66854cc0937'
  says: the owner is 0xb0c7...0937
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  slot: '0x1'
  is: '0x000000000000000000000000b0c71e33690601d85f581b64b4f2e66854cc0937'
  says: the stored signer in slot 1 is the same account as the owner
  for:
  - justification
  - what
- id: signercode
  code: '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  is: '21503455000000000'
  says: the contract holds 0.0215 ETH
  for:
  - what
- id: tx
  tx: '0x724bb296d03743599d0c9623f64e30bf8dafe88b67c50cc82de34c743fdc20a0'
  to: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  ok: true
  says: a call to withdrawETH succeeded
  for:
  - evidence-2
  - what
- id: takeout-sel
  selector: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  fn: TakeOutETH(address,uint256)
  says: the contract has TakeOutETH(address,uint256), selector 0xb7e0c081
  for:
  - action
  - justification
  - what
- id: takeout-dispatch
  bytecode: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  has: 63b7e0c081146101a857
  says: selector 0xb7e0c081 is dispatched to the body at 0x01a8
  for:
  - action
- id: takeout-body
  bytecode: '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  has: 6001600160a01b031633146103bd5760405162461bcd60e51b81526004016102b49190610bc6565b506040516001600160a01b0383169082156108fc029083906000818181858888f193505050501580156103f4573d6000803e3d6000fd5b5050
  says: the body at 0x0374 reverts unless the caller is the address in slot 0 (owner), then sends the ETH amount
    to the given address with CALL
  for:
  - action
  - justification
  - what
- id: bal-24-7m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  is: '21503455000000000'
  at: 24700000
  says: same ETH balance at block 24.7M
  for:
  - what
- id: bal-18-6m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29'
  is: '21503455000000000'
  at: 18600000
  says: 'same ETH balance at block 18.6M, after the last recovery at 18,510,849: no ETH has moved in or out since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79fc41a5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: owner==signer and onlyOwner TakeOutETH(address,uint256) pays ETH directly, so PQ-19
    not PQ-17; justification/action must say the direct owner payout exists; card must state the contract is dormant
    (balance unchanged since block 18.6M, last recovery block 18,510,849) (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified reward contract: withdrawETH pays on an amount signed by one stored key that is also
    the owner (a plain account); the owner''s onlyOwner TakeOutETH(address,uint256) pays ETH out directly, so the
    act is not lost: PQ-19, not PQ-17 (patterns.md step 3), as the refuter showed. I changed the pattern, the title,
    the justification, the action and the What-happens text, and added the refuter''s TakeOutETH and balance checks
    (0.0215 ETH unchanged since block 18.6M, last recovery block 18,510,849). Candidate INFORMATIONAL PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks ok: withdrawETH recovers via ecrecover and must equal slot-1 signer; owner (same account, no code) has TakeOutETH owner-gated direct payout; tx succeeded"
  claims: "4eaf6a0b081e9fc71b03e91b66e17be11ce2f5c33e2d01871280942fe7d89e8c"
related: []
---

## What happens

withdrawETH pays out ETH to a caller who presents an amount signed by one stored key. That key is a plain account and also the owner, who can pay out directly with TakeOutETH. If it takes real code, signed withdrawals stop; a 7702 delegation works. Its 0.0215 ETH has not moved since block 18.6M.

## Evidence

- [Withdrawals](https://etherscan.io/address/0x79fc41a5a0fe5ab087425ec0c5961cff6ce71a29#code) are recovered with ecrecover and must equal the stored signer.
- [A signed withdrawal](https://etherscan.io/tx/0x724bb296d03743599d0c9623f64e30bf8dafe88b67c50cc82de34c743fdc20a0) succeeded in September 2023.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. withdrawETH(uint256,string), selector 0xcc113622, requires slot 1 (the signer) to be non-zero, requires the amount to be above the caller's recorded claim (mapping at slot 2), recovers the signature with a STATICCALL to precompile 1 that forwards all gas (GAS opcode), requires the recovered address to equal slot 1 (revert text 'reward: invalid signer'), records the amount and pays ETH with a call that forwards all gas. setSigner(address), 0x6c19e783, writes slot 1 and is restricted to the address in slot 0 (the owner, Ownable-style). At the block slot 0 and slot 1 hold the same account, 0xb0c71e33690601d85f581b64b4f2e66854cc0937, with no code and nonce 55. TakeOutETH(address,uint256), 0xb7e0c081, is an owner-only ETH exit with a 2,300-gas transfer. The contract looks idle: the dossier lists no call in the 90 days to the block, and its last 122 recoveries (all the same signer) were between blocks 18,154,226 and 18,510,849; no check shows that, so it is not in the card. The signed message is built from the caller, the amount and a constant; I did not decode the hash further. The owner can replace the signer, so rated as a notice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the only staticcall in the withdrawal path is the ecrecover precompile, and the signer has no code at the block.
- Ruled out: a direct owner call doing what the signature does: TakeOutETH exists, but the signed path serves other callers' own claims, not the signer's own act, so this is not a signed shortcut for the signer.
- Ruled out: an implementation or proxy: the code is its own, with no proxy slots (the tool reads none).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
