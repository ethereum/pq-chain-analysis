---
id: contract-04815352-signer-upgrade-only
format: 2
title: Wallet operations need a vouching owner once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the owner account takes real code; the vouch route keeps the wallet usable.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  code: bytecode
  code_url: https://etherscan.io/address/0x0481535279c2e29999d6744dcb51ba8894cadfef#code
  copies: 1
  upgradeable: 'yes'
  admin: '0xa3cb1021e7469756412bb2519acb68047f1d05da'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Give the owner account code that can vouch for the wallet operations, or move the funds out, before the
  owner account takes real code.
evidence_level: bytecode
checks:
- id: proxycode
  code: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  is: contract
  bytes: 573
  says: the wallet is a 573-byte contract at the block
  for:
  - notes
- id: barzrevert
  bytecode: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  has: 4261727a3a2046756e6374696f6e20646f6573206e6f74206578697374
  says: 'the wallet reverts a call it cannot route with the message ''Barz: Function does not exist'''
  for:
  - notes
- id: vfacet
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x8dd50121'
  is: '0x81b9e3689390c7e74cf526594a105dea21a8cdd5'
  says: the operation-signature check runs in the verification facet
  for:
  - evidence-1
  - what
- id: ecdsarecover
  bytecode: '0x81b9e3689390c7e74cf526594a105dea21a8cdd5'
  has: 45434453413a20696e76616c6964207369676e6174757265206c656e677468
  says: the facet recovers signatures with the standard ECDSA code
  for:
  - evidence-1
- id: ownercall
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  fn: owner()(bytes)
  is: '0xa3cb1021e7469756412bb2519acb68047f1d05da'
  says: the wallet's stored owner is 0xa3cb1021e7469756412bb2519acb68047f1d05da
  for:
  - admin
  - what
- id: ownerslot
  storage: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  slot: '0x9d0217145d12a316adea26b4f622aec07fb71e6638d613bb415476f4c179eecc'
  is: '0x000000000000000000000000a3cb1021e7469756412bb2519acb68047f1d05da'
  says: the wallet's storage holds the owner at this slot
  for:
  - notes
- id: facetslot
  bytecode: '0x81b9e3689390c7e74cf526594a105dea21a8cdd5'
  has: 9d0217145d12a316adea26b4f622aec07fb71e6638d613bb415476f4c179eecc
  says: the facet's code holds the storage address of the wallet's owner field
  for:
  - notes
- id: vosaccept
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  data: '0x8dd5012100000000000000000000000000000000000000000000000000000000000000408222cd3ecbceb2bdae0c6bf6a00c2cfb3605dfbdbd96b3043b9f6e5464e5898d0481535279c2e29999d6744dcb51ba8894cadfef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418f876519cbd6a471dd67986af9b4772335758f568cc2bdedeb3608412d7ec37f3a7fe43bc881ac9737d05f3432b8592ec4482c41428acd6f77cf263fb4e0d4f61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  override:
    '0x0481535279c2e29999d6744dcb51ba8894cadfef':
      stateDiff:
        '0x9d0217145d12a316adea26b4f622aec07fb71e6638d613bb415476f4c179eecc': '0x0000000000000000000000003817e468758cead84c3f1d259b473c7bcbf36f89'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: in a simulated check with the stored owner set to a test address, the facet accepts that address's signature
    over the same hash
  for:
  - evidence-1
- id: vosreject
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  data: '0x8dd5012100000000000000000000000000000000000000000000000000000000000000408222cd3ecbceb2bdae0c6bf6a00c2cfb3605dfbdbd96b3043b9f6e5464e5898d0481535279c2e29999d6744dcb51ba8894cadfef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418f876519cbd6a471dd67986af9b4772335758f568cc2bdedeb3608412d7ec37f3a7fe43bc881ac9737d05f3432b8592ec4482c41428acd6f77cf263fb4e0d4f61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same simulated signature is rejected with the wallet's stored owner
  for:
  - action
  - justification
  - what
- id: no1271ask
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  data: '0x8dd5012100000000000000000000000000000000000000000000000000000000000000408222cd3ecbceb2bdae0c6bf6a00c2cfb3605dfbdbd96b3043b9f6e5464e5898d0481535279c2e29999d6744dcb51ba8894cadfef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041613d2077ac10e8eb6570555253d9c2950dee51b7819cc96226e1c59b84c9b1dd7ca9e68ae7b7f324b4ceb1c2e18e8956955efddc70f4b31c90ce5f4eecce85491b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  override:
    '0x0481535279c2e29999d6744dcb51ba8894cadfef':
      stateDiff:
        '0x9d0217145d12a316adea26b4f622aec07fb71e6638d613bb415476f4c179eecc': '0x00000000000000000000000000000000000000000000000000000000000000c1'
    '0x00000000000000000000000000000000000000c1':
      code: '0x6000357fffffffff0000000000000000000000000000000000000000000000000000000016807f1626ba7e00000000000000000000000000000000000000000000000000000000146075577f20c13b0b0000000000000000000000000000000000000000000000000000000014609f5760006000fd5b7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f35b7f20c13b0b0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the stored owner set to a contract that answers the ERC-1271 magic, a signature by a different key
    is still rejected
  for:
  - what
