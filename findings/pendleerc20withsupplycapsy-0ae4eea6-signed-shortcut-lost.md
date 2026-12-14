---
id: pendleerc20withsupplycapsy-0ae4eea6-signed-shortcut-lost
format: 2
title: SY USDe holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  name: PendleERC20WithSupplyCapSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735#code
  copies: 3
  family: 0ee075d28943a1fb3ae7500f589028d1
  upgradeable: 'no'
  admin: '0x98fa74aeb7c9e941500fbbe9e7950c179b76a52b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell SY USDe holders whose accounts will take real code to call approve instead of signing permits.
evidence_level: source
checks:
- id: name
  call: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  fn: name()(string)
  is: SY USDe
  says: the token at this address is SY USDe
  for:
  - what
- id: supply
  call: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: SY USDe has a supply at the block
  for:
  - what
- id: not-paused
  call: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused, so mints and transfers run
  for:
  - notes
- id: deposit
  source: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  file: lib/pendle-sy/contracts/core/StandardizedYield/SYBase.sol
  line: 58
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the receiver for the caller's tokens, so balances are depositors' own
  for:
  - notes
- id: permit
  source: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and reverts unless it equals the holder, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 132
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: sel-approve
  selector: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
- id: supply-early
  call: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  at: 26100000
  says: supply already 1000 tokens at block 26,100,000
  for:
  - what
- id: supply-pinned
  call: '0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: 'same supply at the pinned block: it has not moved'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ae4eea6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: idle contract not stated: supply constant 1e21 at blocks 26,100,000 and 26,438,999, 0
    calls in 90 days; whose: users unsupported; no check shows who holds the supply (admin balance 0) (the card
    was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter disagree; what-1: ''live, deposits open'' omits that supply is constant at 1e21 since
    block 26,100,000 at least and the 90-day use read is 0 calls: idle contract not stat; whose: deposit check shows
    mint to receiver, but no check shows who holds the 1000 tokens; supply never moved, may be a deployer seed;
    admin, self, dead and . Resolved: the card was corrected with the refuter''s checks and wording.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA signer == owner (PendleERC20Permit.sol:49-52), no ERC-1271 and no guard; approve (PendleERC20.sol:129) stays open: PQ-19 fits."
  claims: "41dc4f4d1e71bf08ac410115b5c83dacd5da239315300367c83a47f428332efc"
related: []
---

## What happens

SY USDe is idle: its supply has stayed at 1,000 tokens since block 26,100,000. A holder approves a spender by call or by signed permit. A permit counts only if the ECDSA signer is the holder; there is no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x0ae4eea6a9a4ce94979f54f074ee7c4d0d0fe735#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The contract is not a proxy; it is PendleERC20WithSupplyCapSY running its own code. permit (PendleERC20Permit.sol lines 34-53) checks the deadline, hashes the EIP-712 Permit struct with the holder's nonce, calls OpenZeppelin 4.x ECDSA.recover (plain ecrecover, no fixed gas, ECDSA.sol line 139), requires the recovered address to equal owner, then calls _approve. approve (PendleERC20.sol lines 129-133) sets the same allowance for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder loses permit and keeps approve, transfer and redeem. Pause guards only the transfer hook (SYBase.sol line 176), not permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount.
- Ruled out: another signed function: permit is the only function in the sources that recovers a signature.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty, the contract runs its own code; two other addresses run the same code and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
