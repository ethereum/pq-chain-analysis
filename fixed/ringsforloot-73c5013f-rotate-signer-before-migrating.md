---
id: ringsforloot-73c5013f-rotate-signer-before-migrating
format: 2
title: 'RingsForLoot: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "No whitelist signer is set. If the owner sets one and it takes real code, whitelist claims break."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  name: RingsForLoot
  code: verified
  code_url: https://etherscan.io/address/0x73c5013fa9701425be4a436ca0cec1c0898e6f14#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe304d4e08d6c64a56eaff976d8ab3abdedf867ec'
value:
  usd: 36
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setWhitelistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  file: contracts/EIP712Whitelisting.sol
  line: 62
  has: address recoveredAddress = digest.recover(signature);
  says: requiresWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  file: contracts/EIP712Whitelisting.sol
  line: 63
  has: require(recoveredAddress == whitelistSigningKey, 'Invalid Signature');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  file: contracts/EIP712Whitelisting.sol
  line: 46
  has: function setWhitelistSigningAddress
  says: setWhitelistSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x236549b1ebcf62fb2d1260597cbbc1854c88c29d'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: key-condition
  source: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  file: contracts/EIP712Whitelisting.sol
  line: 51
  has: require(whitelistSigningKey != address(0), 'Whitelist not enabled');
  says: requiresWhitelist, which recovers the signature, needs a nonzero signing key
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: key-zero
  storage: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  slot: 4
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: whitelistSigningKey (slot 4) is the zero address
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-active
  call: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  fn: state()(uint8)
  is: 2
  says: state is Active, so the signing key is the only block
  for:
  - notes
- id: key-setter
  source: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  file: contracts/EIP712Whitelisting.sol
  line: 46
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {
  says: The owner can set the signing key
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x73c5013fa9701425be4a436ca0cec1c0898e6f14'
  fn: owner()(address)
  is: '0xe304d4e08d6c64a56eaff976d8ab3abdedf867ec'
  says: The owner is a deployed Safe proxy that can set the signing key
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xe304d4e08d6c64a56eaff976d8ab3abdedf867ec'
  is: contract
  says: The owner is a deployed Safe proxy, not empty or self-destructed
  for:
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requiresWhitelist needs nonzero key and recover==whitelistSigningKey (EIP712Whitelisting.sol:51,62-63); key zero; Safe owner can set it"
  claims: "72b449012117d66190ed9d09b311b0114fcf4254493f75f625369da78200f7d3"
related: []
---

## What happens

RingsForLoot's whitelist claim is closed: no signing key is set. The owner, a live Safe, can set one; the claim then needs an EIP-712 signature from that key and fails if the key's account takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [requiresWhitelist](https://etherscan.io/address/0x73c5013fa9701425be4a436ca0cec1c0898e6f14#code) needs a nonzero signing key and recovers the signature with EIP-712 against it.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x73c5013fa9701425be4a436ca0cec1c0898e6f14#code) sets the signing key; only the owner can call it.
- whitelistSigningKey is zero; the owner is a [Safe proxy](https://etherscan.io/address/0xe304d4e08d6c64a56eaff976d8ab3abdedf867ec).

## Reviewer notes

### Mechanism

requiresWhitelist (contracts/EIP712Whitelisting.sol, line 50) recovers a signer on line 62 and tests it on line 63 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigningAddress (contracts/EIP712Whitelisting.sol, line 46) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: slot 4 (whitelistSigningKey) is the zero address, and requiresWhitelist (line 51) requires it nonzero; state() is 2 (Active), so the key is the only block. The owner is a deployed Safe proxy (not empty), which can set a key with setWhitelistSigningAddress (line 46); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the unset whitelist signing key and the owner's way to set one; migration notice and rating stand.
