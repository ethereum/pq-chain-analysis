---
id: contract-29ac1f72-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  code: bytecode
  code_url: https://etherscan.io/address/0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0#code
  copies: 42
  family: fff4327874c554d2386e2e13a74b99e8
  upgradeable: 'no'
  admin: '0xc44690b6af5ed77fb116f5177f202d870ed8a534'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  has: 5b5f6001888888886040515f81526020016040526040516114e59493929190611f14565b6020604051602081039080840390855afa158015
  says: the code staticcalls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461081057808a6040517f4b800e46
  says: permit compares the recovered address with the holder and reverts with ERC2612InvalidSigner when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expiry
  bytecode: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  has: 8342111561072757836040517f62791302
  says: permit reverts with ERC2612ExpiredSignature when the deadline is past
  for:
  - notes
- id: approve-call
  bytecode: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  has: 5b5f8061044b61092d565b905061045881858561093456
  says: approve takes the message sender and calls the internal approve with it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  bytecode: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  has: 5b5f3390509056
  says: the message sender is the CALLER opcode
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000
  says: the token has a supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29ac1f72, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit recovers with the precompile and reverts unless
    the result is the owner, with no ERC-1271 path, beside approve for the caller; the token has a supply. Re-rated
    from LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no
    correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit staticcalls the precompile and reverts ERC2612InvalidSigner on mismatch (recover, match); no ERC-1271 (no-1271); approve uses CALLER (approve-call, sender)"
  claims: "fdaee8ac906ee0c8758b7f4fecff1900453bdbfbe2668b832f9dacd1595e44db"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0#code) recovers the signer with ecrecover and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x29ac1f72a30fa28296c522f55fc9c6978cbb41a0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code (8,122 bytes, Solidity 0.8.26 metadata), read from its disassembly. permit (selector d505accf) goes straight to its body with no modifier: it reverts with ERC2612ExpiredSignature when the deadline is past, hashes the EIP-2612 permit typehash with the holder's next nonce (taken and increased in the same call), and recovers the signer through the ecrecover precompile with all remaining gas (staticcall to address 1). The recovered address must equal the holder named in the call, else it reverts with ERC2612InvalidSigner; then the allowance is set. approve (selector 095ea7b3) sets the allowance of msg.sender (the CALLER opcode) through the same internal approve, with no signature. The code makes no other external call, and neither isValidSignature selector is in it, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The guards on the signed path are the deadline, the per-holder nonce and the signer match, all in the call itself; no pause flag or other stored switch gates permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 42 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and its only external call is the staticcall to the ecrecover precompile.
- Ruled out: a fixed gas amount on the recovery: the staticcall to the precompile forwards all remaining gas (GAS opcode just before STATICCALL).
- Ruled out: another signed function: the one recovery in the code is reached only from permit.
- Ruled out: an unused copy: totalSupply() at this address is 100,000,000,000,000,000,000,000 base units.

### Questions

- Whose money is it: who holds this token's supply at the block (holders other than the deployer, or only the owner)? Only Transfer logs show the holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
