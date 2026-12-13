---
id: snrgtoken-6adc397c-signed-shortcut-lost
format: 2
title: SNRG permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of a holder that moves to real code stop; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6adc397c68374af210bb5234723812cdc670020e'
  name: SNRGToken
  code: verified
  code_url: https://etherscan.io/address/0x6adc397c68374af210bb5234723812cdc670020e#code
  copies: 3
  family: 52b5b4e5780c33a9a1c101e3a5190446
  upgradeable: 'no'
  admin: '0xc3fd00d494e096bb2c1db68bf25c7545acac915d'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the treasury approve spenders directly, not by permit, once its account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6adc397c68374af210bb5234723812cdc670020e'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x6adc397c68374af210bb5234723812cdc670020e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery from ecrecover is returned as an InvalidSignature error
  for:
  - justification
  - what
- id: zero-error
  source: '0x6adc397c68374af210bb5234723812cdc670020e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts ECDSAInvalidSignature for that error
  for:
  - what
- id: approve
  source: '0x6adc397c68374af210bb5234723812cdc670020e'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-treasury
  source: '0x6adc397c68374af210bb5234723812cdc670020e'
  file: contracts/SNRGtoken.sol
  lines:
  - 62
  - 64
  has: _mint(_treasury, 6_000_000_000 * 10 ** _DECIMALS);
  says: the constructor mints the whole supply to the treasury the deployer names
  for:
  - whose
- id: transfer-guard
  source: '0x6adc397c68374af210bb5234723812cdc670020e'
  file: contracts/SNRGtoken.sol
  lines:
  - 82
  - 95
  has: revert TransfersDisabled();
  says: a transfer goes through only from staking, swap or the treasury, to staking or swap, or by a rescue executor
  for:
  - notes
- id: set-endpoints
  source: '0x6adc397c68374af210bb5234723812cdc670020e'
  file: contracts/SNRGtoken.sol
  lines:
  - 72
  - 76
  has: function setEndpoints(address _staking, address _swap, address _rescueRegistry) external onlyOwner {
  says: the owner sets staking, swap and the rescue registry
  for:
  - notes
- id: name
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: name()(string)
  is: Synergy Presale Coin
  says: the token's name is Synergy Presale Coin
  for:
  - what
- id: symbol
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: symbol()(string)
  is: SNRG
  says: its symbol is SNRG
  for:
  - what
- id: decimals
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: decimals()(uint8)
  is: '9'
  says: it has 9 decimals
  for:
  - what
- id: supply
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: totalSupply()(uint256)
  is: '6000000000000000000'
  says: the supply is 6,000,000,000,000,000,000 units, 6,000,000,000 SNRG at 9 decimals
  for:
  - what
  - whose
- id: treasury
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: treasury()(address)
  is: '0xc0f15E56F71eA8A77C6317Ac8975F3bdA9348872'
  says: the treasury is 0xc0f1...8872
  for:
  - action
  - what
  - whose
- id: treasury-balance
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0f15E56F71eA8A77C6317Ac8975F3bdA9348872'
  is: '6000000000000000000'
  says: the treasury holds 6,000,000,000,000,000,000 units, the whole supply
  for:
  - action
  - what
  - whose
- id: treasury-code
  code: '0xc0f15e56f71ea8a77c6317ac8975f3bda9348872'
  is: empty
  says: the treasury has no code
  for:
  - notes
- id: treasury-nonce
  nonce: '0xc0f15e56f71ea8a77c6317ac8975f3bda9348872'
  is: 0
  says: the treasury has sent no transaction
  for:
  - what
- id: treasury-permit-nonce
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: nonces(address)(uint256)
  args:
  - '0xc0f15E56F71eA8A77C6317Ac8975F3bdA9348872'
  is: '0'
  says: the treasury has used no permit
  for:
  - notes
- id: staking
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: staking()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: staking is unset
  for:
  - notes
- id: swap
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: swap()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: swap is unset
  for:
  - notes
- id: rescue
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: rescueRegistry()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the rescue registry is unset
  for:
  - notes
- id: owner
  call: '0x6adc397c68374af210bb5234723812cdc670020e'
  fn: owner()(address)
  is: '0xC3Fd00D494E096BB2C1DB68bF25c7545ACAc915d'
  says: the owner is 0xc3fd...915d
  for:
  - notes
- id: owner-code
  code: '0xc3fd00d494e096bb2c1db68bf25c7545acac915d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation
  for:
  - notes
- id: owner-nonce
  nonce: '0xc3fd00d494e096bb2c1db68bf25c7545acac915d'
  is: 51
  says: the owner has sent 51 transactions
  for:
  - notes
- id: not-yet-deployed
  code: '0x6adc397c68374af210bb5234723812cdc670020e'
  is: empty
  at: 23540490
  says: no code at block 23,540,490
  for:
  - notes
- id: deployed
  code: '0x6adc397c68374af210bb5234723812cdc670020e'
  is: contract
  at: 23540491
  says: the token was deployed at block 23,540,491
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
- who: r-6adc397c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SNRGToken: permit is ECDSA only, and a zero recovery reverts ECDSAInvalidSignature(); approve
    stays open. Live: no pause. The treasury EOA (no transactions) holds all 6,000,000,000 SNRG; staking, swap and
    rescue endpoints are unset. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections. The row''s
    2 copies are not in the dossier; still to be found.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code plus pinned-block checks establish a live PQ-19 shortcut loss, surviving direct approval, and treasury holdings; no duplicate is filed."
  claims: "dbc4d24986677813ed6b6a3636c3b496ed8614357d73b422d01896e4c993bb7b"
related: []
---

## What happens

Synergy Presale Coin (SNRG) lets a holder approve a spender by an ECDSA-signed permit or by calling approve. All 6 billion SNRG sit at its treasury, which has sent no transaction. If that account takes real code, its permits fail and approve still works; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6adc397c68374af210bb5234723812cdc670020e#code) sets an allowance only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 42-65) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with ECDSA.recover and reverts ERC2612InvalidSigner unless the recovered address is the owner. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover then returns InvalidSignature and recover reverts ECDSAInvalidSignature (ECDSA, lines 148-150 and 173). There is no ERC-1271 branch and no pause. approve (ERC20, lines 120-124) sets the same allowance for the caller with no signature. The constructor mints the whole supply, 6,000,000,000 SNRG at 9 decimals, to the treasury. _update (SNRGtoken, lines 78-98) allows a transfer only from staking, swap or the treasury, to staking or swap, or by a rescue registry executor; at the block staking, swap and rescueRegistry are all zero, so only the treasury can move tokens, and a spender it approves can move them from it. The treasury is an account with no code that has sent no transaction and whose permit nonce is 0. The owner, an account with an EIP-7702 delegation that has sent 51 transactions, can set staking, swap and the rescue registry with setEndpoints. The contract was deployed at block 23,540,491. The signed path is live: nothing gates permit beyond the deadline, the nonce and the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit only compares the ECDSA recovery with the owner (ERC20Permit, lines 59-62).
- Ruled out: a rated issue: the recovery forwards all gas through the library, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause or flag, and the treasury holds the whole supply, so its permits work today.
- Ruled out: users' money: the treasury holds all 6,000,000,000 SNRG, so no other holder exists at the block.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the owner can only set the three endpoints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
