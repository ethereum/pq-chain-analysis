---
id: marketplacefactory-9760e13c-signer-upgrade-only
format: 2
title: New marketplace creation stops when the stored signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, creators lose new marketplaces and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9760e13c1c1b27f2f3bed91caa00491b81a711ea'
  name: MarketplaceFactory
  code: verified
  code_url: https://etherscan.io/address/0x030f46bbb4e9e217aea4e794358ca0db0096ff42#code
  proxy_of: '0x030f46bbb4e9e217aea4e794358ca0db0096ff42'
  copies: 2
  family: a183dbd512cde94a53dfcd713182d040
  upgradeable: 'yes'
  admin: '0x81f502906a538d4278b9136178d7dda6789c9254'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the factory so its owner can replace the signer, before that signer's account takes real code.
evidence_level: source
checks:
- id: signer-set
  call: '0x9760e13c1c1b27f2f3bed91caa00491b81a711ea'
  fn: signer()(address)
  is: '0xcfcf40b4cc2461e5af31c88885817f9d57917b68'
  says: the single signer address the factory stores and compares against
  for:
  - what
- id: recover
  source: '0x030f46bbb4e9e217aea4e794358ca0db0096ff42'
  file: contracts/MarketplaceFactory.sol
  lines:
  - 115
  - 122
  has: recover(_signature) == signer
  says: each creation's signature is recovered with ECDSA and must match the stored signer
  for:
  - evidence-1
  - what
- id: write-signer
  source: '0x030f46bbb4e9e217aea4e794358ca0db0096ff42'
  file: contracts/MarketplaceFactory.sol
  lines:
  - 54
  - 63
  has: signer = _signer;
  says: the signer value is written only here, when the factory is initialized
  for:
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x030f46bbb4e9e217aea4e794358ca0db0096ff42'
  file: contracts/MarketplaceFactory.sol
  lines:
  - 65
  - 67
  has: onlyOwner {}
  says: only the owner can authorize a change of the factory's code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-key
  call: '0x9760e13c1c1b27f2f3bed91caa00491b81a711ea'
  fn: owner()(address)
  is: '0x81f502906a538d4278b9136178d7dda6789c9254'
  says: the owner that can upgrade the factory
  for:
  - action
  - what
- id: owner-alive
  code: '0x81f502906a538d4278b9136178d7dda6789c9254'
  is: empty
  says: the owner is a key account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x81f502906a538d4278b9136178d7dda6789c9254'
  min: 1
  says: the owner's key has sent transactions
  for:
  - notes
- id: signer-account
  code: '0xcfcf40b4cc2461e5af31c88885817f9d57917b68'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xcfcf40b4cc2461e5af31c88885817f9d57917b68'
  is: 0
  says: the signer's account has never sent a transaction
  for:
  - notes
- id: first-market
  call: '0x9760e13c1c1b27f2f3bed91caa00491b81a711ea'
  fn: marketplaces(uint256)(address)
  args:
  - 0
  is: '0xaa274e925bd39b635df1ac7dda696770909fcbec'
  says: 'the signed path was used: the factory created a marketplace'
  for:
  - notes
- id: market-signer
  call: '0xaa274e925bd39b635df1ac7dda696770909fcbec'
  fn: signer()(address)
  is: '0xcfcf40b4cc2461e5af31c88885817f9d57917b68'
  says: a marketplace this factory created holds the same signer
  for:
  - notes
- id: market-factory
  call: '0xaa274e925bd39b635df1ac7dda696770909fcbec'
  fn: factory()(address)
  is: '0x9760e13c1c1b27f2f3bed91caa00491b81a711ea'
  says: that marketplace points back to this factory
  for:
  - notes
- id: precompile
  source: '0x030f46bbb4e9e217aea4e794358ca0db0096ff42'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recover calls the ecrecover precompile directly, never the signer's contract
  for:
  - notes
