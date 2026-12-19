---
id: duality-f35e8f77-rotate-signer-before-migrating
format: 2
title: Duality NFT signed mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; an admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  name: Duality
  code: verified
  code_url: https://etherscan.io/address/0xf35e8f7701ed8528d866c7561bd7072e2096f794#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2686544ed0149b134b27009958788cdf4ca8c064'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  file: Duality.sol
  lines:
  - 1808
  - 1828
  has: _signer ==
  says: mintAllowed compares the ecrecover result with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: publicmint
  source: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  file: Duality.sol
  line: 1851
  has: require(mintAllowed(quantity, ALNumber, v, r, s), "Mint not allowed");
  says: publicMint requires the signature check
  for:
  - what
- id: setsigner
  source: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  file: Duality.sol
  lines:
  - 1830
  - 1832
  has: function setSigner (address signer) external adminRequired
  says: an owner or admin replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: adminreq
  source: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  file: Duality.sol
  line: 990
  has: require(owner() == msg.sender || _admins.contains(msg.sender)
  says: adminRequired lets the owner or an approved admin call
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  file: Duality.sol
  lines:
  - 1870
  - 1872
  has: function toggleMintState()external adminRequired
  says: an admin flips the mint flag
  for:
  - notes
- id: mintbatch
  source: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  file: Duality.sol
  lines:
  - 1858
  - 1864
  has: )external adminRequired{
  says: mintBatch mints without a signature for owner or admins
  for:
  - evidence-2
- id: signerslot
  storage: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  slot: 15
  is: '0x00000000000000000000010066806e42191e65968cd520d2615566e24368ef12'
  says: the stored signer is 0x66806e42191e65968cd520d2615566e24368ef12, packed with the mint and exchange flags
  for:
  - what
- id: signercode
  code: '0x66806e42191e65968cd520d2615566e24368ef12'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: opened
  call: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  fn: _mintOpened()(bool)
  is: false
  says: the mint flag is false at the block
  for:
  - notes
- id: owner
  call: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  fn: owner()(address)
  is: '0x2686544ed0149b134b27009958788cdf4ca8c064'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x2686544ed0149b134b27009958788cdf4ca8c064'
  is: 1031
  says: the owner account has sent transactions
  for:
  - notes
- id: admins
  call: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  fn: getAdmins()(address[])
  is:
  - '0x709e6c5abc1157986a3a9a236e1c94bca9e678c2'
  says: one approved admin besides the owner
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: ash
  call: '0x64d91f12ece7362f91a6f8e7940cd55f05060b92'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  is: 0
  says: the contract holds no ASH
  for:
  - notes
- id: hashflag
  source: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  file: Duality.sol
  line: 1819
  has: _mintOpened,
  says: the mint flag is hashed into the signed message
  for:
  - what
- id: nextreq
  source: '0xf35e8f7701ed8528d866c7561bd7072e2096f794'
  file: Duality.sol
  lines:
  - 1851
  - 1852
  has: require(_tokensClaimed[account] + quantity <= ALNumber
  says: after the signature check publicMint checks only the per-account allowance, not the mint flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f35e8f77, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: minting is not closed; publicMint never checks _mintOpened, the flag is only hashed into
    the signed message, so the signer can authorize mints today; the card should say the signed mint is open to
    whoever the signer signs for, and the toggle only changes which signatures match (the card was edited after
    this answer)'
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Duality''s publicMint needs a signature from one stored ECDSA signer; no ERC-1271 path. Owner
    or admin (live accounts) replace it with setSigner, so it breaks only if the signer moves to real code unprepared:
    a migration notice, PQ-17 INFORMATIONAL (was LOW). Correction from the refuter''s objection: the author wrote
    that minting is closed, but publicMint never requires _mintOpened, which only enters the signed hash (line 1819);
    the card now says the signer can authorize mints whatever the flag, and the mechanism says the same. Admins
    can also mint with mintBatch. It holds 0 ETH and 0 ASH.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowed (Duality.sol:1808-1828) compares ecrecover with stored _signer, which setSigner (1830) lets owner/admin replace; slot 15, owner and admins read as stated"
  claims: "426b36b94e9045cfefa55a41929b6a6e1ad5143351dc7b59482e37358ed6b559"
related: []
---

## What happens

Duality's public mint needs a signature from one stored ECDSA signer key. The open flag only enters the signed message, so the signer can authorize mints whatever its value. If that account takes real code, signed mints fail until an admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [publicMint](https://etherscan.io/address/0xf35e8f7701ed8528d866c7561bd7072e2096f794#code) requires the recovered address to equal the stored signer; admins replace it with setSigner.
- [Admins](https://etherscan.io/address/0xf35e8f7701ed8528d866c7561bd7072e2096f794#code) can also mint directly with mintBatch, without a signature.

## Reviewer notes

### Mechanism

publicMint (lines 1838-1856) calls mintAllowed (1808-1828), which compares ecrecover of an EIP-191 hash of (sender, this contract, _mintOpened, quantity <= ALNumber, ALNumber) with the stored _signer, then charges 10 ASH per token to the royalties recipient and mints. There is no ERC-1271 path. setSigner (1830-1832) is adminRequired (line 990: owner or an approved admin). At block 26,438,999 slot 15 holds _signer 0x66806e42191e65968cd520d2615566e24368ef12 (an account with no code, nonce 22) packed with _mintOpened = false and _exchangesAllowed = true; owner() is 0x2686544ed0149b134b27009958788cdf4ca8c064 (no code, nonce 1031) and getAdmins() returns 0x709e6c5abc1157986a3a9a236e1c94bca9e678c2 (no code). toggleMintState (1870-1872) flips _mintOpened, which publicMint never requires: it only enters the signed hash (line 1819), so a toggle changes which signatures match, not whether minting is open; mintBatch (1858-1864) lets admins mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mintAllowed has none (lines 1808-1828).
- Ruled out: a proxy or upgrade: the address is not a proxy and has no upgrade function; the signer is replaced by a setting, not an upgrade.
- Ruled out: a dead admin: owner and the one admin are accounts without code that have sent transactions (nonces 1031 and 433).
- Ruled out: value at stake: the contract holds 0 ETH and 0 ASH at the block; mint payments go straight to the royalties recipient.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
