---
id: feeno-fee17084-signed-shortcut-lost
format: 2
title: FeeNo relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path is lost; users can still send the same calls themselves, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  name: FeeNo
  code: verified
  code_url: https://etherscan.io/address/0xfee1708400f01f2bb8848ef397c1a2f4c25c910b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x192d1e2cc71ce4bee60e500cb6f32b1941042607'
value:
  usd: 2512
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send transactions directly instead of signing them for this relayer once your account takes real code.
evidence_level: source
checks:
- id: onlyowner-execute
  source: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  file: contracts/FeeNo.sol
  line: 72
  has: ) public onlyOwner {
  says: execute can be called only by the owner, the relayer
  for:
  - what
- id: recover
  source: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  file: contracts/FeeNo.sol
  lines:
  - 74
  - 76
  has: .toEthSignedMessageHash().recover(userSig);
  says: the user is the address recovered with ECDSA from the signed batch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce-signer
  source: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  file: contracts/FeeNo.sol
  line: 77
  has: 'require(nonces[userAddress]++ == nonce, ''FeeNo: invalid nonce'');'
  says: the recovered user's nonce must match
  for:
  - justification
- id: transferfrom-guard
  source: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  file: contracts/FeeNo.sol
  lines:
  - 84
  - 85
  has: '''FeeNo: transferFrom only allowed from signer'''
  says: a transferFrom in the batch may pull tokens only from the recovered user
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 80
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: recover reverts when ecrecover returns nothing, so the batch fails
  for:
  - action
  - what
- id: withdraw
  source: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  file: contracts/FeeNo.sol
  line: 31
  has: function withdraw(IERC20 token, address to, uint amount) external onlyOwner {
  says: only the owner withdraws the tokens the contract holds
  for:
  - whose
- id: withdraw-eth
  source: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  file: contracts/FeeNo.sol
  line: 42
  has: function withdrawETH(address payable to, uint amount) external onlyOwner {
  says: only the owner withdraws the ETH the contract holds
  for:
  - whose
- id: owner
  call: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  fn: owner()(address)
  is: '0x192d1e2cc71ce4bee60e500cb6f32b1941042607'
  says: the owner, who relays and withdraws, at the block
  for:
  - notes
- id: owner-eoa
  code: '0x192d1e2cc71ce4bee60e500cb6f32b1941042607'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x192d1e2cc71ce4bee60e500cb6f32b1941042607'
  is: 255
  says: the owner has sent 255 transactions
  for:
  - notes
- id: simulation-off
  storage: '0xfee1708400f01f2bb8848ef397c1a2f4c25c910b'
  slot: '0x2'
  is: 0
  says: SIMULATION is 0, so executeSimulation is closed
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fee17084, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeeNo (verified): the owner-only execute relays batches users sign with ECDSA; a user whose account
    takes real code can no longer sign one but can make the same calls directly: migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. executeSimulation is closed (slot unset, no setter). The refuter agreed.
    Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers the user with ECDSA.recover (FeeNo.sol 74-76) and only binds transferFrom to that user; no ERC-1271; owner relayer is live"
  claims: "569bf464ff06973427f8afcacb835bb0063d5df40a6496c0f18a28d4544f3617"
related: []
---

## What happens

FeeNo is a relayer: its owner submits batches of calls that a user signed with ECDSA, and it pulls tokens only from the user who signed. A user whose account takes real code can no longer sign a batch here; an EIP-7702 delegation keeps working, and the user can still make the same calls directly.

## Evidence

- [execute](https://etherscan.io/address/0xfee1708400f01f2bb8848ef397c1a2f4c25c910b#code) recovers the user from an ECDSA signature and lets the batch pull tokens only from that user.

## Reviewer notes

### Mechanism

execute (FeeNo.sol, lines 66-93) is onlyOwner. It hashes the messages, miner payment, nonce, deadline and the contract address, recovers userAddress with OpenZeppelin ECDSA.recover over the eth-signed hash (lines 74-76), and bumps nonces[userAddress] (line 77). Each message whose selector is transferFrom must name userAddress as the sender (lines 84-85); the calls then run with functionCallWithValue. ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol line 80), so under EIP-8151 a user whose account has real code cannot authorise a batch. executeSimulation (lines 95-125) needs SIMULATION > 0, which no function sets (slot 2 is 0). The owner is an EOA (no code, nonce 255) and can still relay for any other user. The contract's ETH and tokens can be withdrawn only by the owner (lines 31-44).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: execute has none (lines 74-77), so a migrated user is not asked another way.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which calls ecrecover with all remaining gas; nothing fails with nobody migrating.
- Ruled out: a signature checked later by another party: the signature is checked in the same call that uses it, so this is not a rated finding.
- Ruled out: executeSimulation: it requires SIMULATION > 0 and slot 2 is 0 at the block, with no setter in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
