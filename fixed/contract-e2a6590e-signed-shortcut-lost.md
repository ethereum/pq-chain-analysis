---
id: contract-e2a6590e-signed-shortcut-lost
format: 2
title: Mock token holders lose the gasless permit once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks by itself; the gasless path dies only if the holder moves its own account to real
  code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  code: bytecode
  code_url: https://etherscan.io/address/0xe2a6590e59da3733858129cc8a23bbcf0dea3d99#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before moving a signing account to real code, switch its permit approvals to direct approve calls.
evidence_level: bytecode
checks:
- id: code-self
  code: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  is: contract
  bytes: 3575
  says: 'the address holds this contract: 3,575 bytes of code, no delegation'
  for:
  - what
- id: token-name
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: name()(string)
  is: Mock Token
  says: the token's name is Mock Token
  for:
  - what
- id: token-symbol
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: symbol()(string)
  is: MOCK
  says: the token's symbol is MOCK
  for:
  - notes
- id: permit-fn
  selector: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches a permit function
  for:
  - what
- id: approve-fn
  selector: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: approve(address,uint256)
  says: the code dispatches a direct approve
  for:
  - what
- id: no-1271-legacy
  selector: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: ec-gas
  bytecode: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  has: 60015afa
  says: 'the ecrecover staticcall takes its gas from the GAS opcode: all remaining gas, not a fixed 3,000'
  for:
  - evidence-1
  - what
- id: ec-match
  bytecode: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  has: fa8c3d5114
  says: after the staticcall the returned word is compared and a mismatch reverts
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x63981f2cd02f91dfc0a6be62d49471959d876f66'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 9999999999
  - 28
  - '0x6fe8b11a36934121c289337ce2e23e0217351f95e0f6b10e034540501cd2b690'
  - '0x18281f69b7a5b06f824ad1de7a77da98eff134e05975b477e6a410ee9c33769b'
  says: a permit signed by the named holder's key succeeds in a call at the block
  is: null
  for:
  - evidence-2
  - justification
  - what
- id: wrong-signer
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x63981f2cd02f91dfc0a6be62d49471959d876f66'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 9999999999
  - 27
  - '0x9664c9037a53261aef11cc8c9803ffa884751cb00abdc08a0152d55d8958283e'
  - '0x7516d8fa9f0b3c199473de08adf6639f40a4dc9aff3c92eb40192dce6f8dff80'
  reverts_with: '0xddafbaef'
  says: the same permit signed by a different key reverts with the invalid-permit error
  for:
  - evidence-1
  - what
- id: permit-expired
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x63981f2cd02f91dfc0a6be62d49471959d876f66'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 1
  - 28
  - '0x6fe8b11a36934121c289337ce2e23e0217351f95e0f6b10e034540501cd2b690'
  - '0x18281f69b7a5b06f824ad1de7a77da98eff134e05975b477e6a410ee9c33769b'
  reverts_with: '0x1a15a3cc'
  says: a permit whose deadline has passed reverts with the expired-permit error
  for:
  - notes
- id: permit-p2
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x63981f2cd02f91dfc0a6be62d49471959d876f66'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  - 1
  - 9999999999
  - 28
  - '0x6fe8b11a36934121c289337ce2e23e0217351f95e0f6b10e034540501cd2b690'
  - '0x18281f69b7a5b06f824ad1de7a77da98eff134e05975b477e6a410ee9c33769b'
  reverts_with: '0x3f68539a'
  says: a permit naming the Permit2 contract as spender with a finite value reverts
  for:
  - notes
- id: allowance-p2
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: allowance(address,address)(uint256)
  args:
  - '0x63981f2cd02f91dfc0a6be62d49471959d876f66'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the allowance for the Permit2 contract reads as the maximum
  for:
  - notes
- id: approve-exec
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x63981f2cd02f91dfc0a6be62d49471959d876f66'
  is: true
  says: a direct approve of another spender succeeds without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce-zero
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: nonces(address)(uint256)
  args:
  - '0x63981f2cd02f91dfc0a6be62d49471959d876f66'
  is: 0
  says: the named holder's permit nonce is 0 at the block
  for:
  - notes
- id: domain
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x31b1ca73db836963e144c03b8a5179f1492ca8b83527fe8288e257b022b087c8'
  says: the domain separator is the EIP-712 domain of this token, version 1
  for:
  - notes
- id: supply
  call: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: totalSupply()(uint256)
  is: '1393796574908163947346000838784596303675393'
  says: the token has a nonzero supply
  for:
  - notes
