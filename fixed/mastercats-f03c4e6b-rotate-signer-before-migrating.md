---
id: mastercats-f03c4e6b-rotate-signer-before-migrating
format: 2
title: 'MasterCats: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  name: MasterCats
  code: verified
  code_url: https://etherscan.io/address/0xf03c4e6b6187aca96b18162cbb4468fc6e339120#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfbc7ab8ecfb1e0a6741876a9be8414ecb8d62954'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 73
impact: liveness
action: Keep badge claims disabled until the signer is replaced with setSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  file: contracts/MasterCats/Signed.sol
  line: 22
  has: return _signer == _recoverSigner( _createHash( data ), signature );
  says: _isAuthorizedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  file: contracts/MasterCats/MasterCats.sol
  line: 230
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: badge-guard
  source: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  file: contracts/MasterCats/MasterCats.sol
  lines: [125, 134]
  has: 'require( cfg.saleState & badgeState == badgeState, "badge sale is disabled" );'
  says: Signed badge claims require the badge sale bit and an unused badge balance.
  for: [what, evidence-1, action, notes]
- id: sale-config
  call: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  fn: CONFIG()(uint64,uint16,uint16,uint16,uint16,uint8,bool)
  is: [19000000000000000, 0, 0, 0, 9000, 0, false]
  says: The sale state is zero, disabling signed badge claims.
  for: [what, evidence-1, action, notes]
- id: config-setters
  source: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  file: contracts/MasterCats/MasterCats.sol
  lines: [222, 232]
  has: 'CONFIG = config;'
  says: Delegates can change the sale configuration, badge contract and signer.
  for: [what, evidence-2, action, notes]
- id: owner
  call: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  fn: owner()(address)
  is: '0xfbc7ab8ecfb1e0a6741876a9be8414ecb8d62954'
  says: The owner is nonzero.
  for: [notes, action]
- id: owner-delegate
  call: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  fn: isDelegate(address)(bool)
  args: ['0xfbc7ab8ecfb1e0a6741876a9be8414ecb8d62954']
  from: '0xfbc7ab8ecfb1e0a6741876a9be8414ecb8d62954'
  is: true
  says: The owner is an enabled delegate who can change the configuration.
  for: [notes, what, action, evidence-2]
- id: owner-code
  code: '0xfbc7ab8ecfb1e0a6741876a9be8414ecb8d62954'
  is: empty
  says: The owner has no code restricting its ability to call the setters.
  for: [notes, action, evidence-2]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ECDSA for badge claims; saleState=0 disables them, while the enabled owner can reopen via setConfig and rotate via setSigner (MasterCats.sol:125-134,222-232)."
  claims: "9896a342f5ca325fc0b2bde8655acdd39af9056a5ea0d03730a1bd9ec5e135c4"
related: []
---

## What happens

MasterCats disables signed badge claims. Its owner can reopen them through the sale configuration. If reopened after the signer moves to real code, EIP-8151 refuses its signatures; an EIP-7702 delegation still works. Replace the signer before reopening.

## Evidence

- [claim](https://etherscan.io/address/0xf03c4e6b6187aca96b18162cbb4468fc6e339120#code) requires the badge sale bit before checking the signature. The sale state is zero.
- [setConfig and setSigner](https://etherscan.io/address/0xf03c4e6b6187aca96b18162cbb4468fc6e339120#code) let enabled delegates reopen claims and replace the signer; the owner is an enabled delegate.

## Reviewer notes

### Mechanism

_isAuthorizedSigner (contracts/MasterCats/Signed.sol, line 21) recovers a signer on line 22 and tests it on line 22 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/MasterCats/Signed.sol, line 29) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- claim is the only caller of _isAuthorizedSigner. Its badge branch is disabled by CONFIG.saleState=0. The unsigned alpha, beta and public mint branches do not bypass that guard for a badge claim.
- The owner has no code and is an enabled delegate. setConfig can enable the badge bit; setPrincipal can replace the badge dependency. Reopened claims still require an unused badge balance and unused token IDs. No fixed window or public-mint supply cap applies to claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: guard review identifies disabled badge claims and the owner's configuration path to reopen them.
