---
id: tetherflash-275b9b96-signed-shortcut-lost
format: 2
title: TetherFlash holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  name: TetherFlash
  code: verified
  code_url: https://etherscan.io/address/0x275b9b96327eec7deb669755a42ec8e632f965c3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcad057f903a86232b1d88c982c1102c868c0fdb1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: name
  call: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  fn: name()(string)
  is: Tether USD
  says: the token reports the name Tether USD
  for:
  - what
- id: permit-live
  call: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b70d1a2e284cdf99fb257850a179ccab143536be7f17ed0e0a26a4b1545a2138a13610e9c8a6a801d0123776e4fd275cbdcc6b36e4e8ffcf3f24e8873a829fbbb'
  is: 0x
  says: a permit signed by a test key over the token's domain passes at the block
  for:
  - what
- id: expired
  call: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  fn: isExpired()(bool)
  is: true
  says: the token is expired at the block
  for:
  - evidence-3
  - what
- id: expiry-guard
  source: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  file: contracts/TetherFlash.sol
  lines:
  - 69
  - 71
  has: 'require(!isExpired(), "TetherFlash: expired");'
  says: transfers between two non-zero addresses revert once the token is expired
  for:
  - what
- id: transfer-expired
  call: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xcad057f903a86232b1d88c982c1102c868c0fdb1'
  reverts_with: 'TetherFlash: expired'
  says: a transfer by the owner reverts because the token expired
  for:
  - evidence-3
  - what
- id: extend-closed
  call: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  fn: extendExpiry(uint256)
  args:
  - '1'
  from: '0xcad057f903a86232b1d88c982c1102c868c0fdb1'
  reverts_with: 'TetherFlash: already expired'
  says: the owner can no longer extend the expiry
  for:
  - notes
- id: mint-closed
  call: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  fn: mint(address,uint256)
  args:
  - '0xcad057f903a86232b1d88c982c1102c868c0fdb1'
  - '1'
  from: '0xcad057f903a86232b1d88c982c1102c868c0fdb1'
  reverts_with: 'TetherFlash: expired'
  says: the owner can no longer mint
  for:
  - notes
- id: burnfrom
  source: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol'
  lines:
  - 35
  - 38
  has: _spendAllowance(account, _msgSender(), value);
  says: burnFrom spends an allowance to burn the holder's tokens
  for:
  - notes
- id: owner-balance
  call: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcad057f903a86232b1d88c982c1102c868c0fdb1'
  is: '1859800000000'
  says: the owner holds most of the supply at the block
  for:
  - notes
- id: supply
  call: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  fn: totalSupply()(uint256)
  is: '2000000000000'
  says: two million tokens with six decimals exist at the block
  for:
  - notes
- id: no-proxy
  storage: '0x275b9b96327eec7deb669755a42ec8e632f965c3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-275b9b961, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TetherFlash token (calls itself Tether USD/USDT), expired so transfers revert, but permit has no
    expiry check and still sets allowances (usable by burnFrom); ECDSA only, approve stays open: PQ-19 INFORMATIONAL
    notice. Refuter agreed with no objection. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the named holder with ECDSA (ERC20Permit.sol:59-64), approve sets it directly (ERC20.sol:120-124); permit-live passes, expiry and closed extend/mint checked"
  claims: "c180132b265a057a774e43da7ef97b5372adb945d3919ac577ba9089c93e1f60"
related: []
---

## What happens

This token, named Tether USD, sets an allowance by approve, or by permit when ECDSA recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. The token expired before the block, so transfers between accounts revert.

## Evidence

- [permit](https://etherscan.io/address/0x275b9b96327eec7deb669755a42ec8e632f965c3#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x275b9b96327eec7deb669755a42ec8e632f965c3#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x275b9b96327eec7deb669755a42ec8e632f965c3#readContract) is expired at the block, and a transfer reverts with "TetherFlash: expired".

## Reviewer notes

### Mechanism

TetherFlash inherits OpenZeppelin v5 ERC20Permit and does not override permit or approve. permit (ERC20Permit.sol lines 42-65) hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (ecrecover with all remaining gas, ECDSA.sol line 190), reverts unless it equals the owner argument, and sets the allowance. approve (ERC20.sol lines 120-124) sets the caller's own allowance with no signature. _update (TetherFlash.sol lines 65-73) reverts every transfer between two non-zero addresses once block.timestamp reaches expiryDate. At block 26,438,999 expiryDate is 1,788,611,543 and isExpired() is true; extendExpiry and mint revert with expiry errors for the owner, so transfers stay closed. permit itself has no expiry guard: a permit signed by a test key passes at the block. An allowance can still be spent by burnFrom (ERC20Burnable.sol lines 35-38), since burns are not blocked. The owner 0xcad0...fdb1 holds 1,859,800 of the 2,000,000 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 42-65) and the runtime code holds neither isValidSignature selector.
- Ruled out: a path closed for good: permit has no expiry guard, and a test-key permit passes at the block.
- Ruled out: implementation code unused on its own: not a proxy, the study's runs table lists no proxy, delegate or copy running this code, and the supply sits at this address.
- Ruled out: a failure with nobody migrating: ecrecover gets all remaining gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
