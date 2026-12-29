---
id: bridgecommittee-e528717b-signer-upgrade-only
format: 2
title: Bridge releases lock for good if all three committee members take real code
status: candidate
severity: HIGH
justification: 'Users can''t make a member vouch; if enough move, the bridge''s money locks unless the members sign an upgrade first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe528717b25959fe5f93a8301bb489b609dd767cb'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0xcac8bc2be88f8456822f0f23b4d614b51ce199d9#code
  proxy_of: '0xcac8bc2be88f8456822f0f23b4d614b51ce199d9'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Sign an upgrade that can replace a member's key, and replace it, before that member's account takes real
  code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xe528717b25959fe5f93a8301bb489b609dd767cb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xcac8bc2be88f8456822f0f23b4d614b51ce199d9'
  says: the proxy runs BridgeCommittee 0xcac8…9d9
  for:
  - notes
- id: purpose
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/BridgeCommittee.sol
  lines:
  - 9
  - 10
  has: responsible for signing messages used to update various bridge state including the committee itself.
  says: the committee members sign the bridge's messages
  for:
  - what
- id: recover
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/BridgeCommittee.sol
  line: 92
  has: (signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: stake
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/BridgeCommittee.sol
  lines:
  - 94
  - 95
  has: 'require(committeeStake[signer] > 0, "BridgeCommittee: Signer has no stake");'
  says: the recovered address must be a stored member with stake
  for:
  - evidence-1
  - what
- id: quorum
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/BridgeCommittee.sol
  line: 105
  has: 'require(approvalStake >= requiredStake, "BridgeCommittee: Insufficient stake amount");'
  says: the signers' stake must reach the message type's requirement
  for:
  - evidence-1
  - what
- id: initwrite
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/BridgeCommittee.sol
  line: 51
  has: committeeStake[committee[i]] = stake[i];
  says: member stakes are written here in initialize, and nowhere else
  for:
  - action
  - justification
  - what
- id: initializer
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/BridgeCommittee.sol
  lines:
  - 30
  - 32
  has: initializer
  says: initialize can run only once
  for:
  - what
- id: initdone
  storage: '0xe528717b25959fe5f93a8301bb489b609dd767cb'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: upgrade
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/utils/CommitteeUpgradeable.sol
  lines:
  - 47
  - 50
  has: verifyMessageAndSignatures(message, signatures, BridgeUtils.UPGRADE)
  says: upgradeWithSignatures upgrades on a committee-signed upgrade message
  for:
  - action
  - justification
  - what
- id: authorize
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/utils/CommitteeUpgradeable.sol
  line: 73
  has: 'require(_upgradeAuthorized, "CommitteeUpgradeable: Unauthorized upgrade");'
  says: an upgrade is allowed only after the signed path sets the flag
  for:
  - action
- id: upstake
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/utils/BridgeUtils.sol
  line: 59
  has: uint32 public constant UPGRADE_STAKE_REQUIRED = 5001;
  says: an upgrade needs 5,001 stake
  for:
  - action
  - evidence-2
  - justification
  - what
- id: txstake
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: contracts/utils/BridgeUtils.sol
  line: 56
  has: uint32 public constant TRANSFER_STAKE_REQUIRED = 3334;
  says: a token transfer needs 3,334 stake
  for:
  - evidence-2
- id: m0
  call: '0xe528717b25959fe5f93a8301bb489b609dd767cb'
  fn: committeeStake(address)(uint16)
  args:
  - '0x74035bc3c9699d019dc8e952d3bf0a379e219807'
  is: '3334'
  says: member 0x7403…9807 holds 3,334 stake
  for:
  - evidence-2
  - justification
- id: m1
  call: '0xe528717b25959fe5f93a8301bb489b609dd767cb'
  fn: committeeStake(address)(uint16)
  args:
  - '0x16b790be08e44b9b948e6de5176ddafb31e3d822'
  is: '3334'
  says: member 0x16b7…d822 holds 3,334 stake
  for:
  - evidence-2
  - justification
- id: m2
  call: '0xe528717b25959fe5f93a8301bb489b609dd767cb'
  fn: committeeStake(address)(uint16)
  args:
  - '0xe6543d1689dde4f29cc86ad94d51b777ed82534e'
  is: '3334'
  says: member 0xe654…534e holds 3,334 stake
  for:
  - evidence-2
  - justification
- id: c0
  code: '0x74035bc3c9699d019dc8e952d3bf0a379e219807'
  is: empty
  says: member 0x7403…9807 has no code
  for:
  - evidence-2
- id: c1
  code: '0x16b790be08e44b9b948e6de5176ddafb31e3d822'
  is: empty
  says: member 0x16b7…d822 has no code
  for:
  - evidence-2
- id: c2
  code: '0xe6543d1689dde4f29cc86ad94d51b777ed82534e'
  is: empty
  says: member 0xe654…534e has no code
  for:
  - evidence-2
- id: n0
  nonce: '0x74035bc3c9699d019dc8e952d3bf0a379e219807'
  is: 0
  says: member 0x7403…9807 has sent no transaction; presumed live
  for:
  - notes
- id: upnonce
  call: '0xe528717b25959fe5f93a8301bb489b609dd767cb'
  fn: nonces(uint8)(uint64)
  args:
  - 5
  is: '0'
  says: no upgrade message has been executed
  for:
  - notes
- id: deploy
  tx: '0x4ac4cc17359edc16120c0627f8fe2d0fbaf0a48c30184d3343a18003391673e9'
  ok: true
  says: the proxy's creation, whose initialize call sets the three members
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe528717b25959fe5f93a8301bb489b609dd767cb'
  is: '0'
  says: the committee holds no ETH
  for:
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000cac8bc2be88f8456822f0f23b4d614b51ce199d9000000000000000000000000000000000000000000000000000000000000039e0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000058f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001eb10000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x505e6c0e03f9d933c5834dffc7b925b7e3d9be2ec9be6162eedf93ac341e52d7"
  says: "this contract's code, its 3 immutable words zeroed, hashes to this"
  for: [action, evidence-1, evidence-2, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000de7abd5d94c926a4fce924cfecf9d28580adfb10000000000000000000000000000000000000000000000000000000000000039e0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000058f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001eb10000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x505e6c0e03f9d933c5834dffc7b925b7e3d9be2ec9be6162eedf93ac341e52d7"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, evidence-2, justification, what]
- id: bridge
  call: "0xd5e3c26d9fd7004efe5811ad5d7291e4f6484449"
  fn: "committee()(address)"
  is: "0xe528717b25959fe5f93a8301bb489b609dd767cb"
  says: "a bridge names this contract as its committee"
  for: [what, justification, notes]
- id: vault-owner
  call: "0x65a82bd170714d622109a963d6b534d84c12e650"
  fn: "owner()(address)"
  is: "0xd5e3c26d9fd7004efe5811ad5d7291e4f6484449"
  says: "the vault belongs to that bridge"
  for: [justification, notes]
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x65a82bd170714d622109a963d6b534d84c12e650"]
  is: 0
  says: "the vault holds no USDC"
  for: [notes]
- id: vault-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x65a82bd170714d622109a963d6b534d84c12e650"]
  is: 0
  says: "the vault holds no USDT"
  for: [notes]
- id: vault-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x65a82bd170714d622109a963d6b534d84c12e650"]
  is: 0
  says: "the vault holds no WETH"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e528717b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signer-upgrade-only: the bridge committee''s three members (3,334 stake each, set by the
    proxy''s creation calldata) are written only in initialize, so a member whose account takes real code can be
    replaced only by an upgrade signed by 5,001 stake, which two members can still give. PQ-17 INFORMATIONAL, candidate:
    which bridge trusts this committee and what it holds stay open. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; committee keys replaceable only by a majority-stake upgrade, a migration notice at INFORMATIONAL kept as a candidate with its open question."
  claims: "e0d3d71de97a9a68b449ba734f3d1faaf0eaa36633a149cdaed5827881d7dc1c"
related: []
---

## What happens

Three members with equal stake sign this bridge committee's releases with ECDSA. If two take real code, no upgrade passes, and if all three do, no release either. Only an upgrade that two of them sign replaces a member. Users can't make a member vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xde7abd5d94c926a4fce924cfecf9d28580adfb10#code) recovers each signature with ECDSA and adds the stake of the stored member it matches.
- Members [0x7403…9807](https://etherscan.io/address/0x74035bc3c9699d019dc8e952d3bf0a379e219807), 0x16b7…d822 and 0xe654…534e hold 3,334 stake each and have no code; a transfer needs 3,334, an upgrade 5,001.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running BridgeCommittee 0xcac8…9d9. verifySignatures (BridgeCommittee.sol lines 75-106) recovers each 65-byte signature with ECDSA.tryRecover over the hash of the bridge message, requires the recovered address not blocklisted and with stake above zero, and sums the stake against the type's requirement (BridgeUtils.sol lines 56-63: 3,334 for a token transfer, 5,001 for an upgrade). Under EIP-8151 a member with real code recovers address(0), which has no stake, so the whole call reverts unless that signature is left out. committeeStake is written only in initialize (line 51), which ran once (initializer at line 32; the Initializable slot reads 1). updateBlocklistWithSignatures only blocks addresses, it adds none. upgradeWithSignatures (CommitteeUpgradeable.sol lines 47-65) needs an UPGRADE message signed by 5,001 stake, then sets the flag that _authorizeUpgrade (lines 72-75) requires; it is the only way to change the member set. The proxy's creation transaction 0x4ac4…73e9 calls initialize with three members of 3,334 stake each (total 10,002, minimum 6,667); the stake reads confirm the three. With one member migrated, the two others still hold 6,668 and can upgrade; with two migrated, no upgrade can pass. No upgrade has happened yet (nonces(5) is 0). The three members have no code and nonce 0, so they are presumed live. Relayers bring the signatures; users lose when too few count. Unfixed: third-party. Like bridgeimplementation-3ee18b22, rated HIGH: users' funds would lock for good, and only an upgrade the members sign first prevents it.

### Checks

- The code has no verified source of its own. Its lines are read at 0xde7abd5d, which runs the same code but for three immutable words (`same-code`, `same-code-twin`).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for a member with code: verifySignatures has none (BridgeCommittee.sol lines 75-106).
- Ruled out: a setter for members: committeeStake and committeeIndex are written only in initialize (lines 51-52); the blocklist update only removes signing rights.
- Ruled out: re-initialization: the proxy's Initializable slot is 1 and initialize carries the initializer modifier.
- Who relies on it: the bridge 0xd5e3c26d, which the same deployer made 13 blocks later. Its vault 0x65a82bd1 holds no USDC, USDT or WETH, and nobody has called the bridge. The deployer used a later set: the bridge 0xa8d914cc with the committee 0x822779c4. The rating doesn't rest on use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again, checks re-run.
- 2026-12-28: from fixed/, INFORMATIONAL to HIGH: users lose and can't make a member vouch (#6011).
- 2026-12-28: title corrected: releases need all three to move (#6034).
- 2026-12-28: its open question answered (#6034).
- 2026-12-29: the vault's balances are now checks (batch 24, #6034).
