---
id: issuetoken-3b89d176-signed-shortcut-lost
format: 2
title: Self-registration stops if the registrar's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the registrar moves its account to real code; it can still whitelist users or add
  a new key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  name: IssueToken
  code: verified
  code_url: https://etherscan.io/address/0x3b89d176f594f117de8e8b4536f39dd129780390#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new registrar key, or whitelist users directly with addWhitelistedUsers, before moving the registrar's
  account to real code.
evidence_level: source
checks:
- id: selfreg
  source: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  file: contracts/IssueToken.sol
  line: 466
  has: function whitelistUserWithRegKey(bool isUS, bytes calldata registrarSignedMessage, string calldata registrationNote)
    external
  says: any caller can whitelist itself with a registrar's signed message
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  file: contracts/IssueToken.sol
  line: 504
  has: return ecrecover(hash, v, r, s);
  says: the registrar's signature is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  file: contracts/IssueToken.sol
  lines:
  - 480
  - 481
  has: isOfficialEntityFast(KECCAK_REGISTRAR, recoveredSigner)
  says: the recovered address must be a Registrar in the controller
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  file: contracts/IssueToken.sol
  line: 380
  has: function addWhitelistedUsers(WhitelistEntry[] calldata entries) external onlyRegistrar
  says: a registrar can whitelist users by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyreg
  source: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  file: contracts/IssueToken.sol
  lines:
  - 134
  - 136
  has: isOfficialEntityFast(KECCAK_REGISTRAR, msg.sender)
  says: the direct path checks the caller, not a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctrl
  call: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  fn: peerTreasuryController()(address)
  is: '0xbbda905e28b4ab204fc9dadfb91837d6319a8f38'
  says: the controller that lists the registrars
  for:
  - evidence-2
  - what
- id: registrars
  call: '0xbbda905e28b4ab204fc9dadfb91837d6319a8f38'
  fn: getAllOfficialEntities(string,bool)((string,string,address,uint256,uint256,bool,uint256)[])
  args:
  - Registrar
  - false
  is:
  - - US Fintech Officer
    - CEO
    - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
    - 23796178
    - 1763108207
    - true
    - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the controller lists one Registrar, 0xead1…326c
  for:
  - evidence-2
  - what
- id: regcode
  code: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: empty
  says: the registrar is a plain account with no code
  for:
  - what
- id: regnonce
  nonce: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  min: 1074
  says: the registrar's key has sent at least 1,074 transactions
  for:
  - notes
- id: addreg
  call: '0xbbda905e28b4ab204fc9dadfb91837d6319a8f38'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - Registrar
  - '0x000000000000000000000000000000000000dead'
  - x
  - y
  from: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: true
  says: the registrar's key can add another Registrar
  for:
  - action
  - evidence-2
  - justification
- id: addother
  call: '0xbbda905e28b4ab204fc9dadfb91837d6319a8f38'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - Registrar
  - '0x000000000000000000000000000000000000dead'
  - x
  - y
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: caller not Super
  says: another address cannot add a Registrar
  for:
  - action
  - evidence-2
- id: removereg
  call: '0xbbda905e28b4ab204fc9dadfb91837d6319a8f38'
  fn: removeOfficialEntity(string,address)(bool)
  args:
  - Registrar
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  from: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: true
  says: the registrar's key can remove a Registrar
  for:
  - evidence-2
- id: activated
  call: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  fn: isActivated()(bool)
  is: false
  says: the token is not activated at the block
  for:
  - what
- id: actmod
  source: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  file: contracts/IssueToken.sol
  lines:
  - 142
  - 144
  has: require(isActivated, "Not activated");
  says: functions marked onlyIfActivated revert until activation
  for:
  - what
- id: transfer
  source: '0x3b89d176f594f117de8e8b4536f39dd129780390'
  file: contracts/IssueToken.sol
  line: 345
  has: function transfer(address recipient, uint256 amount) public override onlyIfActivated
  says: transfer is closed until activation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3b89d176, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 INFORMATIONAL: IssueToken self-registration needs a registrar''s signature; the registrar
    can whitelist users directly with addWhitelistedUsers. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "85104c1ea0064dbaa53d7d2ada7bc679c9b04e5ef3c75f0157fbf0248527430c"
related: []
---

## What happens

This token lets a user whitelist itself with a registrar's ECDSA signature; the one registrar listed is a plain account. If that account moves to real code, its signatures stop counting; it can still whitelist users directly. The token is not yet activated, so transfers are closed.

## Evidence

- [Verified source](https://etherscan.io/address/0x3b89d176f594f117de8e8b4536f39dd129780390#code): whitelistUserWithRegKey recovers the registrar with ecrecover; addWhitelistedUsers is open to registrars.
- [The registrar](https://etherscan.io/address/0xead140af0ec3de7d47c18efc17b1b1e479f2326c) is the only one the controller lists, and it can add or remove registrars.

## Reviewer notes

### Mechanism

whitelistUserWithRegKey (IssueToken.sol, lines 466-487) hashes the caller, the token address and a US flag, recovers the signer with ecrecover in recoverSigner (lines 490-505) and requires the controller (peerTreasuryController, 0xbbda905e…8f38) to list it as a Registrar (line 481). It then whitelists msg.sender. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so the controller check fails. addWhitelistedUsers (line 380, onlyRegistrar at lines 134-136) asks the controller about msg.sender instead, so a registrar with real code still whitelists users by calling it. At block 26,438,999 the controller lists one Registrar, 0xead1…326c, an account with no code and nonce 1,074; the same address is TokenAdmin and TreasuryAdmin. A simulated addOfficialEntity("Registrar", …) from it returns true, and from another address reverts with "caller not Super", so this key can add a second registrar. isActivated is false, so transfer and transferFrom revert (onlyIfActivated); whitelisting does not depend on activation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for registrars with code: recoverSigner (lines 490-505) only calls ecrecover.
- Ruled out: a rated finding (a signature another party relies on later): a user's registrar signature is used in the same call that whitelists it, and the registrar can add that user directly.
- Ruled out: a fixed gas amount: ecrecover is called as a builtin and gets all remaining gas.
- Ruled out: rotate-signer-before-migrating: the registrar keeps the same act by a direct call (addWhitelistedUsers), so the signed path is a shortcut; rotating the key is the other way out and is in the action.
- Ruled out: a second shortcut on this contract: OpenZeppelin ERC20Permit lets holders approve by signature; holders whose accounts take real code lose permit and keep approve. It is the same kind of shortcut, for holders; the reader decides whether it joins this card.
- Ruled out: payActivationFeeWithPermit calls USDC's permit, which is USDC's check, not this contract's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
