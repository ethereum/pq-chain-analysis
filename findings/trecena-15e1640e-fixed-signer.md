---
id: trecena-15e1640e-fixed-signer
format: 2
title: Trecena's approval key cannot be replaced if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed key''s account takes real code, warriors lose their approvals; they cannot make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15e1640e09c076010dadaa5838a058baea27c030'
  name: Trecena
  code: verified
  code_url: https://etherscan.io/address/0x15e1640e09c076010dadaa5838a058baea27c030#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the approval key''s account free of real code, or deploy a new contract with an approval key that can be replaced.'
evidence_level: source
checks:
- id: immutable
  source: '0x15e1640e09c076010dadaa5838a058baea27c030'
  file: Trecena.sol
  line: 35
  has: address public immutable relayer;
  says: the approval key is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x15e1640e09c076010dadaa5838a058baea27c030'
  file: Trecena.sol
  line: 109
  has: relayer = _relayer;
  says: the constructor sets it once
  for:
  - justification
  - what
- id: approve
  source: '0x15e1640e09c076010dadaa5838a058baea27c030'
  file: Trecena.sol
  lines:
  - 124
  - 151
  has: games[gameId].isApproved[kycApprovedAddress] = true;
  says: executeMetaApproval approves a wallet after the signature check
  for:
  - evidence-1
  - what
- id: anycaller
  source: '0x15e1640e09c076010dadaa5838a058baea27c030'
  file: Trecena.sol
  lines:
  - 124
  - 136
  has: abi.encode(msg.sender, kycApprovedAddress, gameId, deadline, address(this))
  says: 'no caller gate: the caller and the approved wallet are signed separately'
  for:
  - action
  - justification
  - notes
  - what
- id: recover
  source: '0x15e1640e09c076010dadaa5838a058baea27c030'
  file: Trecena.sol
  lines:
  - 143
  - 146
  has: if (signer != relayer) {
  says: the recovered signer must be the relayer key; there is no other way
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x15e1640e09c076010dadaa5838a058baea27c030'
  file: Trecena.sol
  lines:
  - 246
  - 249
  has: if (!games[contributionData.gameId].isApproved[msg.sender]) {
  says: a wallet that calls directly must be approved for the game
  for:
  - evidence-2
  - what
- id: pull
  source: '0x15e1640e09c076010dadaa5838a058baea27c030'
  file: Trecena.sol
  line: 277
  has: usdcToken.safeTransferFrom(msg.sender, address(this), contributionData.amount);
  says: the USDC comes from the bettor's wallet
  for:
  - whose
- id: reward
  source: '0x15e1640e09c076010dadaa5838a058baea27c030'
  file: Trecena.sol
  lines:
  - 283
  - 319
  has: usdcToken.safeTransfer(msg.sender, reward);
  says: a bettor withdraws its winnings or refund with no signature
  for:
  - evidence-2
  - what
  - whose
- id: volume
  call: '0x15e1640e09c076010dadaa5838a058baea27c030'
  fn: totalHistoricalVolume()(uint256)
  is: 96030000
  says: all bets ever recorded sum to 96.03 USDC
  for:
  - what
- id: sun
  call: '0x15e1640e09c076010dadaa5838a058baea27c030'
  fn: getPoolTotal(uint256,uint8)(uint256)
  args:
  - 0
  - 1
  is: 47520000
  says: game 0 took 47.52 USDC in one pool
  for:
  - what
- id: moon
  call: '0x15e1640e09c076010dadaa5838a058baea27c030'
  fn: getPoolTotal(uint256,uint8)(uint256)
  args:
  - 0
  - 2
  is: 48510000
  says: game 0 took 48.51 USDC in the other, which adds up to all bets recorded
  for:
  - what
- id: key
  call: '0x15e1640e09c076010dadaa5838a058baea27c030'
  fn: relayer()(address)
  is: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  says: the approval key at the block
  for:
  - notes
- id: keycode
  code: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  is: empty
  says: the key's account has no code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15e1640e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Trecena, an earlier version: an immutable relayer key approves wallets that bet directly. PQ-17
    INFORMATIONAL, liveness, covered (no unfixed): the approved wallet is signed apart from the caller, so the key''s
    account can send each approval and vouch, as on the other Trecena cards. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Trecena, an earlier version: an immutable relayer key approves wallets that bet directly. PQ-17 INFORMATIONAL, liveness, covered (no unfixed): th"
  claims: "929216a378594318d9d77e621af92fb53cd83410e69817c5af7900e288b5a1ac"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the warrior or bettor sends the fixed key's approval and loses the entry; nobody who loses can make the immutable key vouch, and no function replaces it"
  claims: "b7249fcb98e36fe364ef17d801c06f5cf090aa87c5d4fdd43c67c2a21494275e"
related: []
---

## What happens

A wallet that bets USDC here first needs an approval signed by one key, fixed at deployment. If that key's account takes real code, the approvals bettors send fail: they lose the entry, the key does not, and they cannot make it vouch. Payouts need no signature. Bets were made in game 0 only.

## Evidence

- [executeMetaApproval](https://etherscan.io/address/0x15e1640e09c076010dadaa5838a058baea27c030#code) recovers the signer with ECDSA and reverts unless it is the immutable relayer key.
- [contribute](https://etherscan.io/address/0x15e1640e09c076010dadaa5838a058baea27c030#code) refuses a wallet that calls directly without an approval; withdrawRewardOrRefund pays with no signature.

## Reviewer notes

### Mechanism

executeMetaApproval, revokeUserApproval and restoreUserApproval (lines 124-209) hash msg.sender, the wallet, the game, a deadline and this address, recover the signer with OpenZeppelin ECDSA (an empty answer reverts) and require it to equal relayer, an immutable set in the constructor (35, 109). Approvals write isApproved, which contribute requires when the caller is the transaction's origin (246-249); a contract caller is asked through ERC-1271 instead (224-245). Nothing restricts who sends an approval. withdrawRewardOrRefund (283-320) pays a bettor with no signature. At the block the recorded volume is 96.03 USDC, all of it from game 0 (47.52 and 48.51), while game 45 is running; the key's account has no code and nonce 0. The contract has no owner, setter or proxy. Amended text: the warrior submits the approval and loses the entry when it fails; the key does not lose. The key's account could send approvals itself and vouch, but no warrior can make it do so, and no function replaces the key: unfixed third-party (patterns.md PQ-17; #4883).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter or upgrade for the key: relayer is immutable, set once in the constructor, and the address is not a proxy.
- Ruled out: locked funds: withdrawals need no signature.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
