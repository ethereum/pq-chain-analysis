---
id: contract-035af036-fixed-signer
format: 2
title: Paymaster sponsorship stops when the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: A bundler sends the user operation and checks a fixed signer address; a signer with real code cannot
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x035af03665ce78817a1bf9d46d3aae4b21d75b65'
  code: bytecode
  code_url: https://etherscan.io/address/0x035af03665ce78817a1bf9d46d3aae4b21d75b65#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2cbceadcf90c87ab94d5c89e6fca1eb7cad0dea8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell the team to move the paymaster to a signer that can vouch before the signer account takes code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x035af03665ce78817a1bf9d46d3aae4b21d75b65'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the runtime code exposes validatePaymasterUserOp
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x035af03665ce78817a1bf9d46d3aae4b21d75b65'
  has: 8690526080810185905260019060a0016020604051602081039080840390855afa158015
  says: the sponsor check calls ecrecover with all remaining gas
  for:
  - evidence-1
  - what
- id: signer
  call: '0x035af03665ce78817a1bf9d46d3aae4b21d75b65'
  fn: verifyingSigner()(address)
  args: []
  is: '0xee878e655eea8bb93240e39e2852aacc74c11115'
  says: verifyingSigner() returns 0xee878e65... at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: entrypoint
  call: '0x035af03665ce78817a1bf9d46d3aae4b21d75b65'
  fn: entryPoint()(address)
  args: []
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: entryPoint() returns the ERC-4337 v0.6 EntryPoint 0x5ff137d4...
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xee878e655eea8bb93240e39e2852aacc74c11115'
  is: empty
  says: the verifying signer holds no code at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xee878e655eea8bb93240e39e2852aacc74c11115'
  is: 0
  says: the verifying signer has sent no transactions
  for:
  - evidence-2
- id: owner
  call: '0x035af03665ce78817a1bf9d46d3aae4b21d75b65'
  fn: owner()(address)
  args: []
  is: '0x2cbceadcf90c87ab94d5c89e6fca1eb7cad0dea8'
  says: owner() returns 0x2cbceadc... at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x035af03665ce78817a1bf9d46d3aae4b21d75b65'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x035af03665ce78817a1bf9d46d3aae4b21d75b65'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
- id: signer-const
  bytecode: "0x035af03665ce78817a1bf9d46d3aae4b21d75b65"
  has: "ee878e655eea8bb93240e39e2852aacc74c11115"
  says: the signer address is a constant in the runtime code
  for: [what, justification, notes]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-035af036, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, unfixed no-vouch. Unverified 0x035af036 (4,685 bytes),
    an ERC-4337 v0.6 verifying paymaster: validatePaymasterUserOp (0xf465c77e) checks entryPoint() 0x5ff137d4...,
    calls ecrecover with all gas (STATICCALL 0xd80) and compares with verifyingSigner() = 0xee878e65 (no code, nonce
    0). No setter for the signer; owner() = 0x2cbceadc. The bundler sends the validation, so the signer cannot vouch.
    No ERC-1271 selector. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "5bb0b1095be5b617f33606e755c51b786f1cb2e355c39ede9d25fb44c63bfa9d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read at the block: the signer can't be replaced by a direct call, so no-vouch stays under the ruling on #5704"
  claims: "f7d0d839374aeddd1eda01b174c43321e791957826160a9ec04d2762d326a611"
related: []
---

## What happens

validatePaymasterUserOp recovers the sponsor signature with ecrecover and compares it with verifyingSigner(), which returns 0xee878e65, an address with no code. The bundler sends the transaction, so the signer cannot vouch; a 7702 delegation still works.

## Evidence

- The [code](https://etherscan.io/address/0x035af03665ce78817a1bf9d46d3aae4b21d75b65#code) exposes validatePaymasterUserOp and calls ecrecover with all gas.
- verifyingSigner() returns [0xee878e65](https://etherscan.io/address/0xee878e655eea8bb93240e39e2852aacc74c11115) (no code, nonce 0) and entryPoint() returns the ERC-4337 v0.6 EntryPoint 0x5ff137d4.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

Unverified code at 0x035af036 (4,685 bytes), an ERC-4337 v0.6 verifying paymaster. Its entry selector 0xf465c77e is validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256): the body checks the EntryPoint constant 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 (entryPoint() returns it), builds the sponsor digest and calls ecrecover with all remaining gas (STATICCALL at 0xd80), then compares the recovered address with verifyingSigner(), a pure getter returning 0xee878e655eea8bb93240e39e2852aacc74c11115 (no code, nonce 0). The owner 0x2cbceadc holds Ownable but the selector list has no setter for the verifying signer, so only a new deployment replaces it. The bundler sends the validation transaction, not the signer, so the signer's code does not run in it. No ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the comparison fails and the user operation is not sponsored.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: A direct path: sponsorship needs the signer's signature in the bundler's validation call.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that validates the user operation.
- Ruled out: Fixed gas (PQ-14): the ecrecover call forwards all remaining gas (ecrecover).
- Ruled out: Replacing the signer: verifyingSigner() is a pure getter and the selector list has no setter; the owner only controls other settings (owner).
- Stays `no-vouch`: the signer is fixed in the code (`signer-const`), so the owner cannot replace it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-27: read again under the ruling on #5704; `no-vouch` stays.