- id: no-1271
  selector: '0xe2a6590e59da3733858129cc8a23bbcf0dea3d99'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2a6590e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — an unverified Mock Token ERC-20, so the card rests on executed calls
    and bytecode and stays a candidate: its permit recovers with a single GAS-fed STATICCALL to precompile 0x01
    (offset 2081), reverts with InvalidPermit unless the recovered address equals the holder named in the call and
    with PermitExpired past the deadline (both executed at block 26438999), and has no ERC-1271 selector, no EXTCODESIZE
    branch and no fixed-gas recovery, so a holder whose account takes real code loses the gasless path while a direct
    CALLER-keyed approve keeps working and an EIP-7702 delegation keeps recovering; the holder is an EOA without
    code today and the token holds nothing; candidate INFORMATIONAL PQ-19 migration notice, no project claimed and
    whose unset at value 0. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate PQ-19 migration notice on an unverified token, correctly kept at bytecode evidence: every claim is backed by an executed check re-run at the block \u2014 a correctly signed permit succeeds, a wrong-key permit reverts InvalidPermit, an expired permit reverts PermitExpired, the Permit2 infinity rule is shown by executed revert and allowance read, approve succeeds directly, both ERC-1271 selectors (real and legacy) are absent from the runtime code, and the recovery is an all-gas staticcall with a compare-then-revert. No project claimed and whose unset at value 0, as the rules allow for a candidate."
  claims: "1c7f123d8ad96cd2f6a5b3baa099065d3cfd458acbba8f8e9105b109713deabf"
related: []
---

## What happens

A holder can approve a spender by a direct approve call or by a signed permit. permit recovers the signer with ecrecover and reverts unless it equals the holder named in the call. A holder whose account takes real code loses permit; approve still works and an EIP-7702 delegation keeps recovering.

## Evidence

- [permit](https://etherscan.io/address/0xe2a6590e59da3733858129cc8a23bbcf0dea3d99#code) calls ecrecover with all remaining gas and reverts unless the result is the named holder.
- [approve](https://etherscan.io/address/0xe2a6590e59da3733858129cc8a23bbcf0dea3d99#code) sets an allowance on a direct call; at the block a direct approve and a correctly signed permit both succeed.

## Reviewer notes

### Mechanism

The runtime dispatches the standard ERC-20 functions plus permit. permit (selector d505accf) reverts Permit2AllowanceIsFixedAtInfinity when the spender is the Permit2 contract with a finite value: allowances for Permit2 are fixed at the maximum, while approve of any other spender works normally. It reverts PermitExpired when the deadline has passed, then builds the EIP-712 digest: the domain keccak256(abi.encode(EIP712Domain typehash, keccak256('Mock Token'), keccak256('1'), chainid, this)) and the struct hash Permit(owner, spender, value, nonce, deadline) with the nonce from a Permit2-layout slot (seed 0x38377508). The recovery is staticcall(gas(), 1, 0, 0x80, 0x20, 0x20): ecrecover with every unit of remaining gas. The returned word is compared with the owner argument; a mismatch reverts InvalidPermit. On a match the code adds 1 to the holder's nonce, writes the allowance word into a Permit2-layout slot (seed 0x7f5e9f20) and emits Approval. approve (095ea7b3) does the same Permit2-infinity check and writes the allowance slot on a direct call. The runtime makes exactly one subcall, the ecrecover staticcall. Under EIP-8151 the recovery of an account with real code returns nothing, so permit reverts InvalidPermit for those holders; an EIP-7702 delegation still recovers. The only trusted value is the owner argument: the correctly signed permit succeeds with no sender set and the same call signed by another key reverts, ruling out a comparison against the sender or stored state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the isValidSignature selector is absent and the code makes exactly one subcall, the ecrecover staticcall (checks no-1271, ec-gas).
- Ruled out: a fixed-gas recovery: the staticcall's gas argument is the GAS opcode, so all remaining gas is forwarded (check ec-gas).
- Ruled out: a comparison against a stored key or the sender: the correctly signed permit succeeds with no sender set and the same call signed by another key reverts with InvalidPermit (checks permit-ok, wrong-signer).
- Ruled out: a dead or unused contract: a correctly signed permit and a direct approve both succeed in a call at the block, and the token has a supply (checks permit-ok, approve-exec, supply).
- Ruled out: the signature being checked again later by another party: permit stores only the allowance word and the incremented nonce; no function reads a stored signature (mechanism).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
