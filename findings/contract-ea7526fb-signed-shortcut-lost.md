---
id: contract-ea7526fb-signed-shortcut-lost
format: 2
title: Aqualume Draft holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  code: bytecode
  code_url: https://etherscan.io/address/0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f#code
  copies: 2
  family: bed503055d7e64f218840c72346e0a6f
  upgradeable: 'no'
  admin: '0xaf45d1368e222bafb7b6434afcb8533719357786'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a holder account moves to real code, switch its gasless permit flows to a direct approve call from
  that account.
evidence_level: bytecode
checks:
- id: permitsel
  selector: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token exposes permit
  for:
  - action
  - what
- id: ecdsa
  bytecode: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  has: 5f808052849160809060015afa
  says: permit staticcalls the ecrecover precompile at address 1
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  has: 5f51168181159182156103c6575b50506103b657
  says: a zero recovered address, or one that differs from the holder, jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  bytecode: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  has: 5b141590508189610379
  says: the recovered address is compared with the holder argument
  for:
  - what
- id: no1271
  bytecode: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: no1271legacy
  bytecode: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  has: 20c13b0b
  absent: true
  says: the code never calls the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: deadline
  bytecode: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  has: 8142116103b6
  says: permit reverts when the deadline has passed; no other flag is read before the recovery
  for:
  - what
- id: approve
  bytecode: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  has: 6024359033610ba5
  says: approve calls the internal approve routine with msg.sender as owner, without a signature
  for:
  - action
  - justification
  - what
- id: nonce0
  call: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  fn: nonces(address)(uint256)
  args:
  - '0xaf45d1368e222bafb7b6434afcb8533719357786'
  is: '0'
  says: the deployer has never used permit
  for:
  - what
- id: supply
  call: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the supply is 100,000,000 AQL
  for:
  - evidence-2
- id: deployerbal
  call: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf45d1368e222bafb7b6434afcb8533719357786'
  is: '100000000000000000000000000'
  says: the deployer holds the whole supply
  for:
  - evidence-2
- id: selfbal
  call: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  is: '0'
  says: the token contract holds none of its own token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: deploy
  tx: '0xc73014384d102e177e1f30e83929b4b1fd78e5c1afb7048cc646f6497e1e080d'
  ok: true
  says: the deployment transaction succeeded
  for:
  - evidence-2
- id: owner
  call: '0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f'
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
  bytecode: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  has: 5f51168181159182156103c6575b50506103b657
  says: the copy carries the same recovery-and-match sequence as this token
  for:
  - notes
- id: copyapprove
  bytecode: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  has: 6024359033610ba5
  says: the copy carries the same unsigned approve routine at the same offset
  for:
  - notes
- id: copytransfers
  logs: '0x25f35f156381ec8b1359d68cc35e194be66fdad1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26150159
  to: 26150768
  count: 3
  says: the copy emitted three Transfer events in the 90 days to the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea7526fb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Aqualume Draft token, judged from bytecode: permit accepts only an ECDSA signature matched
    to the holder, no ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL
    PQ-19 candidate; live (only deadline and nonce guard it). Not set aside: a copy of its code moved tokens in
    the 90 days. Refuter agreed; after verification an unchecked sentence was dropped and checks for the copy were
    added.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0x1bb-0x39f) checks only v, deadline (TIMESTAMP GT), ecrecover==holder, nonce, then 0xba5; approve calls 0xba5 with CALLER; no 1271; live; deploy log mints to deployer"
  claims: "a1b98e5f766fb9b0e627d92e4ea9b3194d75d31172781e7801afc7c1c5ff8cfa"
related: []
---

## What happens

This token lets a holder approve a spender by a signed permit, recovered with ECDSA and matched to the holder; it never asks an account with code. The path is live: only a deadline and a nonce guard it. A holder whose account takes real code loses permit but can still call approve.

## Evidence

- [Bytecode](https://etherscan.io/address/0xea7526fb06661a6d8bc9db5f1fbf9f5847f3fc3f#code): permit recovers the signer with ECDSA, requires it to equal the holder, and never asks an account with code.
- [Deployment](https://etherscan.io/tx/0xc73014384d102e177e1f30e83929b4b1fd78e5c1afb7048cc646f6497e1e080d) mints the supply to the deployer, which still holds all of it.

## Reviewer notes

### Mechanism

Unverified runtime code (5,483 bytes). permit (0xd505accf) reverts with error 0x3257b4f3 when block.timestamp > deadline, builds the EIP-712 digest from name, version "1", chainid and this address, and the holder's nonce (slot 5 mapping), staticcalls the ecrecover precompile (address 1), and reverts with the same error when the result is zero or differs from the holder argument. It then increments the nonce and calls the internal approve routine at 0x0ba5. approve (0x095ea7b3) calls the same routine with msg.sender as owner, without any signature. No ERC-1271 selector (0x1626ba7e or legacy 0x20c13b0b) appears in the code. The owner (immutable, the deployer) has no function that changes permit; there is no pause or flag on the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a closed path: permit has no pause, phase or flag; only the caller's deadline and the nonce, which is 0 for the deployer.
- Ruled out: a rated issue: the recovery forwards gas computed by the compiler (no 3,000 constant before the staticcall), and no replay is listed for this code family.
- Ruled out: setting the row aside as unused: another address, 0x25f35f156381ec8b1359d68cc35e194be66fdad1, runs the same code and emitted three Transfer events in the 90 days to the block, so the code family is in use; that copy is a row of its own.

### Questions

- No verified source exists at Etherscan, Sourcify or Blockscout; the reading is from bytecode and needs a second check.
- Holdings: Etherscan's token lists for this address (tokentx, tokennfttx, token1155tx up to the block) are empty, but that is a lead only; no project or team is named on chain beyond the deployer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
