---
id: ramm3-3a806936-signed-shortcut-lost
format: 2
title: RAMM holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  name: RAMM3
  code: verified
  code_url: https://etherscan.io/address/0x3a80693611d6c56c616f317d41b585bbc74fda34#code
  copies: 2
  family: 8e8053b81eb8308833058c4c7e81ce19
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 153
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - what
- id: dbs-delegate
  source: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 160
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - evidence-2
- id: delegate-body
  source: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 134
  - 136
  has: _delegate(account, delegatee);
  says: delegate lets the caller delegate its votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve lets the caller approve a spender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is one billion tokens of 18 decimals
  for:
  - what
- id: symbol
  call: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  fn: symbol()(string)
  is: RAMM
  says: the token's symbol is RAMM
  for:
  - what
- id: not-paused
  call: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: slot-1967-impl
  storage: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the 1967-impl proxy slot is empty
  for:
  - notes
- id: slot-1967-admin
  storage: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the 1967-admin proxy slot is empty
  for:
  - notes
- id: slot-1967-beacon
  storage: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the 1967-beacon proxy slot is empty
  for:
  - notes
- id: slot-1822
  storage: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: 0
  says: the 1822 proxy slot is empty
  for:
  - notes
- id: slot-zos
  storage: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: 0
  says: the zos proxy slot is empty
  for:
  - notes
- id: no-upgrade-sel
  selector: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - notes
- id: no-upgradecall-sel
  selector: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall selector
  for:
  - notes
- id: upgrade-reverts
  call: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  reverts: true
  says: an attempt to upgrade the token reverts
  for:
  - notes
- id: pause-hook
  source: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol'
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause guard sits on the balance-change hook
  for:
  - notes
- id: builtin
  source: '0x3a80693611d6c56c616f317d41b585bbc74fda34'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover builtin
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
- who: r-3a8069361, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:61-62) and delegateBySig (Votes.sol:153,160) recover with ECDSA only; approve and delegate stay open; pause sits on _update and is off: live"
  claims: "e9517d38d89e4ed3437b42cf039813680c24d700d2bb6b59286c091346ed568e"
related: []
---

## What happens

RAMM is a token with a supply of one billion that lets a holder approve a spender or delegate its votes with an ECDSA signature. A holder whose account takes real code loses both signed ways; direct approve and delegate calls still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit](https://etherscan.io/address/0x3a80693611d6c56c616f317d41b585bbc74fda34#code) recovers the signer with ECDSA and requires it to be the holder; the code has no ERC-1271 check.
- [delegateBySig](https://etherscan.io/address/0x3a80693611d6c56c616f317d41b585bbc74fda34#code) moves the votes of whoever ECDSA recovers; delegate and approve do the same by a direct call.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover (line 61) and reverts unless it equals the holder (line 62), then approves. delegateBySig (Votes.sol, lines 142-161) recovers the signer with ECDSA.recover (line 153), checks its nonce and delegates the signer's votes (line 160). Under EIP-8151 a holder whose account has real code recovers to nothing, so both revert for it. approve (ERC20.sol, line 132) and delegate (Votes.sol, line 134) act for msg.sender with no signature. At the block the token is not paused, and the pause modifier sits on _update (ERC20Pausable.sol, line 30), the balance-change hook, not on permit or delegateBySig.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a rated issue: ECDSA.recover calls the ecrecover builtin (ECDSA.sol line 142), not a call with a gas amount set in the code, and nobody else holds a signature checked later.
- Ruled out: a proxy: the EIP-1967 implementation, admin and beacon slots, the EIP-1822 slot and the ZeppelinOS slot are empty at the block; the runtime code has no upgradeTo or upgradeToAndCall selector, and a call to upgradeToAndCall reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
