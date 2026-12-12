---
id: contract-fd03dc84-signed-shortcut-lost
format: 2
title: WOZZIE holders lose the permit shortcut once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses the signed way to set an allowance only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  code: bytecode
  code_url: https://etherscan.io/address/0xfd03dc84308fb788510498d0a81a2731da30221e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that a direct approve call still
  works.
evidence_level: bytecode
checks:
- id: name
  call: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  fn: name()(string)
  is: Wizard of Ozzie
  says: the token's name is Wizard of Ozzie
  for:
  - what
- id: symbol
  call: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  fn: symbol()(string)
  is: WOZZIE
  says: the token's symbol is WOZZIE
  for:
  - what
- id: supply
  call: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a 1e27 supply at this address
  for:
  - what
- id: transfer-fn
  selector: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  fn: transfer(address,uint256)
  says: the code has the ERC-20 transfer entry point
  for:
  - what
- id: balance-fn
  selector: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  fn: balanceOf(address)
  says: the code has the ERC-20 balanceOf entry point
  for:
  - what
- id: permit-fn
  selector: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit entry point
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  fn: approve(address,uint256)
  says: the code has a direct approve entry point
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: domain
  call: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x721fc2c727512521bb894ea08f6a199c2be3ce8c3ea8cf8b142bd77308ce6042'
  says: the permit's EIP-712 domain separator is bound to this address and chain 1
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  has: '0x6325c0072360e11b'
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-invalid
  bytecode: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  has: '0x63f645eedf60e01b'
  says: an empty or invalid recovery reverts with ECDSAInvalidSignature
  for:
  - what
- id: no-1271
  bytecode: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-3
- id: permit-ok
  call: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  data: '0xd505accf000000000000000000000000e841d261d179f478551878f774786097b53fd32d000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000003635c9adc5dea000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b341340503219c49f17aec1c5e108faae5367a124292c5ab84bb962686d967c123f4176f87b5945db706d1ec88fe5cbd00cd4b1c330d9317e1c5955778e72fc9b'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by a key for its own account is accepted from any caller
  for:
  - what
- id: permit-bad
  call: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000003635c9adc5dea000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b341340503219c49f17aec1c5e108faae5367a124292c5ab84bb962686d967c123f4176f87b5945db706d1ec88fe5cbd00cd4b1c330d9317e1c5955778e72fc9b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4b800e46'
  says: the same signature with another owner is refused as an invalid signer
  for:
  - action
  - evidence-1
  - what
- id: permit-nonce
  call: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  data: '0xd505accf000000000000000000000000e841d261d179f478551878f774786097b53fd32d000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000003635c9adc5dea000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b7181c083656bb466cd1af08fb381eb3c044f87b20d3e9b208269463ef080267f5ed1bc895e2ed8b35a434f8a1eefa381de3e454cc485f8aebd6cf67a6a1d4e5b'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0xfd03dc84308fb788510498d0a81a2731da30221e':
      state:
        '0x93d673fa84a4acc1e20a51a5cd68c72e6fa7309b4f5d81dfb4b5d46acea0dc3a': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'the owner''s nonce at slot 7 feeds the digest: with nonce 1 stored, a nonce-1 signature is accepted'
  for:
  - notes
- id: approve-ok
  call: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1000000000000000000'
  from: '0xe841d261D179F478551878F774786097B53fD32D'
  is: true
  says: an approve call sets the caller's own allowance and returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-proxy
  storage: '0xfd03dc84308fb788510498d0a81a2731da30221e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address runs its own code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fd03dc84, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wizard of Ozzie (WOZZIE): a PQ-19 migration notice, kept as a candidate (unverified code: Sourcify
    has no match and Blockscout errors, so the card rests on bytecode and calls at the block). The EIP-2612 permit
    recovers the signer with ECDSA, carries the standard typehash and domain, and rejects an empty recovery with
    ECDSAInvalidSignature; there is no ERC-1271 selector, and a real signed permit was accepted at block 26,438,999.
    Direct approve works from an account with code, so a holder whose account takes real code loses only the signed
    shortcut. contract.name is empty because the chain name is not a valid identifier, and the card identifies the
    token by its symbol; whose is empty and the action is generic because no team is established. INFORMATIONAL,
    PQ-19. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the unverified code and the calls at the block: the EIP-2612 permit recovers with ECDSA, carries the standard typehash and domain and rejects an empty recovery, no ERC-1271 selector exists, a real signed permit was accepted, and direct approve works from an account with code. A holder whose account takes real code loses only the signed shortcut, which is the PQ-19 notice; the code is unverified so the card is a candidate."
  claims: "d8f4335a99078de21bb6b359d655d82043958c6aebf8f72ee89fdaee27c0f174"
related: []
---

## What happens

Wizard of Ozzie (WOZZIE) is an ERC-20 token. A holder sets an allowance with an EIP-2612 permit signed off-chain, or with a direct approve call. Under EIP-8151 a holder whose account takes real code loses the permit path; an EIP-7702 delegation still signs, and approve still works.

## Evidence

- [The code](https://etherscan.io/address/0xfd03dc84308fb788510498d0a81a2731da30221e#code) has an EIP-2612 permit that refuses any signature whose recovered address is not the owner (ERC2612InvalidSigner).
- [approve](https://etherscan.io/address/0xfd03dc84308fb788510498d0a81a2731da30221e#code) sets the caller's own allowance without a signature; a direct approve call returns true.
- [The code](https://etherscan.io/address/0xfd03dc84308fb788510498d0a81a2731da30221e#code) holds no ERC-1271 selector, so the permit never asks a holder's account to approve its own signature.

## Reviewer notes

### Mechanism

permit (0xd505accf) rejects an expired deadline, increments the owner's nonce (mapping at slot 7) and builds the EIP-2612 digest from the Permit type hash 0x6e71edae..., the cached domain separator 0x721fc2c7..., owner, spender, value, nonce and deadline. It recovers with ecrecover, given all remaining gas; a recovered address other than the owner reverts with ERC2612InvalidSigner (0x4b800e46), and an empty recovery with ECDSAInvalidSignature (0xf645eedf). On success it sets allowance[owner][spender] to value. approve (0x095ea7b3) sets the caller's own allowance without a signature. No ERC-1271 selector is in the code, so a holder whose account has real code is never asked for its own signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code test on the permit path: neither isValidSignature selector is in the code, and the recovered address must equal the owner argument, so an account with real code has no alternative signature path here.
- Ruled out: A different signer check: the permit body compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner otherwise; approve passes the caller as the allowance owner.
- Ruled out: A fixed gas budget given to the precompile: the recovery is a STATICCALL with all remaining gas, so no constant gas amount fails here.
- Ruled out: The address being an unused implementation or a copy: the EIP-1967 implementation slot is zero, so it is not a proxy, and 57 calls reached it in the 90 days to the block.
- Ruled out: The permit being dormant: a fresh key's own permit signature is accepted at the block from a different caller, and the same signature with another owner is refused.
- Ruled out: Another signed function on this contract: the only ecrecover path found is the permit's; the study's scan counts one recovery in this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
