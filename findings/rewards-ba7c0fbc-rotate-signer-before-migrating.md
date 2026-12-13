---
id: rewards-ba7c0fbc-rotate-signer-before-migrating
format: 2
title: Tokemak rewards signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner role can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba7c0fbc8fde123565094252ca7f2990f8c4a54e'
  name: Rewards
  project: tokemak
  code: verified
  code_url: https://etherscan.io/address/0xba7c0fbc8fde123565094252ca7f2990f8c4a54e#code
  copies: 2
  family: e68a6a11bbc1e11c067e9f0bd247e2c2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the rewards signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xba7c0fbc8fde123565094252ca7f2990f8c4a54e'
  file: src/rewarders/Rewards.sol
  lines:
  - 140
  - 142
  has: address signatureSigner = genHash(recipient).recover(v, r, s);
  says: the claim signature is recovered with ECDSA and compared with rewardsSigner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xba7c0fbc8fde123565094252ca7f2990f8c4a54e'
  file: src/rewarders/Rewards.sol
  lines:
  - 89
  - 91
  has: function setSigner(
  says: setSigner replaces the signer and is onlyOwner
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xba7c0fbc8fde123565094252ca7f2990f8c4a54e'
  fn: rewardsSigner()(address)
  is: '0x123cc4afa59160c6328c0152cf333343f510e5a3'
  says: the stored signer
  for:
  - what
- id: eoa
  code: '0x123cc4afa59160c6328c0152cf333343f510e5a3'
  is: empty
  says: the signer is an account without code
  for:
  - what
- id: owner
  call: '0x37767cbff88cb623e9404e959560984f7d742df6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6c4d843d9d075c4f8971e64dea16181b2cfa38f8'
  is: true
  says: an account holds the admin role of the access controller the contract asks for the owner
  for:
  - action
  - justification
  - what
- id: bal
  call: '0x2e9d63788249371f1dfc918a52f8d799f4a38c94'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba7c0fbc8fde123565094252ca7f2990f8c4a54e'
  is: '0'
  says: the contract holds no TOKE
  for:
  - what
- id: team
  source: '0xba7c0fbc8fde123565094252ca7f2990f8c4a54e'
  file: src/rewarders/Rewards.sol
  line: 2
  has: Tokemak Foundation
  says: the source names Tokemak Foundation as its author
  for:
  - project
- id: bal-earlier
  call: '0x2e9d63788249371f1dfc918a52f8d799f4a38c94'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba7c0fbc8fde123565094252ca7f2990f8c4a54e'
  is: '0'
  at: 26238999
  says: no reward tokens held 200,000 blocks earlier
  for:
  - what
- id: signer-earlier
  call: '0xba7c0fbc8fde123565094252ca7f2990f8c4a54e'
  fn: rewardsSigner()(address)
  is: '0x123cc4afa59160c6328c0152cf333343f510e5a3'
  at: 26238999
  says: same signer 200,000 blocks earlier
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba7c0fbc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: idleness: the card does not say the contract is idle (0 TOKE and unchanged signer at two earlier
    blocks); add it with bal-earlier and signer-earlier; activity: the study row says 36 txs in 90d, last 2026-11-17;
    the card says 0 txs: unreconciled (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter objected to the idle state (the card said only that the balance is 0 now): added checks
    for the balance and signer at block 26,238,999. Its second objection (the card shows 0 transactions in 90 days
    while the study''s row has 36, last 2026-11-17) is not reconciled: the number is the dossier''s own count and
    no check backs either, so the card says nothing about activity.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _claim (Rewards.sol 140-142) uses plain ECDSA.recover vs rewardsSigner (an empty-code account); no ERC-1271, pause or timed exit; setSigner (89-98) is onlyOwner."
  claims: "0e1eba4137391437f4f27aee4223819af22590564e66bf1256da82632febd253"
related: []
---

## What happens

Tokemak's Rewards pays a claim only when the stored rewardsSigner signed it with ECDSA. It holds no reward tokens now or at block 26,238,999; the signer is unchanged. If the signer's account takes real code, claims fail; an EIP-7702 delegation works. The owner role can replace it with setSigner.

## Evidence

- [_claim](https://etherscan.io/address/0xba7c0fbc8fde123565094252ca7f2990f8c4a54e#code) recovers the signer with ECDSA and requires it to equal rewardsSigner.

## Reviewer notes

### Mechanism

_claim (Rewards.sol 140-144) recovers the EIP-712 hash signature with OpenZeppelin ECDSA.recover (plain ecrecover, no ERC-1271 path) and reverts unless it equals rewardsSigner. setSigner (89-98), onlyOwner through the access controller, replaces it. The signer is an account without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: none, _claim only calls ECDSA.recover (lines 140-144).
- Ruled out: a direct-call shortcut for the signer: claim and claimFor both need the signer's signature, so this is not PQ-19.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
