---
id: contract-d05dfe97-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd05dfe97d902d3ac99d29c1e72ff2a2928ec65ff'
  code: bytecode
  code_url: https://etherscan.io/address/0xd05dfe97d902d3ac99d29c1e72ff2a2928ec65ff#code
  proxy_of: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to use approve; permit stops working for them.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xd05dfe97d902d3ac99d29c1e72ff2a2928ec65ff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000064639c6974caf54a90381611e2c33cdea0293dbe'
  says: the proxy's EIP-1967 implementation slot points at the judged code
  for:
  - evidence-2
  - what
- id: proxy-impl
  source: '0xd05dfe97d902d3ac99d29c1e72ff2a2928ec65ff'
  file: '@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol'
  line: 38
  has: return ERC1967Utils.getImplementation();
  says: the proxy delegates to the address in the EIP-1967 slot
  for:
  - what
- id: permit-sel
  selector: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-sel
  selector: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - what
- id: typehash
  bytecode: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit signs the ERC-2612 Permit struct
  for:
  - evidence-1
- id: expiry
  bytecode: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  has: 5b8342111561189e576040517f62791302
  says: 'permit''s first check: deadline against block.timestamp, else ERC2612ExpiredSignature'
  for:
  - what
- id: owner-compare
  bytecode: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  has: 5b9050896001600160a01b0316816001600160a01b0316146119d5576040517f4b800e46
  says: the recovered address must equal the owner argument, else ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-allgas
  bytecode: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - notes
- id: permit-approve
  bytecode: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  has: 5b6119e08a8a8a611b7556
  says: after the signer check, permit calls the internal approve at 0x1b75
  for:
  - evidence-2
  - justification
  - what
- id: approve-twin
  bytecode: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  has: 5b600033610d45818585611b7556
  says: approve calls the same internal approve at 0x1b75 with msg.sender as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  has: 162b7a7e
  absent: true
  says: nor the shifted form OpenZeppelin's SignatureChecker compiles
  for:
  - evidence-1
- id: supply
  call: '0xd05dfe97d902d3ac99d29c1e72ff2a2928ec65ff'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: paused
  call: '0xd05dfe97d902d3ac99d29c1e72ff2a2928ec65ff'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: init
  storage: '0xd05dfe97d902d3ac99d29c1e72ff2a2928ec65ff'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the proxy''s OpenZeppelin Initializable slot is 1: the proxy was initialized'
  for:
  - what
- id: init-slot-used
  bytecode: '0x64639c6974caf54a90381611e2c33cdea0293dbe'
  has: f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00
  says: the implementation uses the OpenZeppelin Initializable slot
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
- who: r-d05dfe97, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate, bytecode): this initialized proxy runs unverified
    code 0x64639c6974caf54a90381611e2c33cdea0293dbe whose permit checks ECDSA only; approve stays open. Live, not
    paused, no tokens yet. Reader correction after the card check: the card no longer calls it a vault with shares,
    which no read showed. The refuter agreed; the card check accepted the corrected card; stays a candidate as bytecode
    evidence.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-compare, permit-approve and approve-twin show permit and approve share _approve at 0x1b75; no-1271 checks absent; paused false, initialized; no other card for this address"
  claims: "4f861680fc218df7afb6ca771f5956a51d7ab217ac5e461c18ad3d4549a6d363"
related: []
---

## What happens

This proxy runs a token that can be approved by ECDSA signature (permit) or by approve. It is set up, not paused, and permit is live; no tokens exist yet. An account with real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- Implementation [bytecode](https://etherscan.io/address/0x64639c6974caf54a90381611e2c33cdea0293dbe#code): permit recovers the signer, requires it to equal the owner; no ERC-1271 path.
- The [proxy](https://etherscan.io/address/0xd05dfe97d902d3ac99d29c1e72ff2a2928ec65ff#code) runs that code; approve sets the same allowance from the caller.

## Reviewer notes

### Mechanism

Bytecode only. permit (0xd505accf) reverts past its deadline (0x1861), hashes the ERC-2612 typehash with nonces[owner]++, recovers the signer through the precompile with all gas (0x2c9e, high-s rejected), requires it to equal owner (0x198c, else ERC2612InvalidSigner) and calls the internal _approve at 0x1b75. approve (0x095ea7b3) calls the same 0x1b75 with msg.sender. 0x1b75 leads to 0x2554, which reverts only on a zero owner or spender and writes the allowance; no pause slot read on this path. This is the only recovery in the code. State through the proxy: Initializable slot 1 (initialized), paused() false, totalSupply 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor its shifted SignatureChecker form 0x162b7a7e occurs in the implementation's code.
- Ruled out: a fixed gas amount for the precompile: the call passes GAS (all remaining gas).
- Ruled out: a stored signer: the recovered address is compared with the owner named in the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
