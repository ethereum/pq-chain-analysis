---
id: tetherusd-9277f356-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed paths by moving its own account to real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  name: TetherUSD
  code: verified
  code_url: https://etherscan.io/address/0x9277f356cefb67b437ada211948278c1ca8f3441#code
  copies: 1
  upgradeable: 'no'
  admin: '0x820ec9efeb699bddc6063c7d19e835a1874552c3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and signed delegation stop once their account takes real code; direct approve and
  delegate keep working.
evidence_level: source
checks:
- id: version
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: contract-6460f9dd46.sol
  line: 10
  has: import {ERC20Permit} from "@openzeppelin/contracts@5.5.0/token/ERC20/extensions/ERC20Permit.sol";
  says: the token imports OpenZeppelin 5.5.0's ERC20Permit
  for:
  - notes
- id: inherits
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: contract-6460f9dd46.sol
  line: 15
  has: contract TetherUSD is ERC20, ERC20Burnable, ERC20Pausable, Ownable, ERC1363, ERC20Permit, ERC20Votes, ERC20FlashMint
    {
  says: the token inherits ERC20Permit and ERC20Votes
  for:
  - notes
- id: constructor-mint
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: contract-6460f9dd46.sol
  line: 21
  has: _mint(recipient, 100000000 * 10 ** decimals());
  says: the constructor mints 100,000,000 tokens at this address
  for:
  - what
- id: owner-fns
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: contract-6460f9dd46.sol
  lines:
  - 24
  - 34
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the token's own owner functions are pause, unpause and mint
  for:
  - notes
- id: permit-recover
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: '@openzeppelin/contracts@5.5.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: permit-owner
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: '@openzeppelin/contracts@5.5.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: _approve(owner, spender, value);
  says: permit requires the recovered signer to be the owner and then sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: delegate-recover
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: '@openzeppelin/contracts@5.5.0/governance/utils/Votes.sol'
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: delegate-sig
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: '@openzeppelin/contracts@5.5.0/governance/utils/Votes.sol'
  lines:
  - 160
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig checks the signer's nonce and delegates the signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: '@openzeppelin/contracts@5.5.0/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-direct
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: '@openzeppelin/contracts@5.5.0/token/ERC20/ERC20.sol'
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
- id: delegate-direct
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: '@openzeppelin/contracts@5.5.0/governance/utils/Votes.sol'
  lines:
  - 135
  - 138
  has: address account = _msgSender();
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: '@openzeppelin/contracts@5.5.0/token/ERC20/ERC20.sol'
  lines:
  - 273
  - 284
  has: _allowances[owner][spender] = value;
  says: _approve writes the allowance without calling _update, so pause does not gate it
  for:
  - what
- id: pause-update
  source: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  file: '@openzeppelin/contracts@5.5.0/token/ERC20/extensions/ERC20Pausable.sol'
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: pause is enforced on balance updates (transfers, mint, burn) only
  for:
  - what
- id: no-1271
  bytecode: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-permit
  selector: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: sel-delegate
  selector: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig
  for:
  - what
- id: supply
  call: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: tokens exist at the block (the constructor mints 100,000,000 with 18 decimals)
  for:
  - what
- id: paused
  call: '0x9277f356cefb67b437ada211948278c1ca8f3441'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9277f356, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this TetherUSD-named token''s permit and
    delegateBySig check ECDSA only; approve and delegate do the same directly. Live: the pause guards transfers
    only and is off, with tokens in supply. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:59-64) and delegateBySig (Votes.sol:154-161) use ECDSA only, no 1271 selector; approve and delegate act for msg.sender; unpaused, supply exists"
  claims: "ceb8e764db4d504ea93e957f1d9da30745787695f6502e93f9f3ac93d1ce34b4"
related: []
---

## What happens

This token lets a holder approve (permit) or delegate votes by ECDSA signature; it never asks ERC-1271. A holder whose account takes real code loses both; direct approve and delegate still work, and so does an EIP-7702 delegation. Pause stops transfers, not permit; tokens exist and it is unpaused.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x9277f356cefb67b437ada211948278c1ca8f3441#code) recover the signer with ECDSA and act for it; the code has no ERC-1271 call.
- [approve and delegate](https://etherscan.io/address/0x9277f356cefb67b437ada211948278c1ca8f3441#code) act for the caller by a direct call and take no signature.

## Reviewer notes

### Mechanism

The contract (TetherUSD, OpenZeppelin 5.5.0 imports) inherits ERC20Permit and ERC20Votes. permit (ERC20Permit.sol 42-65) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA.recover (line 59, which calls ecrecover at ECDSA.sol 190) and requires it to equal the owner named in the call, then calls _approve. delegateBySig (Votes.sol 143-162) checks the expiry, recovers the signer, checks its nonce and delegates its votes. Neither asks ERC-1271. The direct twins are approve (ERC20.sol 120-124) and delegate (Votes.sol 135-138), both acting for msg.sender. The guards on the signed path are per signature (deadline or expiry, the signer's nonce, signer equal to owner, non-zero owner and spender); no flag, window or cap gates it. Pause (ERC20Pausable.sol 30) is on _update, so it stops transfers and transferFrom, not permit, approve or delegation. The owner's functions in the token's own code are pause, unpause and mint (lines 24-34); none touches the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: none in the source (no isValidSignature) and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a contract-wide guard that makes the signed path dormant: permit and delegateBySig check only per-signature values; pause sits on _update (ERC20Pausable.sol 30), which _approve and _delegate do not call.
- Ruled out: an implementation used only behind proxies: the constructor sets the owner and mints the supply at this address (lines 16-22); it has no initializer.
- Ruled out: a rated issue: the recovery forwards all gas (ECDSA.recover uses ecrecover with no gas cap), and no other party relies on a signature checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
