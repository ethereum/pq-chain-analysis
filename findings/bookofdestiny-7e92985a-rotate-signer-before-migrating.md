---
id: bookofdestiny-7e92985a-rotate-signer-before-migrating
format: 2
title: Book of Destiny whitelist mint stops if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the whitelist key moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e92985a88b628393558782e35f617ac4b10c92e'
  name: BookOfDestiny
  code: verified
  code_url: https://etherscan.io/address/0xa510f38b0c84397cd4ae309baa771c7e2161d9e2#code
  proxy_of: '0xa510f38b0c84397cd4ae309baa771c7e2161d9e2'
  copies: 4
  family: de4a6789f34cccdd8a8c112d24d2929f
  upgradeable: 'yes'
  admin: '0x97a837705b47d0c59fe853e677dd1f706976e8a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the whitelist key with setWhitelistSigningAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa510f38b0c84397cd4ae309baa771c7e2161d9e2'
  file: src/BookOfDestiny.sol
  line: 53
  has: address recoveredAddress = digest.recover(signature);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xa510f38b0c84397cd4ae309baa771c7e2161d9e2'
  file: src/BookOfDestiny.sol
  line: 54
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored whitelist key
  for:
  - evidence-1
  - justification
  - what
- id: mintfn
  source: '0xa510f38b0c84397cd4ae309baa771c7e2161d9e2'
  file: src/BookOfDestiny.sol
  line: 116
  has: function mint(uint256 nums, bytes calldata signature) external whenNotPaused requiresWhitelist(nums, signature)
  says: public mint requires the whitelist signature and an unpaused contract
  for:
  - what
- id: batch
  source: '0xa510f38b0c84397cd4ae309baa771c7e2161d9e2'
  file: src/BookOfDestiny.sol
  line: 131
  has: function batchMint(address to, uint256 nums) external onlyOwner
  says: the owner mints without a signature
  for:
  - what
- id: setter
  source: '0xa510f38b0c84397cd4ae309baa771c7e2161d9e2'
  file: src/BookOfDestiny.sol
  lines:
  - 92
  - 94
  has: whitelistSigningKey = newSigningKey;
  says: the owner replaces the whitelist key
  for:
  - action
  - evidence-2
  - justification
- id: upgrade
  source: '0xa510f38b0c84397cd4ae309baa771c7e2161d9e2'
  file: src/BookOfDestiny.sol
  lines:
  - 58
  - 62
  has: onlyOwner
  says: upgrades are authorised by the owner
  for:
  - what
- id: signer
  call: '0x7e92985a88b628393558782e35f617ac4b10c92e'
  fn: getWhitelistSigningAddress()(address)
  is: '0x3865c1cc4f1e75f9e001f252eaa6c2ee4ae6f5af'
  says: the stored whitelist key
  for:
  - what
- id: signercode
  code: '0x3865c1cc4f1e75f9e001f252eaa6c2ee4ae6f5af'
  is: empty
  says: the whitelist key's account has no code at the block
  for:
  - what
- id: paused
  call: '0x7e92985a88b628393558782e35f617ac4b10c92e'
  fn: paused()(bool)
  is: true
  says: minting is paused
  for:
  - what
- id: supply
  call: '0x7e92985a88b628393558782e35f617ac4b10c92e'
  fn: totalSupply()(uint256)
  is: 500
  says: 500 tokens are minted
  for:
  - what
- id: max
  call: '0x7e92985a88b628393558782e35f617ac4b10c92e'
  fn: getMaxSupply()(uint256)
  is: 500
  says: the cap is 500
  for:
  - what
- id: owner
  call: '0x7e92985a88b628393558782e35f617ac4b10c92e'
  fn: owner()(address)
  is: '0x97a837705b47d0c59fe853e677dd1f706976e8a2'
  says: the owner is a Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x97a837705b47d0c59fe853e677dd1f706976e8a2'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 owner signatures
  for:
  - evidence-2
- id: owners
  call: '0x97a837705b47d0c59fe853e677dd1f706976e8a2'
  fn: getOwners()(address[])
  is:
  - '0x572558a2efa29d713ecabb6fd951b3e1d24bdc88'
  - '0xada76811ec3b5816f5cee5dde05d0218efac4f0e'
  - '0x0360e8049f8dfd83b8cd2277140996e86cf5fcd4'
  - '0x3865c1cc4f1e75f9e001f252eaa6c2ee4ae6f5af'
  - '0x94eec2f67365620412b25a7c39656818bc7e3930'
  says: the whitelist key is one of the owner Safe's five owners, so the team holds it
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e92985a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BookOfDestiny: the public mint accepts only an ECDSA signature from one stored whitelist key,
    no ERC-1271 path; paused and 500 of 500 minted, but the owner (a 3-of-5 Safe) can upgrade and can replace the
    key with setWhitelistSigningAddress. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-17). Refuter agreed. Reader''s correction before the refuter: confirmed with whose empty, so it stays a
    candidate with whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d5d2a61e2caf6a88a9e68202099e2231c6875d92cb739d0554674513e31cec35"
related: []
---

## What happens

Public minting needs an ECDSA signature from one stored whitelist key; the owner also mints directly. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Minting is paused and all 500 tokens are minted; the owner can reopen it by an upgrade.

## Evidence

- [mint](https://etherscan.io/address/0xa510f38b0c84397cd4ae309baa771c7e2161d9e2#code) recovers the signature with ECDSA and requires it to equal the stored whitelist key.
- [The owner](https://etherscan.io/address/0x97a837705b47d0c59fe853e677dd1f706976e8a2), a 3-of-5 Safe, can replace the key with setWhitelistSigningAddress.

## Reviewer notes

### Mechanism

The proxy delegates to BookOfDestiny (UUPS). mint(nums, signature) runs the requiresWhitelist modifier (lines 44-56): it builds an EIP-712 digest of (wallet = msg.sender, nums), recovers it with OpenZeppelin ECDSA.recover (ecrecover, no ERC-1271 path) and requires the result to equal whitelistSigningKey. setWhitelistSigningAddress (lines 92-94, onlyOwner) replaces the key. batchMint (line 131, onlyOwner) mints without a signature. The cap _max_supply is set to 500 in initialize and no function writes it again; totalSupply is 500 and the contract is paused, so the signed mint is idle at the block. _authorizeUpgrade is onlyOwner, so the owner Safe can upgrade and reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: requiresWhitelist calls only ECDSA.recover (line 53) and compares with the stored key (line 54).
- Ruled out: path closed for good: paused and the 500 cap is reached, but the owner, a 3-of-5 Safe 1.4.1, can unpause and upgrade (onlyOwner _authorizeUpgrade), so it is dormant, not closed.
- Ruled out: a key already unset or with code: the stored key 0x3865c1cc4f1e75f9e001f252eaa6c2ee4ae6f5af is set, has no code and is one of the Safe's owners.
- Ruled out: anything failing with nobody migrating: recovery uses the library's ecrecover with all gas; the dossier lists no replays and the 90-day calls were approvals and a deployment, not mints.
- Ruled out: copies: the family has 4 addresses; this card covers this address only.

### Questions

- Whose money rides on this signed mint? No check here backs whose: the address holds no ETH and the mint is dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
