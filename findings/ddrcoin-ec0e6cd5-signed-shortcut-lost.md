---
id: ddrcoin-ec0e6cd5-signed-shortcut-lost
format: 2
title: DDRC permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  name: DDRCoin
  code: verified
  code_url: https://etherscan.io/address/0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell DDRC holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  file: DDRCoin.sol
  lines:
  - 1928
  - 1931
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner named in the call before setting the
    allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  file: DDRCoin.sol
  lines:
  - 1298
  - 1300
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery from ecrecover becomes the InvalidSignature error
  for:
  - justification
  - what
- id: zero-throw
  source: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  file: DDRCoin.sol
  lines:
  - 1185
  - 1186
  has: 'revert("ECDSA: invalid signature");'
  says: 'InvalidSignature reverts with ECDSA: invalid signature'
  for:
  - what
- id: approve
  source: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  file: DDRCoin.sol
  lines:
  - 280
  - 284
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-nohook
  source: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  file: DDRCoin.sol
  lines:
  - 452
  - 458
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance with no pause or blocklist check
  for:
  - notes
- id: hook
  source: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  file: DDRCoin.sol
  lines:
  - 2544
  - 2552
  has: require(!blocklisted[from], "from blocklisted");
  says: the pause and blocklist checks sit in the transfer hook
  for:
  - notes
- id: paused
  call: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: symbol
  call: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  fn: symbol()(string)
  is: DDRC
  says: the token's symbol is DDRC
  for:
  - what
- id: mint-initial
  source: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  file: DDRCoin.sol
  line: 2519
  has: _mint(initialOwner, FIXED_SUPPLY);
  says: the constructor mints the whole fixed supply to the initial owner
  for:
  - what
  - whose
- id: mint-log
  logs: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000009898912671811ec6f7bc14d4480ae86657e3bb13'
  from: 23445808
  to: 23445808
  count: 1
  says: at creation the supply was minted to 0x9898...bb13
  for:
  - what
  - whose
- id: supply
  call: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: 10,000,000,000 DDRC exist
  for:
  - what
  - whose
- id: top-bal
  call: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9898912671811EC6f7bc14D4480ae86657E3Bb13'
  is: '9999811458537575521500696695'
  says: 0x9898...bb13 holds 9,999,811,458.5 DDRC, 99.998% of the supply
  for:
  - what
  - whose
- id: top-nonce
  call: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  fn: nonces(address)(uint256)
  args:
  - '0x9898912671811EC6f7bc14D4480ae86657E3Bb13'
  is: '0'
  says: 0x9898...bb13 has never used permit
  for:
  - what
- id: top-code
  code: '0x9898912671811ec6f7bc14d4480ae86657e3bb13'
  is: empty
  says: 0x9898...bb13 is an account without code
  for:
  - notes
- id: top-admin
  call: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9898912671811EC6f7bc14D4480ae86657E3Bb13'
  is: 'false'
  says: 0x9898...bb13 no longer holds the admin role
  for:
  - notes
- id: top-minter
  call: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x9898912671811EC6f7bc14D4480ae86657E3Bb13'
  is: 'false'
  says: 0x9898...bb13 does not hold the minter role
  for:
  - notes
- id: top-pauser
  call: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x9898912671811EC6f7bc14D4480ae86657E3Bb13'
  is: 'false'
  says: 0x9898...bb13 does not hold the pauser role
  for:
  - notes
- id: top-blocklister
  call: '0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5442dc837335aa278534a338d1e63d0c5649b0678ad376ddd382f1af9b8f250a'
  - '0x9898912671811EC6f7bc14D4480ae86657E3Bb13'
  is: 'false'
  says: 0x9898...bb13 does not hold the blocklister role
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
- who: r-ec0e6cd5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DDRCoin (DDRC, OZ 4.9.6 ERC20Permit): permit is ECDSA only, and a zero recovery reverts ''ECDSA:
    invalid signature''; approve stays open, and the pause and blocklist hook skips approvals. Live: not paused.
    EOA 0x9898 holds 99.998% of the 10B supply (whose = operator) and never used permit. LOW -> INFORMATIONAL PQ-19,
    liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks confirm live ECDSA-only permit, surviving direct approve, and the supply, holder and role claims; no duplicate is filed."
  claims: "44f906411446eef27a50a2f21bda5abaae224b62d18e40e12f1dbc6b14eb3fe5"
related: []
---

## What happens

DDRC is a token whose holders can approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The account that got the minted supply holds 99.998% of it and has never used permit.

## Evidence

- [permit](https://etherscan.io/address/0xec0e6cd5239dd02773d8acb6cc473d3e67ba0442#code) accepts a signature only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 1913-1932) checks the deadline, uses the owner's nonce, builds the EIP-712 digest and calls ECDSA.recover, then requires the recovered address to equal owner before _approve. ECDSA.tryRecover (lines 1283-1303) calls ecrecover with all gas; under EIP-8151 an owner whose account has real code recovers as zero, tryRecover returns InvalidSignature and _throwError reverts with "ECDSA: invalid signature". There is no ERC-1271 branch. approve (lines 280-284) sets the same allowance for the caller with no signature. _approve (lines 452-458) writes the allowance without the pause or blocklist hook, which runs only on transfers, mints and burns, so permit's only guards are the deadline and the nonce: the signed path is live at the block (paused() is also false). The contract is not a proxy. At the block totalSupply is 10,000,000,000 DDRC; the constructor minted it all to the EOA 0x9898...bb13, which still holds 9,999,811,458.5 DDRC and whose permit nonce is 0. That account holds none of the admin, minter, pauser or blocklister roles at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1913-1932).
- Ruled out: a rated issue: ecrecover gets all gas, and the signature is checked in the same call that uses it, so nothing breaks with nobody migrating.
- Ruled out: a closed path: _approve skips the pause and blocklist checks (lines 452-458), so permit stays open whatever the roles do.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL.
- Ruled out: other copies of this code: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
