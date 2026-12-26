---
id: freecup-0eabbd8d-rotate-signer-before-migrating
format: 2
title: "Cup payouts stop if the attester's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Release needs the attester's signature; the owner can replace the attester with setAttester before or after migration."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-25
block: 26707600
contract:
  address: "0x0eabbd8d6992663eb96ce663a0893373a20bacbb"
  name: "FreeCup"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0eabbd8d6992663eb96ce663a0893373a20bacbb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x066de51b61e83f8b5026be0cebc16cc633cbd24a"
value:
  usd: 500
  whose: operator
  basis: held
activity:
  txs_90d: 2
  last: 2026-12-09
impact: liveness
action: "Replace the attester with setAttester before its account takes real code, then have the new attester sign the release."
evidence_level: source
checks:
- id: release-fn
  source: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  file: src/FreeCup.sol
  line: 171
  has: function release(
  says: release pays a cup to its payees with the attester's signature
  for:
  - what
  - evidence-1
- id: release-approver
  source: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  file: src/FreeCup.sol
  line: 179
  has: if (msg.sender != approver) revert NotApprover();
  says: only the approver can call release
  for:
  - what
  - evidence-1
- id: release-verify
  source: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  file: src/FreeCup.sol
  line: 185
  has: _checkSignature(cupId, payeesHash(payees, amounts), evidenceRoot, expiresAt, signature);
  says: release checks the attester's signature over the payout
  for:
  - what
  - evidence-1
  - justification
- id: release-checksig
  source: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  file: src/FreeCup.sol
  lines:
  - 199
  - 200
  has: ECDSA.tryRecover(releaseDigest(cupId, ph, evidenceRoot, expiresAt), sig); if (err != ECDSA.RecoverError.NoError || signer != attester) revert BadSignature();
  says: release recovers the attester and reverts unless it matches the stored attester
  for:
  - what
  - evidence-1
  - justification
- id: set-attester
  source: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  file: src/FreeCup.sol
  line: 116
  has: function setAttester(address a) external onlyOwner {
  says: the owner can replace the attester on a direct call
  for:
  - what
  - evidence-2
  - justification
  - action
- id: owner
  call: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  fn: owner()(address)
  is: '0x066de51b61e83f8b5026be0cebc16cc633cbd24a'
  says: the owner is the approver account
  for:
  - evidence-2
  - notes
- id: approver
  call: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  fn: approver()(address)
  is: '0x066de51b61e83f8b5026be0cebc16cc633cbd24a'
  says: the approver and owner are the same account
  for:
  - evidence-2
  - notes
- id: attester
  call: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  fn: attester()(address)
  is: '0x3afd70feb07918e93004f3a928a196e88ff44dc3'
  says: the attester at the block
  for:
  - evidence-2
  - notes
- id: attester-code
  code: '0x3afd70feb07918e93004f3a928a196e88ff44dc3'
  is: empty
  says: the attester's account has no code at the block
  for:
  - notes
  - what
- id: cup1
  call: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  fn: getCup(uint256)((uint8,uint64,uint256,uint256,uint256,bytes32,bytes32,string))
  args: ["1"]
  is:
  - 1
  - 1803772800
  - 500000000
  - 500000000
  - 500000000
  - "0x93ebf4a0c7f9924e64376a1d9bc31e335acdbffe76237bab5f696470402f6ddf"
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "KO Cup #1"
  says: cup 1 is open, holds 500 USDC and ends 2027-02-28
  for:
  - what
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ["0x0eabbd8d6992663eb96ce663a0893373a20bacbb"]
  is: 500000000
  says: the contract holds 500 USDC at the block
  for:
  - what
  - evidence-3
  - whose
- id: token
  call: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the cup is paid in USDC
  for:
  - what
  - evidence-3
- id: funded
  logs: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  topic: '0x9a98994924b3f454e430a7e3c884aa145467ff2913f30a4b4c428a25797c7975'
  from: 26590014
  to: 26590030
  count: 1
  has: '000000000000000000000000066de51b61e83f8b5026be0cebc16cc633cbd24a'
  says: the owner funded cup 1 with 500 USDC
  for:
  - whose
  - notes
- id: refund
  source: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  file: src/FreeCup.sol
  line: 241
  has: function refund(uint256 cupId, address funder) external nonReentrant {
  says: after the deadline the funder can take the cup's USDC back
  for:
  - whose
  - notes
  - what
- id: no-upgrade
  storage: '0x0eabbd8d6992663eb96ce663a0893373a20bacbb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the contract is not a proxy
  for:
  - justification
  - action
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for an account with real code; only its own code can vouch
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a2ad2a-3061-715f-9494-63063fdbffa3, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed: only the approver sends release, and the owner, the same live account, replaces the attester by a direct call; after the deadline the funder is refunded. Covered, INFORMATIONAL."
  claims: "bdda708b26d7c4ead0bc23d1efcd207e0d6f06b3a1429a79c0de2839b4324455"
related: []
---

## What happens

FreeCup releases a cup's USDC to its payees only when the approver submits an EIP-712 payout signed by the attester. If the attester's account takes real code, the signature fails and release reverts; the owner can replace the attester with setAttester, and the new attester can sign a new payout.

## Evidence

- [FreeCup](https://etherscan.io/address/0x0eabbd8d6992663eb96ce663a0893373a20bacbb#code) release checks the attester's EIP-712 signature with ECDSA.tryRecover and reverts unless it recovers to the stored attester.
- [setAttester](https://etherscan.io/address/0x0eabbd8d6992663eb96ce663a0893373a20bacbb#code) is onlyOwner; the owner and approver are the same account, so a new attester can be set on a direct call.
- [The contract](https://etherscan.io/address/0x0eabbd8d6992663eb96ce663a0893373a20bacbb) holds 500 USDC for cup 1, funded by the owner, with a deadline on 2027-02-28.

## Reviewer notes

### Mechanism

release (FreeCup.sol 171) requires msg.sender == approver (179), an Open cup before its deadline, payees whose amounts sum to c.held (181-184), and _checkSignature (194-200), which recovers the attester with ECDSA.tryRecover over releaseDigest and reverts BadSignature unless signer == attester. If the attester's account takes real code, tryRecover returns an error and release reverts. setAttester (116) is onlyOwner and writes attester; the owner and approver are the same account 0x066d, so the owner can set a new attester and the new attester can sign a fresh release before the cup's deadline (1803772800, 2027-02-28). Cup 1 is Open, cap/funded/held 500 USDC, funded by the owner (Funded log at block 26590024); after the deadline refund returns it to the funder (241). The contract is not upgradeable. The key is replaceable on a direct call, so the amended EIP-8151 covers the card; this is a migration notice.

### Checks

- Header facts from the scaffold at block 26,707,600: 9,746 bytes, verified, not a proxy, owner 0x066d (EOA nonce 4), value 500 USDC.
- Attester 0x3afd is an EOA with nonce 0 (presumed live); approver == owner 0x066d.
- Cup 1 is Open, deadline 1803772800 (2027-02-28), cap/funded/held 500 USDC; the Funded log at block 26590024 names the owner as funder.
- Ruled out: ERC-1271: _checkSignature uses ECDSA.tryRecover only (199-200).
- Ruled out: no update path: setAttester is onlyOwner and the owner is live, so the key is replaceable before or after migration; a new attester signs a new payout.
- Ruled out: locked for good: if the cup is not released, after the deadline refund (241) returns the 500 USDC to the funder.
- Activity: 2 calls in the 90 days to the block, last 2026-12-09.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26707600; found by the #5339 PQ-15 scan of code created in blocks 26,439,000 to 26,707,600.
