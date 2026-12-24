---
id: nomad-7b3e2d01-fixed-signer
format: 2
title: NFT sale's affiliate mints stop if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'With real code at the key, affiliates and their buyers lose the referral mint and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  name: nomad
  code: verified
  code_url: https://etherscan.io/address/0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x372ce5b0ae3f82a507b1101e62dbb020271ec4b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the affiliate signer key's account free of real code, or deploy a new sale with another signer before
  it moves.
evidence_level: source
checks:
- id: set-once
  source: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  file: nomad.sol
  line: 1870
  has: config.affiliateSigner = 0xAD628a45137575b270ba0376A5859BFE26C55200;
  says: the constructor writes the affiliate signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callsite
  source: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  file: nomad.sol
  lines:
  - 1894
  - 1898
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: mint checks the affiliate signature only when an affiliate is named
  for:
  - what
- id: recover
  source: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  file: nomad.sol
  line: 2131
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  file: nomad.sol
  lines:
  - 2139
  - 2140
  has: if (signer != affiliateSigner) {
  says: the recovered address must equal the stored affiliate signer, else the mint reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fee
  source: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  file: nomad.sol
  lines:
  - 1948
  - 1950
  has: affiliateBalance[affiliate] += affiliateWad;
  says: a passing affiliate is credited a share of the payment
  for:
  - what
- id: signer-now
  call: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  fn: config()(string,string,address,uint32,uint32,uint32,uint32)
  is:
  - https://railway.app/nom
  - xed
  - '0xAD628a45137575b270ba0376A5859BFE26C55200'
  - 10000
  - 1000
  - 1500
  - 500
  says: the stored affiliate signer at the block is still the constructor's key
  for:
  - evidence-2
- id: signer-code
  code: '0xad628a45137575b270ba0376a5859bfe26c55200'
  is: empty
  says: the affiliate signer has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xad628a45137575b270ba0376a5859bfe26c55200'
  is: 0
  says: the affiliate signer has never sent a transaction
  for:
  - notes
- id: wrong-signer
  call: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x4a21a2df00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419c1cc40a54de750e9977d96a6675826d10aedc538b8d48d8bff5b0a078ae69b51c40c910e79a86267cc8a88a03f1474e0711b6ff5ada23251c91cdea5b42f2801c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a mint naming an affiliate with a valid signature of another key (private key 1) reverts InvalidSignature
  for:
  - evidence-1
  - what
- id: no-setter-1
  selector: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  fn: setAffiliateSigner(address)
  absent: true
  says: the code has no setAffiliateSigner function
  for:
  - action
  - evidence-2
  - justification
- id: no-setter-2
  selector: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  fn: setConfig((string,string,address,uint32,uint32,uint32,uint32))
  absent: true
  says: the code has no function that replaces the whole config
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  fn: totalSupply()(uint256)
  is: 0
  says: no token is in supply at the block
  for:
  - evidence-3
- id: open-invite
  call: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  fn: invites(bytes32)(uint128,uint64,uint64)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 0
  - 0
  - 0
  says: the open invite (key zero) has no limit set
  for:
  - evidence-3
- id: open-paused
  call: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  from: '0x1111111111111111111111111111111111111111'
  fn: mint((bytes32,bytes32[]),uint256,address,bytes)()
  args:
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - []
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 0x
  reverts_with: '0xeb560756'
  says: a mint on the open invite with no affiliate reverts MintingPaused at the block
  for:
  - evidence-3
- id: set-invite
  source: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  file: nomad.sol
  lines:
  - 2094
  - 2099
  has: invites[_key] = _invite;
  says: the owner sets an invite, which opens minting for its key
  for:
  - evidence-3
- id: owner
  call: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  fn: owner()(address)
  is: '0x372ce5b0ae3f82a507b1101e62dbb020271ec4b5'
  says: the owner at the block
  for:
  - evidence-3
- id: owner-code
  code: '0x372ce5b0ae3f82a507b1101e62dbb020271ec4b5'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
- id: owner-eoa
  nonce: '0x372ce5b0ae3f82a507b1101e62dbb020271ec4b5'
  is: 9
  says: the owner is an account that has sent transactions
  for:
  - evidence-3
- id: who-sends
  source: '0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee'
  file: 'nomad.sol'
  line: 1905
  has: 'if (!verify(auth, _msgSender())) {'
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
- who: r-7b3e2d01, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but the signer cannot be replaced, so the card should say: keep the affiliate
    signer''s account without code (an EIP-7702 delegation still works), or deploy a new sale with another signer
    (the card was edited after this answer)'
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Study LOW to INFORMATIONAL, moved to fixed-signer: Nomad''s referral mints check the recovered address
    against config.affiliateSigner, written once in the constructor with no setter and no upgrade; the old claim
    that the owner signs was wrong. Mints without an affiliate need no signature; nothing minted or held. Corrections:
    the refuter showed the action empty, so it now says to keep the key''s account free of code or deploy a new
    sale; the author''s question (who holds the key) does not change that action and is removed. The refuter agrees
    otherwise.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "2d0869993aad6687df3ca7412d5e0f7f662d6c9a2191861b273dd2415ad473cc"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: affiliates and their buyers need the key's signature and lose the referral mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "0bc0ec8b90e3cc666a9ef862fa83fb249dd8a6bfd12b6e99765cd6720653c125"
related: []
---

## What happens

This NFT sale credits a referral fee to the affiliate named in a mint only if one signer key, set at deployment, signed that affiliate. If that key's account takes real code, every mint naming an affiliate reverts, and neither buyer nor affiliate can make it vouch. Mints without one go on.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee#code) recovers the signature and reverts unless it matches the affiliate signer.
- The [constructor](https://etherscan.io/address/0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee#code) writes the affiliate signer; no function changes it, and the contract is not upgradeable.
- No token is minted and the open invite is paused at this block; the [owner](https://etherscan.io/address/0x7b3e2d01d929bd0e98f2c51a20e6a1b1d59499ee#code) can set invites.

## Reviewer notes

### Mechanism

mint (nomad.sol, from line 1886) calls validateAffiliate when the affiliate argument is not zero (lines 1894-1898). validateAffiliate (lines 2119-2142) recovers the signer of the Ethereum signed message of keccak256(affiliate) with OpenZeppelin ECDSA (line 2131) and reverts with InvalidSignature unless it equals config.affiliateSigner (line 2139). config.affiliateSigner is written only in the constructor (line 1870) to 0xAD628a45137575b270ba0376A5859BFE26C55200; no other line of the verified source assigns it, and the contract is no proxy. When the affiliate passes, mint credits affiliateFee (1,500 basis points) of the payment to affiliateBalance[affiliate] (lines 1948-1950), which the affiliate withdraws by calling withdraw itself (line 2072). A mint with affiliate zero skips the signature. At the block totalSupply is 0, the open invite (key zero) has limit 0 so mint reverts MintingPaused, and the owner (an account without code that has sent 9 transactions) can open minting with setInvite or setInvites. Under the amended EIP-8151 only the key's own code could vouch for its signature. Affiliates and their buyers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code holds no 0x1626ba7e selector, and validateAffiliate only compares the recovered address.
- Ruled out: a setter for the affiliate signer: the selectors of setAffiliateSigner(address) and setConfig with the Config tuple are absent, and the verified source assigns config.affiliateSigner only at line 1870.
- Ruled out: the old claim that the trusted key is the owner: the recovered address is compared with config.affiliateSigner, not owner(); transferOwnership cannot replace it.
- Ruled out: a break with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount; a mint with a valid signature of another key reverts InvalidSignature, so the comparison is what decides.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
