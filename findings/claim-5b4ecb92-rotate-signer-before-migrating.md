---
id: claim-5b4ecb92-rotate-signer-before-migrating
format: 2
title: ETHL reward claims stop if the Claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4#code
  copies: 2
  family: a3ba0b93a6a0776e5243ea65367e02a7
  upgradeable: 'no'
  admin: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point the contract at a new signer key with setSigner before the signer account 0xa32e…98Fc moves to real
  code.
evidence_level: source
checks:
- id: recover-monthly
  source: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  file: Claim.sol
  lines:
  - 3094
  - 3095
  has: require(recoveredAddress == signer, "Invalid signature");
  says: claimMonthlyReward recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-answer
  source: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  file: Claim.sol
  lines:
  - 3139
  - 3140
  has: address recoveredAddress = ECDSA.recover(messageHash, signature);
  says: claimAnswerReward recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - what
- id: zero-recovery
  source: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  file: Claim.sol
  lines:
  - 365
  - 367
  has: if (signer == address(0)) {
  says: a zero recovery is turned into an InvalidSignature error
  for:
  - justification
  - what
- id: zero-revert
  source: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  file: Claim.sol
  line: 390
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that error
  for:
  - what
- id: setsigner
  source: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  file: Claim.sol
  lines:
  - 3173
  - 3176
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  fn: owner()(address)
  is: '0xa32EDBfea3F4D8749e463Ab0EC70d635c28198Fc'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  fn: signer()(address)
  is: '0xa32EDBfea3F4D8749e463Ab0EC70d635c28198Fc'
  says: the stored signer is the owner's account
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  is: empty
  says: the owner and signer account has no code
  for:
  - evidence-2
  - justification
- id: token
  call: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  fn: token()(address)
  is: '0xE241Ce516f8aF542518Dbc235A203c69C317453A'
  says: the reward token, ETHL (Ethereum Library)
  for:
  - what
- id: ethl-balance
  call: '0xe241ce516f8af542518dbc235a203c69c317453a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  is: '0'
  says: the contract holds no ETHL
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: transfer-empty
  call: '0xe241ce516f8af542518dbc235a203c69c317453a'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  reverts_with: Insufficient unlocked balance
  says: a payout from the contract reverts at the block
  for:
  - what
- id: owner-funds
  call: '0xe241ce516f8af542518dbc235a203c69c317453a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  is: '9349999999999999999000'
  says: the owner holds ETHL it can send to the contract
  for:
  - what
- id: owner-send
  call: '0xe241ce516f8af542518dbc235a203c69c317453a'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4'
  - '1'
  from: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  is: 'true'
  says: the owner can send ETHL to the contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5b4ecb92, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Claim at 0x5b4ecb92 pays ETHL rewards when a claim is signed with ECDSA by one stored signer.
    It uses OpenZeppelin ECDSA.recover with no ERC-1271 path, and recover reverts when ecrecover returns zero. So
    if the signer''s account takes real code, every claim reverts; an EIP-7702 delegation keeps working. setSigner
    is onlyOwner. At block 26438999 owner() and signer() are both 0xa32e...98fc, an account with no code that holds
    9,349.999 ETHL. The contract holds 0 ETHL and 0 ETH, so it is dormant: a payout reverts with ''Insufficient
    unlocked balance''. The owner can fund it by its own action. Rating INFORMATIONAL, pattern PQ-17 (rotate the
    signer before migrating), impact liveness, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Claim.sol requires the stored ECDSA signer for both reward paths; pinned reads confirm the unfunded state and a live owner able to fund claims and rotate the signer."
  claims: "e030b1e576c745e4a3c838ef09abbbc6a11c5ee505d2f3301abdace18940beb7"
related: []
---

## What happens

Claim pays ETHL rewards to a user who presents a claim signed with ECDSA by one stored signer. If that signer's account takes real code, every claim reverts; an EIP-7702 delegation keeps working. It holds no ETHL and no ETH at the block, so claims fail until the owner funds it.

## Evidence

- [claimMonthlyReward and claimAnswerReward](https://etherscan.io/address/0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4#code) recover the signature with ECDSA and require it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x5b4ecb92789ec83ce64a17bd2870fb0db90633e4#code) lets the owner replace the signer; owner and signer are the same account with no code.

## Reviewer notes

### Mechanism

claimMonthlyReward (Claim.sol 3074-3116) and claimAnswerReward (3120-3151) require msg.sender == user, hash the claim fields with the eth_sign prefix, call ECDSA.recover and require the result to equal the stored signer (3094-3095, 3139-3140), then pay ETHL from the contract's balance with transfer or transferWithLock. OpenZeppelin ECDSA reverts with ECDSAInvalidSignature when ecrecover returns zero (365-367, 390), so a signer whose account takes real code makes every claim revert. setSigner (3173-3177) is onlyOwner. At block 26,438,999 owner() and signer() are both 0xa32edbfea3f4d8749e463ab0ec70d635c28198fc, an account with no code; it holds 9,349.999 ETHL and can transfer ETHL to the contract. The contract holds 0 ETHL and 0 ETH; a transfer of 1 wei of ETHL from it reverts with 'Insufficient unlocked balance'.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the claim functions call ECDSA.recover only (3094, 3139).
- Ruled out: a direct path without a signature: the user cannot claim without the signer's signature; the owner can only withdraw to itself (recoverTokens, recoverAllTokens), not pay users.
- Ruled out: closed for good: the owner is a live account with no code that holds ETHL and can fund the contract and keep signing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
