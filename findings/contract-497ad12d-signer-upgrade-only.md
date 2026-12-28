---
id: contract-497ad12d-signer-upgrade-only
format: 2
title: Signed claims stop once the signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  code: bytecode
  code_url: https://etherscan.io/address/0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc#code
  proxy_of: '0xb9318826ca4fe0402d093b4ca8db2312014e1c02'
  copies: 1
  upgradeable: 'yes'
  admin: '0x117972bce574ec4df255075affb837dcfa5a7600'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the code to replace the signer before the signer key's account takes real code, if claims are ever
  reopened.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b9318826ca4fe0402d093b4ca8db2312014e1c02'
  says: the proxy runs the code at 0xb9318826
  for:
  - evidence-1
- id: recover
  bytecode: '0xb9318826ca4fe0402d093b4ca8db2312014e1c02'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xb9318826ca4fe0402d093b4ca8db2312014e1c02'
  has: 61016354610865908390839086906001600160a01b0316610e96565b
  says: the claim loads the stored signer (slot 0x163) and passes it to the signature check
  for:
  - evidence-1
  - justification
  - what
- id: not-verified
  bytecode: '0xb9318826ca4fe0402d093b4ca8db2312014e1c02'
  has: 751cda59db985d1d5c99481b9bdd081d995c9a599a5959
  says: a failed check reverts with 'signature not verified'
  for:
  - what
- id: init-write
  bytecode: '0xb9318826ca4fe0402d093b4ca8db2312014e1c02'
  has: 61016380546001600160a01b038a81166001600160a01b031992831617909255
  says: the initializer writes the signer slot 0x163
  for:
  - action
  - evidence-1
  - what
- id: initialized
  call: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  data: '0xca800d49000000000000000000000000117972bce574ec4df255075affb837dcfa5a7600000000000000000000000000dd6cdad79d610132d6e1a138017651e127719f9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Initializable: contract is already initialized'
  says: the initializer cannot run again at this proxy
  for:
  - action
  - evidence-1
  - what
- id: signer
  call: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  fn: signer()(address)
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: the stored signer
  for:
  - evidence-2
  - justification
- id: owner
  call: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  fn: owner()(address)
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
- id: eoa
  code: '0x117972bce574ec4df255075affb837dcfa5a7600'
  is: empty
  says: the signer and owner account has no code
  for:
  - evidence-2
- id: nonce
  nonce: '0x117972bce574ec4df255075affb837dcfa5a7600'
  min: 69
  says: the signer and owner key has sent at least 69 transactions
  for:
  - evidence-2
- id: upgrade-owner
  call: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  data: '0x3659cfe6000000000000000000000000b9318826ca4fe0402d093b4ca8db2312014e1c02'
  from: '0x117972bce574ec4df255075affb837dcfa5a7600'
  is: 0x
  says: the owner can call upgradeTo at the block
  for:
  - action
  - evidence-2
  - justification
- id: upgrade-other
  call: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  data: '0x3659cfe6000000000000000000000000b9318826ca4fe0402d093b4ca8db2312014e1c02'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can upgrade
  for:
  - evidence-2
- id: transfer
  bytecode: '0xb9318826ca4fe0402d093b4ca8db2312014e1c02'
  has: 610164546101635460408051602081018252600081529051637921219560e11b81526001600160a01b039384169363f242432a
  says: a claim calls safeTransferFrom on the token address in slot 0x164, from the signer
  for:
  - evidence-3
  - what
- id: no-1155-call
  call: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  data: '0xf242432a000000000000000000000000117972bce574ec4df255075affb837dcfa5a7600000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  reverts: true
  says: the transfer a claim makes reverts at the token address
  for:
  - evidence-3
  - what
- id: no-index
  call: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  data: '0x27324f3200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid mint index
  says: a claim for an index nobody minted reverts
  for:
  - notes
- id: minted
  call: '0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc'
  fn: totalMinted()(uint256)
  is: 0
  says: nothing has been minted, so no mint index exists
  for:
  - evidence-3
