---
id: gapesclaiming-59822e32-rotate-signer-before-migrating
format: 2
title: Gambling Apes claims stop if the backend signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5'
  name: GapesClaiming
  code: verified
  code_url: https://etherscan.io/address/0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c27b19b2706c819458ae0ffac4bebf5487644e0'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5'
  file: GapesClaiming.sol
  line: 465
  has: .toEthSignedMessageHash().recover(signature) == _signer
  says: the claim data is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: holder
  source: '0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5'
  file: GapesClaiming.sol
  line: 467
  has: require(_GA.balanceOf(to) > 0, ERROR_NOT_HOLDER);
  says: the claimer must hold at least one Gambling Ape
  for:
  - what
- id: claim
  source: '0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5'
  file: GapesClaiming.sol
  lines:
  - 473
  - 474
  has: payable(msg.sender).transfer(amount);
  says: claim sends the signed amount of ETH to the caller after the checks
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5'
  file: GapesClaiming.sol
  lines:
  - 484
  - 486
  has: function changeSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5'
  file: GapesClaiming.sol
  lines:
  - 488
  - 490
  has: function withdraw(uint amount) external onlyOwner {
  says: the owner can withdraw any amount of the ETH
  for:
  - what
  - whose
- id: owner
  call: '0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5'
  fn: owner()(address)
  is: '0x9c27b19b2706c819458ae0ffac4bebf5487644e0'
  says: the owner at the block
  for:
  - action
  - justification
  - whose
- id: owner-eoa
  nonce: '0x9c27b19b2706c819458ae0ffac4bebf5487644e0'
  is: 273
  says: the owner is an account that has sent 273 transactions
  for:
  - action
  - justification
- id: unlocked
  storage: '0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5'
  slot: '0x0'
  is: '0x0000000000000000000000009c27b19b2706c819458ae0ffac4bebf5487644e0'
  says: 'slot 0 packs the owner with the _locked byte above it, which is zero: claims are open'
  for:
  - what
- id: signer-code
  code: '0x288367e1e520a02e5e5d70906a7b0c6f5fd9ef90'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-59822e32, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GapesClaiming (verified): pays ETH on claims signed by one stored key (no code); the live owner
    replaces it with changeSigner; claims open (lock byte, packed in slot 0, is zero), last recoveries at block
    15,066,571. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed; whose = operator. Refuter agrees; its note
    on the lock slot (0, not 1) is fixed in the check and notes.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ECDSA recover == _signer (GapesClaiming.sol:465), no ERC-1271; slot 1 holds signer 0x2883...ef90 with no code; owner can changeSigner (484-486); slot 0 shows unlocked"
  claims: "13530edff06b72531cfe4619424d6b41d78d5e4de53e1a426f1906d4579fecf9"
related: []
---

## What happens

This contract pays Gambling Apes holders ETH when a backend key signs their claim. Claims are open and the signer key has no code. If the signer key's account takes real code, every claim fails; an EIP-7702 delegation keeps working. The owner can replace the key and withdraw the ETH.

## Evidence

- [claim](https://etherscan.io/address/0x59822e3206b793cf2d305bf2f7a0a89ffd6d9fa5#code) pays only when the signature recovers the stored signer, which the owner can replace with changeSigner.

## Reviewer notes

### Mechanism

claim(months, amount, signature) (lines 473-475) runs verifyInputData (lines 457-469): it checks the months, then recovers keccak256(abi.encode(to, months, amount)) as an eth_sign message with OpenZeppelin ECDSA and requires the result to equal _signer (line 465), and requires the caller to hold a Gambling Ape (line 467); claim then sends amount ETH to the caller. _signer is in storage slot 1, set to 0x288367e1e520a02e5e5d70906a7b0c6f5fd9ef90 at the block, an account with no code and nonce 0. _locked (slot 0, packed with the owner) is false, so claims are open. changeSigner (lines 484-486) lets the owner, an account without code with nonce 273, replace _signer; withdraw (lines 488-490) lets the owner take any amount of the ETH. The contract holds about 0.00147 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: line 465 compares the ECDSA recovery with _signer and has no other branch.
- Ruled out: a closed path: _locked is false at the block (slot 0, packed with the owner), and flipLock (lines 479-482) lets the owner or two fixed addresses toggle it; the last recoveries the public table holds are from block 15,066,571, and nobody called it in the 90 days to the block, so the path is dormant, not closed.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: a rated issue: the payout is the operator's ETH, which the owner can withdraw directly, and nothing another party already holds is checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
