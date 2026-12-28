---
id: nftaniaairdrop-8feeaf7a-fixed-signer
format: 2
title: Nftania airdrop claims stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the airdrop and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8feeaf7abe455db14bd5c85543787f39437e1e7a'
  name: NftaniaAirdrop
  code: verified
  code_url: https://etherscan.io/address/0x8feeaf7abe455db14bd5c85543787f39437e1e7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0ee20e91f27fb009150bd096bfdfb3cffe1057c4'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a new airdrop with a new signer before it moves.
evidence_level: source
checks:
- id: recover
  source: '0x8feeaf7abe455db14bd5c85543787f39437e1e7a'
  file: contracts/airdrop.sol
  line: 163
  has: 'require(ecrecover(msgh, v, r, s) == contractSigner,"Nftania Airdrop: Invalid Signer");'
  says: a claim requires the recovered address to be the contract's signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x8feeaf7abe455db14bd5c85543787f39437e1e7a'
  file: contracts/airdrop.sol
  line: 109
  has: address public immutable contractSigner;
  says: the signer is fixed in the code at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deliver
  source: '0x8feeaf7abe455db14bd5c85543787f39437e1e7a'
  file: contracts/airdrop.sol
  line: 184
  has: IERC20(tokenAddress).safeTransferFrom(owner(), to, amountWithDecimal);
  says: claimed tokens come from the owner's wallet
  for:
  - what
  - whose
- id: setdates
  source: '0x8feeaf7abe455db14bd5c85543787f39437e1e7a'
  file: contracts/airdrop.sol
  lines:
  - 205
  - 255
  has: function setDates(uint _startDate, uint _endDate) public onlyOwner
  says: the owner can reopen the airdrop and set new dates
  for:
  - what
- id: details
  call: '0x8feeaf7abe455db14bd5c85543787f39437e1e7a'
  fn: getDetails()(address,bool,bool,bool,uint256,uint256)
  is:
  - '0xC01719C9998F5114F92f67EF171B78fC2047acBf'
  - false
  - false
  - false
  - 1656097200
  - 1659920400
  says: the airdrop's end date is 2022-08-08
  for:
  - what
- id: owner
  code: '0x0ee20e91f27fb009150bd096bfdfb3cffe1057c4'
  is: empty
  says: the owner is an account without code, able to call owner functions
  for:
  - what
- id: "who-sends"
  source: "0x8feeaf7abe455db14bd5c85543787f39437e1e7a"
  file: "contracts/airdrop.sol"
  line: 152
  has: "function getAirdrop ( bytes32 msgh, uint8 v, bytes32 r, bytes32 s, uint256 amount, address to, uint256 signedNonce)"
  says: "getAirdrop doesn't limit who sends it: any account can bring the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-8feeaf7a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTania airdrop (verified): claims require a signature from a signer fixed at deployment (line
    109, checked at 163; 0xe647...9d36, plain, nonce 0), no ERC-1271 path; tokens are paid from the owner''s wallet
    by allowance (line 184), so nothing is locked. Re-rated from MEDIUM to INFORMATIONAL PQ-17; the live owner can
    reopen it. The refuter agreed; the old note''s signer 0x14185d was wrong, and the card names none.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getAirdrop requires ecrecover == contractSigner (airdrop.sol:163), an immutable set only in the constructor (109, 140); no setter or other claim path exists"
  claims: "a88d8bffe6175263beec70e7e1fab82b20f3c19a3749d93b3ce30ce14292c3b8"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "f6266e035d0eae49d147d8b89ffcd5887a5c114b663b31bf1419259c1b994e0b"
related: []
---

## What happens

Nftania's airdrop pays a claim from the owner's wallet only with an ECDSA signature by a signer fixed at deployment. If that signer's account takes real code, claims stop. Claimants cannot make it vouch. The airdrop ended in August 2022; the owner can set new dates and reopen it.

## Evidence

- [getAirdrop](https://etherscan.io/address/0x8feeaf7abe455db14bd5c85543787f39437e1e7a#code) requires that ecrecover returns the immutable contractSigner.

## Reviewer notes

### Mechanism

getAirdrop (lines 152-179) recovers msgh with ecrecover and requires the result equal contractSigner (line 163), an immutable set in the constructor (lines 109, 140) with no setter. deliverTokens (line 184) pulls tokens from owner() by allowance, so the contract holds nothing. At the block the end date (1659920400, 2022-08-08) is past; the owner (an account without code) can call setDates and reopenAirdrop. The signer 0xe6471b9c...9d36 has no code and nonce 0. Amended text: claimants need the key's signature and lose the airdrop when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for the signer: getAirdrop has none (line 163).
- Ruled out: locked funds: the contract holds nothing; tokens stay in the owner's wallet until a claim pulls them (line 184).
- Ruled out: path closed for good: owner() is an account without code and setDates/reopenAirdrop can restart the airdrop.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
