---
id: nskittoken-0e3eebb8-rotate-signer-before-migrating
format: 2
title: 'NSKITToken: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Supply has reached the certified reserve. If an attestor raises it, a signer with real code breaks minting.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  name: NSKITToken
  code: verified
  code_url: https://etherscan.io/address/0x0e3eebb803a3e6af43bb0d2acc707016d716c292#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  file: src/NSKITToken.sol
  line: 262
  has: address signer = ECDSA.recover(digest, signature);
  says: mintAgainstDesignatedVault recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  file: src/NSKITToken.sol
  line: 263
  has: if (!hasRole(MINTER_ROLE, signer)) revert InvalidSignature();
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  file: 'src/NSKITToken.sol'
  lines: [254, 255]
  has: 'uint256 newSupply = totalSupply() + authorization.dbtAmount; if (newSupply > certifiedReserve) {'
  says: 'mintAgainstDesignatedVault reverts when the mint would take supply above the certified reserve'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  file: 'src/NSKITToken.sol'
  line: 243
  has: 'if (authorization.dbtAmount == 0) revert ZeroAmount();'
  says: 'a mint of zero reverts, so every mint must add supply'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  fn: 'remainingMintable()(uint256)'
  is: 0
  says: 'nothing is left to mint under the certified reserve at the block'
  for: [what, evidence-3, notes]
- id: shut-flag-2
  call: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  fn: 'certifiedReserve()(uint256)'
  is: 900000000000000
  says: 'the certified reserve at the block'
  for: [what, notes]
- id: shut-flag-3
  call: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  fn: 'totalSupply()(uint256)'
  is: 900000000000000
  says: 'the supply equals the certified reserve at the block'
  for: [what, notes]
- id: shut-setter
  source: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  file: 'src/NSKITToken.sol'
  lines: [182, 185]
  has: 'function attestDesignatedVaultReserve(uint256 reserveAmount, bytes32 evidenceHash) external onlyRole(VAULT_RESERVE_ATTESTOR_ROLE) whenNotPaused'
  says: 'an attestor can publish a new reserve with attestDesignatedVaultReserve'
  for: [what, evidence-3, notes]
- id: shut-setter-2
  source: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  file: 'src/NSKITToken.sol'
  line: 198
  has: 'certifiedReserve = reserveAmount;'
  says: 'a new attestation sets the cap that the mint reads'
  for: [what, evidence-3, notes]
- id: shut-setter-3
  source: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  file: 'src/NSKITToken.sol'
  line: 294
  has: '_burn(msg.sender, amount);'
  says: 'a holder who requests a redemption burns supply, which also frees room under the cap'
  for: [what, notes]
- id: shut-owner
  call: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x1e64bb9c121dd04256e4141b94447f683bc71dc372e72abfd6ae43dbb34bfdea', '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa']
  is: true
  says: 'this account holds the reserve attestor role at the block'
  for: [what, evidence-3, notes]
- id: shut-owner-code
  code: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  is: empty
  says: 'the attestor is an account without code'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  min: 59
  says: 'the attestor has sent transactions'
  for: [what, notes]
- id: shut-owner-call
  call: '0x0e3eebb803a3e6af43bb0d2acc707016d716c292'
  data: '0x0a91be8b00000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 'a simulated attestDesignatedVaultReserve from the attestor succeeds at the block'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAgainstDesignatedVault requires an ECDSA.recover signer with MINTER_ROLE (src/NSKITToken.sol:262-263), no 1271; supply equals the reserve, and a live attestor can raise it (simulated call ok)"
  claims: "6634740da46e093ebdbbcadd8ab2b58d5cc9332a699b5c1ea43d54bdd178dad2"
related: []
---

## What happens

NSKITToken's mintAgainstDesignatedVault checks a minter-role ECDSA signature, and at the block it is shut: supply equals the certified reserve. An attestor can raise the reserve; then a signer that takes real code breaks minting. EIP-7702 delegations still work. grantRole adds another signer first.

## Evidence

- [mintAgainstDesignatedVault](https://etherscan.io/address/0x0e3eebb803a3e6af43bb0d2acc707016d716c292#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x0e3eebb803a3e6af43bb0d2acc707016d716c292#code) changes who may sign.
- At the block supply equals the certified reserve, so nothing can be minted; an attestor can raise it with [attestDesignatedVaultReserve](https://etherscan.io/address/0x0e3eebb803a3e6af43bb0d2acc707016d716c292#code).

## Reviewer notes

### Mechanism

mintAgainstDesignatedVault (src/NSKITToken.sol, line 236) recovers a signer on line 262 and tests it on line 263 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() equals certifiedReserve() (900000000000000) and remainingMintable() is 0 at the block, so any mint reverts (line 255). The attestor 0x322a…3baa, an account without code that has sent transactions, can raise the cap with attestDesignatedVaultReserve (line 182; a simulated call succeeds), and a holder's requestRedemption (line 294) burns supply; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
