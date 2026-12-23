---
id: contract-bec176b8-rotate-signer-before-migrating
format: 2
title: Token sale stops taking contributions if its authority key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the sale authority moves its account to real code; the conductor can name a new authority
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  code: bytecode
  code_url: https://etherscan.io/address/0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317#code
  proxy_of: '0x3112f6fc9a7570679a8b57638b60399461185a6a'
  copies: 2
  family: 3b617ba724bee7a20531c9540abebd77
  upgradeable: 'yes'
  admin: '0x870dc16249b860af63d671e02966b82ff44ac0a6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Name a new sale authority through the conductor before the authority's account moves to real code.
evidence_level: bytecode
checks:
- id: wormhole
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  data: '0x84acd1bb'
  is: '0x00000000000000000000000098f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the contract reads Wormhole messages through the core contract 0x98f3…288b
  for:
  - what
- id: conductor-chain
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  data: '0xddaf72ed'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: the sale's conductor is on Wormhole chain 6
  for:
  - what
- id: chain
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  data: '0x9a8a0592'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: this contract's Wormhole chain id is 2, which upgrade requires
  for:
  - upgradeable
- id: contrib-sig
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  at: 15869758
  from: '0x000000000000000000000000000000000000dead'
  fn: contribute(uint256,uint256,uint256,bytes)
  args:
  - 8
  - 5
  - 1000
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100'
  reverts_with: unauthorized contributor
  says: during sale 8 a contribution with a signature that does not recover to the authority is refused
  for:
  - evidence-1
  - justification
  - what
- id: verify-ok
  call: '0x869a8cafd44be92135589fad5b3875666c85249a'
  fn: verifySignature(bytes,bytes,address)(bool)
  args:
  - '0x1234'
  - '0xae76f7962dd09ea8959a2c59b7205f0e26d328b9170a49e9c357d71fd3597c384151b6a1535c0e87c9c71badbfe7968911b1886dca4df5fd91ade95b4561c81d00'
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the sale library accepts an ECDSA signature that recovers to the given authority
  for:
  - what
- id: verify-other
  call: '0x869a8cafd44be92135589fad5b3875666c85249a'
  fn: verifySignature(bytes,bytes,address)(bool)
  args:
  - '0x1234'
  - '0xae76f7962dd09ea8959a2c59b7205f0e26d328b9170a49e9c357d71fd3597c384151b6a1535c0e87c9c71badbfe7968911b1886dca4df5fd91ade95b4561c81d00'
  - '0xeb15d7699592e1d8ddab0073499b17c515ad0630'
  is: false
  says: the same signature is refused against another authority
  for:
  - what
- id: lib-linked
  bytecode: '0x3112f6fc9a7570679a8b57638b60399461185a6a'
  has: 869a8cafd44be92135589fad5b3875666c85249a
  says: the sale code links the library 0x869a…249a
  for:
  - notes
- id: auth8
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  fn: authority(uint256)(address)
  args:
  - 8
  is: '0xeb15d7699592e1d8ddab0073499b17c515ad0630'
  says: sale 8 stores the authority 0xeb15…0630
  for:
  - evidence-1
  - what
- id: auth-code
  code: '0xeb15d7699592e1d8ddab0073499b17c515ad0630'
  is: empty
  says: the authority account has no code at the block
  for:
  - evidence-1
- id: no1271-impl
  bytecode: '0x3112f6fc9a7570679a8b57638b60399461185a6a'
  says: the sale code never asks an account through ERC-1271
  has: 1626ba7e
  absent: true
  for:
  - what
- id: no1271-lib
  bytecode: '0x869a8cafd44be92135589fad5b3875666c85249a'
  says: the sale library never asks an account through ERC-1271
  has: 1626ba7e
  absent: true
  for:
  - what
- id: rotate-sel
  selector: '0x3112f6fc9a7570679a8b57638b60399461185a6a'
  fn: saleAuthorityUpdated(bytes)
  says: the code has saleAuthorityUpdated, which takes a Wormhole message
  for:
  - action
  - evidence-2
  - justification
- id: rotate-str
  bytecode: '0x3112f6fc9a7570679a8b57638b60399461185a6a'
  has: 6e6577417574686f7269747920616c726561647920736574
  says: the code refuses an authority update that names the current authority ("newAuthority already set")
  for:
  - action
  - evidence-2
  - justification
- id: rotate-lib
  bytecode: '0x869a8cafd44be92135589fad5b3875666c85249a'
  has: 696e76616c696420417574686f7269747955706461746564
  says: the library parses an AuthorityUpdated message
  for:
  - action
  - evidence-2
- id: ended8
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  from: '0x000000000000000000000000000000000000dead'
  fn: contribute(uint256,uint256,uint256,bytes)
  args:
  - 8
  - 5
  - 1000
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100'
  reverts_with: sale has ended
  says: sale 8 has ended at the block
  for:
  - what
- id: ended10
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  from: '0x000000000000000000000000000000000000dead'
  fn: contribute(uint256,uint256,uint256,bytes)
  args:
  - 10
  - 4
  - 1000
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100'
  reverts_with: sale has ended
  says: sale 10 has ended at the block
  for:
  - what
- id: ended17
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  from: '0x000000000000000000000000000000000000dead'
  fn: contribute(uint256,uint256,uint256,bytes)
  args:
  - 17
  - 0
  - 1000
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100'
  reverts_with: sale has ended
  says: sale 17 has ended at the block
  for:
  - what
