---
id: contract-cc04fce9-rotate-signer-before-migrating
format: 2
title: Signed identity choices fail if a future attestor's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an attestor is set and moves to real code; the owner can replace it with setAttestor.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  code: bytecode
  code_url: https://etherscan.io/address/0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x96b06b8e88c4be89b27020320df907cded4403d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Set only an attestor whose account will not take real code, or replace it with setAttestor before it does.
evidence_level: bytecode
checks:
- id: sel-set
  selector: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  fn: setAttestor(address)
  says: the code dispatches setAttestor(address)
  for:
  - action
- id: att-unset
  call: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  fn: attestor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no attestor is set at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  fn: owner()(address)
  is: '0x96b06b8e88c4be89b27020320df907cded4403d5'
  says: the owner who can call setAttestor
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x96b06b8e88c4be89b27020320df907cded4403d5'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x96b06b8e88c4be89b27020320df907cded4403d5'
  is: 183
  says: the owner account has sent 183 transactions, so its key is live
  for:
  - notes
- id: token
  call: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  fn: token()(address)
  is: '0x59e04f0be5de02b84ccef1a24d16e693666608bb'
  says: the NFT whose holders choose identities
  for:
  - what
- id: tokname
  call: '0x59e04f0be5de02b84ccef1a24d16e693666608bb'
  fn: name()(string)
  is: ACCRETION
  says: the token is named ACCRETION
  for:
  - what
- id: ecr
  bytecode: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  has: 60015afa156105da578851169081151591826105d0575b5050156105a557
  says: a staticcall to precompile 1 (ecrecover) with all gas, whose non-zero result is compared with the stored
    attestor, else a jump to the revert
  for:
  - evidence-1
  - justification
  - what
- id: notatt
  bytecode: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  has: 6810b0ba3a32b9ba37b960b91b90820152fd
  says: the revert '!attestor' when the recovered address is not the attestor
  for:
  - evidence-1
  - justification
  - what
- id: needatt
  bytecode: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  has: 82546001600160a01b039081169160a43583156106a1
  says: the signed function loads the attestor from slot 0 and jumps to the '!attested' revert when it is zero
  for:
  - what
- id: direct
  bytecode: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  has: 83546001600160a01b03949193919085166107c7
  says: the unsigned function loads the attestor and jumps to the 'attested' revert when it is set
  for:
  - evidence-2
  - what
- id: setowner
  bytecode: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  has: 60035416331461082e565b80546001600160a01b03191682179055
  says: setAttestor requires the caller to be the owner in slot 3, then stores the new address
  for:
  - action
  - justification
- id: no1271
  bytecode: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no1271b
  bytecode: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - what
- id: tx
  tx: '0x0bd50c1f8d48436a78b9b7a703f9a6b9ba4020745e738fd9a1fd89720dd50f03'
  to: '0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e'
  ok: true
  says: a holder set an identity through the unsigned function (selector 0x3e5472ae) and it succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc04fce9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ACCRETION (unverified): a holder''s signed choice of identity number needs an ECDSA signature from
    a stored attestor (no ERC-1271). No attestor is set, so the path is dormant and holders use the unsigned function;
    the owner, a live plain account, can set one with setAttestor. PQ-17, INFORMATIONAL, a candidate on bytecode
    evidence. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares ecrecover with the slot-0 attestor; attestor() is zero at the block, which the card states (dormant); the owner EOA can call setAttestor; the direct path ran in tx 0x0bd50c1f"
  claims: "7f1c01248b16bdb3268f8e16853b04ccf855cb704096f1d1f8725907114da588"
related: []
---

## What happens

Owners of ACCRETION NFTs pick an identity number for their token; with an attestor set, this needs the attestor's ECDSA signature. No attestor is set now, so holders choose directly without one. If a set attestor's account takes real code, signed choices fail.

## Evidence

- The [bytecode](https://etherscan.io/address/0xcc04fce9df53c2c978dba7a3cab8deadcb62c68e#code) recovers the signer with ecrecover and reverts unless it equals the stored attestor.
- The attestor is unset; holders set identities directly, as in [this transaction](https://etherscan.io/tx/0x0bd50c1f8d48436a78b9b7a703f9a6b9ba4020745e738fd9a1fd89720dd50f03).

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x6324730c takes a token id, an identity number, a deadline and v, r, s. It loads the attestor from slot 0 and reverts '!attested' when it is zero, reverts 'expired' after the deadline, requires the caller to be ownerOf(tokenId) on the immutable token 0x59e04f0b (ACCRETION), checks low s and v in 27/28, hashes chain id, this address, token id, identity, deadline and the token's nonce under the eth_sign prefix, calls ecrecover (precompile 1, all gas), and reverts '!attestor' unless the result is non-zero and equals the attestor. It then bumps the nonce and assigns the identity (1 to 100, one token per number) and calls the token. Selector 0x3e5472ae does the same assignment for the token's owner with no signature, but only while the attestor is zero (else 'attested'). setAttestor (0xf5770b1f) writes the attestor and is owner-only (slot 3, an EOA with 183 transactions). The owner also has 0x44772905 (assign an identity) and adminClear. Under EIP-8151 a set attestor whose account takes real code recovers to nothing and every signed assignment reverts; the owner can set a new attestor, or clear it to reopen the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: neither 1626ba7e nor its shifted form 0b135d3f is in the bytecode.
- Ruled out: a closed path: the attestor is unset at the block, but the owner is a live EOA that can call setAttestor, so the signed path can be opened again; the card states that it is dormant.
- Ruled out: a rated issue: the recovery forwards all gas, and no transaction in the dossier recovers (the 33 recent calls use the unsigned path), so nothing fails with nobody migrating.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
