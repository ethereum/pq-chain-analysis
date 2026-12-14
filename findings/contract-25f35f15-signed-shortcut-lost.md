---
id: contract-25f35f15-signed-shortcut-lost
format: 2
title: Aqualume holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  code: bytecode
  code_url: https://etherscan.io/address/0x25f35f156381ec8b1359d68cc35e194be66fdad1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf45d1368e222bafb7b6434afcb8533719357786'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a holder account moves to real code, switch its gasless permit flows to a direct approve call from
  that account.
evidence_level: bytecode
checks:
- id: permitsel
  selector: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token exposes permit
  for:
  - action
  - what
- id: symbol
  call: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  fn: symbol()(string)
  is: AQL
  says: the token's symbol is AQL
  for:
  - what
- id: ecdsa
  bytecode: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  has: 5f808052849160809060015afa
  says: permit staticcalls the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  has: 5f51168181159182156103c6575b50506103b657
  says: a zero recovered address, or one that differs from the holder, jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  bytecode: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  has: 5b141590508189610379
  says: the recovered address is compared with the holder argument
  for:
  - what
- id: no1271
  bytecode: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: no1271legacy
  bytecode: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  has: 20c13b0b
  absent: true
  says: the code never calls the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: deadline
  bytecode: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  has: 8142116103b6
  says: permit reverts when the deadline has passed; no other flag is read before the recovery
  for:
  - what
- id: approve
  bytecode: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  has: 6024359033610ba5
  says: approve calls the internal approve routine with msg.sender as owner, without a signature
  for:
  - action
  - justification
  - what
- id: nonce0
  call: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  fn: nonces(address)(uint256)
  args:
  - '0xaf45d1368e222bafb7b6434afcb8533719357786'
  is: '0'
  says: the deployer has never used permit
  for:
  - what
- id: supply
  call: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the supply is 100,000,000 AQL
  for:
  - evidence-2
- id: deploy
  tx: '0x68ba8ba7146c80c6a868dadcead81791d3813ad4604e4e5e39bf7dd0470ee57a'
  ok: true
  says: the deployment transaction succeeded
  for:
  - evidence-2
- id: mint
  logs: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000af45d1368e222bafb7b6434afcb8533719357786'
  from: 26150159
  to: 26150159
  count: 1
  has: 52b7d2dcc80cd2e4000000
  says: the deployment block mints 100,000,000 AQL from zero to the deployer
  for:
  - evidence-2
- id: transfers
  logs: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26150159
  to: 26150768
  count: 3
  says: the token emitted three Transfer events after its deployment
  for:
  - notes
- id: deployerbal
  call: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf45d1368e222bafb7b6434afcb8533719357786'
  is: '99999999999999999999999999'
  says: the deployer holds the supply less 1 wei
  for:
  - notes
- id: poolbal
  call: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '1'
  says: the Uniswap v4 PoolManager holds 1 wei of AQL
  for:
  - notes
- id: selfbal
  call: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  is: '0'
  says: the token contract holds none of its own token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: owner
  call: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  fn: owner()(address)
  is: '0xaF45d1368e222bafB7B6434AFCB8533719357786'
  says: the owner is the deployer
  for:
  - notes
- id: ownercode
  code: '0xaf45d1368e222bafb7b6434afcb8533719357786'
  is: empty
  says: the deployer is an account without code at the block
  for:
  - notes
- id: copymatch
  bytecode: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  has: 5f51168181159182156103c6575b50506103b657
  says: the reviewed copy carries the same recovery-and-match sequence
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-25f35f15, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Aqualume (AQL) token, a copy of 0xea7526fb''s code, judged from bytecode: permit accepts
    only an ECDSA signature matched to the holder, no ERC-1271; a holder whose account takes real code loses permit
    and keeps approve. INFORMATIONAL PQ-19 candidate; live (only deadline and nonce guard it). Refuter agreed; an
    unchecked sentence on transfers was dropped before refuting.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) reads only the deadline and slot-5 nonce, ecrecovers and matches the owner with no 1271 path; approve stays: disassembly at block and all checks pass"
  claims: "1efedd88a8d791ab30187f89c91ad50a83c014a2b76c9d6eafe4fef577146ec5"
related: []
---

## What happens

This AQL token lets a holder approve a spender by a signed permit, recovered with ECDSA and matched to the holder; it never asks an account with code. The path is live: only a deadline and the holder's nonce guard it. A holder whose account takes real code loses permit but can still call approve.

## Evidence

- [Bytecode](https://etherscan.io/address/0x25f35f156381ec8b1359d68cc35e194be66fdad1#code): permit recovers the signer with ECDSA, requires it to equal the holder, and never asks an account with code.
- [Deployment](https://etherscan.io/tx/0x68ba8ba7146c80c6a868dadcead81791d3813ad4604e4e5e39bf7dd0470ee57a) mints the 100,000,000 AQL supply to the deployer.

## Reviewer notes

### Mechanism

Unverified runtime code (5,483 bytes), read from its disassembly. permit (0xd505accf) reverts with error 0x3257b4f3 when block.timestamp > deadline, builds the EIP-712 digest from the name, version, chainid and this address and the holder's nonce (slot 5 mapping), staticcalls the ecrecover precompile (address 1) with all remaining gas, and reverts with the same error when the result is zero or differs from the holder argument. It then increments the nonce and calls the internal approve routine at 0x0ba5. approve (0x095ea7b3) calls the same routine with msg.sender as owner, without a signature. No ERC-1271 selector (0x1626ba7e or legacy 0x20c13b0b) appears in the code. The owner is a constant in the code (the deployer).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a closed path: permit reads no pause, phase or flag; only the caller's deadline and the nonce, which is 0 for the deployer.
- Ruled out: a rated issue: the recovery forwards all remaining gas (GAS before STATICCALL, no 3,000 constant), and the dossier lists no replay for this code.
- Ruled out: a different code: the same recovery-and-match and approve byte sequences as the reviewed copy 0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f appear here at the same offsets; that copy is its own card.
- Ruled out: not in use: this address emitted three Transfer events in blocks 26,150,159 to 26,150,768 (a mint to the deployer, a transfer to the Uniswap v4 PoolManager and one back), and the PoolManager holds 1 wei of AQL at the block.

### Questions

- No verified source exists for this address; the reading is from bytecode and needs a second check.
- Holdings: Etherscan's tokentx, tokennfttx and token1155tx lists for this address up to the block are empty, a lead only; no project or team is named on chain beyond the deployer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
