---
id: archetypenonon-d3607bc8-fixed-signer
format: 2
title: Nonon mint referrals stop if the affiliate signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  name: ArchetypeNonon
  code: verified
  code_url: https://etherscan.io/address/0xd3607bc8c7927b348bac50dc224c28e3ce933ca6#code
  copies: 1
  admin: '0x376d6db7fbd580d2e4cfd2a80d2d2550d561e9cd'
value:
  usd: 809
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the affiliate signer''s account a plain key: no function can replace the signer, which is set only
  at initialization.'
evidence_level: source
checks:
- id: whose-money
  call: "0xd3607bc8c7927b348bac50dc224c28e3ce933ca6"
  fn: "ownerBalance()(uint128,uint128)"
  is: [0, 0]
  says: "the owner's and the platform's shares are zero, so the ETH held is the referrers'"
  for: [whose]
- id: recover
  source: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  file: contracts/Nonon/ArchetypeNononLogic.sol
  lines:
  - 397
  - 399
  has: if (signer != affiliateSigner) {
  says: the recovered address must equal the stored affiliate signer
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  file: contracts/Nonon/ArchetypeNononLogic.sol
  lines:
  - 202
  - 208
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: the signature is checked only when an affiliate is named
  for:
  - justification
  - what
- id: fee
  source: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  file: contracts/Nonon/ArchetypeNononLogic.sol
  lines:
  - 306
  - 308
  has: _affiliateBalance[affiliate][tokenAddress] += affiliateWad;
  says: a named affiliate is credited a fee
  for:
  - what
- id: init
  source: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  file: contracts/Nonon/ArchetypeNonon.sol
  line: 89
  has: config = config_;
  says: initialize writes the config, affiliate signer included
  for:
  - action
  - what
- id: signer
  call: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  fn: config()(string,address,address,address,address,uint32,uint32,uint16,uint16,uint16,(uint16))
  is:
  - ipfs://bafybeiao3lacmcpqd5nxnc37evrjnxoedut4yzwb55y24eg3dcz7leev34/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x74ece89f9fc34643eacf79bfb4165d29ca5d92cc'
  - 5000
  - 100
  - 4000
  - 500
  - 500
  - - 480
  says: the affiliate signer is 0x1f285dd5 and maxSupply is 5,000
  for:
  - what
- id: signer-code
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer is a plain key at the block
  for:
  - what
- id: supply
  call: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  fn: totalSupply()(uint256)
  is: 5000
  says: 5,000 tokens are minted
  for:
  - what
- id: maxsup
  source: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  file: contracts/Nonon/ArchetypeNononLogic.sol
  lines:
  - 252
  - 253
  has: revert MaxSupplyExceeded();
  says: mints beyond maxSupply revert
  for:
  - what
- id: setmax
  source: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  file: contracts/Nonon/ArchetypeNonon.sol
  lines:
  - 295
  - 308
  has: config.maxSupply = maxSupply;
  says: the owner can raise maxSupply unless it is locked
  for:
  - what
- id: unlocked
  call: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  fn: options()(bool,bool,bool,bool,bool,bool,bool,bool)
  is:
  - false
  - false
  - false
  - false
  - false
  - false
  - false
  - false
  says: maxSupply is not locked
  for:
  - what
- id: owner
  call: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  fn: owner()(address)
  is: '0x376d6db7fbd580d2e4cfd2a80d2d2550d561e9cd'
  says: the owner is a live account
  for:
  - what
- id: owner-nonce
  nonce: '0x376d6db7fbd580d2e4cfd2a80d2d2550d561e9cd'
  is: 136
  says: the owner has sent transactions
  for:
  - notes
- id: init-only
  source: '0xd3607bc8c7927b348bac50dc224c28e3ce933ca6'
  file: contracts/Nonon/ArchetypeNonon.sol
  line: 89
  has: config = config_;
  says: the config with its signer is written in initialize
  for:
  - action
- id: "who-sends"
  source: "0xd3607bc8c7927b348bac50dc224c28e3ce933ca6"
  file: "contracts/Nonon/ArchetypeNonon.sol"
  line: 108
  has: "mintTo(auth, quantity, _msgSender(), affiliate, signature);"
  says: "mint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "exit"
  source: "0xd3607bc8c7927b348bac50dc224c28e3ce933ca6"
  file: "contracts/Nonon/ArchetypeNononLogic.sol"
  line: 354
  has: "wad = _affiliateBalance[msgSender][tokenAddress];"
  says: "a referrer withdraws its own balance by its own call, with no signature"
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3607bc8-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: should say the affiliate signer cannot be replaced (config set only in initialize), so
    its holder should keep it a plain key and not move it to code (the card was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Nonon (ArchetypeNonon, verified): a mint naming an affiliate needs the affiliate signer''s ECDSA
    signature, which library ArchetypeNononLogic recovers with all gas and compares with this collection''s own
    stored signer, a key account; the signer is set only in initialize. Moved to fixed-signer, INFORMATIONAL PQ-17
    (row added as signed-shortcut-lost at LOW); plain mints need no signature. The refuter''s objection is taken:
    the action now says to keep the signer a plain key, since nobody can replace it.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes on the node, and in the verified source only initialize writes the affiliate signer (no setter, no delegatecall), so the referral path breaks only if that key holder moves the account to code: INFORMATIONAL PQ-17 with liveness impact, as the rules require."
  claims: "f3c1d305f7e82da928ffd15e02dcd629ad1f40ecf7cc409aae68f56e5de17243"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate recovers ECDSA and compares to affiliateSigner written only in initialize (lines 89, 397-399), no setter; supply 5000 = maxSupply, owner can raise; signer no code; buyers lose, unfixed third-party"
  claims: "58117e154ef71b304e07cd39aca3e6bfdaf126f2e5a49109381be8112aaae598"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate recovers ECDSA and compares to affiliateSigner written only in initialize (lines 89, 397-399), no setter; supply 5000 = maxSupply, owner can raise; signer no code; buyers lose, unfixed third-party"
  claims: "aa1efad786b89185bd1a66517608c5b9bcf0a96644dc90f57932f75f18a455a4"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate recovers ECDSA and compares to affiliateSigner written only in initialize (lines 89, 397-399), no setter; supply 5000 = maxSupply, owner can raise; signer no code; buyers lose, unfixed third-party"
  claims: "fad6965a92f2bb463fc09bfbe6e8ad0f0c3c6b2e174328b75d98fb817c01aa09"
related: []
---

## What happens

A mint naming an affiliate needs the affiliate signer's ECDSA signature; the affiliate earns a fee. The signer is set at initialization. If its account takes real code, referred mints fail. Buyers cannot make it vouch. All 5,000 tokens are minted, but the owner can raise the supply.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xd3607bc8c7927b348bac50dc224c28e3ce933ca6#code) recovers the signature and reverts unless it matches the stored affiliate signer.

## Reviewer notes

### Mechanism

mint and mintTo call ArchetypeNononLogic.validateMint (a linked library run with this collection's storage). When the affiliate argument is non-zero, validateMint (lines 202-208) calls validateAffiliate with config.affiliateSigner, which recovers an eth-signed hash of the affiliate address with ECDSA and reverts on mismatch (lines 397-399). initialize writes config, requiring a non-zero affiliateSigner (ArchetypeNonon.sol lines 72, 89); no other function writes config.affiliateSigner. With affiliate = 0 the signature is not checked, so buyers can still mint without a referral. Supply: totalSupply equals maxSupply (5,000), so mints revert at the block (Logic line 252), but setMaxSupply (owner, password 'forever') can raise it while maxSupplyLocked is false. Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the signer: validateAffiliate has none (lines 397-399).
- Ruled out: path closed for good: maxSupply is not locked and the owner account is live (nonce 136, EIP-7702 delegation).
- Ruled out: a direct path for the referral: the affiliate fee and discount need the signature; plain mints skip it but pay no affiliate.
- Who holds the affiliate signer key 0x1f28…9383 is not read. The finding doesn't rest on it: mint checks the key's signature in a buyer's own call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: added the check that shows the way out that needs no signature (#6011).
- 2026-12-28: #6036: the open question is answered as not needed, and moved to Checks.
