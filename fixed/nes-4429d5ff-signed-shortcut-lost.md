---
id: nes-4429d5ff-signed-shortcut-lost
format: 2
title: NES holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  name: NES
  code: verified
  code_url: https://etherscan.io/address/0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc972fd6df4b6750bcc0e4ab11617fca9f2100574'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 44
  - 67
  has: function permit(
  says: permit checks the deadline, recovers the signer and sets the allowance, with no other guard
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the allowance of the caller itself, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token
  source: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  file: contracts/NES_v5.sol
  line: 18
  has: contract NES is ERC20, ERC20Permit, Ownable, Pausable {
  says: the verified source declares the contract NES, which inherits the standard ERC20Permit
  for:
  - name
  - what
- id: name
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: name()(string)
  is: NineEightSeven
  says: the token's name is NineEightSeven
  for:
  - what
- id: supply
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: totalSupply()(uint256)
  is: 987654321000000000000000000
  says: the token's supply is 987,654,321 NES
  for:
  - what
- id: alloc
  source: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  file: contracts/NES_v5.sol
  lines:
  - 59
  - 62
  has: _transfer(address(this), RESERVE_RECIPIENT, seventy);
  says: the constructor pays the supply to the team, marketing and reserve addresses
  for:
  - what
- id: paused
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: trading-start
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: tradingStart()(uint256)
  is: 0
  says: no trading start is set, so transfers are not held back
  for:
  - notes
- id: bal-team-a
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x191Fd6bA8F857F1EB9e25bC87Abda91B91Cd0E0e'
  is: 98765432100000000000000000
  says: the TEAM_A address holds its deploy allocation
  for:
  - what
- id: bal-team-b
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23D6c93e40f540208a7BC4B0F107Da5497855778'
  is: 98765432100000000000000000
  says: the TEAM_B address holds its deploy allocation
  for:
  - what
- id: bal-marketing
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90688aD267f9793D77E68D1bCCB9261fC2c3F393'
  is: 98765432100000000000000000
  says: the MARKETING address holds its deploy allocation
  for:
  - what
- id: bal-reserve
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x013d24b538D4d7D837d4c2957523ee17a8dd4cc8'
  is: 691358024700000000000000000
  says: the RESERVE_RECIPIENT address holds its deploy allocation
  for:
  - what
- id: bal-team-a-who
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: TEAM_A()(address)
  is: '0x191Fd6bA8F857F1EB9e25bC87Abda91B91Cd0E0e'
  says: this address is the token's TEAM_A
  for:
  - what
- id: bal-team-b-who
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: TEAM_B()(address)
  is: '0x23D6c93e40f540208a7BC4B0F107Da5497855778'
  says: this address is the token's TEAM_B
  for:
  - what
- id: bal-marketing-who
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: MARKETING()(address)
  is: '0x90688aD267f9793D77E68D1bCCB9261fC2c3F393'
  says: this address is the token's MARKETING
  for:
  - what
- id: bal-reserve-who
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: RESERVE_RECIPIENT()(address)
  is: '0x013d24b538D4d7D837d4c2957523ee17a8dd4cc8'
  says: this address is the token's RESERVE_RECIPIENT
  for:
  - what
- id: gate
  source: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  file: contracts/NES_v5.sol
  lines:
  - 111
  - 128
  has: modifier tradeOpenOrExempt(address from, address to) {
  says: the pause and trading-start gate sits on _update, the transfer hook, not on approvals
  for:
  - notes
- id: ecrecover
  source: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile with no fixed gas amount
  for:
  - notes
- id: eth-self
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  is: 0
  says: the token contract holds no ETH
  for:
  - notes
- id: nes-self
  call: '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4'
  is: 0
  says: the token contract holds no NES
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
- who: r-4429d5ff, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NES token (NineEightSeven) 0x4429d5ff, verified source, OZ 5.0.2 ERC20Permit. permit recovers
    the signer with ECDSA (ERC20Permit.sol line 61) and requires it to equal the holder (line 62); no ERC-1271 or
    legacy isValidSignature selector in the code. A holder whose account takes real code loses permit under EIP-8151;
    an EIP-7702 delegation keeps working, and direct approve (ERC20.sol 132-136) still works. Not upgradeable; nobody
    can change the check. Live at block 26438999: paused() false, tradingStart() 0, and the pause/trading gate sits
    on transfers only. Supply 987,654,321 NES sits at the TEAM_A, TEAM_B, MARKETING and RESERVE_RECIPIENT addresses
    paid at deploy; the token contract itself holds no ETH and no NES, so whose is null (corrected from operator).
    INFORMATIONAL, PQ-19 signed-shortcut-lost, confirmed. A refuter objected; the author corrected the card, and
    the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish live ECDSA-only permit, surviving direct approve, and the four holders' full supply; PQ-19 fits and no duplicate exists."
  claims: "07c25480d36fc4889b95fa34990fa91e9699f4e397012957f728351c9010d049"
related: []
---

## What happens

The NES token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The team, marketing and reserve addresses paid at deploy hold the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4429d5ff70d6e17fb36eb15b70322e6b12a9fbc4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

NES (contracts/NES_v5.sol) inherits OpenZeppelin 5.0.2 ERC20Permit. permit (ERC20Permit.sol, lines 44-67) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA on line 61 and requires it to equal the holder on line 62 before it sets the allowance. approve (ERC20.sol, lines 132-136) sets the caller's own allowance. Neither isValidSignature selector is in the code, so the token never asks a holder's account. Under EIP-8151 the recovery returns no address for an account with real code, the comparison fails and permit reverts; an EIP-7702 delegated account still recovers. Pause and the trading start gate only transfers (_update), not approvals; at the block the token is not paused and no trading start is set. At the block the four addresses the constructor paid (TEAM_A, TEAM_B, MARKETING, RESERVE_RECIPIENT) hold 987,654,321 NES, the whole supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit.
- Ruled out: a closed path: permit has no guard on stored state; the pause and trading-start gate sits on transfers only, and at the block paused() is false and tradingStart() is 0.
- Ruled out: a failure with nobody migrating: the recovery uses Solidity's ecrecover, which fixes no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
