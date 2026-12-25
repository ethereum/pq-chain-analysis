---
id: avnbridge-f05df39f-signer-quorum
format: 2
title: "Aventus bridge pays claims on two of six authors' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pay out its tokens; the owner Safe can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  name: "AVNBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf05df39f745a240fb133cc4a11e42467fab10f1f#code
  proxy_of: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdec28a1398bf876ecdb9c59b6022964565f7522d"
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
- id: "recover"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  line: 818
  has: "? t1AddressToId[ecrecover(ethSignedPrefixMsgHash, v, r, s)]"
  says: "each confirmation is recovered with ecrecover and the recovered address is looked up in the stored author table"
  for: [what, evidence-1, justification, action]
- id: "table"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  line: 77
  has: "mapping(address => uint256) public t1AddressToId;"
  says: "the recovered address is compared with a stored map from Ethereum address to author id"
  for: [evidence-1]
- id: "active"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  line: 934
  has: "if (!authorIsActive[authorId]) {"
  says: "a confirmation counts only for an author id that is active or still registered"
  for: [evidence-1]
- id: "quorum"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  line: 855
  has: "required = (numActiveAuthors + 2) / 3;"
  says: "the confirmations required are a third of the active authors, rounded up"
  for: [what, evidence-1, justification]
- id: "lower"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  line: 796
  has: "_verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);"
  says: "claiming a lower verifies the authors' confirmations of the tier-2 data"
  for: [what, evidence-1]
- id: "rotate"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  lines: [315, 338]
  has: "function rotateT1(uint256[] calldata ids, address[] calldata newAddresses) external onlyOwner"
  says: "rotateT1 is owner-only and takes an author id and a new Ethereum address, with no confirmation asked"
  for: [evidence-3]
- id: "owner"
  call: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  fn: "owner()(address)"
  is: "0xdEC28A1398bF876eCDb9C59B6022964565F7522D"
  says: "the account that can call rotateT1"
  for: [evidence-3]
- id: "safe"
  call: "0xdec28a1398bf876ecdb9c59b6022964565f7522d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that needs two signatures"
  for: [evidence-3]
- id: "safe-owners"
  call: "0xdec28a1398bf876ecdb9c59b6022964565f7522d"
  fn: "getOwners()(address[])"
  is: ["0xB4eDCECD26F08b9008712Ca24B1966EA8eB06180", "0x1C86a3e2249Ab40183f63De878e54c82201448a7", "0xC675cAcdC7568E08628958ee057D6D19184168CE"]
  says: "the owner Safe has three owners, so two of three signatures move it"
  for: [evidence-3]
- id: "authors"
  call: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  fn: "authorsEnabled()(bool)"
  is: true
  says: "author confirmations are switched on at the block, so the signed path is live"
  for: [notes]
- id: "nauthors"
  call: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  fn: "numActiveAuthors()(uint256)"
  is: 6
  says: "six authors are active, so two confirmations are required"
  for: [what, evidence-1, justification]
- id: "lift"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  line: 461
  has: "IERC20(token).safeTransferFrom(msg.sender, address(this), amount);"
  says: "users' tokens are deposited into this contract by a lift, so what it holds is users' funds"
  for: [what, whose]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf05df39f745a240fb133cc4a11e42467fab10f1f"]
  is: 1000000
  says: "the bridge holds 1 USDC of deposited tokens at the block"
  for: [what, whose]
- id: "team"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  line: 5
  has: "Aventus Network bridging contract"
  says: "the verified source names Aventus Network as the bridge's network"
  for: [what]
- id: "lowering"
  call: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  fn: "loweringEnabled()(bool)"
  is: true
  says: "lowering claims are switched on at the block, so the signed withdrawal path is live"
  for: [what]
- id: "recent"
  tx: "0x32edcd55b39aeab55bee658e9a361839d87d0658248f467b6c7b2fad29f06450"
  to: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  ok: true
  says: "a claimLower succeeded in block 26,690,052"
  for: [evidence-2]
- id: "do-upgrade"
  call: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  data: "0x3659cfe600000000000000000000000038872faddaf13876bfc60152d69f15f2bab85f36"
  from: "0xdec28a1398bf876ecdb9c59b6022964565f7522d"
  is: "0x"
  says: "an upgrade passes when 0xdec2…522d calls it"
  for: [evidence-3, justification, action, notes]
- id: "do-upgrade-other"
  call: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  data: "0x3659cfe600000000000000000000000038872faddaf13876bfc60152d69f15f2bab85f36"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
