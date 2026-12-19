---
id: sharkzrewardsv1-a02382dc-rotate-signer-before-migrating
format: 2
title: Sharkz Rewards prize signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the signer moves to real code; an admin can replace the signer with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa02382dc3da107ab43748e7a9a8cd0df4868917e'
  name: SharkzRewardsV1
  code: verified
  code_url: https://etherscan.io/address/0x33d3d36e6f7b870c6bc6ba5b1b4e1ed49dcb324f#code
  proxy_of: '0x33d3d36e6f7b870c6bc6ba5b1b4e1ed49dcb324f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the prize signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0x33d3d36e6f7b870c6bc6ba5b1b4e1ed49dcb324f'
  file: contracts/sharkz-upgradeable/SharkzRewardsV1.sol
  lines:
  - 78
  - 89
  has: require(verifySignature(_signature, prizeData), "Invalid prize claim signature");
  says: claimPrize requires the signature check, then sends the prize to the caller
  for:
  - evidence-1
  - what
- id: recover
  source: '0x33d3d36e6f7b870c6bc6ba5b1b4e1ed49dcb324f'
  file: contracts/lib-upgradeable/712/EIP712WhitelistTypedUpgradeable.sol
  lines:
  - 70
  - 88
  has: return eip712Signer == _recoverSigner(_signature, _type);
  says: the signature is recovered with ECDSA and compared with the stored signer only
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x33d3d36e6f7b870c6bc6ba5b1b4e1ed49dcb324f'
  file: contracts/lib-upgradeable/712/EIP712WhitelistTypedUpgradeable.sol
  lines:
  - 59
  - 60
  has: function setSigner(address _addr) public onlyAdmin {
  says: an admin can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0xa02382dc3da107ab43748e7a9a8cd0df4868917e'
  fn: eip712Signer()(address)
  is: '0xdAd464430FDad967ED8a735650683D4ed1F8701f'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xdad464430fdad967ed8a735650683d4ed1f8701f'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: started
  call: '0xa02382dc3da107ab43748e7a9a8cd0df4868917e'
  fn: claimStarted()(bool)
  is: 'true'
  says: claiming is open at the block
  for:
  - what
- id: admin1
  call: '0xa02382dc3da107ab43748e7a9a8cd0df4868917e'
  fn: isAdmin(address)(bool)
  args:
  - '0x836909ce423fcc0020092fe7050d992fdf45c37e'
  is: 'true'
  says: 0x836909ce is an admin at the block
  for:
  - action
  - justification
- id: admin1nonce
  nonce: '0x836909ce423fcc0020092fe7050d992fdf45c37e'
  min: 1
  says: that admin has sent transactions
  for:
  - justification
- id: settx
  tx: '0xc22aa6ed781269a6da203220fe9e36f21f249b1773d76bc770fa2efccb0318e0'
  to: '0xa02382dc3da107ab43748e7a9a8cd0df4868917e'
  ok: true
  says: admin 0x836909ce set the current signer with setSigner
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
- who: r-a02382dc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SharkzRewardsV1 proxy (its implementation 0x33d3d36e was removed in review): ETH prizes pay only
    when a claim carries an ECDSA signature from one stored signer key, with no ERC-1271 path. Admins (live accounts)
    can replace it with setSigner. A migration notice: INFORMATIONAL (the row came in at LOW), impact liveness.
    Not a rated voucher finding: admins can already void outstanding prize signatures without the signer migrating
    (a new claim cycle, a pause or a withdrawal). The signer has never sent a transaction, so it is presumed live;
    claiming is open; it holds 0.0001 ETH. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Every claim holds: claimPrize (SharkzRewardsV1.sol:79) needs verifySignature, which only compares the recovered address with eip712Signer (712 lib:71). setSigner is onlyAdmin, the signer has no code, and claimStarted is true."
  claims: "79e10857b5675abeba85ffd06066958fd0bac9653b0c0a86514f6394ee2afb09"
related: []
---

## What happens

Sharkz Rewards pays an ETH prize when a claim carries an ECDSA signature from one stored signer key. Claiming is open at this block. If that signer's account moves to real code, every claim fails; an EIP-7702 delegation keeps working.

## Evidence

- [claimPrize](https://etherscan.io/address/0x33d3d36e6f7b870c6bc6ba5b1b4e1ed49dcb324f#code) pays only when the recovered address equals the stored signer, which admins can change with setSigner.

## Reviewer notes

### Mechanism

The proxy runs SharkzRewardsV1. claimPrize (lines 71-91) requires claimStarted and verifySignature over the claim event id and prize, then sends the prize in ETH to the caller. verifySignature (EIP712WhitelistTypedUpgradeable, lines 70-89) recovers an EIP-712 digest with ECDSA and compares it with eip712Signer. setSigner (lines 59-63) is onlyAdmin. At the block the signer is 0xdad46443 (no code, nonce 0), set by admin 0x836909ce; claimStarted is true; 0x836909ce, 0x1ddf55d5 and 0x64f67b9c are admins and have sent transactions. Admins can also withdraw the ETH (lines 122-127) and upgrade the proxy, so nothing is locked if the signer migrates unprepared.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature only compares the recovered address (lines 70-72)
- Ruled out: locked funds: withdraw (lines 122-127) lets an admin take the ETH without the signer
- Ruled out: unset key: eip712Signer is 0xdad46443 at the block

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
