---
id: maysendaotoken-4ff165e8-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  name: MaysenDaoToken
  code: verified
  code_url: https://etherscan.io/address/0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e505d5d39b71271255310da4348ef73d8e02a5c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: inherit
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: MaysenDao.sol
  line: 20
  has: contract MaysenDaoToken is ERC20, ERC20Burnable, ERC20Permit, Ownable {
  says: the token inherits OpenZeppelin's ERC20Permit
  for:
  - what
- id: oz-version
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: MaysenDao.sol
  line: 17
  has: import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/draft-ERC20Permit.sol";
  says: the permit code is OpenZeppelin v4.9.3
  for:
  - notes
- id: ecdsa
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 67
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance through _approve
  for:
  - evidence-2
- id: approve
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: MaysenDao.sol
  lines:
  - 110
  - 114
  has: return super.approve(spender, amount);
  says: the token's approve override passes a non-blacklisted caller on to ERC20.approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-super
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: ERC20.approve sets the caller's allowance through the same _approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deadline
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's first guard is the deadline the caller passes
  for:
  - notes
- id: nonce
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: permit consumes the holder's own nonce; no pause, phase or cap is checked on the way
  for:
  - notes
- id: all-gas
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which sets no gas amount
  for:
  - notes
- id: mint
  source: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  file: MaysenDao.sol
  line: 43
  has: _mint(_msgSender(), INITIAL_SUPPLY);
  says: the supply is minted in this contract's own constructor, so it is not an implementation behind a proxy
  for:
  - notes
- id: code
  code: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  is: contract
  says: the token's code is at this address at the block
  for:
  - what
- id: permit-sel
  selector: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code dispatches permit
  for:
  - what
- id: no1271
  bytecode: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the full minted supply of 10 billion tokens exists at this address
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
- who: r-4ff165e8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): MaysenDao token''s permit checks ECDSA
    only; approve stays for holders not blacklisted. Live, 10 billion supply minted here. The refuter agreed; the
    card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:58-67 shows permit needs ECDSA.recover == owner with no ERC-1271; MaysenDao.sol:110-114 approve reaches the same _approve directly; no pause or cap guards permit"
  claims: "95273843726235d858868f7c98af49918b6f6f2fd37874584cc246a5b980e33e"
related: []
---

## What happens

This token lets a holder approve a spender by a signed permit, recovered with ECDSA and compared with the holder. A holder whose account takes real code loses permit and can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19#code) recovers the signer with ECDSA and requires it to equal the holder, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x4ff165e807232c5f9b8bee01c8ffd7b96bc11b19#code) sets the same allowance by a direct call from the holder's own account.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol v4.9.3, lines 49-68, inherited through draft-ERC20Permit) checks the deadline (line 58), consumes the holder's nonce (line 60), recovers the signer with ECDSA.recover (line 64; ecrecover with all gas, ECDSA.sol line 139) and requires it to equal the owner argument (line 65), then calls _approve (line 67). The token's own approve override (MaysenDao.sol lines 110-114) refuses a blacklisted caller and then calls ERC20.approve, which calls the same _approve for msg.sender (ERC20.sol lines 136-138). No pause, phase or cap sits on the permit path; its only guards are the caller's deadline and the holder's nonce, so the path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (ERC20Permit.sol lines 49-68), and the runtime code lacks the selector 0x1626ba7e.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls ecrecover with all gas (ECDSA.sol line 139).
- Ruled out: PQ-17: the recovered address is compared with the owner argument, not a stored key, and approve does the same act directly.
- Ruled out: a proxy or an implementation used only by others: the contract mints its supply in its own constructor (MaysenDao.sol line 43) and totalSupply is read through this address.
- Ruled out: the blacklist as a guard on permit: permit calls _approve directly, which the token does not override; the blacklist check is in approve (line 111), not on the permit path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
