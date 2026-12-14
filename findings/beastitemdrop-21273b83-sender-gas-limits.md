---
id: beastitemdrop-21273b83-sender-gas-limits
format: 2
title: Item drop claims sent with today's tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A real claim reverts under EIP-8151 as sent; its fix is the sender's gas limit, a simple update.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  name: BeastItemDrop
  code: verified
  code_url: https://etherscan.io/address/0x21273b83b8009165a6c2c58bb493843022d581a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a332ae28897374d04d80c9617dd99e46e8fea5a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Re-estimate the gas limit of claimDrop transactions under EIP-8151 instead of reusing today's estimates.
evidence_level: executed
checks:
- id: ecdsa
  source: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  file: project/contracts/BeastItemDrop.sol
  line: 53
  has: if (ECDSA.recover(digest, signature) != rewardSigner) revert InvalidSignature();
  says: claimDrop requires the ECDSA-recovered signer to equal the stored rewardSigner
  for:
  - evidence-1
  - what
- id: mint
  source: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  file: project/contracts/BeastItemDrop.sol
  line: 56
  has: items.mint(msg.sender, itemId, amount);
  says: after the check it mints the item to the caller
  for:
  - evidence-1
  - what
- id: notpaused-src
  source: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  file: project/contracts/BeastItemDrop.sol
  line: 44
  has: external whenNotPaused {
  says: claimDrop runs only when the contract is not paused
  for:
  - what
- id: pause
  source: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  file: project/contracts/BeastItemDrop.sol
  lines:
  - 66
  - 72
  has: function pause() external onlyOwner
  says: the owner can pause and unpause claims
  for:
  - what
- id: setter
  source: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  file: project/contracts/BeastItemDrop.sol
  lines:
  - 60
  - 64
  has: function setRewardSigner(address newSigner) external onlyOwner
  says: the owner can replace the reward signer
  for:
  - notes
- id: recover-gas
  source: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which forwards all remaining gas
  for:
  - action
  - justification
- id: minter-src
  source: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  file: project/contracts/BeastItems.sol
  line: 44
  has: if (msg.sender != minter && msg.sender != shop && msg.sender != upgrader) revert OnlyMinter();
  says: BeastItems mints only for its minter, shop or upgrader
  for:
  - what
- id: paused
  call: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  fn: paused()(bool)
  args: []
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: minter
  call: '0x07d4f3b24460e1066ab22e626654b5cf33e217ba'
  fn: minter()(address)
  args: []
  is: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  says: the item contract's minter is this contract at the block
  for:
  - what
- id: owner
  call: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  fn: owner()(address)
  args: []
  is: '0x8a332ae28897374d04d80c9617dd99e46e8fea5a'
  says: the owner is a live account
  for:
  - what
- id: signer
  call: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  fn: rewardSigner()(address)
  args: []
  is: '0x8a332ae28897374d04d80c9617dd99e46e8fea5a'
  says: the reward signer is set, to the owner's account
  for:
  - what
- id: signer-code
  code: '0x8a332ae28897374d04d80c9617dd99e46e8fea5a'
  is: delegation
  says: the reward signer holds an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - what
- id: tx
  tx: '0x28d47876ac5be133806b61722d3317d7850fb87c03edb17ffa5dd0466f6f3f97'
  to: '0x21273b83b8009165a6c2c58bb493843022d581a2'
  ok: true
  says: a real claimDrop call that succeeded on chain
  for:
  - evidence-2
  - what
- id: r-today
  replay: '0x28d47876ac5be133806b61722d3317d7850fb87c03edb17ffa5dd0466f6f3f97'
  run: today
  ok: true
  says: the fork engine reproduces the claim's success today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x28d47876ac5be133806b61722d3317d7850fb87c03edb17ffa5dd0466f6f3f97'
  run: eip8151
  ok: false
  says: the same claim, with its own gas limit, reverts under EIP-8151
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-deleg
  replay: '0x28d47876ac5be133806b61722d3317d7850fb87c03edb17ffa5dd0466f6f3f97'
  run: eip8151_signer_delegated
  ok: false
  says: it reverts even with the signer as a delegation, so the signer is not the cause
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-21273b83, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BeastItemDrop: a real claimDrop transaction (953 gas to spare) reverts under EIP-8151 with its sender''s
    limit, also with the signer delegated; the code fixes no gas amount, so a higher sender limit is the fix. LOW
    PQ-18 candidate: no more-gas run is recorded. Claims are live. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimDrop ECDSA check (BeastItemDrop.sol:53) and live path (paused false, minter is this contract) hold; the tx left 953 gas of margin, below the dearer recovery, and replays fail"
  claims: "8470311c0c5534aeedd78d9127375b59c773b45cff421305aad26c01420013af"
related: []
---

## What happens

BeastItemDrop mints game items to a player who brings a drop its reward signer signed with ECDSA. At the block claims are open: it is not paused and the item contract lets it mint. Its owner can pause it. A real claim reverts under EIP-8151 with the gas limit its sender set.

## Evidence

- [claimDrop](https://etherscan.io/address/0x21273b83b8009165a6c2c58bb493843022d581a2#code) checks the drop's signature with ECDSA against rewardSigner before it mints.
- [A claim](https://etherscan.io/tx/0x28d47876ac5be133806b61722d3317d7850fb87c03edb17ffa5dd0466f6f3f97) that succeeded on chain reverts when replayed under EIP-8151 as sent.

## Reviewer notes

### Mechanism

claimDrop (BeastItemDrop.sol 38-58), behind whenNotPaused, checks the run is unclaimed, the deadline, item and amount bounds, then ECDSA.recover over an EIP-712 digest must equal rewardSigner (line 53); it marks the run and calls items.mint (line 56). BeastItems.mint accepts the minter, shop or upgrader (line 44); minter is this contract at the block. OZ ECDSA reaches the ecrecover builtin (ECDSA.sol 190), which forwards all remaining gas, so the contract fixes no gas amount. The rewardSigner is the owner's account, which holds an EIP-7702 delegation, so it still recovers under EIP-8151; the replay with the signer delegated reverts too, so the failure is the dearer recovery against the sender's gas limit, not the signer. Owner (same key) can pause/unpause and replace rewardSigner (lines 60-72).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin, which forwards all remaining gas (ECDSA.sol line 190).
- Ruled out: a signer refused under EIP-8151: rewardSigner holds an EIP-7702 delegation, which still recovers, and the delegated-signer run fails the same way.
- Ruled out: a closed path: paused() is false and BeastItems.minter() is this contract at the block.
- Ruled out: the migration notice on rewardSigner (ECDSA only, replaceable by the owner with setRewardSigner): a separate issue on this contract, not folded in here; the eip8151_signer_code run reverts early, as such a notice expects.
- Ruled out: holdings: not claimed on the card; the contract has no function that moves ETH or tokens out other than minting new items.

### Questions

- No replay with more gas (eip8151_more_gas) is recorded for transaction 0x28d47876ac5be133806b61722d3317d7850fb87c03edb17ffa5dd0466f6f3f97; that a higher gas limit makes the claim pass rests on the ecrecover builtin forwarding all remaining gas, not on a run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
