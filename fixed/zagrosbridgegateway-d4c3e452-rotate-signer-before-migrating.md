---
id: zagrosbridgegateway-d4c3e452-rotate-signer-before-migrating
format: 2
title: 'ZagrosBridgeGateway: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The gateway is paused. If the owner unpauses it, a relayer with real code cannot sign claims; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  name: ZagrosBridgeGateway
  code: verified
  code_url: https://etherscan.io/address/0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00000005668becb40d7eaafdae73ed6347932d49'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Before a signer's account moves to real code, use setRelayer so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 300
  has: address signer = ECDSA.recover(digest, _signatures[i]);
  says: claimTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: contracts/ZagrosBridgeGateway.sol
  line: 169
  has: function setRelayer
  says: setRelayer changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-guard
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: 'contracts/ZagrosBridgeGateway.sol'
  line: 281
  has: ') external nonReentrant whenNotPaused {'
  says: 'claimTokens runs only while the gateway is not paused'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pause-require
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: '@openzeppelin/contracts@4.9.6/security/Pausable.sol'
  line: 72
  has: 'require(!paused(), "Pausable: paused");'
  says: 'whenNotPaused reverts while paused'
  for:
  - what
  - notes
- id: paused
  call: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  fn: 'paused()(bool)'
  is: 'true'
  says: 'The gateway is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: unpause
  source: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  file: 'contracts/ZagrosBridgeGateway.sol'
  lines:
  - 206
  - 207
  has: 'function unpause() external onlyOwner { _unpause();'
  says: 'The owner can unpause'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25'
  fn: 'owner()(address)'
  is: '0x00000005668becb40d7eaafdae73ed6347932d49'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - notes
  - evidence-3
- id: owner-code
  code: '0x00000005668becb40d7eaafdae73ed6347932d49'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - notes
  - evidence-3
- id: owner-nonce
  nonce: '0x00000005668becb40d7eaafdae73ed6347932d49'
  min: 1
  says: 'The owner''s transaction count at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gateway paused; owner EOA can unpause; claimTokens is the only claim path and checks relayer ECDSA signatures; setRelayer replaces relayers; no 1271"
  claims: "7705df22ae19519866f2715ba8a8da24f1e2cdc9d80da899fd7440150efe6784"
related: []
---

## What happens

ZagrosBridgeGateway's claims are dormant: the gateway is paused. The owner can unpause it; then each claim needs ECDSA signatures from registered relayers, and a relayer whose account takes real code no longer counts. EIP-7702 delegations still work.

## Evidence

- [claimTokens](https://etherscan.io/address/0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25#code) runs only while the gateway is not paused, then checks ECDSA signatures from registered relayers.
- [unpause](https://etherscan.io/address/0xd4c3e452a13fe2fd2b1fde65adf17d101eb42d25#code) lifts the pause; only the owner can call it, and setRelayer replaces relayers.
- The gateway is paused; the owner is [0x0000…2d49](https://etherscan.io/address/0x00000005668becb40d7eaafdae73ed6347932d49), an account without code.

## Reviewer notes

### Mechanism

claimTokens (contracts/ZagrosBridgeGateway.sol, line 275) recovers a signer on line 300 and tests it on line 300 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setRelayer (contracts/ZagrosBridgeGateway.sol, line 169) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true and claimTokens (line 281) is whenNotPaused. The owner, an account without code that has sent transactions, can call unpause (line 206); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the pause and the owner's unpause that reopens claims; migration notice and rating stand.
