---
id: gatewaywallet-77777777-rotate-signer-before-migrating
format: 2
title: Circle Gateway batch and burn signers must be replaced before real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; the owner can register a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77777777dcc4d5a8b6e418fd04d8997ef11000ee'
  name: GatewayWallet
  project: circle
  code: verified
  code_url: https://etherscan.io/address/0xf7a6d9d7df917c072ac8987a820c58aa27a0e798#code
  proxy_of: '0xf7a6d9d7df917c072ac8987a820c58aa27a0e798'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2a6a86466f181721ec8ff946967b56f1aa4758c5'
value:
  usd: 56780896
  whose: users
  basis: held
activity: {}
impact: liveness
action: Register a new batch or burn signer and remove the old one before that signer's account moves to real code.
evidence_level: source
checks:
- id: batch-recover
  source: '0xf7a6d9d7df917c072ac8987a820c58aa27a0e798'
  file: src/modules/wallet/Batches.sol
  lines:
  - 165
  - 167
  has: if (!isBatchSigner(recoveredSigner)) { revert InvalidBatchSigner();
  says: submitBatch needs only a registered batch signer's ECDSA signature
  for:
  - evidence-1
  - what
- id: burn-recover
  source: '0xf7a6d9d7df917c072ac8987a820c58aa27a0e798'
  file: src/modules/wallet/Burns.sol
  lines:
  - 254
  - 256
  has: address recoveredSigner = ECDSA.recover(keccak256(calldataBytes).toEthSignedMessageHash(), signature); if
    (!isBurnSigner(recoveredSigner)) { revert InvalidBurnSigner();
  says: gatewayBurn needs a registered burn signer's ECDSA signature on the whole calldata
  for:
  - evidence-1
  - what
- id: batch-signer-1
  call: '0x77777777dcc4d5a8b6e418fd04d8997ef11000ee'
  fn: isBatchSigner(address)(bool)
  args:
  - '0x88637017175a63f5c684291166091e7a351bcff3'
  is: true
  says: 0x88637017… is a batch signer at the block
  for:
  - what
- id: batch-signer-1-code
  code: '0x88637017175a63f5c684291166091e7a351bcff3'
  is: empty
  says: '0x88637017… has no code: an ECDSA key'
  for:
  - notes
- id: burn-signer
  call: '0x77777777dcc4d5a8b6e418fd04d8997ef11000ee'
  fn: isBurnSigner(address)(bool)
  args:
  - '0xb72f2bb8ad7adb4e40e3acd8f34160b4991e7ade'
  is: true
  says: the address recovered in every gatewayBurn of the window is a registered burn signer
  for:
  - what
- id: burn-signer-eoa
  code: '0xb72f2bb8ad7adb4e40e3acd8f34160b4991e7ade'
  is: empty
  says: the burn signer is a key with no code
  for:
  - notes
- id: batch-add
  source: '0xf7a6d9d7df917c072ac8987a820c58aa27a0e798'
  file: src/modules/wallet/Batches.sol
  line: 92
  has: function addBatchSigner(address signer) public onlyOwner {
  says: the owner registers batch signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x77777777dcc4d5a8b6e418fd04d8997ef11000ee'
  fn: owner()(address)
  is: '0x2a6a86466f181721ec8ff946967b56f1aa4758c5'
  says: the owner that registers signers and upgrades
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x2a6a86466f181721ec8ff946967b56f1aa4758c5'
  is: empty
  says: the owner is a key with no code
  for:
  - notes
- id: owner-live
  nonce: '0x2a6a86466f181721ec8ff946967b56f1aa4758c5'
  min: 15
  says: the owner has sent transactions
  for:
  - justification
  - what
- id: withdraw
  source: '0xf7a6d9d7df917c072ac8987a820c58aa27a0e798'
  file: src/modules/wallet/Withdrawals.sol
  lines:
  - 104
  - 113
  has: IERC20(token).safeTransfer(msg.sender, balanceToWithdraw);
  says: a depositor withdraws its own balance by a direct call, without a signature
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x77777777dcc4d5a8b6e418fd04d8997ef11000ee'
  is: 56795280656610
  says: the wallet holds 56,795,280.66 USDC of depositors' balances
  for:
  - whose
- id: deposit
  source: '0xf7a6d9d7df917c072ac8987a820c58aa27a0e798'
  file: src/modules/wallet/Deposits.sol
  line: 61
  has: function deposit(address token, uint256 value)
  says: anyone deposits a supported token and is credited a balance
  for:
  - whose
- id: rmb
  source: '0xf7a6d9d7df917c072ac8987a820c58aa27a0e798'
  file: src/modules/wallet/Batches.sol
  has: function removeBatchSigner(address signer) public onlyOwner {
  says: the owner removes batch signers
  line: 104
  for:
  - action
  - what
- id: burn-add
  source: '0xf7a6d9d7df917c072ac8987a820c58aa27a0e798'
  file: src/modules/wallet/Burns.sol
  has: function addBurnSigner(address signer) public onlyOwner {
  says: the owner adds burn signers
  line: 214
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
- who: r-77777777, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Circle Gateway batch and burn signers must be replaced before real code. Circle''s Gateway wallet
    moves depositors'' balances on batches and burns signed with ECDSA by registered operator keys. A signer whose
    account moves to real code stops counting until the owner, a live key, registers a new one; depositors can still
    withdraw by direct call. Register a new batch or burn signer and remove the old one before that signer''s account
    moves to real code. INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

Circle's Gateway wallet moves depositors' balances on batches and burns signed with ECDSA by registered operator keys. A signer whose account moves to real code stops counting until the owner, a live key, registers a new one; depositors can still withdraw by direct call.

## Evidence

- [submitBatch](https://etherscan.io/address/0xf7a6d9d7df917c072ac8987a820c58aa27a0e798#code) and gatewayBurn need a registered signer's ECDSA signature.
- [addBatchSigner](https://etherscan.io/address/0xf7a6d9d7df917c072ac8987a820c58aa27a0e798#code) and addBurnSigner are owner-only.

## Reviewer notes

### Mechanism

submitBatch needs a registered batch signer's ECDSA signature (Batches.sol lines 165-167) and gatewayBurn a registered burn signer's (Burns.sol lines 254-256). The owner 0x2a6a8646, a live account without code, adds batch signers (line 92), removes them (line 104) and adds burn signers (line 214). Four batch signers and one burn signer are registered, all accounts without code. A depositor withdraws its own balance by direct call after a delay (Withdrawals.sol lines 104-113). The wallet holds about 56.8M USDC of depositors' balances.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: depositors' own burn-intent signatures: a separate path, where ERC-1271 is asked only of allowlisted signers (Burns.sol lines 344-345).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
