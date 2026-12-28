---
id: propertynft-18cb9db7-signer-upgrade-only
format: 2
title: Property mint signer can only change by upgrade before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the presale or partner mint and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18cb9db75fa62a9717aa98292b939e579b7c7ccd'
  name: PropertyNFT
  code: verified
  code_url: https://etherscan.io/address/0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9#code
  proxy_of: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  copies: 2
  family: 837dd3f8dcc323686f9f1060fc469bf5
  upgradeable: 'yes'
  admin: '0x5c460a938cc0ebe024b98e065e1b85a184b447b2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 86
impact: liveness
unfixed: third-party
action: Upgrade in a new signer key before the mint signer's account takes real code, if signed minting is ever
  reopened.
evidence_level: source
checks:
- id: ecdsa
  source: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  file: contracts/PropertyNFT.sol
  line: 491
  has: return _signerAddress == hash.recover(signature);
  says: the ticket is recovered with ECDSA and compared with the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: presale-signer
  source: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  file: contracts/PropertyNFT.sol
  lines:
  - 165
  - 174
  has: signerAddress,
  says: presaleMint checks the ticket against the stored signerAddress
  for:
  - what
- id: partner-signer
  source: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  file: contracts/PropertyNFT.sol
  line: 212
  has: isSignedBySigner(msg.sender, nonce, signature, signerAddress, 0, 0)
  says: partnerMint checks the ticket against the stored signerAddress
  for:
  - what
- id: init
  source: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  file: contracts/PropertyNFT.sol
  line: 119
  has: signerAddress = _signerAddress;
  says: the signer is set in the initializer
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x18cb9db75fa62a9717aa98292b939e579b7c7ccd'
  slot: '0x1d3'
  is: '0x0000000000000000000000006355e89630975740158e0679228eca88f4d229d5'
  says: the stored signer at the block is 0x6355...29d5
  for:
  - what
- id: signer-code
  code: '0x6355e89630975740158e0679228eca88f4d229d5'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: no-setter-1
  selector: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  fn: setSigner(address)
  absent: true
  says: no setSigner in the implementation
  for:
  - what
- id: no-setter-2
  selector: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  fn: setSignerAddress(address)
  absent: true
  says: no setSignerAddress in the implementation
  for:
  - what
- id: no-setter-3
  selector: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  fn: updateSigner(address)
  absent: true
  says: no updateSigner in the implementation
  for:
  - what
- id: upgrader
  call: '0x5c460a938cc0ebe024b98e065e1b85a184b447b2'
  fn: owner()(address)
  is: '0x4bd74c39c35bb05ca51b752eae073072f0a8a355'
  says: the proxy admin contract is owned by 0x4bd7...a355, who can upgrade
  for:
  - action
  - justification
  - what
- id: upgrader-live
  nonce: '0x4bd74c39c35bb05ca51b752eae073072f0a8a355'
  min: 31
  says: the upgrade key has sent transactions
  for:
  - action
- id: window
  call: '0x18cb9db75fa62a9717aa98292b939e579b7c7ccd'
  fn: isPresaleOpen()(bool)
  is: false
  says: the presale window is closed at the block
  for:
  - what
- id: supply
  call: '0x18cb9db75fa62a9717aa98292b939e579b7c7ccd'
  fn: totalSupply()(uint256)
  is: 6000
  says: 6,000 tokens are minted
  for:
  - evidence-2
  - justification
  - what
- id: cap
  source: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  file: contracts/PropertyNFT.sol
  line: 38
  has: uint256 public constant MAX_SUPPLY = 6000;
  says: the supply cap is a constant of 6,000
  for:
  - evidence-2
  - justification
  - what
- id: partner-cap
  source: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  file: contracts/PropertyNFT.sol
  line: 225
  has: totalSupply() + 1 <= MAX_SUPPLY
  says: partnerMint refuses a mint past the cap
  for:
  - evidence-2
- id: no-burn
  selector: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  fn: burn(uint256)
  absent: true
  says: no burn function lowers the supply
  for:
  - what
- id: minttx
  tx: '0x615783e6eb0e10c0050cb46025e64301649483da87e1f26f4e929c9e4f8dc912'
  to: '0x18cb9db75fa62a9717aa98292b939e579b7c7ccd'
  ok: true
  says: a presale mint to this proxy succeeded
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x18cb9db75fa62a9717aa98292b939e579b7c7ccd'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x18cb9db75fa62a9717aa98292b939e579b7c7ccd'
  is: 0
  says: the proxy holds no LINK
  for:
  - notes