- id: "who-sends"
  call: "0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc"
  data: "0x27324f3200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Invalid mint index"
  says: "an account with no role reaches the claim, which stops only because nothing was bought"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-497ad12d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Upgradeable claim contract (unverified, bytecode): claims need an ECDSA signature of one stored signer
    that only the initializer writes (used); only an upgrade replaces it. Signer and owner are the same live account
    (69 txs), which can upgrade. Dormant: every claim reverts on the transfer to the token address in slot 0x164.
    Refuter noted ''no mint index'' does not keep claims closed (anyone can mint): wording corrected by the reader
    to rest on the failed transfer only. Candidate. PQ-17, INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Upgradeable claim contract (unverified, bytecode): claims need an ECDSA signature of one stored signer that only the initializer writes (used); only an upgrade replaces it. Signer and owner are the..."
  claims: "9894a0f420af1a2df305bd305541b90b6a6198d3866e12fa283490c4c081b28c"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; claims are dormant (nothing minted, the token reverts the transfer), the live owner-signer can upgrade, and no one holds funds behind the signature; third-party holds."
  claims: "b2541dffd11b4199cdff50bbbb6e43a70c51b31558635a7fdd24fd950c496478"
related: []
---

## What happens

Claims here need an ECDSA signature from one stored signer, which only a code upgrade replaces. Claims are dormant: none can succeed today, as the token contract they call rejects the transfer. If the signer's account takes real code, claims stop. Claimants cannot make it vouch.

## Evidence

- [The code behind the proxy](https://etherscan.io/address/0xb9318826ca4fe0402d093b4ca8db2312014e1c02#code) recovers the claim signature and checks it against the stored signer, set only at initialization.
- [The proxy](https://etherscan.io/address/0x497ad12de2b1d09fe9ed60edc2c64e69b7c31acc#readProxyContract) has the same account as signer and owner; it has sent 69 transactions and can upgrade the code.
- [The token address](https://etherscan.io/address/0xdd6cdad79d610132d6e1a138017651e127719f9d#code) that claims call reverts their ERC-1155 transfer, so every claim reverts.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) runs unverified code at 0xb9318826. Function 0x27324f32 (a claim) requires the start time to have passed, a mint index recorded by mint() (slot 0x160 mapping), and a Merkle proof; it then passes the stored signer (slot 0x163) to the signature check at 0x0e96, which recovers with ECDSA through the precompile (PUSH1 0x01 ... GAS STATICCALL, all gas forwarded) and reverts 'signature not verified' on mismatch. It then clears the index and calls safeTransferFrom(signer, minter, id, 1, '') on the address in slot 0x164. Slot 0x163 appears four times in the bytecode: the signer() getter, the claim read, the transfer, and one SSTORE in the initializer, which reverts at the block (already initialized). At the block: signer = owner = 0x117972bc (an account without code, nonce 69); totalMinted is 0, so every index is unset and claims revert 'Invalid mint index'; and the token address 0xdd6cdad7 has no safeTransferFrom in its dispatcher and reverts that call, so even a minted index could not be claimed. upgradeTo by the owner succeeds in a call at the block, so the owner can reopen claims, and only an upgrade can change the signer or the token address. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Nobody has bought, and the token contract refuses the transfer a claim makes: no claim can succeed today, whatever the key does.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer (rotate-signer-before-migrating): the minter-role functions (setPaused, add/removeWhitelist, role grant 0xf7f5e195) and transferOwnership write other slots; slot 0x163 is written only by the initializer, which reverts with 'already initialized'.
- Ruled out: closed for good: the claim reverts today, but the owner key is live (nonce 69) and upgradeTo from it succeeds at the block, so an upgrade can reopen claims.
- Ruled out: an ERC-1271 path or code-size branch for a signer with code: the signature check uses the ECDSA library's checks and the precompile only (decompiled reading).
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all gas (GAS before STATICCALL).
- Ruled out: other copies: the implementation 0xb9318826 itself was settled as removed (locked, unused alone); the token address 0xdd6cdad79d610132d6e1a138017651e127719f9d runs related but different code (it has an extra function 0xa0ef91df and no EIP-1967 slot), not a copy; the dossier lists no other copies or proxies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
