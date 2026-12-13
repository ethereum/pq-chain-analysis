---
id: contract-2f9611eb-rotate-signer-before-migrating
format: 2
title: Signed calls stop working for role holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a role holder moves to real code; the owner can then give the signer role to another
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x000a95909233fd1ae707870aa6cb21aeb2136181'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key before any signer role holder moves its account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: recover-role
  bytecode: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  has: 6112b192505050565b6001600160a01b03811660009081526004602052604090205490915060ff16610bbf5760405162461bcd60e51b81526004016105f7906123ee565b
  says: after the recovery routine returns, the recovered address's entry in role mapping slot 4 must have its first
    flag set, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: err-auth
  bytecode: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  has: 6708aa4a4be82aaa8960c31b
  says: the revert reason of that check is ERR_AUTH
  for:
  - evidence-1
  - what
- id: set-roles
  bytecode: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  has: 61045c610fc4565b6001600160a01b0386166000818152600460209081526040
  says: the role setter calls the owner check and then writes the given address's flags in role mapping slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-roles-entry
  bytecode: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  has: 6335beca47146100ff57
  says: selector 0x35beca47 dispatches to the role setter path
  for:
  - notes
- id: only-owner
  bytecode: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  has: 5b6000546001600160a01b03163314610b1157
  says: the owner check requires the caller to be the address in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  fn: owner()(address)
  is: '0x000a95909233fd1ae707870aa6cb21aeb2136181'
  says: the owner at the block is a set address
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x000a95909233fd1ae707870aa6cb21aeb2136181'
  min: 128
  says: the owner account has sent at least 128 transactions
  for:
  - evidence-2
- id: no-1271
  selector: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry
  for:
  - what
- id: withdraw
  bytecode: '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  has: 5b610fa1610fc4565b6001600160a01b038216610fb95761063a33826115ec565b61063a8233836116c656
  says: withdraw is owner-only and sends ETH or a token to the caller
  for:
  - notes
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7'
  is: '571641388226398'
  says: the address holds about 0.00057 stETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f9611eb, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): two signed functions recover
    the signer with ecrecover and revert with ERR_AUTH unless it holds the signer flag in the slot-4 role mapping
    (no ERC-1271 path); the live owner rewrites roles with 0x35beca47 and withdraws without a signature. The old
    note''s multisig template was wrong: one owner with role flags. Refuter agreed (it found 0x5d8f...1365 holding
    the signer flag); no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: both signed functions require the ecrecover result to hold the signer flag, with no ERC-1271 path, and the live owner rewrites roles. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "d5524857072ca6d3be4a0f4bf77f4917a1a08e1d2dbdabb23fe733d0f1117558"
related: []
---

## What happens

Two functions of this contract accept a signed instruction only if the address recovered with ECDSA holds a signer role that the owner grants; otherwise they revert. A role holder whose account takes real code is no longer recovered; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x2f9611ebd38c36bc3e06911b96b97a5174cc7fc7#code) looks up the recovered signer in the role table and reverts with ERR_AUTH when it lacks the signer role.
- The [owner](https://etherscan.io/address/0x000a95909233fd1ae707870aa6cb21aeb2136181), an account that has sent transactions, can set the roles of any address.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selectors 0x6caa67cb and 0x84129ca4 hash their arguments, recover a signer with OpenZeppelin-style ECDSA (call to precompile 0x01 with all remaining gas at 0x1b16; recovery routine at 0x12b1, called at 0x868 and 0xb7c), then read mapping slot 4 at the recovered address and require its lowest byte (the first role flag), else revert ERR_AUTH (string built at 0x23fa). They then also require roles of the caller and call the PayDB contract stored in slot 5. Selector 0x35beca47(address,bool,bool,bool,bool,bool) dispatches to 0x454, which first calls the onlyOwner check at 0xfc4 (slot 0 == caller) and then rewrites the five role flags of slot 4 for the given address. owner() is 0x000a95...6181, an account with an EIP-7702 delegation and nonce 128.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the isValidSignature(bytes32,bytes) selector is absent and the role check follows the recovery directly.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: locked funds: withdraw(address,uint256) (0xf99) is owner-only and sends ETH or any token to the owner without a signature; the address holds about 0.00057 stETH and no ETH.
- Ruled out: the earlier note's multisig template: this code is a role-gated contract with one owner, not an owner-confirmation multisig.
- Ruled out: a proxy: the tool reads no proxy, and the code has no delegatecall.

### Questions

- Which addresses hold the signer role (first flag of roles(address)) at block 26,438,999? Only the role table's history in event logs or past setRoles transactions shows it; the owner itself holds no role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