- id: "forge-claim"
  call: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  data: "0xa8f37db4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f6a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000beef00067932424242424242424242424242424242424242424242424242424242424242424200000000694305802e9466e6cf191fbcb7c91c2a353f46ea122fbe0b6d901be894b2ce3055d176fa11d72be67cb74095a257024f9ac1efb88e9b25889aff6cdea9798004cf558ae21b1a7dae9b1bdbac825820ce2c132a2b887a99717493292ec1822ac65eeb4f28cf0a591d94366a4db850eacb477a8704c2e57b24ca6f185f03c7ec739233e9537a1c00000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xf05df39f745a240fb133cc4a11e42467fab10f1f": {"stateDiff": {"0x286c48ca2e0b44d49df57a6050e8166a553b67d49034665b439d75a17d00c20d": "0x000000000000000000000000000000000000000000000000000000000000000b", "0xfe6f829287663578a64412447ec9d14ae6f6028e8d3e6a66909c071e0d67dfb5": "0x000000000000000000000000000000000000000000000000000000000000000c"}}}
  is: "0x"
  says: "a claim of its 1 USDC to another address, signed by two test keys mapped to active authors 11 and 12, is accepted"
  for: [what, evidence-1, justification, notes]
- id: "forge-claim-refused"
  call: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  data: "0xa8f37db4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f6a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000beef00067932424242424242424242424242424242424242424242424242424242424242424200000000694305802e9466e6cf191fbcb7c91c2a353f46ea122fbe0b6d901be894b2ce3055d176fa11d72be67cb74095a257024f9ac1efb88e9b25889aff6cdea9798004cf558ae21b1a7dae9b1bdbac825820ce2c132a2b887a99717493292ec1822ac65eeb4f28cf0a591d94366a4db850eacb477a8704c2e57b24ca6f185f03c7ec739233e9537a1c00000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x409c8aac"
  says: "the same claim reverts with BadConfirmations while the test keys are not authors"
  for: [what, evidence-1]
- id: "lock-period"
  storage: "0xf05df39f745a240fb133cc4a11e42467fab10f1f"
  slot: 225
  is: "0x000000000000000000000000000000000000000000000000000000000002a300"
  says: "lowerLockPeriod is 172,800 seconds, two days"
  for: [what, notes]
- id: "lock-src"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  lines: [565, 572]
  has: "pendingLowers[lowerId] = PendingLower(token, unlockTime, false, recipient, t2Sender, amount);"
  says: "with a lock period set, a claim is held as pending until it ends instead of paying at once"
  for: [what, notes]
- id: "freeze-src"
  source: "0x38872faddaf13876bfc60152d69f15f2bab85f36"
  file: "contracts/AVNBridge.sol"
  line: 267
  has: "function freezeLowers(uint32[] calldata lowerIds) external onlyOwner {"
  says: "the owner can freeze pending claims"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: forge-claim is accepted on two test keys mapped to active authors and forge-claim-refused reverts otherwise; lock-period, lock-src and freeze-src back the two-day hold the owner can freeze; MEDIUM by step 3 (an upgrade)."
  claims: "aaf64c1537e1ff52188a310d093426dfa00434fc70bd9a3c438af49a0a6e0300"
related:
- avnbridge-f05df39f-rotate-signer-before-migrating
---

## What happens

This bridge holds tokens that users moved to the Aventus network and pays them back when two of its six authors sign with ECDSA. A quantum attacker who derives two of those keys can sign claims of everything to any address; each waits two days, while the owner can freeze it.

## Evidence

- [claimLower](https://etherscan.io/address/0x38872faddaf13876bfc60152d69f15f2bab85f36#code) recovers each author's signature with ecrecover and needs a third of the active authors.
- [A signed claim](https://etherscan.io/tx/0x32edcd55b39aeab55bee658e9a361839d87d0658248f467b6c7b2fad29f06450) went through in December 2026.
- The [owner](https://etherscan.io/address/0xdec28a1398bf876ecdb9c59b6022964565f7522d), a Safe of two of three owners, can upgrade the code and replace authors' keys.

## Reviewer notes

### Mechanism

_verifyConfirmations (AVNBridge.sol 908-960) recovers each confirmation with ecrecover (799-819), maps the address to an active author id and needs (numActiveAuthors + 2) / 3 of them, two of six. A lower is then held for lowerLockPeriod (two days), when the owner can freeze it, and releaseLower pays its recipient. Roots and author changes take the same confirmations. rotateT1 and the upgrade are the owner's. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x38872faddaf13876bfc60152d69f15f2bab85f36
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xdec28a1398bf876ecdb9c59b6022964565f7522d
- the verified source of 0x38872faddaf13876bfc60152d69f15f2bab85f36 can upgrade: _authorizeUpgrade in AVNBridge does not always revert
- Sourcify for 0xf05df39f745a240fb133cc4a11e42467fab10f1f: verified, name ERC1967Proxy
- Sourcify for 0x38872faddaf13876bfc60152d69f15f2bab85f36: verified, name AVNBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $1
- Ruled out: one confirmation being enough for a claim: two are needed while six authors are active.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; two test keys set as active authors get a claim accepted; the card now says claims wait two days and the owner can freeze them.
