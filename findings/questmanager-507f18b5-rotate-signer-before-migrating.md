---
id: questmanager-507f18b5-rotate-signer-before-migrating
format: 2
title: Quest and airdrop claims stop if the admin key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin account takes real code; the owner can set a new admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  name: QuestManager
  code: verified
  code_url: https://etherscan.io/address/0x507f18b55ed505395bc3d576b37d8beeb0767ebc#code
  copies: 2
  family: 2e9f603ee66e05986759a2c7e0c91991
  admin: '0x197537e2b1f3370374f850840ddb1f3f8f149890'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new admin key with setAdminWallet before the admin account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  file: contracts/QuestManager.sol
  lines:
  - 124
  - 127
  has: return ethSignedMessageHash.recover(sig) == adminWallet;
  says: _verify accepts a signature only when its ECDSA recovery equals the stored adminWallet
  for:
  - evidence-1
  - justification
  - what
- id: airdrop
  source: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  file: contracts/QuestManager.sol
  lines:
  - 61
  - 75
  has: require(_verify(messageHash, signature), "Invalid signature");
  says: claimAirdrop needs the admin's signature before it sends ETH to the caller
  for:
  - evidence-1
  - what
- id: quest
  source: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  file: contracts/QuestManager.sol
  lines:
  - 81
  - 96
  has: require(_verify(message, adminSig), "Invalid signature");
  says: claimQuest needs the admin's signature before it records the claim
  for:
  - evidence-1
  - what
- id: airdropbal
  source: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  file: contracts/QuestManager.sol
  line: 72
  has: require(nativeBalance > amount, "Insufficient balance");
  says: an airdrop claim needs the balance to exceed the amount
  for:
  - what
- id: zero
  source: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery from ecrecover is returned as an invalid-signature error
  for:
  - evidence-1
  - what
