---
id: proxy-e9b023f4-rotate-signer-before-migrating
format: 2
title: Commoners mint signers must rotate keys before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint is closed now; reopened, it counts only listed signers, whose list the admin can change.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9b023f4bc13df9ae3cf052b4d170845ef83f225'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xe9b023f4bc13df9ae3cf052b4d170845ef83f225#code
  copies: 1
  admin: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Authorise a new signing key with setAuth before an authorised signer's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0xe9b023f4bc13df9ae3cf052b4d170845ef83f225'
  fn: name()(string)
  is: Commoners
  says: the contract reports its name
  for:
  - what
- id: impl
  storage: '0xe9b023f4bc13df9ae3cf052b4d170845ef83f225'
  slot: '0x0'
  is: '0x000000000000000000000000e45a1c734dd4234e928d3eafd4d948876b7d127f'
  says: the proxy's first slot holds the address whose code runs
  for:
  - what
- id: wlcall
  source: '0xe45a1c734dd4234e928d3eafd4d948876b7d127f'
  file: Commoners.sol
  line: 1779
  has: require(isValidSignature(msg.sender, signature), "invalid signature");
  says: whitelistMint requires a valid signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe45a1c734dd4234e928d3eafd4d948876b7d127f'
  file: Commoners.sol
  line: 1790
  has: address signer_ = hash.toEthSignedMessageHash().recover(signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: authmap
  source: '0xe45a1c734dd4234e928d3eafd4d948876b7d127f'
  file: Commoners.sol
  line: 1791
  has: return auth[signer_];
  says: the recovered signer must be in the authorised list, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xe45a1c734dd4234e928d3eafd4d948876b7d127f'
  file: Commoners.sol
  line: 1777
  has: require(saleStatus == 1, "wl is not active");
  says: whitelistMint needs sale status 1
  for:
  - justification
  - what
- id: sale
  call: '0xe9b023f4bc13df9ae3cf052b4d170845ef83f225'
  fn: saleStatus()(uint8)
  is: '0'
  says: the sale status reads 0, not in sale
  for:
  - justification
  - what
- id: setsale
  source: '0xe45a1c734dd4234e928d3eafd4d948876b7d127f'
  file: Commoners.sol
  lines:
  - 1699
  - 1702
  has: function setSaleStatus(uint8 status_) public {
  says: the sale status can be set to any value
  for:
  - what
- id: setsaleguard
  source: '0xe45a1c734dd4234e928d3eafd4d948876b7d127f'
  file: Commoners.sol
  line: 1700
  has: require(msg.sender == admin, "not admin");
  says: only the admin sets it
  for:
  - what
- id: setauth
  source: '0xe45a1c734dd4234e928d3eafd4d948876b7d127f'
  file: Commoners.sol
  lines:
  - 1734
  - 1737
  has: auth[add] = isAuth;
  says: setAuth changes the authorised list
  for:
  - action
  - justification
- id: setauthguard
  source: '0xe45a1c734dd4234e928d3eafd4d948876b7d127f'
  file: Commoners.sol
  line: 1735
  has: require(msg.sender == admin);
  says: only the admin changes the list
  for:
  - action
- id: admin
  call: '0xe9b023f4bc13df9ae3cf052b4d170845ef83f225'
  fn: admin()(address)
  is: '0x77E4F140C21C50eFDD763A9c0da17785EC9dDeB9'
  says: the admin address
  for:
  - action
  - what
- id: admincode
  code: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  is: empty
  says: the admin account has no code
  for:
  - action
- id: adminnonce
  nonce: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
- id: init
  call: '0xe9b023f4bc13df9ae3cf052b4d170845ef83f225'
  fn: initialized()(bool)
  is: 'true'
  says: the proxy was initialized
  for:
  - notes
- id: supply
  call: '0xe9b023f4bc13df9ae3cf052b4d170845ef83f225'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token was minted through it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e9b023f4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Commoners proxy running verified implementation 0xe45a1c73: whitelistMint recovers the signer
    with ECDSA and accepts it only if auth[signer]; no ERC-1271 path. The admin (a live account) changes signers
    with setAuth, so it breaks only if a signer migrates unprepared: a migration notice, PQ-17 INFORMATIONAL (was
    LOW). The mint is closed (saleStatus 0) and the admin can reopen it. The other Commoners proxy 0x808e27b5 runs
    other code and has its own card. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (Commoners.sol:1779) accepts only auth[recovered signer] (1788-1791), no ERC-1271; saleStatus reads 0 and admin-only setSaleStatus/setAuth (1699, 1734) reopen and rotate"
  claims: "a378a897bd4f2a636c9d070c802d1946491a8bffac0975f9a0be0462cec18845"
related: []
---

## What happens

Commoners checks a whitelist mint by recovering the signer with ECDSA and requiring that signer to be in its authorised list. A signer whose account takes real code stops being recovered; an EIP-7702 delegation keeps working. Mint is not open now; the admin can reopen it.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xe45a1c734dd4234e928d3eafd4d948876b7d127f#code) accepts a signature only if its recovered signer is in the authorised list.

## Reviewer notes

### Mechanism

The proxy delegates every call to the implementation in its first slot (0xe45a1c73, Commoners). whitelistMint (line 1776) requires saleStatus == 1 (line 1777) and isValidSignature(msg.sender, signature) (line 1779), which recovers the signer of keccak256('whitelist', user) with OpenZeppelin ECDSA (line 1790) and returns auth[signer_] (line 1791). No ERC-1271 branch. saleStatus reads 0 at the block (not in sale); setSaleStatus (lines 1699-1702) lets the admin set it again. setAuth (lines 1734-1737) lets the admin add or remove signers. The admin, read through the proxy, is an account with no code that has sent 340 transactions, and is itself in the auth list.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: isValidSignature recovers and looks up auth[signer_] directly (lines 1788-1791).
- Ruled out: a closed path: saleStatus reads 0, but the live admin can set it to 1 with setSaleStatus, so the path is dormant, not closed.
- Ruled out: an unused address: initialized() reads true and totalSupply() reads 1, so the proxy was set up and used.
- Ruled out: a fixed gas amount: the recovery goes through the ECDSA library with the full gas of the call.
- Ruled out: the other Commoners proxy 0x808e27b5 runs a different implementation (0xccd75706) and has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
