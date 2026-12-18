---
id: nova-f8bf92fc-signed-shortcut-lost
format: 2
title: Nova holders whose accounts take real code lose permit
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
  address: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  name: Nova
  code: bytecode
  code_url: https://etherscan.io/address/0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe5779f6d6761528211be31e4b6b3e1cb903f6021'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 324
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  is: contract
  bytes: 6956
  says: the address runs 6,956 bytes of its own code
  for:
  - what
- id: name
  call: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  fn: name()(string)
  is: Nova
  says: the token's name at this address is Nova
  for:
  - name
  - what
- id: symbol
  call: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  fn: symbol()(string)
  is: NOVA
  says: the token's symbol is NOVA
  for:
  - what
- id: supply
  call: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 'the token has 10^27 base units in supply: it is in use at this address'
  for:
  - what
- id: permit-fn
  selector: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  fn: approve(address,uint256)
  says: the code has a direct approve that takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xbeed1bdb2d9e5f9307c6f07d65f1a36c2c3850e6'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 2000000000
  - 27
  - '0x920560192fd06d63a12c5688430c00e0360c45fff372d682c5fa55efb7b14103'
  - '0x3af2a662602633077dd12d8e35930fe8bc4732baba18dc330dc7064322db327e'
  is: 0x
  says: 'a permit signed by the test key for its own address is accepted: the call returns no data and does not
    revert'
  for:
  - evidence-1
  - justification
  - what
- id: permit-other-owner
  call: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 2000000000
  - 27
  - '0x920560192fd06d63a12c5688430c00e0360c45fff372d682c5fa55efb7b14103'
  - '0x3af2a662602633077dd12d8e35930fe8bc4732baba18dc330dc7064322db327e'
  reverts_with: 'NOVA: sig'
  says: the same signature is refused when the holder named in the call is another address
  for:
  - evidence-1
  - justification
  - what
- id: recover-call
  bytecode: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  has: 5f6001828686866040515f815260200160405260405161097d949392919061197b565b6020604051602081039080840390855afa
  says: the permit path builds the four-word recovery input and makes a STATICCALL with all remaining gas, reading
    one 32-byte answer
  for:
  - evidence-1
  - what
- id: permit-typehash
  bytecode: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the permit hashes the EIP-2612 Permit typehash
  for:
  - what
- id: no-1271
  bytecode: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 isValidSignature selector is not in the code
  for:
  - evidence-3
  - what
- id: no-1271-legacy
  bytecode: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is not in the code
  for:
  - evidence-3
  - what
- id: approve-direct
  call: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 5
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: true
  says: an account with real code sets an allowance by calling approve, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: caller-code
  code: '0xca11bde05977b3631167028862be2a173976ca11'
  is: contract
  says: the address that makes that approve call is a deployed contract, not a 7702 delegation
  for:
  - evidence-2
- id: nonce-zero
  call: '0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca'
  fn: nonces(address)(uint256)
  args:
  - '0xbeed1bdb2d9e5f9307c6f07d65f1a36c2c3850e6'
  is: 0
  says: the test key's permit nonce is 0 at the block, the nonce the accepted signature uses
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8bf92fc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified code, 6,956 bytes, not a proxy, holds no ETH or own tokens; name Nova, symbol NOVA, 324
    calls in 90 days. Its permit is a plain EIP-2612 recovery compared with the holder argument: a signature valid
    for a digest naming holder 0xbeef but made by another key reverts NOVA: sig, an empty ecrecover answer is refused,
    and no ERC-1271 selector or second signed path exists. approve writes allowance[msg.sender][spender] and succeeds
    from a contract. A holder whose account takes real code loses permit and keeps approve. PQ-19, INFORMATIONAL,
    liveness. Evidence level bytecode, so the card stays a candidate. A different address, 0x72ed64e6, also answers
    to Nova and has its own card. The refuter agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with the built-in ECDSA check and reverts \"NOVA: sig\" for any other holder, an empty answer is refused, no ERC-1271 path exists, and approve succeeds from an account with code."
  claims: "4e19a6e84be21bf3d874497aa1622de2fb27c026ade8973e85796d6bef75ac90"
related: []
---

## What happens

The Nova token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. The permit recovers the signer and requires it to equal the holder named in the call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- The [permit function](https://etherscan.io/address/0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca#code) recovers the signer with the built-in ECDSA check and reverts with 'NOVA: sig' for any other account.
- The [approve function](https://etherscan.io/address/0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca#code) sets the caller's allowance with no signature; a call from an account with code succeeds.
- Neither ERC-1271 selector is in the [code](https://etherscan.io/address/0xf8bf92fcf3f30a653c25db8e0f6f0bf84ff745ca#code), so the permit never asks the holder's account.

## Reviewer notes

### Mechanism

permit is the dispatcher's target for 0xd505accf (0x02e0, then 0x082b). It reverts 'NOVA: expired' when the deadline has passed, builds the EIP-712 digest from the constant domain separator 0x4cd345fc40e56297a2948b309579791d0ca835950f2150c4e95078b81cf7596d and the EIP-2612 Permit typehash 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9 over owner, spender, value, nonces[owner] (slot 5, incremented in the call) and deadline, then ABI-encodes (hash, v, r, s) and makes a STATICCALL with all remaining gas, reading 32 bytes. It requires the answer to be non-zero and equal to the owner argument, else 'NOVA: sig'; then it writes allowance[owner][spender] and emits Approval. approve (0x0381) writes allowance[caller][spender] and returns true, with no signature. The runtime code's only external call is that STATICCALL, and neither ERC-1271 selector is in it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and the permit's only external call is the recovery.
- Ruled out: A fixed gas amount for the recovery: the call forwards all remaining gas (GAS immediately before the STATICCALL), so no 3,000-gas budget is hardcoded.
- Ruled out: Another signed function on this code: the dispatcher has 16 functions and the only external call in the runtime code is the recovery inside permit; setLogo and transferOwnership are owner-only and take no signature.
- Ruled out: An address not in use, or a proxy: 6,956 bytes of its own code, the EIP-1967 implementation slot is empty, totalSupply() is 10^27 base units, and 324 calls reached it in the 90 days to the block.
- Ruled out: A replay of this code failing on its sender's gas limit: the study's published record holds no replay of this code, so none is cited.
- Ruled out: A local run of the code on a throwaway chain (the code placed at the address, a signature from a test key) showed permit's single call going to the recovery precompile and the Approval event; it is not filed as a check because the gateway cannot run it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
