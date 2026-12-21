---
id: wrappedtoken-bbc68227-signed-shortcut-lost
format: 2
title: Naka token holders whose accounts take real code lose permit but keep approve
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve from the holder's own account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbc68227682af6af530e0b45b5236e3ad347302b'
  name: WrappedToken
  code: verified
  code_url: https://etherscan.io/address/0xbbc68227682af6af530e0b45b5236e3ad347302b#code
  copies: 7
  family: 004fdcb8f7b1875a33d8f399c6171d77
  upgradeable: 'no'
  admin: '0x03261a78402c139dc73346f13cd2cb301105efa3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once your account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0xbbc68227682af6af530e0b45b5236e3ad347302b'
  file: WrappedToken.sol
  lines:
  - 1826
  - 1827
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires the named owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xbbc68227682af6af530e0b45b5236e3ad347302b'
  file: WrappedToken.sol
  lines:
  - 335
  - 337
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance directly
  for:
  - action
  - justification
  - what
- id: mint
  source: '0xbbc68227682af6af530e0b45b5236e3ad347302b'
  file: WrappedToken.sol
  line: 1867
  has: function mint(address account, uint amount) external onlyOwner {
  says: the owner can mint
  for:
  - what
- id: supply
  call: '0xbbc68227682af6af530e0b45b5236e3ad347302b'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: owner
  call: '0xbbc68227682af6af530e0b45b5236e3ad347302b'
  fn: owner()(address)
  args: []
  is: '0x03261a78402c139dc73346f13cd2cb301105efa3'
  says: the owner at the block
  for:
  - what
- id: ownercode
  code: '0x03261a78402c139dc73346f13cd2cb301105efa3'
  is: contract
  says: the owner is a contract, not a dead address
  for:
  - what
- id: no-1271
  bytecode: '0xbbc68227682af6af530e0b45b5236e3ad347302b'
  has: 1626ba7e
  absent: true
  says: the token has no ERC-1271 path
  for:
  - notes
- id: bridge-impl
  storage: '0x03261a78402c139dc73346f13cd2cb301105efa3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bd0adb3ee21e0a75d3021384177238883d69e883'
  says: the bridge is an EIP-1967 proxy
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrappedToken NakaChain (NAKA; verified): permit accepts only an ECDSA signature recovering to
    the owner named in the call, no ERC-1271; approve does the same act directly. Re-rated LOW -> INFORMATIONAL
    PQ-19. Supply is zero and no call in 90 days; only its owner, a bridge contract behind an EIP-1967 proxy, may
    mint, so the token is dormant, not retired (the row''s 375 transactions and $2k are the 7-copy family''s). Reader
    correction from the refuter (unsure): what-3 no longer claims the bridge can still mint, only that minting is
    the owner''s alone (bridge-proxy check added).'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (WrappedToken.sol:1826-1827) requires ECDSA signer == owner, no 1271; approve (335-337) is the holder's direct path"
  claims: "9a19eb925a6bfd5a39d7ec3b6ce2b2b69a693d93dc0ca6c4eebbefceee842f11"
related: []
---

## What happens

The Naka token lets a holder approve a spender by an ECDSA permit signature or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply is zero; only its owner, a bridge contract behind an upgradeable proxy, may mint.

## Evidence

- [permit](https://etherscan.io/address/0xbbc68227682af6af530e0b45b5236e3ad347302b#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.

## Reviewer notes

### Mechanism

permit (lines 1811-1829) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner, then approves. There is no ERC-1271 path. approve (lines 335-339) sets the allowance for msg.sender directly, so a holder with real code keeps a direct path. mint (line 1867) is onlyOwner; the owner, set to the bridge contract in the constructor, is a contract at the block. totalSupply is 0 at block 26,438,999, and the dossier counts no call in the 90 days before it: the token is dormant, but its owner can mint again.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1811-1829).
- Ruled out: removal as not in use: supply and calls are zero, but the owner contract can still mint, so the path can reopen.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