- id: zerorevert
  source: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on that error
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  file: contracts/QuestManager.sol
  lines:
  - 137
  - 140
  has: function setAdminWallet(address _adminAddress) external onlyOwner {
  says: the owner replaces adminWallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  file: contracts/QuestManager.sol
  lines:
  - 175
  - 181
  has: '(bool success, ) = payable(receiveFund).call{value: nativeBalance}("");'
  says: withdraw sends the whole ETH balance to receiveFund
  for:
  - whose
- id: onlyadmin
  source: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  file: contracts/QuestManager.sol
  line: 132
  has: require(adminWallet == msg.sender, "Caller is not the admin");
  says: the admin's functions check the caller, not a signature
  for:
  - whose
- id: admin
  call: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  fn: adminWallet()(address)
  is: '0xe7714650ae3408009614452f516bbe3efbbe5716'
  says: the admin key is 0xe771…5716
  for:
  - what
- id: admincode
  code: '0xe7714650ae3408009614452f516bbe3efbbe5716'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: adminnonce
  nonce: '0xe7714650ae3408009614452f516bbe3efbbe5716'
  is: 34
  says: the admin account has sent 34 transactions
  for:
  - notes
- id: deploy
  tx: '0x3b6adfd438845b3d0828c2d4d4ffd88759661280c9eb4f582cb4e9755ef8e776'
  ok: true
  says: the deployment transaction, sent by the admin account, succeeded
  for:
  - notes
- id: owner
  call: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  fn: owner()(address)
  is: '0x197537e2b1f3370374f850840ddb1f3f8f149890'
  says: the owner that can call setAdminWallet is 0x1975…9890
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x197537e2b1f3370374f850840ddb1f3f8f149890'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: receivefund
  call: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  fn: receiveFund()(address)
  is: '0x197537e2b1f3370374f850840ddb1f3f8f149890'
  says: withdrawals go to the owner's address
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  is: '0'
  says: the contract holds 0 ETH
  for:
  - what
- id: event1
  call: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  says: 'event id 1 is not stored: its times are 0 and exists is false'
  data: '0x1d645b120000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: no-events-added
  logs: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  topic: '0x9952cdbd76f51fd7262d8ca6fb997c8f93bafbeaa5b098865fa86d9c5945be5d'
  from: 24001050
  count: 0
  says: no quest event was ever added, from deployment to the block
  for:
  - what
- id: no-events-updated
  logs: '0x507f18b55ed505395bc3d576b37d8beeb0767ebc'
  topic: '0xdec0c072be7f169eb2bb4b8623c860aeea68e353d2d2d4982929b7e3744ba355'
  from: 24001050
  count: 0
  says: no quest event was ever updated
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
- who: r-507f18b5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title / what-3: the contract is dormant and the card states only half of it. No quest event has
    ever been added, so claimQuest reverts (''Event not found'') for every id today, and it holds 0 ETH so no airdrop
    can pay. The card should say both claim paths are dormant at the block and restart only when the admin adds
    an event or someone funds it, e.g. title ''Dormant quest and airdrop contract: claims would stop if the admin
    key''s account takes real code''. (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QuestManager: airdrops and quest claims need an ECDSA signature from the stored adminWallet (0xe771,
    no code); no ERC-1271. The owner 0x1975 (no code) can replace it with setAdminWallet. Dormant: it holds no ETH,
    and no EventAdded or EventUpdated log exists since deployment, so every claim fails today; the admin can add
    an event, or anyone can fund it. LOW -> INFORMATIONAL PQ-17, liveness. Reader''s corrections: answered the author''s
    question from the contract''s own logs (checks no-events-added and no-events-updated), extended the mechanism,
    and, after the refuter objected, rewrote What happens to say that both claim paths are dormant.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms admin-only ECDSA claims and owner signer rotation; pinned checks establish dormant, reopenable paths with zero ETH and no events; no duplicate exists."
  claims: "80d121a021d968f5cc637a96175c7ac86bec57381c51dfab3f4c77327fc216c1"
related: []
---

## What happens

QuestManager pays ETH airdrops and records quest claims only on an ECDSA signature from its stored admin key. If that key takes real code, claims revert until the owner sets a new admin; an EIP-7702 delegation still works. It is dormant: no ETH for airdrops, and no quest event was ever added.

## Evidence

- [claimAirdrop and claimQuest](https://etherscan.io/address/0x507f18b55ed505395bc3d576b37d8beeb0767ebc#code) accept a signature only if it recovers to adminWallet; a zero recovery reverts.
- The [owner](https://etherscan.io/address/0x197537e2b1f3370374f850840ddb1f3f8f149890) replaces the admin key with setAdminWallet.

## Reviewer notes

### Mechanism

claimAirdrop (lines 61-79) and claimQuest (lines 81-99) build a hash of this address, the chain id, the caller and the claim, and call _verify (lines 124-127), which recovers the signature with OpenZeppelin ECDSA.recover and compares it with the stored adminWallet. ECDSA.recover calls ecrecover with all gas and reverts with ECDSAInvalidSignature when the recovery is zero (ECDSA.sol lines 148-150, 172-173); under EIP-8151 every signature of an admin account with real code recovers zero, so every claim reverts. setAdminWallet (lines 137-140, onlyOwner) replaces the key; the owner is an account without code at the block. claimAirdrop also needs the balance to exceed the amount (line 72); the contract holds no ETH, and anyone can fund it through receive (line 186), so the airdrop path is dormant until funded. claimQuest needs a stored event whose window holds the block time (lines 83-84); the admin adds events with addEvent. The admin's own functions (addEvent, updateEvent, withdraw) check msg.sender, not a signature, and keep working after the admin account takes real code. No EventAdded or EventUpdated log exists from deployment (block 24,001,050) to the block, so no quest event is active and quest claims are dormant too; the admin can add one with addEvent.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an admin with code: _verify compares only the ECDSA recovery with adminWallet (lines 124-127).
- Ruled out: a direct path for users: claimAirdrop and claimQuest have no branch without the admin's signature; the admin's direct functions do not claim for users.
- Ruled out: key unset or already a contract: adminWallet is 0xe7714650ae3408009614452f516bbe3efbbe5716, an account without code with nonce 34; it sent the deployment transaction 0x3b6adfd438845b3d0828c2d4d4ffd88759661280c9eb4f582cb4e9755ef8e776.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all gas; no fixed gas amount.
- Ruled out: an implementation behind proxies: no proxy slot is set; the address keeps its own owner and admin in storage.
- Ruled out: quest event id 1: getEventInfo returns zero times and exists false; other ids need the logs (see the question).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
