---
id: token-542faf04-signed-shortcut-lost
format: 2
title: HGFUSDT holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  name: __Token__
  code: verified
  code_url: https://etherscan.io/address/0x542faf0467a0aa0c06d1d12369b9ec418ae23cda#code
  copies: 11
  family: b63d0e2d1c33631d8fde0dccbff602fe
  upgradeable: 'no'
  admin: '0x5d4ccbc9b8e4a9b779b51ad966beeb7bc8862d1a'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Call approve directly instead of signing a permit once a holder's account takes real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  file: Ether.sol
  line: 1431
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  file: Ether.sol
  lines:
  - 1432
  - 1435
  has: if (signer != owner_) {
  says: permit reverts unless the recovered address is the owner, then sets the allowance
  for:
  - evidence-1
- id: permit-deadline
  source: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  file: Ether.sol
  lines:
  - 1411
  - 1416
  has: if (block.timestamp > deadline) {
  says: permit's only time guard is the signature's own deadline
  for:
  - what
- id: permit-nonce
  source: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  file: Ether.sol
  line: 1425
  has: _useNonce(owner_),
  says: each permit uses the owner's next nonce
  for:
  - what
- id: approve
  source: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  file: Ether.sol
  lines:
  - 1119
  - 1123
  has: _approve(owner_, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  fn: owner()(address)
  is: '0x5d4ccbc9b8e4a9b779b51ad966beeb7bc8862d1a'
  says: the token's owner at the block
  for:
  - whose
- id: bal-owner
  call: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5d4ccbc9b8e4a9b779b51ad966beeb7bc8862d1a'
  is: '998941246869998583846564492'
  says: the owner holds most of the supply
  for:
  - whose
- id: bal-other
  call: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf5396156c60587fb63fefc4e99ae72ea8eafd87e'
  is: '1055878018073278793541026'
  says: another account holds part of the supply
  for:
  - whose
- id: supply
  call: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply, of which the owner holds less than all
  for:
  - whose
- id: self-bal
  call: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  fn: balanceOf(address)(uint256)
  args:
  - '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  is: '0'
  says: the contract holds none of its own token
  for:
  - notes
- id: self-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: approve-blacklist
  source: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  file: Ether.sol
  line: 1351
  has: 'require(!_isBlacklisted(spender), "ERC20: spender blacklisted");'
  says: _approve, used by permit and approve, reverts for a blacklisted spender
  for:
  - what
- id: setter-owner
  source: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  file: Ether.sol
  line: 1186
  has: function setOptions(address _option) public onlyOwner nonReentrant
  says: only the owner adds a spender to the blacklist
  for:
  - what
- id: blacklisted-spender
  storage: '0x542faf0467a0aa0c06d1d12369b9ec418ae23cda'
  slot: '0x885d207b8ec539ede5bbb30b7fbaac14643e67e132ab99998238822816bc5ab8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: _blacklisted[0x1e1c68a8e373ea5117c0a580dcc82266bc7384f0] is true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-542faf04, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: deadline and nonce are not the only limits on a permit; _approve also reverts for a spender
    the owner has blacklisted with setOptions (owner only, no removal), and one spender (0x1e1c68a8...) is blacklisted
    at the block. The card should say permit is live except for blacklisted spenders, which approve shares (the
    card was edited after this answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HGFUSDT token: permit checks only ECDSA.recover against the holder, with no ERC-1271 path; approve
    still works directly. Confirmed INFORMATIONAL PQ-19, live. whose mixed: the owner holds about 99.89% of the
    supply and others the rest. Refuter objection resolved: what-2 now names the owner''s spender blacklist (one
    spender listed at the block), which limits permit and approve alike, backed by source and storage checks.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and compares to owner_ (Ether.sol:1431-1435), no 1271; approve (1119-1123) reaches the same _approve; only deadline, nonce and blacklist guard it"
  claims: "294746de05be41bcd7b5593afb68c338dd0b388856aa3c8e4de5c5e4c653dcef"
related: []
---

## What happens

HGFUSDT lets a holder set an allowance by an ECDSA-signed permit or by calling approve itself. Permit is live, limited by deadline, nonce and the owner's spender blacklist, which approve shares. A holder whose account takes real code loses permit, keeps approve; a 7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x542faf0467a0aa0c06d1d12369b9ec418ae23cda#code) recovers the signer with ECDSA and reverts unless it equals the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x542faf0467a0aa0c06d1d12369b9ec418ae23cda#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 1395-1436) checks the deadline, hashes the EIP-712 Permit struct with the owner's next nonce, recovers the signer through ECDSA.recover (tryRecover calls ecrecover, lines 813-833) and reverts with ERC2612InvalidSigner unless it equals owner_, then calls _approve. There is no code-size branch and no isValidSignature call. approve (lines 1119-1123) calls _approve for msg.sender. Both reach the same _approve, which refuses a spender the owner blacklisted with setOptions (line 1351), so that guard applies to both paths alike. No flag, pause or phase gates permit. The contract holds no ETH and none of its own token at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1430-1434); the source has no isValidSignature.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas (line 825).
- Ruled out: a closed path: permit has no pause or switch; only the deadline and nonce of each signature (lines 1413, 1425).
- Ruled out: tokens held by the contract: balanceOf(itself) is 0 and its ETH is 0 at the block; Etherscan lists no token transfers to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
