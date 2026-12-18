---
id: contract-7ceef10e-rotate-signer-before-migrating
format: 2
title: WeArePiplWorld Land claims stop if the signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims need a signature from one stored key, and the owner can replace that key before it takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  code: bytecode
  code_url: https://etherscan.io/address/0x7ceef10e186fe1210159468f0499420b86ddc1a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03b6c7c67625137d0c451e988fade9940a1fde8e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSignerAddress before its holder moves that account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  fn: name()(string)
  is: WeArePiplWorld Land
  says: the contract is the WeArePiplWorld Land collection
  for:
  - what
- id: claimsel
  selector: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  fn: claim(uint256[],uint256[],uint256,uint8,bytes32,bytes32)
  says: the code has a claim function that takes a signature (v, r, s)
  for:
  - what
- id: ecrec
  bytecode: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to precompile address 1 (ecrecover) that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  has: 6001600160a01b0316146111575760405162461bcd60e51b81526020600482015260126024820152712737ba1039b4b3b710313c9039b4b3b732b960
  says: an address compared for equality, and a revert 'Not sign by signer' when it differs
  for:
  - evidence-1
  - what
- id: signer
  call: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  fn: signerAddress()(address)
  is: '0xA6e8318353B20660dD9EC9fDaD7361Ad350e917e'
  says: the stored signer is an address, not unset
  for:
  - justification
  - what
- id: signercode
  code: '0xa6e8318353b20660dd9ec9fdad7361ad350e917e'
  is: empty
  says: the signer is a plain account with no code today
  for:
  - what
- id: no1271
  selector: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check function selector
  for:
  - what
- id: setter
  selector: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  fn: setSignerAddress(address)
  says: the code has a function to set the signer
  for:
  - action
  - evidence-2
  - justification
- id: setterown
  call: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  fn: setSignerAddress(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot set the signer
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  call: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  fn: setSignerAddress(address)()
  args:
  - '0xA6e8318353B20660dD9EC9fDaD7361Ad350e917e'
  from: '0x03B6C7c67625137D0c451e988fadE9940A1fde8E'
  is: 0x
  says: the owner's call to set the signer succeeds
  for:
  - action
  - justification
- id: paused
  call: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused
  for:
  - what
- id: claimpaused
  call: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Pausable: paused'
  says: claim reverts while paused
  data: '0xd848c2f000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: unpause
  call: '0x7ceef10e186fe1210159468f0499420b86ddc1a2'
  fn: unpause()()
  from: '0x03B6C7c67625137D0c451e988fadE9940A1fde8E'
  is: 0x
  says: the owner can unpause
  for:
  - what
- id: ownerliveacct
  nonce: '0x03b6c7c67625137d0c451e988fade9940a1fde8e'
  min: 234
  says: the owner account has sent 234 transactions
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7ceef10e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WeArePiplWorld Land claims stop if the signer''s account moves to real code. WeArePiplWorld Land
    lets people claim tokens when a stored signer key signs the claim with ECDSA. Claims are paused now; the owner
    can unpause them. If the signer''s account takes real code, its signatures stop counting and claims fail; an
    EIP-7702 delegation keeps working. Replace the signer with setSignerAddress before its holder moves that account
    to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

WeArePiplWorld Land lets people claim tokens when a stored signer key signs the claim with ECDSA. Claims are paused now; the owner can unpause them. If the signer's account takes real code, its signatures stop counting and claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0x7ceef10e186fe1210159468f0499420b86ddc1a2#code): the claim recovers its signer with ECDSA and reverts with "Not sign by signer" on a mismatch.
- [setSignerAddress](https://etherscan.io/address/0x7ceef10e186fe1210159468f0499420b86ddc1a2#code) replaces the signer; a call from any other address reverts as not the owner.

## Reviewer notes

### Mechanism

The code is unverified; read from bytecode. claim(uint256[],uint256[],uint256,uint8,bytes32,bytes32) loads storage slot 0x13 (signerAddress), hashes its arguments, recovers an address with a staticcall to precompile 1 that forwards all gas, and reverts 'Not sign by signer' unless the recovered address equals the loaded signer. The function has no signer-code branch and no ERC-1271 selector exists in the dispatcher. setSignerAddress(address) is owner-only (Ownable revert for others) and the owner is an EOA with nonce 234 and no code. The signer 0xa6e8...917e is an EOA with no code and nonce 0. The contract is paused (Pausable), so claim reverts now; the owner can unpause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector (final or legacy) is in the dispatcher.
- Ruled out: a fixed-gas recovery: the staticcall to the precompile forwards all remaining gas, so no gas fault.
- Ruled out: a dead setter: owner is a live EOA (code empty, nonce 234) and a call from it to setSignerAddress succeeds at the block.
- Ruled out: the other three staticcalls in the code go to token contracts, not to the precompile.

### Questions

- Who holds the signer key 0xa6e8...917e (the team or a service)? No check shows it.
- Was claim used after 2022? The scanner's table shows recoveries only to block 15,192,928; logs would settle it and cannot be read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
