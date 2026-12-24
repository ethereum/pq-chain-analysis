---
id: ninjalock-d7b4f625-signed-shortcut-lost
format: 2
title: Ninja Squad stakers with real code lose the signed rescue of a locked NFT
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the support role sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  name: NinjaLock
  code: verified
  code_url: https://etherscan.io/address/0xd7b4f6251d56b2597b38b91c013febece0e12fe7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Ask stakers past the 120-day lock to call unlock() before their accounts take real code, as signed rescues
  then fail.
evidence_level: source
checks:
- id: period
  source: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  file: contracts/NinjaLock.sol
  line: 20
  has: uint256 constant LOCK_PERIOD = 120 days;
  says: the lock lasts 120 days
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lock-fn
  source: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  file: contracts/NinjaLock.sol
  lines:
  - 49
  - 86
  has: locks[tx.origin] = LockedToken(uint128(id_), uint128(block.timestamp));
  says: an NFT sent in is recorded for the account that sent the transaction, with the time
  for:
  - what
  - whose
- id: unlock-fn
  source: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  file: contracts/NinjaLock.sol
  lines:
  - 58
  - 68
  has: NINJA.transferFrom(address(this), msg.sender, id);
  says: unlock() sends the caller its own NFT after the lock period and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: force-fn
  source: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  file: contracts/NinjaLock.sol
  lines:
  - 70
  - 78
  has: function forceUnlock(address owner) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin can return an NFT to its staker at any time
  for:
  - notes
- id: rescue-gate
  source: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  file: contracts/NinjaLock.sol
  line: 98
  has: external onlyRole(SUPPORT_ROLE) nonReentrant
  says: only an account with the support role can send rescue()
  for:
  - evidence-1
  - justification
  - what
- id: rescue-body
  source: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  file: contracts/NinjaLock.sol
  lines:
  - 98
  - 109
  has: NINJA.transferFrom(address(this), recipient, id);
  says: rescue() sends the locked NFT to the recipient after the staker's permit passes and pays the sender nothing
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  file: contracts/Rescuable.sol
  lines:
  - 45
  - 46
  has: 'require(signer == staker, "Rescuable: invalid signature");'
  says: the recovered address must be the staker, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-other-1
  source: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  file: contracts/NinjaLock.sol
  line: 113
  has: require(owner == address(0x0), "Must not have an owner");
  says: rescueNinja() refuses an NFT with a recorded staker
  for:
  - notes
