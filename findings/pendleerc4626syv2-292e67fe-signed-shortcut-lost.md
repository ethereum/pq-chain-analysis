---
id: pendleerc4626syv2-292e67fe-signed-shortcut-lost
format: 2
title: SY-scrvUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  name: PendleERC4626SYV2
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x292e67fe392b811d486c81eceb25ea96af57c2fc#code
  copies: 2
  family: 3b8b5bae02c91a4dab1ff4d633de3e33
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 34
  - 53
  has: _approve(owner, spender, value);
  says: 'permit''s whole body: deadline, nonce, digest, recovery, comparison, then the approval; no call to the
    holder''s account'
  for:
  - evidence-1
- id: deadline
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 43
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only time limit on permit is the deadline the signer chose; no stored window
  for:
  - what
- id: ecdsa-lib
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin 4.9.0 ECDSA.recover calls the ecrecover precompile and nothing else
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve is a direct call that sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-store
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  line: 261
  has: _allowances[owner][spender] = amount;
  says: permit and approve end in the same write of the allowance
  for:
  - evidence-2
- id: ctor-init
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 19
  - 26
  has: initializer { yieldToken = _yieldToken; __BoringOwnable_init(); }
  says: the constructor itself runs the initializer and sets the owner at the deployed address
  for:
  - evidence-3
- id: owner-set
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/libraries/BoringOwnableUpgradeable.sol
  lines:
  - 14
  - 16
  has: owner = msg.sender;
  says: the initializer makes the deployer the owner
  for:
  - evidence-3
- id: pause-hook
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates transfers, mints and burns, not permit
  for:
  - what
- id: pause-owner
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 162
  - 168
  has: function unpause() external onlyOwner {
  says: the owner pauses and unpauses
  for:
  - notes
- id: wrap
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/PendleERC4626SYV2.sol
  line: 23
  has: return IERC4626(yieldToken).deposit(amountDeposited, address(this));
  says: a deposit of the asset goes into the ERC-4626 vault, whose shares the contract keeps
  for:
  - what
- id: mint
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  line: 52
  has: _mint(receiver, amountSharesOut);
  says: whoever deposits receives the token, one for each vault share
  for:
  - what
  - whose
- id: code
  code: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  is: contract
  bytes: 11065
  says: the address holds the full contract code, not a proxy stub
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: init
  storage: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  slot: '0x9'
  is: '0x0000000000000000000000010000000000000000000000000000000000000000'
  says: 'the initializer ran at this address and is finished: slot 9 holds no pending owner, _initialized 1 and
    _initializing false'
  for:
  - evidence-3
- id: owner
  call: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: an owner is set at this address; it can pause and unpause
  for:
  - evidence-3
  - project
- id: supply
  call: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  fn: totalSupply()(uint256)
  is: '31394978569853058753'
  says: the token has a supply at this address
  for:
  - evidence-3
  - what
  - whose
- id: not-paused
  call: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: symbol
  call: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  fn: symbol()(string)
  is: SY-scrvUSD
  says: the token's symbol is SY-scrvUSD
  for:
  - what
- id: team
  source: '0x292e67fe392b811d486c81eceb25ea96af57c2fc'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
- id: team-owner
  ref: https://github.com/pendle-finance/pendle-core-v2-public/blob/82e69f0b2279c85f250a87cb0fe16a2b432ebb72/deployments/1-core.json#L21
  says: Pendle's own deployment list names this token's owner, 0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e, as its
    governanceProxy
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-292e67fe, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleERC4626SYV2 at its own address (symbol SY-scrvUSD): a Pendle standardized-yield token set
    up by its constructor, not logic a proxy runs. permit recovers the holder''s signature with OpenZeppelin 4.9
    ECDSA and requires the owner named in the call, with no ERC-1271 path; approve is the direct twin. PQ-19, INFORMATIONAL
    (was LOW): a holder whose account takes real code loses only permit. Live at the block: not paused, a supply
    exists. The refuter agreed with every part, and pointed out that the source line alone would read the same in
    anyone''s deployment. Correction by the reader after the refuter: the team name pendle now also rests on a ref
    to Pendle''s own deployment list, which names this token''s owner as its governanceProxy; nothing else changed.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20Permit.sol 43-52) needs ECDSA.recover == owner; approve (129-133) is the twin; the pause gates only transfers and paused() is false; initializer, owner and supply read."
  claims: "1642bec7f8446127ef0667bf837c37439f61e39df0e94942b0e42e6239814057"
related: []
---

## What happens

The SY-scrvUSD token wraps an ERC-4626 vault. A holder approves a spender with a signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Permit is live: the token has supply and is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x292e67fe392b811d486c81eceb25ea96af57c2fc#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x292e67fe392b811d486c81eceb25ea96af57c2fc#code) sets the caller's own allowance without a signature.
- The token is set up at [its own address](https://etherscan.io/address/0x292e67fe392b811d486c81eceb25ea96af57c2fc#code): its constructor ran the initializer there, and it has an owner and a supply.

## Reviewer notes

### Mechanism

PendleERC20Permit.permit (contracts/sy/contracts/core/erc20/PendleERC20Permit.sol, lines 34-53) requires block.timestamp <= deadline (line 43), consumes the owner's nonce (line 45), recovers the signer with OpenZeppelin 4.9.0 ECDSA.recover (line 49; ECDSA.sol line 139 calls ecrecover and nothing else) and requires it to equal the owner argument (line 50), then calls _approve, whose last write is the allowance (PendleERC20.sol line 261). permit has no pause, reentrancy or role modifier. PendleERC20.approve (lines 129-133) sets the caller's own allowance by a direct call. The pause gates only transfers, mints and burns (SYBase.sol line 170); the owner pauses and unpauses (lines 162-168). The contract is not a proxy: SYBase's constructor runs the initializer and sets the owner at this address (lines 19-26), and the code has no external initializer. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so line 50 refuses its permits; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with real code: permit has no such branch (PendleERC20Permit.sol lines 34-53), the sources hold no SignatureChecker and no isValidSignature, and neither selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: another signed function: the only ECDSA.recover in the Pendle sources is in permit (line 49); OpenZeppelin's ERC20Permit.sol is in the source set but SYBase does not inherit it (SYBase.sol line 14), and the scan counts one recovery site.
- Ruled out: a pause closing permit: permit has no whenNotPaused; the pause gates transfers, mints and burns (SYBase.sol line 170), and paused() is false at the block.
- Ruled out: logic that only a proxy runs: the constructor ran the initializer here (SYBase.sol lines 19-26; slot 9 holds _initialized 1 beside an empty pendingOwner), owner() is set and totalSupply() is above zero; the code has no external initializer; the study's table lists no proxy, delegate or EIP-7702 account that runs it.
- Ruled out: the other address of this code family: the dossier does not name it; it needs its own row.
- Ruled out: an upgrade or a setter changing the check: the address is not a proxy, and the owner's functions are pause, unpause and transferOwnership only.
- Ruled out: a rated issue beside the notice: ecrecover is called as the Solidity builtin with all remaining gas (ECDSA.sol line 139), so no gas amount is fixed; the dossier lists no replay and no traced recovery.
- Ruled out: holdings: the card makes no claim about what the address holds; no balance of the vault's shares was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
