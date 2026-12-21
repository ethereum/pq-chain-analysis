---
id: pacificrimpaymentcontract-eac2e624-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The supply cap is reached at the block. If an admin raises it, a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  name: PacificRimPaymentContract
  code: verified
  code_url: https://etherscan.io/address/0xeac2e6241f35d6815885d6a0d446e915ee50e1d0#code
  copies: 1
  admin: '0x994eb5738fad2ca1e180c976a0aa918293b93333'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignatureAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  file: contracts/PacificRimPaymentContract.sol
  line: 105
  has: 'require(recover(_hash,_signature) == signatureAddress,"Dapp: Invalid signature!");'
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  file: contracts/PacificRimPaymentContract.sol
  line: 297
  has: function updateSignatureAddress
  says: updateSignatureAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  file: '/contracts/PacificRimPaymentContract.sol'
  line: 148
  has: 'require(mintedSupply.add(_tokenId.length) <= cappedSupply,"Dapp: Max supply limit exceeded!");'
  says: 'publicMint (as presaleMint and whitelistMint) stops at the cap'
  for: [what, justification, notes]
- id: shut-cap
  storage: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  slot: 5
  is: '0x0000000000000000000000000000000000000000000000000000000000001388'
  says: 'cappedSupply (slot 5) is 5,000'
  for: [what, evidence-2, notes]
- id: shut-flag
  storage: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  slot: 6
  is: '0x0000000000000000000000000000000000000000000000000000000000001388'
  says: 'mintedSupply (slot 6) is 5,000: the cap is reached'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  file: '/contracts/PacificRimPaymentContract.sol'
  lines: [250, 251]
  has: 'function updateCapValue(uint256 _value) public { require(hasRole(ADMIN_ROLE, _msgSender()),"Dapp: Must have admin role to update.");'
  says: 'an admin can raise the cap'
  for: [what, evidence-2, notes]
- id: shut-admin
  call: '0xeac2e6241f35d6815885d6a0d446e915ee50e1d0'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775', '0x6ab132cf61f582535397fc7e36089dd49fef5c59']
  is: true
  says: 'this account holds ADMIN_ROLE'
  for: [what, evidence-2, notes]
- id: shut-admin-code
  code: '0x6ab132cf61f582535397fc7e36089dd49fef5c59'
  is: empty
  says: 'the admin is an account without code'
  for: [notes]
- id: shut-admin-nonce
  nonce: '0x6ab132cf61f582535397fc7e36089dd49fef5c59'
  min: 1
  says: 'the admin has sent transactions'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presaleMint line 105 compares ecrecover with stored signatureAddress, no 1271 selector; updateSignatureAddress (line 297) is callable by ADMIN_ROLE, held by 0x6AB1\u20265C59 at the block"
  claims: "775664081df2e402c7f3636f7e96d029f7dd541aca7e119db7b3e2499677b29f"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintedSupply and cappedSupply are both 5000 (slots 6, 5), so the mints revert (line 148); updateCapValue needs ADMIN_ROLE, held by a codeless account"
  claims: "b92e255fc4e009790556e2f7dfac0aa34dbd999aac16f6fe153124f11cbcecc5"
related: []
---

## What happens

PacificRimPaymentContract's mints check the stored signer's ECDSA signature and are shut at the block: all 5,000 tokens of the cap are minted. If an admin raises the cap, a signer with real code breaks mints; EIP-7702 delegations still work.

## Evidence

- [presaleMint](https://etherscan.io/address/0xeac2e6241f35d6815885d6a0d446e915ee50e1d0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignatureAddress and updateCapValue](https://etherscan.io/address/0xeac2e6241f35d6815885d6a0d446e915ee50e1d0#code) change the signer and reopen the mints, which are shut at the block.

## Reviewer notes

### Mechanism

presaleMint (contracts/PacificRimPaymentContract.sol, line 99) recovers a signer on line 105 and tests it on line 105 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignatureAddress (contracts/PacificRimPaymentContract.sol, line 297) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintedSupply equals cappedSupply (5,000), so publicMint (line 148), presaleMint and whitelistMint revert; their windows other than the public sale have also ended. An ADMIN_ROLE holder, 0x6ab1…5c59, an account without code that has sent transactions, can raise the cap with updateCapValue (line 250); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
