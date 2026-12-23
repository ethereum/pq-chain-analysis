---
id: mototoken-6e1645b6-signed-shortcut-lost
format: 2
title: MOTO holders lose permit once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit shortcut is lost; the holder keeps the direct approve path, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  name: MotoToken
  code: verified
  code_url: https://etherscan.io/address/0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve directly instead of permit once your account takes real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: symbol()(string)
  is: MOTO
  says: the token's symbol is MOTO
  for:
  - what
- id: permit-fn
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 44
  - 52
  has: function permit(
  says: the token has an ERC-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: each permit signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 64
  has: if (signer != owner) {
  says: the recovered address must equal the permit owner or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance from the owner to the spender
  for:
  - what
- id: ecdsa-null
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when recovery returns nothing
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns nothing for an account with real code unless it vouches; an EIP-7702 delegation still
    recovers
  for:
  - action
  - what
- id: trading-open
  call: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: tradingOpen()(bool)
  is: true
  says: trading is open at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: gate-armed
  call: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: gateArmed()(bool)
  is: true
  says: the launch gate is armed at the block
  for:
  - evidence-3
- id: hard-open
  call: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: HARD_OPEN()(uint256)
  is: '1791998843'
  says: the hard-open time set when the gate was armed
  for:
  - notes
- id: open-at
  call: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: openAt()(uint256)
  is: '1789408643'
  says: the trading open time set when the pool was seeded
  for:
  - notes
- id: opennow-revert
  call: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: openNow()
  from: '0xbB9dD85f154815541Ef4b536598338aC591Aa86D'
  reverts_with: '0x965f8d94'
  says: the deployer cannot reopen trading at the block
  for:
  - evidence-3
- id: armgate-revert
  call: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: armGate(address,address,address,bytes32)
  args:
  - '0xAFE9399CdbdB1e27D95d6346DC8CD65aA4A7C706'
  - '0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0x96e8ac4277198ff8b6f785478aa9a39f403cb768dd02cbee326c3e7da348845f'
  from: '0xbB9dD85f154815541Ef4b536598338aC591Aa86D'
  reverts_with: '0x74a8017e'
  says: the deployer cannot re-arm the gate at the block
  for:
  - evidence-3
- id: gate-once
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: src/token/MotoToken.sol
  lines:
  - 215
  - 218
  has: if (gateArmed) revert GateAlreadyArmed();
  says: arming the gate is refused once it is armed
  for:
  - evidence-3
- id: tradingopen-src
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: src/token/MotoToken.sol
  lines:
  - 321
  - 326
  has: if (block.timestamp >= HARD_OPEN) return true;
  says: tradingOpen stays true once either open time has passed
  for:
  - evidence-3
- id: opennow-src
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: src/token/MotoToken.sol
  lines:
  - 284
  - 291
  has: if (o != 0 && o <= block.timestamp) revert AlreadyOpen();
  says: reopening reverts once the open time has passed
  for:
  - evidence-3
- id: openat-src
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: src/token/MotoToken.sol
  line: 611
  has: if (openAt == 0) {
  says: seeding sets the open time only when none is set
  for:
  - evidence-3
- id: authorize-early
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: src/token/MotoToken.sol
  lines:
  - 398
  - 405
  has: if (tradingOpen()) return;
  says: the gate authorization returns early, before its signature check, while trading is open
  for:
  - notes
- id: gate-1271
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: src/token/MotoToken.sol
  lines:
  - 452
  - 455
  has: if (signer.code.length != 0) {
  says: the contract's ERC-1271 branch checks the launch-gate signer, not a permit owner
  for:
  - notes
- id: approve-src
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 131
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xbB9dD85f154815541Ef4b536598338aC591Aa86D'
  is: true
  says: a direct approve from an account succeeds at the block with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-gate
  source: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  file: src/token/MotoToken.sol
  lines:
  - 482
  - 485
  has: if (!tradingOpen()) revert ApprovalsClosed();
  says: the override refuses approvals only while trading is closed
  for:
  - evidence-2
  - what
- id: owner-zero
  call: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token reports no owner
  for:
  - notes
- id: no-upgrade
  selector: '0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade entry point
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6e1645b6, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-19 INFORMATIONAL migration notice, covered by the amended text (no unfixed): MotoToken''s
    standard permit recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path; approve
    stays open directly and trading is open (the launch gate cannot re-close). Author and refuter agree; no reader
    correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path; approve sets the allowance directly and trading is open (the launch gate is armed and cannot re-close); the holder can send permit itself and keeps approve, so the amended text covers it (no unfixed); no other card covers this contract."
  claims: "424bc7dc5af2dba9738b1e14c8b0126b4ed73ac1cab66d3f2641bcc56ccbba32"
related: []
---

## What happens

MOTO is an ERC-20 token with a standard permit function, and trading is open. A permit signature is recovered with ECDSA and must equal the owner. Under EIP-8151 an account with real code no longer recovers, so its permit fails; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8#code) sets the caller's allowance directly and succeeds with trading open.
- The [launch gate](https://etherscan.io/address/0x6e1645b6c03bfdd4e5c6f76bc2b20e979e2f2bd8#code) is open at the block and cannot close again: it is armed, and re-arming and reopening both revert.

## Reviewer notes

### Mechanism

MotoToken is ERC20 with OpenZeppelin ERC20Permit. permit() (ERC20Permit.sol 44-67) builds the EIP-712 digest with the owner's nonce, calls ECDSA.recover(hash, v, r, s) at line 61, reverts ERC2612InvalidSigner unless the recovered address equals owner (62-64), and calls _approve(owner, spender, value) (66). MotoToken overrides _approve (MotoToken.sol 482-485) to revert ApprovalsClosed only while !tradingOpen(). ECDSA.tryRecover (ECDSA.sol 148-151) treats an ecrecover result of address(0) as InvalidSignature, and recover() reverts ECDSAInvalidSignature (line 173). Under the amended EIP-8151 ecrecover returns empty for an account with real code unless its own code vouches in the same transaction, and still returns an EIP-7702 delegation, so a permit signed by an account with real code reverts. The direct approve() path (ERC20.sol 127-131) sets the caller's allowance from msg.sender with no signature and passes while trading is open. The launch gate's own signature check (_checkGateSignature, MotoToken.sol 433-458) is unreachable: _authorize returns immediately when tradingOpen() is true (line 399), and trading is open at the block and cannot close again (gateArmed true; armGate reverts GateAlreadyArmed; openNow reverts AlreadyOpen; tradingOpen returns true once block.timestamp >= HARD_OPEN or >= openAt, and neither can move later).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: permit calls ECDSA.recover, which forwards all remaining gas to ecrecover (ECDSA.sol 148); no constant gas limit is set.
- Ruled out: The launch gate's signed path: _authorize returns early when tradingOpen() is true (MotoToken.sol 399); the gate is armed and open at the block and cannot close again (tradingOpen true; armGate reverts GateAlreadyArmed; openNow reverts AlreadyOpen; openAt is set once and can only move earlier), so _checkGateSignature is never reached.
- Ruled out: An ERC-1271 path for holders: permit (ERC20Permit.sol 57-66) only compares the ECDSA-recovered address with owner and never calls the owner's account.
- Ruled out: An owner or upgrade that could change the code: owner() returns the zero address, the code has no upgradeTo selector, and the header says upgradeable no.
- Ruled out: Funds locked or lost: the direct approve path needs no signature and succeeds at the block while trading is open, so nothing is locked.
- Ruled out: An EIP-7702 delegation on a holder: the amended EIP-8151 still returns the recovered address for a delegation indicator.
- Ruled out: Other copies: the header's copies is 1; this card is about this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
