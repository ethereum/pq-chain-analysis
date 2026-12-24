---
id: vowbridge-f2e6e9e5-signer-quorum
format: 2
title: "Bridge pays claims on a third of its authors' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "Forging a third of the authors' keys pays out its tokens; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf2e6e9e5b35a951b003bb560e66377e685a4718c"
  name: "VOWBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf2e6e9e5b35a951b003bb560e66377e685a4718c#code
  proxy_of: "0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xcba20d1624005491a015ee41c56aaf9918ef8159"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum author signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  file: "contracts/VOWBridge.sol"
  line: 552
  has: "? t1AddressToId[ecrecover(ethSignedPrefixMsgHash, v, r, s)]"
  says: "each confirmation is recovered with ecrecover and mapped to a stored author id"
  for: [what, evidence-1, action]
- id: "lower"
  source: "0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  file: "contracts/VOWBridge.sol"
  line: 305
  has: "_verifyConfirmations(true, lowerHash, proof[LOWER_DATA_LENGTH:]);"
  says: "claimLower verifies the authors' signatures on the lower proof"
  for: [what, evidence-1]
- id: "release"
  source: "0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  file: "contracts/VOWBridge.sol"
  line: 306
  has: "_releaseFunds(token, amount, recipient);"
  says: "after the confirmations pass, claimLower pays the proof's recipient"
  for: [what, evidence-1, whose]
- id: "quorum"
  source: "0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  file: "contracts/VOWBridge.sol"
  line: 469
  has: "required -= (required * 2) / 3;"
  says: "the confirmations required are the active authors minus two thirds rounded down, a third rounded up"
  for: [what, evidence-1, justification]
- id: "add"
  source: "0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  file: "contracts/VOWBridge.sol"
  line: 179
  has: "_verifyConfirmations(false, keccak256(abi.encode(t1PubKey, t2PubKey, expiry, t2TxId)), confirmations);"
  says: "addAuthor adds an author key once the authors' quorum confirms"
  for: [notes]
- id: "liftfrom"
  source: "0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  file: "contracts/VOWBridge.sol"
  line: 246
  has: "IERC20(token).safeTransferFrom(msg.sender, address(this), amount);"
  says: "users lift their own tokens into the bridge"
  for: [what, whose]
- id: "lowering-on"
  call: "0xf2e6e9e5b35a951b003bb560e66377e685a4718c"
  fn: "loweringEnabled()(bool)"
  args: []
  is: "true"
  says: "claimLower is switched on at the block"
  for: [what]
- id: "authors-on"
  call: "0xf2e6e9e5b35a951b003bb560e66377e685a4718c"
  fn: "authorsEnabled()(bool)"
  args: []
  is: "true"
  says: "publishRoot, addAuthor and removeAuthor are switched on at the block"
  for: [notes]
- id: "owner"
  call: "0xf2e6e9e5b35a951b003bb560e66377e685a4718c"
  fn: "owner()(address)"
  args: []
  is: "0xcba20d1624005491a015ee41c56aaf9918ef8159"
  says: "the owner who can toggle the paths and upgrade"
  for: [evidence-3]
- id: "lowerguard"
  source: "0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  file: "contracts/VOWBridge.sol"
  line: 286
  has: "function claimLower(bytes calldata proof) external onlyWhenLoweringEnabled lock {"
  says: "claimLower runs only while lowering is enabled"
  for: [what]
- id: "toggle"
  source: "0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  file: "contracts/VOWBridge.sol"
  line: 157
  has: "function toggleLowering(bool state) external onlyOwner {"
  says: "the owner can switch lowering off and on"
  for: [notes]
- id: "recent"
  tx: "0x90037cfa86049639afbbd8e0e07fcf255340c9eed026eb37b3453e14c861ea6b"
  to: "0xf2e6e9e5b35a951b003bb560e66377e685a4718c"
  ok: true
  says: "a claimLower succeeded in block 26,696,523"
  for: [evidence-2]
- id: "do-upgrade"
  call: "0xf2e6e9e5b35a951b003bb560e66377e685a4718c"
  data: "0x3659cfe60000000000000000000000003aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  from: "0xcba20d1624005491a015ee41c56aaf9918ef8159"
  is: "0x"
  says: "an upgrade passes when 0xcba2…8159 calls it"
  for: [evidence-3, justification, action, notes]
- id: "do-upgrade-other"
  call: "0xf2e6e9e5b35a951b003bb560e66377e685a4718c"
  data: "0x3659cfe60000000000000000000000003aaaebb6a7d1725289827a475af7c2ee6d8d26a9"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- vowbridge-f2e6e9e5-rotate-signer-before-migrating
---

## What happens

This bridge holds tokens that users moved to another chain and pays them back when a third of its active authors sign with ECDSA. Anyone can submit a claim. A quantum attacker who derives those keys can sign claims of everything to any address.

## Evidence

- [claimLower](https://etherscan.io/address/0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9#code) recovers each author's signature with ecrecover and then pays the recipient.
- [A signed claim](https://etherscan.io/tx/0x90037cfa86049639afbbd8e0e07fcf255340c9eed026eb37b3453e14c861ea6b) went through in December 2026.
- The [owner](https://etherscan.io/address/0xcba20d1624005491a015ee41c56aaf9918ef8159) can upgrade the code.

## Reviewer notes

### Mechanism

claimLower (VOWBridge 286-309) calls _verifyConfirmations: each 65-byte confirmation goes through ecrecover (552) to an author id, and the active authors minus two thirds of them, rounded down (469), must confirm. _releaseFunds then pays the recipient. publishRoot, addAuthor and removeAuthor take the same confirmations, so forged keys also change the authors. The owner switches lowering off and authorises upgrades. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 708 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xcba20d1624005491a015ee41c56aaf9918ef8159
- the verified source of 0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9 can upgrade: _authorizeUpgrade in VOWBridge does not always revert
- Sourcify for 0xf2e6e9e5b35a951b003bb560e66377e685a4718c: verified, name ERC1967Proxy
- Sourcify for 0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9: verified, name VOWBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $1
- Ruled out: a caller check on claims: claimLower has none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
