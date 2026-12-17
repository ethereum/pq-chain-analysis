---
id: minter-823b7a03-rotate-signer-before-migrating
format: 2
title: ICAP minter refuses coupons if its checker key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the checker key's account moves to real code; the admin can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x823b7a030ab70af3011a8681525ace1aa8d0450f'
  name: Minter
  project: invictus-capital
  code: verified
  code_url: https://etherscan.io/address/0x2671541711569dc71415da7bd58d0679f3a2da3a#code
  proxy_of: '0x2671541711569dc71415da7bd58d0679f3a2da3a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x66e5517d92a1af47450e92de9e4b2088a8121013'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new checker key with changeMintCheckerAdmin before the current key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2671541711569dc71415da7bd58d0679f3a2da3a'
  file: Minter.sol
  lines:
  - 1594
  - 1602
  has: ) == mintCheckerAdmin,
  says: mintTokens recovers the coupon signer with ecrecover and requires it to equal the stored checker key
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x2671541711569dc71415da7bd58d0679f3a2da3a'
  file: Minter.sol
  line: 1607
  has: invictusCommunityTokens.mint(user, mintAmount);
  says: a valid coupon mints tokens to the user
  for:
  - what
- id: rotate
  source: '0x2671541711569dc71415da7bd58d0679f3a2da3a'
  file: Minter.sol
  lines:
  - 1553
  - 1558
  has: mintCheckerAdmin = _mintCheckerAdmin;
  says: changeMintCheckerAdmin replaces the checker key, behind onlyAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0x2671541711569dc71415da7bd58d0679f3a2da3a'
  file: Minter.sol
  line: 1523
  has: require(msg.sender == admin, "Not admin");
  says: onlyAdmin lets only the stored admin call the setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x823b7a030ab70af3011a8681525ace1aa8d0450f'
  fn: mintCheckerAdmin()(address)
  is: '0xe2fc422ef433b7c097ea9ae9e5c925b3e824362f'
  says: the checker key stored at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xe2fc422ef433b7c097ea9ae9e5c925b3e824362f'
  is: empty
  says: the checker key's account has no code at the block, so it can sign today
  for:
  - notes
- id: admin
  call: '0x823b7a030ab70af3011a8681525ace1aa8d0450f'
  fn: admin()(address)
  is: '0x09e64d5c91160bcf1818ff0c8d3b9dd9b631c349'
  says: the minter's admin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x09e64d5c91160bcf1818ff0c8d3b9dd9b631c349'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0x09e64d5c91160bcf1818ff0c8d3b9dd9b631c349'
  min: 20
  says: the admin has sent at least 20 transactions, so its key is live
  for:
  - notes
- id: proxy-owner
  call: '0x66e5517d92a1af47450e92de9e4b2088a8121013'
  fn: owner()(address)
  is: '0x09e64d5c91160bcf1818ff0c8d3b9dd9b631c349'
  says: the same admin owns the ProxyAdmin that can upgrade this proxy
  for:
  - notes
- id: token
  call: '0x823b7a030ab70af3011a8681525ace1aa8d0450f'
  fn: invictusCommunityTokens()(address)
  is: '0xd83c569268930fadad4cde6d0cb64450fef32b65'
  says: the token this minter mints
  for:
  - project
  - what
- id: token-name
  call: '0xd83c569268930fadad4cde6d0cb64450fef32b65'
  fn: name()(string)
  is: Invictus Capital Token
  says: the token names Invictus Capital
  for:
  - project
  - what
- id: minter-role
  call: '0xd83c569268930fadad4cde6d0cb64450fef32b65'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x823b7a030ab70af3011a8681525ace1aa8d0450f'
  is: true
  says: this proxy holds MINTER_ROLE on the token at the block
  for:
  - project
  - what
- id: token-paused
  call: '0xd83c569268930fadad4cde6d0cb64450fef32b65'
  fn: paused()(bool)
  is: false
  says: the token is not paused, so minting is open
  for:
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
- who: r-823b7a03, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Invictus Capital Minter proxy (added from implementation 0x26715417): mintTokens mints ICAP only
    for a coupon whose ecrecover returns the stored mintCheckerAdmin key (no code), no ERC-1271; the live admin
    (nonce 20) can replace it with changeMintCheckerAdmin. Path open (proxy holds MINTER_ROLE, token not paused).
    Migration notice, PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintTokens requires ecrecover == mintCheckerAdmin (Minter.sol:1594-1602), admin-only changeMintCheckerAdmin (1553-1558) rotates it; path live: key set, MINTER_ROLE held, token unpaused"
  claims: "7d400eb37ae1a58844703fded21586c47724b0776ca30fcde6f5ef4cd8c056be"
related: []
---

## What happens

This minter mints Invictus Capital Token to whoever presents a coupon signed by one stored checker key, recovered with ECDSA. If that key's account moves to real code, every coupon fails until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mintTokens](https://etherscan.io/address/0x2671541711569dc71415da7bd58d0679f3a2da3a#code) requires the ECDSA signer of the coupon to equal the stored mintCheckerAdmin key.
- [changeMintCheckerAdmin](https://etherscan.io/address/0x2671541711569dc71415da7bd58d0679f3a2da3a#code) lets the admin, an account without code at the block, replace that key.

## Reviewer notes

### Mechanism

The proxy runs Minter. mintTokens (Minter.sol, lines 1594-1602) hashes user, amount, expiry, nonce and end time with the Ethereum signed-message prefix, recovers it with ecrecover and requires the result to equal mintCheckerAdmin; it then checks expiry and a per-user nonce and calls mint on the ICAP token (line 1607), where this proxy holds MINTER_ROLE. changeMintCheckerAdmin (lines 1553-1558) replaces the key, behind onlyAdmin (line 1523). At the block: checker key 0xe2fc...362f has no code and nonce 0 (it signs off chain only); admin 0x09e6...c349 has no code and nonce 20, and also owns the ProxyAdmin 0x66e5...1013 that can upgrade the proxy; the token is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a checker with code: mintTokens has none (lines 1594-1602).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, not a call with a constant gas stipend in the source.
- Ruled out: a dormant path: the checker key is set, this proxy holds MINTER_ROLE on the token and the token is not paused at the block.
- Ruled out: a voucher others acted on (signature rechecked later): the coupon is checked in the same call that mints, and nothing in the code shows the holder gives anything for it; what users do off chain to get a coupon is not visible.
- Ruled out: the implementation 0x2671...da3a is its own row; this proxy is the address in use with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