- id: who-sends
  source: '0x030f46bbb4e9e217aea4e794358ca0db0096ff42'
  file: 'contracts/MarketplaceFactory.sol'
  line: 92
  has: '_verify(_domain, msg.sender, _signature),'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-0x9760e13c, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A marketplace factory: each marketplace creation is accepted only when the ECDSA recovery matches
    the factory''s one stored signer (written only at initialize; no function replaces it, so only an owner-gated
    code upgrade can change the check), so if that signer''s account takes real code, creation reverts until an
    upgrade lands - a PQ-17 (signer-upgrade-only) migration notice re-rated LOW to INFORMATIONAL, impact liveness.
    The revert on a code-holding signer comes from the OZ ECDSA library (ECDSA: invalid signature, reached before
    the factory''s own require) - a correction the model check caught and the author''s draft now states. The stored
    signer''s account is codeless and has never sent a transaction at the block; the live owner can upgrade the
    factory but has no signer setter. The implementation holds no live state on its own; the live state is the proxy''s.
    The factory''s signed path was used: it created two marketplaces, both holding the same signer and pointing
    back to this factory - their own signature checks are their own rows. The row''s second copy of this code is
    unnamed in the dossier and this card reads only this address''s state. Author and refuter agree; the revert
    attribution was corrected on the model check''s rejection.'
- who: "reader-123"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled by checks and source: the signer is written only in initialize, only an owner upgrade changes code, ECDSA.sol:139 recovers via the bare precompile, no ERC-1271, no duplicate."
  claims: "416e02a6296cf01686092dd49aa3401669db795a41cd7ae5f168feef5e9c76ea"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: creators need the key's signature and lose new marketplaces; the who-sends check shows who brings it; only an upgrade replaces the key; nothing already paid or owed waits on it"
  claims: "f6053ccb38f534f3ad56ecb240a66b99bb0a8f4ce6bcbff9cde97326f85e1792"
related: []
---

## What happens

Creating a marketplace needs an ECDSA signature from the factory's single stored signer. The signer is set once at initialization; only an owner upgrade can change the check. If that signer's account takes real code, creation reverts until an upgrade lands. Creators can't make the key vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x030f46bbb4e9e217aea4e794358ca0db0096ff42#code) recovers each creation's signature with ECDSA and requires the stored signer's address.
- The [same source](https://etherscan.io/address/0x030f46bbb4e9e217aea4e794358ca0db0096ff42#code) writes the signer only at initialization and gates code changes on its owner.

## Reviewer notes

### Mechanism

newMarketplace (MarketplaceFactory.sol lines 83-113) takes a domain and a signature, hashes the domain and the caller, and recovers the signature through OpenZeppelin's ECDSA; _verify (lines 115-122) requires the recovered address to equal the stored signer, and the library's recover calls the ecrecover precompile directly (ECDSA.sol line 139) with no ERC-1271 attempt. On a match the factory deploys an ERC1967Proxy to the stored marketplaceImpl, initialized with the domain, this factory, the owner, the stored signer, the caller as guarantor and the arbitrator. The signer is written only inside initialize (lines 54-63), which the proxy already ran; the initializer guard blocks a second run. The file's other state-changing functions (upgradeMarketplace, the UUPS upgrades gated by _authorizeUpgrade at lines 65-67, the owner's transfer functions) touch no signer. Under EIP-8151 the precompile returns nothing for an account with real code, so the recovered value cannot equal the signer and newMarketplace reverts with 'ECDSA: invalid signature (the library's revert, reached before the factory's own require)'; an account holding an EIP-7702 delegation still recovers and keeps working. The owner is a live key at the block, so an upgrade remains available. Creators can't make the key vouch and the contract never calls it: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or another acceptance path for a signer with code: the library's recover calls the ecrecover precompile directly (ECDSA.sol line 139) and _verify compares the result with the stored address; the verified source has no other signature check.
- Ruled out: An owner or other setter for the signer: the whole verified file (123 lines) writes signer only in initialize, which has already run; the owner has no function to set the signer, only the upgrade.
- Ruled out: The key not active or already code: signer() returns 0xcfcf40b4cc2461e5af31c88885817f9d57917b68 at the block; that account's code is empty and its nonce is 0.
- Ruled out: A failure from the price change alone: the recovery is a plain ecrecover opcode with no fixed gas amount, so nothing here fails unless the signer's account takes real code.
- Ruled out: The two marketplaces this factory created (0xaa274e925bd39b635df1ac7dda696770909fcbec and 0x3e293fe0f74b1a72c8021f442cd5d84ec480f9e6) hold the same signer and point back to this factory (calls at the block); their signature checks are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