- id: withdraw
  selector: '0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9'
  fn: withdrawToTreasury()
  says: an admin-role function sends the contract's ETH to the treasury
  for:
  - notes
- id: paused
  call: '0x18cb9db75fa62a9717aa98292b939e579b7c7ccd'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: "who-sends"
  source: "0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9"
  file: "contracts/PropertyNFT.sol"
  line: 198
  has: "_mintRandom(msg.sender);"
  says: "presaleMint acts for its sender: buyers send it with the signature"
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
reviews:
- who: r-18cb9db7, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-17 as signer-upgrade-only, dormant (supply at its 6,000 cap; only
    a ProxyAdmin upgrade reopens minting); the old grantRole claim was wrong.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer set only at PropertyNFT.sol:119, ECDSA-only check at :491, cap at :192/:225 with totalSupply 6000; card states the path dormant, reopenable only by the live upgrade key"
  claims: "fad7a8d945647cde796013e2256aea68cb69b71dd18b777dc0d4e40c9cd6b2cf"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; presale and partner mints are paid in the same call, 6,000 of 6,000 are minted and the proxy holds no ETH; only an upgrade replaces the signer: third-party holds."
  claims: "aebb1b852bca1b7f76818eceaa579fb1ecda90787e9d27693c26023280343dcd"
related: []
---

## What happens

This NFT sells presale and partner mints to callers whose ticket the stored signer signed with ECDSA. If the signer's account takes real code, these mints fail; only a proxy upgrade can replace the signer. Buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [isSignedBySigner](https://etherscan.io/address/0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9#code) recovers the ticket with ECDSA and compares it with the stored signer, with no other way for a signer with code.
- [presaleMint and partnerMint](https://etherscan.io/address/0xefc6856a57bcea16f3a92fbe91035a2833c5d5a9#code) refuse a mint past the fixed 6,000 cap; 6,000 are minted.
- [A presale mint](https://etherscan.io/tx/0x615783e6eb0e10c0050cb46025e64301649483da87e1f26f4e929c9e4f8dc912) that passed the signer check in December 2021.

## Reviewer notes

### Mechanism

The proxy runs PropertyNFT. presaleMint (lines 157-200) and partnerMint (lines 203-235) call isSignedBySigner with the stored signerAddress; isSignedBySigner (lines 480-492) hashes caller, nonce, amount and tier and returns signerAddress == hash.recover(signature), OpenZeppelin ECDSA with no ERC-1271 branch. signerAddress (slot 467, 0x6355...29d5, an account with no code and nonce 0) is written only in the initializer (line 119); the code has no setter, so only the ProxyAdmin owner (an EOA with nonce 31) can change it by upgrading. Guards at the block: not paused; isPresaleOpen is false (the window ended in December 2021; DEFAULT_ADMIN_ROLE can move it with updatePresaleStart and updatePublicSaleStart); totalSupply is 6,000 = MAX_SUPPLY, a constant, and no burn exists, so partnerMint reverts on the cap and presaleMint can mint nothing; the available list is empty (pushAvailable, admin role, refills it but the cap still binds). Only an upgrade reopens minting, and that upgrade can set a new signer. Amended text: buyers need the key's signature and lose the presale or partner mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a setter for the signer: the source writes signerAddress only in the initializer (line 119); setSigner, setSignerAddress and updateSigner selectors are absent; grantRole and revokeRole change roles, not the signer, so the earlier rotate claim was wrong.
- Ruled out: an ERC-1271 path for a signer with code: isSignedBySigner (lines 480-492) has none.
- Ruled out: funds at stake: 0 ETH and 0 LINK (its only token received, per the explorer's lists) at the block; withdrawToTreasury lets the admin role send ETH out; mints forward payment to the treasury.
- Ruled out: a rated break by itself: no fixed gas amount; the recovery goes through Solidity's ecrecover with all gas; no replay is listed.
- Ruled out: a direct path for the same act: publicMint needs no signature but sells at the public price and stops at 5,800 (lines 257-260); airdrop (admin role, lines 406-413) mints without a signature or supply check once pushAvailable refills the empty list; neither is the signed presale or partner mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
