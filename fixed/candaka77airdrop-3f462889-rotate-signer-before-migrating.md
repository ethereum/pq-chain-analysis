---
id: candaka77airdrop-3f462889-rotate-signer-before-migrating
format: 2
title: CANDAKA77 airdrop signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the signer key moves to real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  name: CANDAKA77Airdrop
  code: verified
  code_url: https://etherscan.io/address/0x3f462889994bac0775865a3b9fc7f7f2e3661fa1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1e8100ad0345968ef3e929b8dd2b654bf9e4bdb7'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the owner's signing account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  file: contracts/CANDAKA77Airdrop.sol
  line: 175
  has: address recovered = messageHash.toEthSignedMessageHash().recover(_signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  file: contracts/CANDAKA77Airdrop.sol
  line: 176
  has: if (recovered != signer) revert InvalidSignature();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  file: contracts/CANDAKA77Airdrop.sol
  line: 203
  has: token.safeTransfer(_wallet, reward);
  says: a claim transfers the reward token to the wallet
  for:
  - what
- id: setsigner
  source: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  file: contracts/CANDAKA77Airdrop.sol
  lines:
  - 142
  - 146
  has: function setSigner(address _newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claimfor
  source: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  file: contracts/CANDAKA77Airdrop.sol
  lines:
  - 95
  - 105
  has: ) external onlyOwner nonReentrant whenNotPaused {
  says: the owner can pay a claim with no signature
  for:
  - what
- id: withdraw
  source: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  file: contracts/CANDAKA77Airdrop.sol
  lines:
  - 151
  - 156
  has: token.safeTransfer(owner(), balance);
  says: the owner can withdraw the whole token balance
  for:
  - whose
- id: signer
  call: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  fn: signer()(address)
  is: '0x1e8100ad0345968ef3e929b8dd2b654bf9e4bdb7'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  fn: owner()(address)
  is: '0x1e8100ad0345968ef3e929b8dd2b654bf9e4bdb7'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0x1e8100ad0345968ef3e929b8dd2b654bf9e4bdb7'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - justification
- id: claimed-zero
  call: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  fn: totalClaimed()(uint256)
  is: '0'
  says: nothing has been claimed at the block
  for:
  - what
  - whose
- id: balance
  call: '0x3fa16dfe2875439c1ed0b70937ed0c4b5c5b16b0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  is: '19250000000000000000000000'
  says: the contract holds the full 19.25M CDK77 airdrop budget
  for:
  - notes
- id: unpaused
  call: '0x3f462889994bac0775865a3b9fc7f7f2e3661fa1'
  fn: paused()(bool)
  is: 'false'
  says: claims are open at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3f462889, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Candaka77Airdrop: a signed claim needs one stored signer; the live owner can replace it or pay claims
    itself. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a claim needs ecrecover to equal the stored signer; the owner is the same live account and can replace it or pay by claimFor: PQ-17, covered."
  claims: "2fe0db557c13872aaaa853d3b3019d2b95b0adc09a4d8de725a06cc2a00fe819"
related: []
---

## What happens

This airdrop pays CDK77 to a wallet when the stored signer has signed its claim with ECDSA. If that signer's account takes real code, signed claims fail; an EIP-7702 delegation keeps working. The owner, who is also the signer, can replace the key or pay claims directly. Nobody has claimed yet.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x3f462889994bac0775865a3b9fc7f7f2e3661fa1#code) recovers the claim signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x3f462889994bac0775865a3b9fc7f7f2e3661fa1#code) lets the owner replace the signer; the owner and the signer are the same account.

## Reviewer notes

### Mechanism

claim (lines 74-89) requires msg.sender to be the wallet and calls _verifySignature (lines 162-179), which hashes the claim with the chain id and this address, recovers it with OpenZeppelin ECDSA.recover (line 175) and reverts unless the result equals the stored signer (line 176); _processClaim then transfers the reward in CDK77 (line 203). setSigner (lines 142-146) is onlyOwner and replaces the signer. claimFor (lines 95-105) lets the owner pay a claim with no signature. At the block the signer and the owner are both 0x1e8100ad0345968ef3e929b8dd2b654bf9e4bdb7, an account with no code and 70 transactions; the contract is not paused, holds 19,250,000 CDK77 and has paid nothing (totalClaimed 0). withdrawRemaining (lines 151-156) lets the owner take the whole token balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature calls only ECDSA.recover and compares (lines 175-176).
- Ruled out: a key that is unset or already a contract: signer() is an account with no code at the block.
- Ruled out: a closed path: paused() is false and the contract holds the full airdrop budget.
- Ruled out: a fixed gas amount or a signature another party relies on: the recovery is a plain library call, and a claim signature only lets a wallet take tokens from the owner's own budget, which the owner can also pay directly with claimFor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
