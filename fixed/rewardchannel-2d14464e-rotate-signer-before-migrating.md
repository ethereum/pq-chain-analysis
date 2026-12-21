---
id: rewardchannel-2d14464e-rotate-signer-before-migrating
format: 2
title: RewardChannel owner must replace its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can replace its key with transferOwnership
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  name: RewardChannel
  code: verified
  code_url: https://etherscan.io/address/0x2d14464e68efe239e5e33b1f11440db1745cb4e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x812d5b471dd0e2dde1ef496ccf739fa726138fd6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Call transferOwnership to set a new owner key before the current owner account takes real code.
evidence_level: source
checks:
- id: src-contract
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  line: 87
  has: contract RewardChannel {
  says: the verified code is the RewardChannel contract
  for:
  - what
- id: src-claim
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  lines:
  - 126
  - 132
  has: function claimReward( uint256 amount, uint256 expired_block, bytes signature ) public {
  says: claimReward takes an amount, an expiry and a signature
  for:
  - evidence-1
  - what
- id: src-msg
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  lines:
  - 144
  - 145
  has: bytes32 message = keccak256(msg.sender, amount, expired_block); require(recoverSigner(message, signature)
    == _owner);
  says: the message binds the caller, amount and expiry; the recovered signer must equal _owner
  for:
  - evidence-1
  - justification
  - what
- id: src-recover
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  line: 243
  has: return ecrecover(message, v, r, s);
  says: recoverSigner returns the address from the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: src-push
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  lines:
  - 154
  - 155
  has: claimHistory.push(newRecord); pending.push(newRecord);
  says: a valid claim is stored in claimHistory and queued in pending
  for:
  - what
- id: src-clear
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  lines:
  - 170
  - 180
  has: safeTGXTransfer(record.receiver, record.amount);
  says: clear_pending_list pays each pending claim to its receiver
  for:
  - evidence-3
  - what
- id: src-pay
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  lines:
  - 196
  - 203
  has: reward_token.transfer(_to, _amount);
  says: the payment transfers the reward token to the receiver
  for:
  - evidence-3
  - what
- id: src-transfer-owner
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  lines:
  - 102
  - 105
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: transferOwnership is onlyOwner and replaces the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-onlyowner
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  lines:
  - 97
  - 100
  has: require(_owner == msg.sender);
  says: only the stored owner can call the owner-only functions
  for:
  - action
  - evidence-2
  - what
- id: src-move
  source: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  file: RewardChannel.sol
  lines:
  - 107
  - 111
  has: function moveToNewChannel(address newChannel) public onlyOwner {
  says: the owner can sweep the token balance to a new channel
  for:
  - notes
- id: owner-slot
  storage: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  slot: 0
  is: '0x000000000000000000000000812d5b471dd0e2dde1ef496ccf739fa726138fd6'
  says: the stored owner at the block is 0x812d5b471dd0e2dde1ef496ccf739fa726138fd6
  for:
  - action
  - admin
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x812d5b471dd0e2dde1ef496ccf739fa726138fd6'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x812d5b471dd0e2dde1ef496ccf739fa726138fd6'
  min: 249
  says: the owner has sent at least 249 transactions, so its key is live
  for:
  - evidence-2
  - what
- id: token-slot
  storage: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  slot: 1
  is: '0x000000000000000000000000364a7381a5b378ced7ab33d1cdf6ff1bf162bfd6'
  says: the reward token stored at slot 1 is 0x364a7381a5b378ced7ab33d1cdf6ff1bf162bfd6
  for:
  - evidence-3
  - what
- id: token-symbol
  call: '0x364a7381a5b378ced7ab33d1cdf6ff1bf162bfd6'
  fn: symbol()(string)
  is: TGX
  says: the reward token's symbol is TGX
  for:
  - evidence-3
  - what
- id: token-name
  call: '0x364a7381a5b378ced7ab33d1cdf6ff1bf162bfd6'
  fn: name()(string)
  is: DeFi-X Token
  says: the reward token's name is DeFi-X Token
  for:
  - evidence-3
- id: pool
  call: '0x364a7381a5b378ced7ab33d1cdf6ff1bf162bfd6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  is: 14752566700000000000000
  says: the contract holds 14,752.5667 TGX of the reward token at the block
  for:
  - evidence-3
- id: claims
  storage: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  slot: 2
  is: 90
  says: claimHistory holds 90 records at the block
  for:
  - notes
- id: pending
  storage: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  slot: 3
  is: 0
  says: no claim is waiting in pending at the block
  for:
  - notes
- id: no-proxy
  storage: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-upgrade2
  selector: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - notes
- id: no-1271
  bytecode: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: sel-claim
  selector: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  fn: claimReward(uint256,uint256,bytes)
  says: the code has claimReward
  for:
  - notes
- id: sel-clear
  selector: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  fn: clear_pending_list()
  says: the code has clear_pending_list
  for:
  - notes
- id: sel-owner
  selector: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - notes
- id: sel-move
  selector: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  fn: moveToNewChannel(address)
  says: the code has moveToNewChannel
  for:
  - notes
- id: claim-invalid
  call: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  fn: claimReward(uint256,uint256,bytes)()
  args:
  - 1
  - 30000000
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: claimReward with a zero signature reverts
  for:
  - notes
- id: claim-not-owner-reverts
  call: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  fn: claimReward(uint256,uint256,bytes)()
  args:
  - 1000
  - 30000000
  - '0xab67c90d88a5d516634c5ecdd50fba446d1be8ece6110ae4cbc366cc0ae3ec7e3a71b320d379e179deb93be00b1ac87afcd8eb529a4d141f12f2eb4a5b3cfca61b'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: a valid signature from a key other than the stored owner reverts
  for:
  - evidence-1
  - what
- id: claim-valid
  call: '0x2d14464e68efe239e5e33b1f11440db1745cb4e5'
  fn: claimReward(uint256,uint256,bytes)()
  args:
  - 1000
  - 30000000
  - '0xab67c90d88a5d516634c5ecdd50fba446d1be8ece6110ae4cbc366cc0ae3ec7e3a71b320d379e179deb93be00b1ac87afcd8eb529a4d141f12f2eb4a5b3cfca61b'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x2d14464e68efe239e5e33b1f11440db1745cb4e5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000a998dc7e3b3555bb79bd7e60acc10cdc36ea75bb'
  is: 0x
  says: with the owner slot set to the signer, that key's valid signature records the claim
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with code cannot send transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2d14464e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RewardChannel pays TGX rewards for claims signed by its stored owner. Under EIP-8151 ecrecover
    returns nothing once the owner account has real code, so claims stop; this is an INFORMATIONAL PQ-17 migration
    notice (rotate-signer-before-migrating, impact funds-locked). The owner, a live EOA without code, can call transferOwnership
    to rotate its key before its account takes real code. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: claimReward recovers the signer with ecrecover and requires equality with the stored owner, transferOwnership lets the owner rotate that key, and the contract holds 14,752.5667 TGX; the PQ-17 migration notice and INFORMATIONAL severity follow."
  claims: "f5a45f2d48dd26fa94f233504bc43ed10d9660d30046a472e5b19b75ac772320"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the claim signer is the stored owner, which the owner replaces by a direct transferOwnership behind a plain caller check that recovers no key (RewardChannel.sol 97-105; checks src-transfer-owner, src-onlyowner), and the owner is a live account (owner-code, owner-nonce), so rotating the key is the fix and keeps working after the owner's account has code; the owner can also sweep the pool with moveToNewChannel (src-move). Read by #3445."
related: []
---

## What happens

RewardChannel pays TGX rewards for claims the owner signs and receivers submit. The recovered signer must equal the stored owner. If the owner's account takes real code, recovery returns nothing and claims stop; an EIP-7702 delegation still works. The owner can rotate first with transferOwnership.

## Evidence

- [claimReward](https://etherscan.io/address/0x2d14464e68efe239e5e33b1f11440db1745cb4e5#code) accepts a claim if the ECDSA signature over the receiver, amount and expiry recovers to the stored owner.
- [transferOwnership](https://etherscan.io/address/0x2d14464e68efe239e5e33b1f11440db1745cb4e5#code) lets the owner, an account without code, replace its key.
- The contract holds 14,752.5667 TGX, the [reward token](https://etherscan.io/address/0x364A7381A5b378CeD7AB33d1CDf6ff1bf162Bfd6#code) its claims pay in.

## Reviewer notes

### Mechanism

claimReward (lines 126-156) calls clear_pending_list, requires amount != 0, hashes message = keccak256(msg.sender, amount, expired_block) (line 144), requires recoverSigner(message, signature) == _owner (line 145) and block.number < expired_block (line 146), then pushes the record to claimHistory and pending (lines 154-155). recoverSigner (lines 232-244) returns ecrecover(message, v, r, s) (line 243). clear_pending_list (lines 170-180) pays pending records via safeTGXTransfer(record.receiver, record.amount), which transfers reward_token to the receiver (lines 196-203). _owner is slot 0: 0x812d5b471dd0e2dde1ef496ccf739fa726138fd6, no code, nonce 249; transferOwnership (lines 102-105, onlyOwner) replaces it. No ERC-1271 call, no proxy, no upgrade. Under EIP-8151 ecrecover returns no address for an account with real code, so claimReward reverts once _owner has real code; an EIP-7702 delegation still recovers. EIP-3607 stops an account with code sending transactions, so the owner must rotate first; otherwise the 14,752.5667 TGX held cannot be claimed or swept (moveToNewChannel, lines 107-111, onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: recoverSigner only calls ecrecover and neither isValidSignature selector is in the code (src-recover, no-1271, no-1271-legacy).
- Ruled out: a direct call for the owner's act: the public functions are claimReward, clear_pending_list, transferOwnership and moveToNewChannel; none records a claim without the owner's signature, so this is a stored-key notice (sel-claim, sel-clear, sel-owner, sel-move, src-move).
- Ruled out: a signature rechecked later: the owner's signature is checked once in claimReward, and clear_pending_list pays the stored record without rechecking it; the owner can sweep the pool without migrating (src-clear, src-move, src-push).
- Ruled out: a break with nobody migrating or a fixed gas amount: recoverSigner calls the ecrecover builtin with all gas; the dossier lists no scan result or replay (src-recover).
- Ruled out: a closed path: the owner is a live account without code, and with the owner slot set to a key we hold, its valid signature records a claim (owner-slot, owner-code, owner-nonce, claim-valid); the contract holds 14,752.5667 TGX (pool).
- Ruled out: other addresses: the dossier lists no copy; this card is about this address alone, not a proxy, with no upgrade (no-proxy, no-upgrade, no-upgrade2).
- Ruled out: the old row note (orders and withdrawals signed by users) does not match this code: only the owner's signature is checked (src-msg, src-recover, sel-claim).
- Ruled out: activity in the last 90 days was not read; the claim history holds 90 records, none pending (claims, pending).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
