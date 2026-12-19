---
id: contract-fe386a96-rotate-signer-before-migrating
format: 2
title: NFT lending admin must hand over its signing key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the admin key moves to real code; the owner, a live key, can then set a new admin.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  code: bytecode
  code_url: https://etherscan.io/address/0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b7b05f27419a8add8094b68038179a3218ef598'
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new admin with setAdmin before the admin key's account moves to real code.
evidence_level: bytecode
checks:
- id: admin
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  fn: admin()(address)
  is: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  says: the stored admin key is 0x738c…7229
  for:
  - justification
  - what
- id: slot1
  storage: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  slot: '0x1'
  is: '0x000000000000000000000000738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  says: the admin key sits in storage slot 1
  for:
  - what
- id: admincode
  code: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  is: empty
  says: the admin key's account has no code
  for:
  - justification
  - what
- id: adminnonce
  nonce: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  min: 44
  says: the admin key has sent transactions
  for:
  - what
- id: owner
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  fn: owner()(address)
  is: '0x9b7b05f27419a8add8094b68038179a3218ef598'
  says: the owner is 0x9b7b…f598
  for:
  - action
  - what
- id: ownercode
  code: '0x9b7b05f27419a8add8094b68038179a3218ef598'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: salebad
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  data: '0x7e109c750000000000000000000000000000000000000000000000000000000000000000222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: Bad call
  says: saleLoanOnMarket refuses a signature that does not recover the admin
  for:
  - evidence-2
  - justification
  - what
- id: badguy
  bytecode: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  has: '42616420475559'
  says: the code holds the revert text "Bad GUY" of createLoan's admin signature check
  for:
  - evidence-1
  - what
- id: nft
  bytecode: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  has: 636352211e
  says: the code calls ownerOf on an NFT collection
  for:
  - what
- id: setowner
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  data: '0x704b6c02000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x9b7b05f27419a8add8094b68038179a3218ef598'
  is: 0x
  says: the owner can call setAdmin to install a new admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setother
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  data: '0x704b6c02000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1234567890123456789012345678901234567890'
  reverts_with: Not Owner
  says: another address cannot call setAdmin
  for:
  - action
  - evidence-2
- id: withdraw3
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  data: '0xb88d09f6000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000085f739e930c00'
  from: '0xee5f763b6480eacd4a4dbc6f551b7734d08de93f'
  is: 0x
  says: lender 3 withdraws its balance with a direct call, no signature
  for:
  - what
- id: withdraw1
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  data: '0xb88d09f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000e35fa931a0000'
  from: '0xffffe388e1e4cfaab94f0b883d28b8a424cb45a1'
  is: 0x
  says: lender 1 withdraws its balance with a direct call, no signature
  for:
  - what
- id: lender1
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  fn: registeredLenders(address)(uint256)
  args:
  - '0xffffe388e1e4cfaab94f0b883d28b8a424cb45a1'
  is: '2'
  says: 0xffff…45a1 is a registered lender
  for:
  - whose
- id: lender3
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  fn: registeredLenders(address)(uint256)
  args:
  - '0xee5f763b6480eacd4a4dbc6f551b7734d08de93f'
  is: '4'
  says: 0xee5f…e93f is a registered lender
  for:
  - whose
- id: fund
  call: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  fn: loanableFund()(uint256)
  is: '6356750000000000'
  says: the lenders' loanable pool is 0.00635675 ETH
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  is: '6356750000000000'
  says: the contract's ETH equals the lenders' pool
  for:
  - whose
- id: tx
  tx: '0xe001266ea4d12e24db0344b51ac65512e23942ea2fcae71ec4020d68b429cd1b'
  to: '0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4'
  ok: true
  says: a createLoan call succeeded in 2022
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe386a96, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT lending contract, read from a decompile and calls: createLoan and saleLoanOnMarket
    accept only a signature that recovers (all gas) to the stored admin key, a codeless account; no ERC-1271. The
    live owner (569 txs) replaces it with setAdmin, which reverts Not Owner for others. The new-loan path is open
    (pool funded, collections registered). It breaks only if the admin''s holder moves that account to real code:
    migration notice, LOW to INFORMATIONAL, same pattern. whose users: the 0.00636 ETH equals two lenders'' pool
    balances, withdrawable directly. Refuter agreed; no corrections. Candidate: bytecode evidence.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: saleLoanOnMarket reverts 'Bad call' when the signature does not recover the slot-1 admin (salebad); owner-only setAdmin succeeds from the codeless owner and is refused for others"
  claims: "ad0d4b784c20eab6014e513c79b9e3b35eed02594c8f8b90cf57eb7d37c22dfc"
related: []
---

## What happens

This NFT lending contract opens or resells a loan only on a signature by its stored admin key; lenders withdraw their funds without one. The path is open at the block: the admin key has no code. If it moves to real code, new loans stop until the owner sets a new admin.

## Evidence

- A [loan opened in 2022](https://etherscan.io/tx/0xe001266ea4d12e24db0344b51ac65512e23942ea2fcae71ec4020d68b429cd1b) passed the contract's admin signature check.
- The [code](https://etherscan.io/address/0xfe386a9645f7d50c78bb0a8d609de3afae4f75d4#code) rejects a signature not by the admin with "Bad call", and only its owner can call setAdmin.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation and calls. createLoan (0x584f5116) and saleLoanOnMarket (0x7e109c75) each mark the given hash used, rebuild a message, call ecrecover and require the result to equal admin (slot 1), reverting "Bad GUY" and "Bad call". setAdmin (0x704b6c02) is owner-only ("Not Owner") and refuses the zero address. withdrawFund (0xb88d09f6) pays a lender from its own balance on msg.sender alone. The ETH held (0.00636 ETH) equals loanableFund and the available balances of lenders 1 and 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the admin: the decompilation shows only a plain ecrecover compared with slot 1 in the two functions, and the scanner counts two recoveries.
- Ruled out: a proxy: the tool reads no proxy and the dossier lists no copies or dependents.
- Ruled out: lenders' funds locked by the signature: withdrawFund succeeds for lenders 1 and 3 from their own addresses without a signature.
- Ruled out: a dead admin or owner: both are accounts with no code and nonces 44 and 569.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