- id: ended31
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  from: '0x000000000000000000000000000000000000dead'
  fn: contribute(uint256,uint256,uint256,bytes)
  args:
  - 31
  - 0
  - 1000
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100'
  reverts_with: sale has ended
  says: sale 31 has ended at the block
  for:
  - what
- id: ended32
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  from: '0x000000000000000000000000000000000000dead'
  fn: contribute(uint256,uint256,uint256,bytes)
  args:
  - 32
  - 0
  - 1000
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100'
  reverts_with: sale has ended
  says: sale 32 has ended at the block
  for:
  - what
- id: owner
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  fn: owner()(address)
  is: '0x870dc16249b860af63d671e02966b82ff44ac0a6'
  says: the owner at the block
  for:
  - admin
  - what
- id: owner-code
  code: '0x870dc16249b860af63d671e02966b82ff44ac0a6'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, a live key
  for:
  - notes
- id: upg-other
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  from: '0x000000000000000000000000000000000000dead'
  fn: upgrade(uint16,address)
  args:
  - 2
  - '0x3112f6fc9a7570679a8b57638b60399461185a6a'
  reverts_with: caller is not the owner
  says: only the owner can call upgrade
  for:
  - upgradeable
  - what
- id: upg-owner
  call: '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  from: '0x870dc16249b860af63d671e02966b82ff44ac0a6'
  fn: upgrade(uint16,address)
  args:
  - 1
  - '0x3112f6fc9a7570679a8b57638b60399461185a6a'
  reverts_with: wrong chain id
  says: the owner passes upgrade's owner check; only the chain id argument is checked next
  for:
  - admin
  - upgradeable
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: authority-nonce
  nonce: '0xeb15d7699592e1d8ddab0073499b17c515ad0630'
  is: 0
  says: the authority has sent no transactions
  for: [notes]
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xbec176b8864ff75ebfe9aa0938cdd0ff803a7317']
  is: 0
  says: the contract holds no USDC
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-bec176b8, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A cross-chain token-sale contributor (unverified proxy; implementation 0x3112f6 with a linked library):
    a contribution needs an ECDSA signature from the sale''s authority key, with no ERC-1271 path. Moved from signer-upgrade-only
    (HIGH) to rotate-signer-before-migrating, INFORMATIONAL, PQ-17: each sale''s authority can be replaced by a
    new conductor message (saleAuthorityUpdated), and the owner can also upgrade; it breaks only if the authority
    migrates (a migration notice). The five sales ended in late 2022 and it holds nothing, but new sales can still
    be opened, so not closed. A candidate on decompiled bytecode, with the author''s question whether the conductor
    is still live. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contribute refuses a signature not from the stored authority (contrib-sig, auth8), no 1271 in code or library, and saleAuthorityUpdated can replace the authority"
  claims: "8958e52b8bd573ebbd267e8c16c9f07bc8fd30e17fab7a05a7e3cc5e05f9d9de"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime shows ECDSA-only contribution authorization and conductor-authenticated authority replacement; pinned checks and sales results support the stated state and dates, with no duplicate listed."
  claims: "7fb02d3ac273fe77128d6c4f2d200d57aac5ab529d70db520b3513de79c7e226"
related: []
---

## What happens

This cross-chain token sale takes a contribution only with an ECDSA signature from the sale's authority key. If that key's account takes real code, contributions stop; an EIP-7702 delegation keeps working. Sales 8, 10, 17, 31 and 32 ended in late 2022; its owner can upgrade the code.

## Evidence

- [The code](https://etherscan.io/address/0x3112f6fc9a7570679a8b57638b60399461185a6a#code) rejected a wrong signature in sale 8 with "unauthorized contributor".
- [The code](https://etherscan.io/address/0x3112f6fc9a7570679a8b57638b60399461185a6a#code) takes a new sale authority from a message of the sale's conductor.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code 0x3112…185a6a (decompiled). contribute(saleId, tokenIndex, amount, sig) checks that the sale exists, is not aborted and is between its start and end, then hashes the contribution data, recovers the signer with ecrecover (v + 27) and requires it to equal the sale's stored authority, else reverts "unauthorized contributor". There is no ERC-1271 path. The linked library 0x869a…249a has the same check as verifySignature(bytes,bytes,address). Each sale's authority comes from initSale (a Wormhole message from the conductor on Wormhole chain 6) and can be replaced by saleAuthorityUpdated, which takes a conductor message ("newAuthority already set" if unchanged). The owner, an account with an EIP-7702 delegation, can replace the code with upgrade(uint16,address). At the block, sales 8, 10, 17, 31 and 32 exist, all with authority 0xeb15…0630 (no code, nonce 0); each ended between 2022-10-31 and 2022-11-10, so contribute now reverts "sale has ended". The contract holds no ETH or USDC; other token balances are not established here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's claim that only an upgrade replaces the key: saleAuthorityUpdated takes a new authority per sale from a conductor message.
- Ruled out: an ERC-1271 path: neither the code nor its library holds the 0x1626ba7e selector; a wrong signature reverts "unauthorized contributor".
- Ruled out: a closed path: the five checked sales ended in 2022, but initSale accepts new sales from the conductor and the owner can upgrade the code.
- Scope of sale-state checks: sales 8, 10, 17, 31 and 32; the checks do not establish that no other sale exists.

### Questions

- Can the conductor 0xac8e86feeeef1e9996acd1115f6d1b796a9518c6 on Wormhole chain 6 (Avalanche) still create sales and send authority updates? This chain's gateway cannot read it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
