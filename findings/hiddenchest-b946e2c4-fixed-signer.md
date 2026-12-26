---
id: hiddenchest-b946e2c4-fixed-signer
format: 2
title: Prize chest locks deposits if its fixed signer moves to real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the signer's account takes real code; no function can replace the key fixed in the
  code.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb'
  name: HiddenChest
  code: verified
  code_url: https://etherscan.io/address/0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Claim any deposit with a passcode for the signer's own address before moving the signer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb'
  file: contracts/PrismPrize.sol
  lines:
  - 24
  - 30
  has: .recover(_passcode) == signer,
  says: claimPrize recovers the passcode with ECDSA and requires the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb'
  file: contracts/PrismPrize.sol
  line: 22
  has: address public signer = 0x95223bA4Dd076588aC34546367839D06720D682b;
  says: the signer is set in the code at deployment
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb'
  file: contracts/PrismPrize.sol
  lines:
  - 24
  - 35
  has: payable(msg.sender).transfer(address(this).balance);
  says: a passing claim sends the whole balance to the caller; the contract ends at line 35 with no other function
    moving ETH
  for:
  - action
  - evidence-1
  - what
- id: deposit
  source: '0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb'
  file: contracts/PrismPrize.sol
  line: 34
  has: function deposit() external payable {}
  says: anyone can deposit ETH
  for:
  - what
- id: signer
  call: '0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb'
  fn: signer()(address)
  is: '0x95223bA4Dd076588aC34546367839D06720D682b'
  says: the signer at the block
  for:
  - what
- id: signercode
  code: '0x95223ba4dd076588ac34546367839d06720d682b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: noowner
  selector: '0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb'
  fn: owner()
  absent: true
  says: the runtime code has no owner function
  for:
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb'
  is: '0'
  says: the chest holds no ETH at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b946e2c4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HiddenChest: claimPrize, the only payout, compares OpenZeppelin''s recover with a signer set at deployment
    that no function changes; an empty recovery reverts; claimants send it and cannot make the signer vouch. PQ-17
    INFORMATIONAL, funds-locked, unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19; 0 ETH held
    but deposits stay open; not PQ-15 since the signer can already empty the chest itself. Refuter agrees; no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. HiddenChest: claimPrize, the only payout, compares OpenZeppelin's recover with a signer set at deployment that no function changes; an empty recovery r"
  claims: "8d87092e7732b8959c529e8bb5476b1a350668be246906c60f199f77577c9305"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "b1e1d99f0aec2fe98d26537c438f5dd6d7372213cff73d0337ac7d01420d21a9"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks and header facts re-ran ok, no other card covers this issue; no function writes the signer and claimPrize is the only ETH exit: CRITICAL by R3/R4."
  claims: "b1e1d99f0aec2fe98d26537c438f5dd6d7372213cff73d0337ac7d01420d21a9"
related: []
---

## What happens

This chest pays its whole ETH balance to a caller whose passcode is an ECDSA signature by one signer fixed in its code. It holds no ETH at this block; anyone can deposit. If the signer's account takes real code, every claim fails and deposits stay locked; the claimant cannot make the signer vouch.

## Evidence

- [claimPrize](https://etherscan.io/address/0xb946e2c4822f79b6936a8491f3e1e4a4fcfd60fb#code) requires the recovered address to equal a signer set in the code, then sends the balance to the caller.

## Reviewer notes

### Mechanism

claimPrize (lines 24-32) hashes the caller with the public password, recovers the passcode with OpenZeppelin ECDSA and requires the result to equal signer, a state variable initialised at line 22 to 0x95223bA4Dd076588aC34546367839D06720D682b. No function writes signer; the contract has only claimPrize, deposit (payable, empty) and the two public getters, so claimPrize is the only way ETH leaves. The claimant sends the call and holds a passcode the signer issued, so the claimant cannot make the signer's account vouch: if that account takes real code, recovery returns nothing and every claim reverts. The signer account has no code and nonce 0 at the block (presumed live).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claimPrize has none (lines 24-32).
- Ruled out: a setter or owner: no function writes signer and owner() gives no answer; not a proxy.
- Ruled out: path closed: the balance is 0 but deposit is open to anyone and the signer key is set and presumed live (no code, nonce 0), so the path can be used again.
- Ruled out: a rated issue: the recovery forwards all gas through OpenZeppelin ECDSA; nothing fails under EIP-8151 unless the signer migrates.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
