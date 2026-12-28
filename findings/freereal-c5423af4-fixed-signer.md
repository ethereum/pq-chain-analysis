---
id: freereal-c5423af4-fixed-signer
format: 2
title: Free REAL claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  name: FreeREAL
  code: verified
  code_url: https://etherscan.io/address/0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4106e21f155383dfb947b44e2a846405cd7837a6'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code while claims are wanted, or deploy a new dispenser with
  a new signer.
evidence_level: source
checks:
- id: claim
  source: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  file: Free REAL Dispenser.sol
  line: 166
  has: function claimREAL(bytes memory signature, uint256 nonce) external whenNotPaused nonReentrant {
  says: claimREAL is the claim function
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  file: Free REAL Dispenser.sol
  lines:
  - 162
  - 163
  has: return recoveredSigner == signerAddress;
  says: the signature is recovered with ECDSA and compared with signerAddress only
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  file: Free REAL Dispenser.sol
  line: 180
  has: 'require(_verifySignature(messageHash, signature), "FreeREAL: Invalid signature");'
  says: a claim reverts unless the recovered signer matches
  for:
  - evidence-1
  - what
- id: immutable
  source: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  file: Free REAL Dispenser.sol
  line: 35
  has: address public immutable signerAddress;
  says: the signer is immutable, so no function can replace it
  for:
  - action
  - evidence-1
  - what
- id: fixedkey
  call: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  fn: signerAddress()(address)
  is: '0x11743fe35A2BF1754F8397596AD52e3309468b69'
  says: the claim signer at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x11743fe35a2bf1754f8397596ad52e3309468b69'
  is: empty
  says: the claim signer's account has no code at the block
  for:
  - action
  - what
- id: paused
  call: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: stock
  call: '0x325aa344761c19f7ab6dc45a95f01d6907a30dca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  is: '4996000000000000000000'
  says: the dispenser holds 4,996 REAL
  for:
  - what
  - whose
- id: withdraw
  source: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  file: Free REAL Dispenser.sol
  line: 201
  has: function withdrawREAL(uint256 amount, bytes32 nonce) external onlySigner nonReentrant {
  says: withdrawREAL is open to the listed team wallets by direct call
  for:
  - evidence-2
  - justification
  - whose
- id: quorum3
  source: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  file: Free REAL Dispenser.sol
  line: 40
  has: uint256 public constant REQUIRED_SIGNATURES = 3;
  says: three of the listed wallets must approve a withdrawal
  for:
  - evidence-2
- id: towallet
  source: '0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e'
  file: Free REAL Dispenser.sol
  line: 242
  has: SafeERC20.safeTransfer(IERC20(address(real)), mainDepositWallet, amount);
  says: a withdrawal sends the REAL to the team's deposit wallet
  for:
  - evidence-2
  - justification
  - whose
- id: "who-sends"
  source: "0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e"
  file: "Free REAL Dispenser.sol"
  line: 167
  has: "require(!userClaimed[msg.sender], \"Free tokens already claimed\");"
  says: "claimREAL acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-c5423af4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FreeREAL (verified): claims pay only when the signature recovers to the immutable signerAddress
    0x1174...8b69 (no code, nonce 0), ECDSA only; 4 of 5,000 REAL claimed; 3 of 5 team wallets can withdraw the
    stock without a signature (after a 7-day wait), so nothing locks. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a
    migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FreeREAL (verified): claims pay only when the signature recovers to the immutable signerAddress 0x1174...8b69 (no code, nonce 0), ECDSA only; 4 of 5,000 REAL claimed; 3 of 5 team wallets can withdr..."
  claims: "eed6e3739c48ada6565b57a0700fa6661e8e59c7c4a8c758d73bc87737094945"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only the 1 REAL claim is lost; the 4,996 REAL stock is the operator's and 3 of 5 team wallets withdraw it by direct call (7-day timelock); signer immutable, so third-party."
  claims: "7297b5ea5e8d06e2530ceb02e51056bd92aa95bfd01983cf332f1c2631b7a986"
related: []
---

## What happens

This dispenser gives 1 REAL to each wallet that sends a claim signed by one key fixed in the code; it holds 4,996 REAL and is not paused. If that key's account takes real code, every claim fails. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [claimREAL](https://etherscan.io/address/0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e#code) recovers the claim signature with ECDSA and requires the signer set once in the constructor.
- [withdrawREAL](https://etherscan.io/address/0xc5423af471a38fb4a7525fda3fc52fcd107aaf3e#code) lets 3 of 5 listed team wallets move the stock to the team's deposit wallet without any signature check.

## Reviewer notes

### Mechanism

claimREAL (lines 166-191) builds the hash of the caller, 1 REAL, its nonce and this address, and requires _verifySignature (lines 158-164), which calls ECDSA.recover and compares the result with signerAddress. signerAddress is immutable and set in the constructor (line 87) to 0x11743fe3...8b69; no function changes it. On a match the contract transfers 1 REAL to the caller. withdrawREAL (lines 201-246) is gated by msg.sender being one of five fixed wallets, needs three of them and a 7-day timelock, and sends REAL to mainDepositWallet; it recovers no signature, so the stock is not locked if claims stop. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: _verifySignature only compares the ECDSA result (lines 158-164).
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a closed path: paused() is false, totalClaimed is 4 REAL of a 5,000 REAL hardcap and the contract holds 4,996 REAL at the block; the code has no end date.
- Ruled out: a direct claim without the signature: no other function sends REAL to a claimant; withdrawREAL only pays the deposit wallet.
- Ruled out: the signer key is an account with no code and nonce 0 at the block; it never sent a transaction, so it is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