- id: no-other-2
  source: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  file: contracts/NinjaLock.sol
  line: 130
  has: require(tokenAddress != address(NINJA)
  says: rescueERC721() refuses this collection
  for:
  - notes
- id: support
  call: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe1bb029b7f4f8898e3ea44ceab083b5d93b14e8dd01ea4b170b110de8472fe64'
  - '0x794303bb56d3bb0aa10127d61225212584146cd3'
  is: true
  says: an account holds the support role at the block
  for:
  - what
- id: admin-role
  call: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x794303bb56d3bb0aa10127d61225212584146cd3'
  is: true
  says: the same account holds the admin role at the block
  for:
  - notes
- id: support-no-lock
  call: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  fn: getLockedTokenByAddress(address)(uint128,uint128)
  args:
  - '0x794303bb56d3bb0aa10127d61225212584146cd3'
  is:
  - 0
  - 0
  says: that support account has no locked NFT
  for:
  - notes
- id: rescue-open
  call: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  fn: rescue(address,address,uint8,bytes32,bytes32)()
  args:
  - '0x11618ba31e28ecd5414af1afba8823a436e4d440'
  - '0x794303bb56d3bb0aa10127d61225212584146cd3'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x794303bb56d3bb0aa10127d61225212584146cd3'
  reverts_with: 'Rescuable: invalid signature'
  says: a support account's rescue of a staker's NFT reaches the signature check, and a wrong signature is refused
    there
  for:
  - what
- id: staker-refused
  call: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  fn: rescue(address,address,uint8,bytes32,bytes32)()
  args:
  - '0x11618ba31e28ecd5414af1afba8823a436e4d440'
  - '0x794303bb56d3bb0aa10127d61225212584146cd3'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x11618ba31e28ecd5414af1afba8823a436e4d440'
  reverts_with: 'AccessControl: account'
  says: the same call sent by the staker is refused for lack of the role
  for:
  - what
- id: unlock-works
  call: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  data: '0xa69df4b5'
  from: '0x11618ba31e28ecd5414af1afba8823a436e4d440'
  is: 0x
  says: unlock() sent by a current staker succeeds at the block
  for:
  - evidence-2
  - what
- id: last-lock
  call: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  fn: getLockedTokenByAddress(address)(uint128,uint128)
  args:
  - '0x11618ba31e28ecd5414af1afba8823a436e4d440'
  is:
  - 4705
  - 1729531139
  says: the latest lock among the held NFTs dates from 2024-10-21
  for:
  - notes
- id: held
  call: '0x8c186802b1992f7650ac865d4ca94d55ff3c0d17'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  is: 186
  says: the contract holds 186 NFTs of the collection
  for:
  - evidence-3
  - what
  - whose
- id: nft-name
  call: '0x8c186802b1992f7650ac865d4ca94d55ff3c0d17'
  fn: name()(string)
  is: Ninja Squad
  says: the locked collection is named Ninja Squad
  for:
  - evidence-3
  - what
- id: last-unlock
  tx: '0x901683739b72088020ff652ccb18a0b1cf95abbe20888c5effd2df450dd99f37'
  to: '0xd7b4f6251d56b2597b38b91c013febece0e12fe7'
  ok: true
  says: a staker unlocked an NFT with a direct call about six weeks before the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7b4f625, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NinjaLock: a staker signs a rescue of its locked NFT, only the support role sends it, and unlock()
    needs no signature after 120 days: PQ-19, INFORMATIONAL, liveness, no-vouch. All 186 locks held at the block
    are past 120 days. The refuter agreed; nothing changed.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. NinjaLock: a staker signs a rescue of its locked NFT, only the support role sends it, and unlock() needs no signature after 120 days: PQ-19, INFORMATIO"
  claims: "41ebf148c7bc1ac42b451b739f385e89c9122058f96e765d731c4813891721b5"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the support role sends rescue and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "a7fcaed910d1c8117bf20548873e7f399e2d411a0a80f7db1f08d68328dfea05"
related: []
---

## What happens

NinjaLock locks users' Ninja Squad NFTs for 120 days. Its rescue, open today, sends an NFT to a new address if the staker signs. The support role sends the call and earns nothing, so no-vouch stays. After 120 days, unlock() still works.

## Evidence

- [rescue()](https://etherscan.io/address/0xd7b4f6251d56b2597b38b91c013febece0e12fe7#code) accepts calls from the support role only and needs a signature that recovers to the staker.
- [unlock()](https://etherscan.io/address/0xd7b4f6251d56b2597b38b91c013febece0e12fe7#code) returns the NFT to the staker's own address after 120 days, with no signature.
- The contract holds 186 [Ninja Squad NFTs](https://etherscan.io/token/0x8c186802b1992f7650ac865d4ca94d55ff3c0d17?a=0xd7b4f6251d56b2597b38b91c013febece0e12fe7).

## Reviewer notes

### Mechanism

rescue() (NinjaLock, lines 98-109) is limited to SUPPORT_ROLE. It reads the staker's locked token and calls checkRescuePermit (Rescuable, lines 34-49), which recovers an EIP-712 signature over staker, recipient and nonce with ECDSA.recover and requires the result to equal the staker. There is no ERC-1271 path. It then transfers the NFT to the recipient the staker signed for. With real code at the staker the recovery returns nothing and the call reverts; an EIP-7702 delegation still recovers. The staker is the one who loses, and an account without the support role cannot send rescue(). The support role sends rescue() and earns nothing (the NFT moves from the contract to the recipient and the sender is paid nothing (check rescue-body)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. Without a signature: unlock() (lines 58-68) sends the NFT to the staker once 120 days have passed, and forceUnlock() (lines 70-78) lets the default admin send it to the staker at any time. Neither can name another recipient, so a staker who wants the NFT elsewhere moves it afterwards. During the 120 days of a new lock, the signed rescue and the admin's forceUnlock are the ways out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause or a sale window on the rescue path: rescue() has only the role check, the locked-token check and the signature check, and a support account's call reaches the signature check at the block.
- Ruled out: stakers still inside the 120 days: the owner and lock time of each of the 186 held NFTs were read one by one at the block; the latest lock is of 2024-10-21, so unlock() is open to all of them. New locks remain possible.
- Ruled out: a staker who is also support: the one support account identified has no locked NFT. Role holders can be listed only from events, which were not read.
- Stays no-vouch: the support role sends rescue() and earns nothing (check rescue-body).
- Ruled out: a sign that rescue() was used: none was found. The nonces of the current stakers are all 0, but that says nothing about stakers whose NFT has left.
- Ruled out: other ways for support to move a locked NFT: rescueNinja() refuses a token that has a recorded staker, and rescueERC721() refuses this collection.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
