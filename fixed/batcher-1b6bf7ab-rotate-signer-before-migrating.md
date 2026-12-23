---
id: batcher-1b6bf7ab-rotate-signer-before-migrating
format: 2
title: Batcher deposits stop if its authority account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authority account moves to real code; governance can name a new one first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  name: Batcher
  project: brahma
  code: verified
  code_url: https://etherscan.io/address/0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2760
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the deposit authority with setAuthority before that account moves to real code.
evidence_level: source
checks:
- id: deposit
  source: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  file: contracts/Batcher/Batcher.sol
  line: 74
  has: validDeposit(recipient, signature);
  says: depositFunds first checks the deposit signature
  for:
  - what
- id: gate
  source: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 312
  - 320
  has: verificationAuthority
  says: while checkValidDepositSignature is true, the signature must come from verificationAuthority
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  file: contracts/Batcher/EIP712.sol
  line: 39
  has: address signer = ECDSA.recover(hash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  file: contracts/Batcher/EIP712.sol
  line: 40
  has: 'require(signer == authority, "ECDSA: Invalid authority");'
  says: the recovered address must equal the authority, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 332
  - 338
  has: verificationAuthority = authority;
  says: setAuthority replaces the authority after onlyGovernance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlygov
  source: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  file: contracts/Batcher/Batcher.sol
  line: 387
  has: require(governance() == msg.sender, "ONLY_GOV");
  says: only the vault's governance passes onlyGovernance
  for:
  - action
  - evidence-2
  - what
- id: 'on'
  call: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  fn: checkValidDepositSignature()(bool)
  is: true
  says: the deposit signature check is on
  for:
  - what
- id: auth
  call: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  fn: verificationAuthority()(address)
  is: '0xae75b29ade678372d77a8b41225654138a7e6ff1'
  says: the authority whose signature deposits need
  for:
  - what
- id: authcode
  code: '0xae75b29ade678372d77a8b41225654138a7e6ff1'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the authority holds an EIP-7702 delegation, not real code
  for:
  - what
- id: gov
  call: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  fn: governance()(address)
  is: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  says: the governance that can replace the authority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  fn: getThreshold()(uint256)
  is: 5
  says: governance is a Safe needing 5 owner signatures
  for:
  - action
  - evidence-2
- id: token
  call: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  fn: vaultInfo()(address,address,uint256)
  is:
  - '0x1c4ceb52ab54a35f9d03fcc156a7c57f965e081e'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1005000000000
  says: the vault, the deposit token (USDC) and the deposit cap
  for:
  - what
- id: total
  call: '0x1c4ceb52ab54a35f9d03fcc156a7c57f965e081e'
  fn: totalSupply()(uint256)
  is: 16780761127
  says: the vault's supply is far below the deposit cap
  for:
  - what
- id: cap
  source: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 81
  - 88
  has: '"MAX_LIMIT_EXCEEDED"'
  says: deposits are capped by the vault's supply plus pending amounts against maxAmount
  for:
  - what
- id: team
  source: '0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e'
  file: contracts/Batcher/Batcher.sol
  line: 67
  has: authorized to deposit by brahma
  says: the verified source names Brahma as the party that authorises deposits
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b6bf7ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Brahma Batcher (verified): deposits need an ECDSA approval from the stored authority (an EOA
    with an EIP-7702 delegation today); governance, a Safe with threshold 5, can replace it with setAuthority or
    turn the check off: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The refuter agreed.
    Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatureAgainstAuthority recovers with ECDSA and requires verificationAuthority (EIP712.sol:39-40); setAuthority is onlyGovernance (Batcher.sol:332-338,387); governance threshold 5"
  claims: "5831a5a8c0a919e3b0325895355dcc4995eab7d099bd383291158837fb58abe1"
related: []
---

## What happens

The batcher takes USDC deposits only with an approval its authority account signs with ECDSA; the check is on and the deposit cap is not reached. If that account moves to real code, deposits fail; its EIP-7702 delegation keeps working, and governance can name a new authority.

## Evidence

- [verifySignatureAgainstAuthority](https://etherscan.io/address/0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e#code) recovers the signer with ECDSA and requires it to equal the stored authority.
- [setAuthority](https://etherscan.io/address/0x1b6bf7ab4163f9a7c1d4ecb36299525048083b5e#code) lets the vault's governance, a Safe with a threshold of 5, replace the authority.

## Reviewer notes

### Mechanism

depositFunds (Batcher.sol line 74) calls validDeposit, which, while checkValidDepositSignature is true (lines 312-320), requires verifySignatureAgainstAuthority (EIP712.sol lines 14-43): an EIP-712 hash of deposit(address owner) is recovered with OpenZeppelin ECDSA.recover (line 39) and must equal verificationAuthority (line 40). At the block the check is on, the authority is 0xae75...6ff1, an account with an EIP-7702 delegation (it is also the vault's keeper), and the vault's supply is far below maxAmount, so signed deposits are open. setAuthority (lines 332-338) and setDepositSignatureCheck (lines 347-350) are governance-only (line 387); governance() reads the vault's governance, a Safe 1.3.0 with threshold 5. Withdrawals (initiateWithdrawal, completeWithdrawal, claimTokens) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: verifySignatureAgainstAuthority has none (EIP712.sol lines 39-42).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all gas; the dossier lists no replay.
- Ruled out: withdrawals: initiateWithdrawal, completeWithdrawal and claimTokens check no signature (Batcher.sol lines 100-158); the latest call read, 0x7fb557dd...bc55, is a completeWithdrawal.
- Ruled out: a closed path: the signature check is on, the authority is set, and the vault's supply is below the deposit cap at the block.
- Ruled out: lead only: the public table shows recoveries up to block 15,007,380 (2022) of 0x687f...d42e, not the current authority; recent signed deposits were not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
