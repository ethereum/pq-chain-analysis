---
id: rewardstracker-1029ef4b-rotate-signer-before-migrating
format: 2
title: Rewards withdrawal signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the signer moves to real code; the owner, an active account, can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  name: RewardsTracker
  code: verified
  code_url: https://etherscan.io/address/0x1029ef4b4a6198c03691477a623b66ea560c5b24#code
  copies: 2
  family: 988ba5782f98af9d7aba5e9b31d63379
  upgradeable: 'no'
  admin: '0xe321af65c0a77e8500385333a915c0a9b32135ea'
value:
  usd: 24
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  file: Rewards Tracker V2/RewardsTracker.sol
  line: 84
  has: bool signatureMatch = recoverSigner(message, sig) == signer;
  says: withdraw compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  file: Rewards Tracker V2/RewardsTracker.sol
  line: 143
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with raw ecrecover, no ERC-1271 path
  for:
  - evidence-1
  - what
- id: pay
  source: '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  file: Rewards Tracker V2/RewardsTracker.sol
  line: 101
  has: payable(_msgSender()).transfer(amount);
  says: a matching withdrawal pays the claiming caller
  for:
  - evidence-1
  - what
  - whose
- id: setsigner
  source: '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  file: Rewards Tracker V2/RewardsTracker.sol
  lines:
  - 107
  - 110
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  fn: signer()(address)
  is: '0x20aeb9f8830290a7132688dc583455ce5582925d'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x20aeb9f8830290a7132688dc583455ce5582925d'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
- id: owner
  call: '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  fn: owner()(address)
  is: '0xe321af65c0a77e8500385333a915c0a9b32135ea'
  says: the owner who can call setSigner
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xe321af65c0a77e8500385333a915c0a9b32135ea'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xe321af65c0a77e8500385333a915c0a9b32135ea'
  min: 283
  says: the owner has sent at least 283 transactions
  for:
  - action
  - justification
- id: allowed
  call: '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  fn: withdrawAllowed()(bool)
  is: true
  says: withdrawals are enabled at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  is: 13072101214569620
  says: the tracker holds about 0.013 ETH
  for:
  - notes
- id: alloc
  logs: '0x1029ef4b4a6198c03691477a623b66ea560c5b24'
  topic: '0x235ad1fe6c60e68a94bcb28809ed9020bafd8940aaf944f509f18004b6c64650'
  from: 25818304
  to: 25818304
  count: 1
  says: 'an AllocationAdded event: ETH was added to a tracker at block 25,818,304'
  for:
  - evidence-2
  - what
  - whose
- id: tx
  tx: '0x20043eaaebdad74d9f0954ab70205e980c6b007ffaec79e340391b3c07a26231'
  ok: true
  says: the transaction that added ETH succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1029ef4b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RewardsTracker: withdraw pays ETH rewards only when raw ecrecover returns the stored signer,
    no ERC-1271; the owner, a live plain account, replaces it with setSigner. LOW to INFORMATIONAL migration notice
    (PQ-17); live (withdrawals on, HERO token adds ETH). Refuter agrees; verify_card accepted. The second address
    on this code was not named.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw pays only when ecrecover returns the stored signer (recover, ecr, pay); the owner, a live plain account, replaces it with setSigner (setsigner, owner)"
  claims: "308ff9330db6afa784ff08a481660f413e448b3d08d9670ddc2fba9c551b8b3c"
related: []
---

## What happens

Users claim ETH rewards from this tracker with a withdrawal signed by one stored signer key; claims are enabled and a token still adds ETH to it. If that signer's account moves to real code, every claim fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x1029ef4b4a6198c03691477a623b66ea560c5b24#code) pays only when the recovered address equals the stored signer, which the owner replaces with setSigner.
- A [transaction](https://etherscan.io/tx/0x20043eaaebdad74d9f0954ab70205e980c6b007ffaec79e340391b3c07a26231) of 2026 added ETH to a tracker here.

## Reviewer notes

### Mechanism

withdraw (RewardsTracker.sol, lines 80-105) requires withdrawAllowed, hashes identifier, amount, nonce and the caller, recovers the signer with raw ecrecover (recoverSigner, lines 134-144) and requires it to equal the stored signer (line 84), then pays the caller with transfer (line 101). setSigner (lines 107-110) is onlyOwner. At the block the signer is 0x20aeb9f8830290a7132688dc583455ce5582925d, an account without code; the owner is 0xe321af65c0a77e8500385333a915c0a9b32135ea, an account without code with nonce 283; withdrawAllowed is true and the address holds 13,072,101,214,569,620 wei. Tracker allocations are bookkeeping; a withdrawal is also capped by the contract's balance (line 88). The HERO token calls addAllocation in its swaps (AllocationAdded at block 25,818,304).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path or code-size branch for a signer with code: recoverSigner calls ecrecover directly, with no signature library (lines 134-144).
- Ruled out: a direct path: no function pays a user without the signer's signature; manualSend and removeTracker pay only the dev wallet (lines 49-58, 122-132), so this is not a signed shortcut beside a direct call.
- Ruled out: a signature rechecked later: the user's claim is checked in the same call that pays it, and the owner can already void outstanding claims (setSigner, setAllowWithdraw), so migrating adds nothing for the user.
- Ruled out: a fixed gas amount: the source calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: the second address with this code is not named in the dossier (copies is empty); it is not covered by this card.
- Ruled out: the payout uses a 2,300-gas transfer to the caller; that concerns the claiming user's account, not the signer, and is not an effect of the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