- id: eprevert
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  fn: execute(address,uint256,bytes)
  args:
  - '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  - 0
  - 0x
  reverts_with: 'account: not from EntryPoint'
  says: the wallet executes an operation only when the entry point calls it
  for:
  - evidence-2
  - what
- id: entrypoint
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: operations go through the entry point whose handleOps the holder can send after its wallet vouches
  for:
  - what
- id: uofacet
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x3a871cdd'
  is: '0xfde53272dcd7938d16e031a6989753c321728332'
  says: the entry point's operation validation is installed
  for:
  - notes
- id: cutgate
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  data: '0x1f931c1c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'LibDiamond: Caller not self'
  says: the wallet changes its facets only in a call it makes to itself
  for:
  - action
  - evidence-2
  - upgradeable
- id: cutfacet
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x0b9504140771c3688ff041917192277d2f52e1e0'
  says: the wallet's facet-changing function is installed
  for:
  - evidence-2
  - upgradeable
- id: nosignersetter
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  fn: initializeSigner(bytes)
  args:
  - '0x00'
  reverts_with: 'Barz: Function does not exist'
  says: the facet's function that sets a signer is not installed on the wallet
  for:
  - justification
- id: nosignerremove
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  fn: uninitializeSigner()
  reverts_with: 'Barz: Function does not exist'
  says: the facet's function that removes a signer is not installed on the wallet
  for:
  - notes
- id: surface
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  data: '0x7a0ed627'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000003e000000000000000000000000081b9e3689390c7e74cf526594a105dea21a8cdd5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000031626ba7e000000000000000000000000000000000000000000000000000000008dd50121000000000000000000000000000000000000000000000000000000008da5cb5b000000000000000000000000000000000000000000000000000000000000000000000000000000000b9504140771c3688ff041917192277d2f52e1e0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000011f931c1c00000000000000000000000000000000000000000000000000000000000000000000000000000000fde53272dcd7938d16e031a6989753c32172833200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000005b61d27f60000000000000000000000000000000000000000000000000000000047e1da2a000000000000000000000000000000000000000000000000000000003a871cdd00000000000000000000000000000000000000000000000000000000d087d28800000000000000000000000000000000000000000000000000000000b0d691fe000000000000000000000000000000000000000000000000000000000000000000000000000000003143e1c0af0cdc153423863923cf4e3818e34daa00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000005150b7a0200000000000000000000000000000000000000000000000000000000f23a6e6100000000000000000000000000000000000000000000000000000000bc197c81000000000000000000000000000000000000000000000000000000000023de2900000000000000000000000000000000000000000000000000000000a4c0ed3600000000000000000000000000000000000000000000000000000000000000000000000000000000ce36b85d12d81cd619c745c7717f3396e184ac7c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000097a0ed62700000000000000000000000000000000000000000000000000000000adfca15e0000000000000000000000000000000000000000000000000000000052ef6b2c00000000000000000000000000000000000000000000000000000000cdffacc60000000000000000000000000000000000000000000000000000000001ffc9a700000000000000000000000000000000000000000000000000000000f9796ccf0000000000000000000000000000000000000000000000000000000001a5502200000000000000000000000000000000000000000000000000000000d42139a900000000000000000000000000000000000000000000000000000000e3a2f6fe00000000000000000000000000000000000000000000000000000000'
  says: 'the wallet''s facet listing: 23 selectors across five facets, none of which sets or replaces the stored
    owner'
  for:
  - what
- id: opnonce
  call: '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  fn: getNonce()(uint256)
  is: 22
  says: the wallet's operation count is 22
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0481535279c2e29999d6744dcb51ba8894cadfef'
  is: 100000000000000
  says: the wallet holds 0.0001 ETH
  for:
  - evidence-3
  - whose
- id: ownernocode
  code: '0xa3cb1021e7469756412bb2519acb68047f1d05da'
  is: empty
  says: the owner account holds no code at the block
  for:
  - evidence-3
