---
id: zeus-2018a226-signed-shortcut-lost
format: 2
title: Zeus holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  name: Zeus
  code: bytecode
  code_url: https://etherscan.io/address/0x2018a226356929e893a7401f9b06aeb5c3d6d23c#code
  copies: 9
  family: 954316835108964cf6ee748053ee1118
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  is: contract
  bytes: 2573
  says: the address holds 2,573 bytes of its own runtime code
  for:
  - notes
- id: impl-slot
  storage: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - notes
- id: admin-slot
  storage: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is zero, so no admin can upgrade or reconfigure it
  for:
  - notes
- id: name
  call: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  fn: name()(string)
  is: Zeus
  says: the token calls itself Zeus
  for:
  - name
  - what
- id: permit-fn
  selector: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit entry
  for:
  - what
- id: approve-fn
  selector: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  fn: approve(address,uint256)
  says: the code has a direct approve entry
  for:
  - action
  - evidence-2
  - what
- id: permit-ok
  call: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 9999999999
  - 28
  - '0x234493a3a41a6ed47c89e8cb0f367d925cd0b57f8d5edf0038c99d70ea49a493'
  - '0x57bafaa30bbf8f7f41d8f8a18fdf4a0a65f875397c5253585f352fec4830a8da'
  is: 0x
  says: a valid permit signature for its owner passes at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 9999999999
  - 28
  - '0x234493a3a41a6ed47c89e8cb0f367d925cd0b57f8d5edf0038c99d70ea49a493'
  - '0x57bafaa30bbf8f7f41d8f8a18fdf4a0a65f875397c5253585f352fec4830a8da'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000e494e56414c49445f5349474e4552'
  says: the same signature under another owner is refused with INVALID_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: an account approves a spender by calling directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-gas
  bytecode: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  has: 60015afa
  says: the one ecrecover call is given all remaining gas, not a fixed amount
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has its whole supply issued at the block
  for:
  - notes
- id: self-balance
  call: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  is: '0'
  says: the contract holds none of its own tokens
  for:
  - notes
- id: moved
  logs: '0x2018a226356929e893a7401f9b06aeb5c3d6d23c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25867009
  to: 25867009
  topics:
  - '0x0000000000000000000000002d55ff35f78eeaf4ba0f07d5c64b4cc71584a969'
  - '0x0000000000000000000000001b20338e8fe6eb671d3e41ed94c6a7c406f6b0c6'
  min: 1
  says: a Transfer moved the token between two accounts in that block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2018a226, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zeus: a PQ-19 migration notice, kept as a candidate (unverified code: Sourcify has no match, Blockscout
    and Routescan no, so the card rests on bytecode and two calls at the block). The EIP-2612 permit recovers the
    signer with ecrecover, forwarding all gas, and accepts only the owner named in the call: a valid signature passes
    and the same signature under another owner reverts INVALID_SIGNER; there is no ERC-1271 path. Direct approve
    still works for a contract caller, so a holder whose account takes real code loses only the signed permit. The
    refuter agreed with no objection. The study''s family has 9 addresses with this code; this card covers this
    one. INFORMATIONAL, PQ-19.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the unverified code and the calls at the block: permit recovers the signer and requires the holder named in the call (a valid signature passes, another owner reverts INVALID_SIGNER), no ERC-1271 selector exists, direct approve sets the caller's own allowance, and a transfer moved the token. A holder whose account takes real code loses only the signed permit, which is the PQ-19 notice; the code is unverified so the card is a candidate resting on bytecode checks and calls."
  claims: "f9931ceb8b8e3a62455a79b7e969ea745e3d2794de19764fc2cf012a6150f015"
related: []
---

## What happens

The Zeus token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token still moves between accounts.

## Evidence

- [permit](https://etherscan.io/address/0x2018a226356929e893a7401f9b06aeb5c3d6d23c#code) recovers the signer and requires it to equal the holder; a signature for another account reverts INVALID_SIGNER.
- [approve](https://etherscan.io/address/0x2018a226356929e893a7401f9b06aeb5c3d6d23c#code) sets the caller's own allowance without a signature; a direct approve call succeeds at the block.
- The token is in use: [a transfer](https://etherscan.io/tx/0xfcd2ef9877a2e21364efd525ec19e4942e01527121749f0f91c7407efc4ab9b0) moved it between two accounts.

## Reviewer notes

### Mechanism

The address runs 2,573 bytes of unverified code with 13 dispatcher entries: an ERC-20 (name Zeus, symbol ZEUS, 18 decimals, supply 1e27) with EIP-2612 permit. permit (0xd505accf) requires deadline >= block.timestamp, reads and increments nonces[owner] (slot 5), builds the EIP-2612 digest from DOMAIN_SEPARATOR (the chainid-1 constant 0xa602c474...), calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL) and requires the recovered address to be non-zero and equal to the owner argument; otherwise it reverts INVALID_SIGNER. On success it writes allowance[owner][spender]. approve (0x095ea7b3) writes allowance[msg.sender][spender] with no signature. Neither ERC-1271 selector is present, and there is no mint, owner, pause or upgrade entry.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit compares only the recovered address with the owner argument.
- Ruled out: a fixed or capped gas amount on the recovery: the single ecrecover call is given all remaining gas (60015afa), so the higher recovery price cannot make it fail, and this is not a gas finding.
- Ruled out: another signed function left out of the card: the 13 dispatcher entries are name, symbol, decimals, totalSupply, TOTAL_SUPPLY, balanceOf, allowance, nonces, DOMAIN_SEPARATOR, approve, transfer, transferFrom and permit; only permit recovers a signature.
- Ruled out: the signature being checked later, after another party relied on it: permit uses the recovered address in the same call to set the allowance, so this is a notice, not a check of a signature someone already acted on.
- Ruled out: an unused token: totalSupply() is 1e27 and the contract holds none of it; a Transfer of the token is in block 25,867,009, inside the 90 days before the block.
- Ruled out: a sender's gas limit under the change: the study's record holds no replay of a transaction of this token, so no transaction is shown to fail on its sender's limit.
- Ruled out: a proxy or an upgrade path: the EIP-1967 implementation and admin slots are zero and the address holds its own 2,573-byte code; the study's family count is 9 addresses with this code, and this one has supply and a Transfer in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
