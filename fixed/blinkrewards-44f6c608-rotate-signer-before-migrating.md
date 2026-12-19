---
id: blinkrewards-44f6c608-rotate-signer-before-migrating
format: 2
title: BlinkRewards voucher signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the signer's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  name: BlinkRewards
  code: verified
  code_url: https://etherscan.io/address/0x44f6c60880f42b1e8798e1df4312a3b99f00c335#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7401d1e52ce927bb68ca60ddde0a11dc789b112'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the backend signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  file: BlinkRewards.sol
  lines:
  - 138
  - 140
  has: address recovered = ECDSA.recover(digest, signature);
  says: the voucher hash is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: a zero recovery is turned into the InvalidSignature error, which recover reverts on
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  file: BlinkRewards.sol
  line: 146
  has: blink.safeTransfer(msg.sender, amount);
  says: a valid voucher pays the caller BLINK from the pool
  for:
  - what
- id: setter
  source: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  file: BlinkRewards.sol
  lines:
  - 154
  - 159
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rescue
  source: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  file: BlinkRewards.sol
  lines:
  - 168
  - 172
  has: function rescueBLINK(address to, uint256 amount) external onlyOwner {
  says: the owner can withdraw any amount of BLINK from the pool
  for:
  - whose
- id: hotwallet
  source: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  file: BlinkRewards.sol
  line: 33
  has: signer is a hot wallet on the backend
  says: the source names the signer a backend hot wallet of the team
  for:
  - action
  - what
- id: owner
  call: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  fn: owner()(address)
  is: '0xb7401d1e52ce927bb68ca60ddde0a11dc789b112'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownercode
  code: '0xb7401d1e52ce927bb68ca60ddde0a11dc789b112'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  fn: signer()(address)
  is: '0x5a49e431c7d8bca0eccd43cd9c9385f1b66c55d0'
  says: the signer is set at the block
  for:
  - justification
  - what
- id: signercode
  code: '0x5a49e431c7d8bca0eccd43cd9c9385f1b66c55d0'
  is: empty
  says: the signer has no code today, so its signatures still recover
  for:
  - justification
- id: pool
  call: '0xe7bf94959b0bfa8cb9e61149de5bfb387b40761b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  is: '99999990000000000000000000'
  says: the pool holds 99,999,990 BLINK
  for:
  - what
  - whose
- id: token
  call: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  fn: blink()(address)
  is: '0xe7bf94959b0bfa8cb9e61149de5bfb387b40761b'
  says: the token the pool pays out
  for:
  - what
- id: symbol
  call: '0xe7bf94959b0bfa8cb9e61149de5bfb387b40761b'
  fn: symbol()(string)
  is: BLINK
  says: the token is BLINK
  for:
  - what
- id: distributed
  call: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  fn: totalDistributed()(uint256)
  is: '10000000000000000000'
  says: 10 BLINK have been claimed in total
  for:
  - notes
- id: paused
  call: '0x44f6c60880f42b1e8798e1df4312a3b99f00c335'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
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
- who: r-44f6c608, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BlinkRewards 0x44f6: claims are checked with OpenZeppelin ECDSA.recover against one stored backend
    signer (no code); a zero recovery reverts, so claims stop until the owner (no code) calls setSigner. Not paused;
    the pool holds 99,999,990 BLINK, 10 claimed. Not PQ-15: the owner can already void vouchers and rescue the pool.
    whose = operator. INFORMATIONAL PQ-17, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only voucher claims and owner signer rotation; pinned checks establish an unpaused, funded pool and live signer and owner; no duplicate exists."
  claims: "0ff818dcd1e3e86b3ec6e028400add88b4f02ccf3b3e395036dfd504d6dc7bac"
related: []
---

## What happens

BlinkRewards pays players BLINK from its pool for vouchers signed by its backend signer key; it holds 99,999,990 BLINK and claims are not paused. If that signer's account moves to real code, every claim reverts until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [_claim](https://etherscan.io/address/0x44f6c60880f42b1e8798e1df4312a3b99f00c335#code) recovers the voucher signature with ECDSA, reverts on a zero recovery and requires the stored signer.
- [setSigner](https://etherscan.io/address/0x44f6c60880f42b1e8798e1df4312a3b99f00c335#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

claim and claimBatch call _claim (BlinkRewards.sol, lines 118-148). It requires the contract not paused, a nonzero amount, an unexpired deadline and an unused nonce, builds the EIP-712 Voucher hash over the caller, amount, nonce, deadline and ref, recovers it with OpenZeppelin ECDSA.recover (line 139) and requires the result to equal the stored signer (line 140), then pays the caller BLINK from the pool (line 146). ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol, lines 190-192 and 277), which is what EIP-8151 returns for a signer with real code, so every claim reverts. setSigner (lines 154-159) is onlyOwner and replaces the signer with any nonzero address. At block 26,438,999: signer 0x5a49e431c7d8bca0eccd43cd9c9385f1b66c55d0 has no code; owner 0xb7401d1e52ce927bb68ca60ddde0a11dc789b112 has no code; paused is false; the pool holds 99,999,990 BLINK of token 0xe7bf94959b0bfa8cb9e61149de5bfb387b40761b; totalDistributed is 10 BLINK. The owner can withdraw the pool with rescueBLINK (lines 168-172).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _claim has none (lines 118-148).
- Ruled out: a rated finding for vouchers players already hold: the owner can already void every outstanding voucher without migrating, by setSigner or setPaused (lines 154-164), and can withdraw the pool with rescueBLINK, so the signer's migration adds nothing the operator could not already do.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin ECDSA calls ecrecover with all available gas (ECDSA.sol, line 190).
- Ruled out: a closed path: claims are not paused, the signer is set and the pool holds BLINK at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