- id: ep-open
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 92
  has: function handleOps(
  says: the wallet's entry point takes bundles from any caller, so the holder can vouch and bundle its own operation
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04815352, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the reason ''no-vouch'' is wrong - the wallet''s entry point 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789
    declares handleOps public with only the nonReentrant modifier (verified source, contracts/core/EntryPoint.sol
    line 92), so per the lead''s ruling on batch D (2026-12-20, #3673) the holder bundling its own operation counts
    as the holder sending: a helper sender it controls calls the owner''s account first, whose code vouches for
    the operation''s signature, then handleOps, in one transaction; (the card was edited after this answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A Trust Wallet Barz smart wallet, unverified code judged from bytecode at the block with two executed
    simulations (the owner slot swapped for a test key accepts that key''s signature; an ERC-1271-answering owner
    slot still rejects a different key): operations validate by recovering the wallet''s stored owner through the
    entry point, and none of the wallet''s 23 routed selectors replaces that key - a facet change is a self-call
    the owner authorizes through the entry point. The census read the row as rotate-signer-before-migrating, not
    covered; the author moved the root issue to signer-upgrade-only (PQ-17) and filed it funds-locked, and the refuter''s
    objections applied the 2026-12-20 ruling on the sorting batch: the recovered key is the wallet''s own owner
    key and the v0.6 entry point''s handleOps (verified source, cited) carries no caller gate, so a helper sender
    can call the owner account first and bundle the operation. The card now carries no unfixed reason, impact liveness,
    and waits for the lead''s sweep to move it to fixed/. The refuter tied both simulation signatures to their keys
    and re-ran the ERC-1271 override. Open: when the wallet last executed an operation (the census''s last recovery
    at block 24405974; the entry point''s logs would settle it).'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The facet recovery-against-owner with both simulations, the self-call facet gate and the v0.6 entry point's open handleOps settle the corrected covered card."
  claims: "eef4d902f154fa7badb2d00061d6ecd229784fb95305369de0e49ff47f3a28d4"
related: []
---

## What happens

Operations run only through the ERC-4337 entry point, which checks each signature against the wallet stored owner. If that account takes real code, a plain submission stops verifying; a helper sender can call the owner account first, whose vouch keeps the operation working.

## Evidence

- [The verification facet](https://etherscan.io/address/0x81b9e3689390c7e74cf526594a105dea21a8cdd5#code) recovers each operation's signature with ECDSA and compares it with the wallet's stored owner.
- [The wallet](https://etherscan.io/address/0x0481535279c2e29999d6744dcb51ba8894cadfef#code) executes an operation only when the entry point calls it and changes its facets only in a call to itself.
- [The owner account](https://etherscan.io/address/0xa3cb1021e7469756412bb2519acb68047f1d05da) holds no code at the block; the wallet holds 0.0001 ETH and has executed 22 operations.

## Reviewer notes

### Mechanism

The wallet's fallback looks up the function called in a facet map and delegates the call there; an unlisted function reverts with 'Barz: Function does not exist'. Operations enter through the ERC-4337 entry point; the wallet's validation and signature check run in verification facet 0x81b9e3689390c7e74cf526594a105dea21a8cdd5, which recovers the signature with ECDSA over the EIP-191 form of the hash and compares the recovered address with the owner stored at slot 0x9d0217145d12a316adea26b4f622aec07fb71e6638d613bb415476f4c179eecc. A simulated call with that slot set to a test address accepted the test address's signature over the same hash and rejected it with the wallet's owner; the comparison follows the slot. Execution reverts for a caller other than the entry point, and the facet-changing function requires a call from the wallet itself, which only a signed...

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A rotation function: the wallet's facet listing holds 23 selectors and none of them sets or replaces the stored owner; the two signer functions the shared facet has are not installed, and calling them on the wallet reverts with 'Barz: Function does not exist'.
- Ruled out: A fallback that asks the owner account's own code during the check: with the stored owner set to a contract that answers the ERC-1271 magic, a signature by a different key is still rejected, so the facet compares the recovered address with the stored owner and
- Ruled out: A fixed gas amount for the recovery: the study's replay record holds no transaction of this wallet, so no separate gas-limit finding is named here.
- Ruled out: A rescue from outside the wallet: the facet-changing function reverts with 'LibDiamond: Caller not self' for a caller that is not the wallet.
- Ruled out: A wallet nobody uses: it has executed 22 operations and holds 0.0001 ETH, and its owner account has no code today, so the notice applies to a live account.
- Ruled out: The amended text covers the card per the 2026-12-20 ruling on the sorting batch: the recovered key is the wallet own owner key and the entry point v0.6 handleOps carries no caller gate, so a helper sender can call the owner account first and bundle the operati

### Questions

- When did the wallet last execute an operation? The census's trace places its last recovery at block 24,405,974, about nine months before the read; the entry point's event log would settle it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
