---
id: magicfarmstaking-83960386-rotate-signer-before-migrating
format: 2
title: Farm's signed staking boost stops if its owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the owner account takes real code; the owner can transfer ownership first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83960386c8700e9cca269537130d816608e5a58e'
  name: MagicFarmStaking
  code: verified
  code_url: https://etherscan.io/address/0xba06e62183cbfcd139048407cc5a58c9cdc6f86a#code
  proxy_of: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  copies: 2
  family: 267bf878b5e6a8aaadd29eef4bdee25f
  upgradeable: 'yes'
  admin: '0xd1f016cd55f44865d287070f82614a87be19dd45'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner transfer ownership to a new EOA with transferOwnership before that account takes real code.
evidence_level: source
checks:
- id: owner-now
  call: '0x83960386c8700e9cca269537130d816608e5a58e'
  fn: owner()(address)
  is: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  says: the stored owner is 0xd1f016cd55f44865d287070f82614a87be19dd45
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  is: 24
  says: the owner account has sent 24 transactions
  for:
  - notes
- id: recover
  source: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  file: MagicFarmStaking.sol
  lines:
  - 2893
  - 2906
  has: address recover = messageHash.toEthSignedMessageHash().recover( signature ); return recover == owner();
  says: verifySignature recovers the signer with ECDSA and compares it with owner()
  for:
  - evidence-1
  - justification
  - what
- id: stake-sig
  source: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  file: MagicFarmStaking.sol
  lines:
  - 2658
  - 2674
  has: verifySignature( _amount, _boostAmount, transactionId, signature ), "Invalid signature"
  says: stakeSig requires verifySignature before crediting a stake
  for:
  - evidence-1
  - what
- id: boost
  source: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  file: MagicFarmStaking.sol
  lines:
  - 2694
  - 2697
  has: user.amountEffective = user.amountEffective + received + _boostAmount;
  says: stakeSig adds the signed boost to the user's effective stake
  for:
  - what
- id: rotate
  source: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  file: MagicFarmStaking.sol
  lines:
  - 622
  - 625
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: only the current owner can transfer ownership to a new account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-slot
  source: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  file: MagicFarmStaking.sol
  lines:
  - 631
  - 634
  has: _owner = newOwner;
  says: transferOwnership writes the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  file: MagicFarmStaking.sol
  lines:
  - 2912
  - 2916
  has: function _authorizeUpgrade(address newImplementation)
  says: the upgrade hook is restricted to the owner
  for:
  - notes
- id: stake-direct
  source: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  file: MagicFarmStaking.sol
  lines:
  - 2708
  - 2711
  has: function stake(uint256 _amount) public nonReentrant {
  says: stake stakes directly without a signature
  for:
  - what
- id: request-unstake
  source: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  file: MagicFarmStaking.sol
  lines:
  - 2742
  - 2748
  has: function requestUnstake() external nonReentrant {
  says: requestUnstake uses the caller's own record and no signature
  for:
  - what
- id: unstake
  source: '0xba06e62183cbfcd139048407cc5a58c9cdc6f86a'
  file: MagicFarmStaking.sol
  lines:
  - 2754
  - 2758
  has: function unstake() external nonReentrant {
  says: unstake withdraws the caller's stake after the cooldown with no signature
  for:
  - what
- id: participants
  call: '0x83960386c8700e9cca269537130d816608e5a58e'
  fn: totalParticipants()(uint256)
  is: 6
  says: the farm counts six participants
  for:
  - what
- id: staked
  call: '0x83960386c8700e9cca269537130d816608e5a58e'
  fn: totalStaked()(uint256)
  is: '60971430526000000000000'
  says: users have MNRY staked
  for:
  - what
- id: token
  call: '0x83960386c8700e9cca269537130d816608e5a58e'
  fn: stakingToken()(address)
  is: '0x06904a21f2db805487fcbdc3b3fe9607daaa5d54'
  says: the staking token is MNRY
  for:
  - what
- id: symbol
  call: '0x06904a21f2db805487fcbdc3b3fe9607daaa5d54'
  fn: symbol()(string)
  is: MNRY
  says: the staked token's symbol is MNRY
  for:
  - what
- id: balance
  call: '0x06904a21f2db805487fcbdc3b3fe9607daaa5d54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x83960386c8700e9cca269537130d816608e5a58e'
  is: '76462163514852309122943'
  says: the farm holds MNRY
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
- who: r-83960386, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MagicFarmStaking proxy 0x83960386 (implementation 0xba06e621): stakeSig (MagicFarmStaking.sol lines
    2658-2674) requires verifySignature (lines 2893-2906), which recovers the signer with ECDSA and compares it
    with owner() (line 2905); the owner 0xd1f016cd is a codeless EOA (nonce 24) that can call onlyOwner transferOwnership
    (lines 622-634) to replace the key. PQ-17 INFORMATIONAL migration notice (candidate, source): breaks only if
    the owner account takes real code; direct stake and unstake need no signature. The farm counts six participants
    and holds MNRY. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: stakeSig requires verifySignature, which recovers the signer with ECDSA and compares it with owner(); the owner is a codeless EOA that can call onlyOwner transferOwnership to rotate the key; direct stake, requestUnstake and unstake need no signature; the farm counts six participants and holds MNRY; checks all re-ran green at block 26,438,999."
  claims: "2783559f29c75a73ef7da74c303c84fb58439cfb255af389d2a5a2343c164f7f"
related: []
---

## What happens

The farm counts six stakers and holds MNRY. A signed stake grants a boost when a signature recovers to the owner. If the owner has real code, recovery returns nothing and that path stops; an EIP-7702 delegation still works. The owner can transfer ownership first; direct staking and withdrawals work.

## Evidence

- [verified source](https://etherscan.io/address/0xba06e62183cbfcd139048407cc5a58c9cdc6f86a#code) recovers each signed stake with ECDSA and compares the signer with owner().
- The [owner](https://etherscan.io/address/0xd1f016cd55f44865d287070f82614a87be19dd45) account has no code today; transferOwnership lets it hand ownership to a new account first.

## Reviewer notes

### Mechanism

stakeSig (MagicFarmStaking.sol, lines 2658-2701) calls verifySignature before crediting the stake and adds the signed _boostAmount to the user's effective stake (lines 2695-2697). verifySignature (lines 2893-2906) hashes abi.encode(msg.sender, _amount, _boostAmount, transactionId) with toEthSignedMessageHash, calls ECDSA.recover on the signature, and compares the recovered address with owner() (line 2905). owner() reads the owner slot set by transferOwnership (lines 622-625, onlyOwner, via _transferOwnership at line 633); _authorizeUpgrade is also onlyOwner (lines 2912-2916). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so OpenZeppelin ECDSA.recover reverts once the owner account takes real code and stakeSig fails for every caller. The owner can call transferOwnership to a new account before migrating. Direct stake() (line 2708), requestUnstake() (line 2742) and unstake() (line 2754) use msg.sender and no signature, so users' stakes are not locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path: verifySignature only calls ECDSA.recover and compares the result with owner(); the implementation has no isValidSignature call.
- Ruled out: The owner account has no code at the block (nonce 24), so its ECDSA signatures work today; an EIP-7702 delegation at the owner still recovers under EIP-8151.
- Ruled out: An upgrade path exists too: _authorizeUpgrade is onlyOwner, so the owner could replace the implementation instead of transferring ownership; the notice is the same either way.
- Ruled out: This address is the proxy in use: owner set, six participants, MNRY held; other addresses running the same code are separate rows.
- Ruled out: No replay or transaction lead is in the dossier; the finding rests on the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
