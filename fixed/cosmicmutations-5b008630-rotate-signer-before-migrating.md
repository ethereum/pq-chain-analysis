---
id: cosmicmutations-5b008630-rotate-signer-before-migrating
format: 2
title: Voucher signer key must be rotated before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Voucher claims work until the signer account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  name: CosmicMutations
  code: verified
  code_url: https://etherscan.io/address/0x5b0086303dfd158e156c254ff7ae3a3ab60896d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd9b8c13211ad318440b9bf17e72a8dc1e18366f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the voucher signer with setVoucherSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  file: contracts/CosmicMutations.sol
  line: 15
  has: contract CosmicMutations is
  says: the contract is named CosmicMutations
  for:
  - what
- id: mint
  source: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  file: contracts/CosmicMutations.sol
  line: 46
  has: CosmicMutationVoucher.validateVoucher(v, getVoucherSigner())
  says: minting requires a voucher valid for the stored signer
  for:
  - what
- id: cmp
  source: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  file: contracts/CosmicMutationVoucher.sol
  line: 23
  has: ecrecover(h2, v.sig.v, v.sig.r, v.sig.s) == signer
  says: the recovered address is compared with the signer, no ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  file: contracts/CosmicMutationVoucherSigner.sol
  lines:
  - 12
  - 14
  has: function setVoucherSigner(address newVoucherSigner) public onlyOwner
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: claimsrc
  source: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  file: contracts/CosmicMutations.sol
  line: 45
  has: require(claimActive,
  says: minting requires claims to be active
  for:
  - what
- id: capsrc
  source: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  file: contracts/CosmicMutations.sol
  line: 49
  has: totalSupply() + 1 <= MAX_SUPPLY
  says: minting requires supply below the cap
  for:
  - what
- id: signer
  call: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  fn: getVoucherSigner()(address)
  is: '0xAEeeD152462e6f6BEC9A70F037c09fB7D78540Ab'
  says: the stored voucher signer
  for:
  - what
- id: signercode
  code: '0xaeeed152462e6f6bec9a70f037c09fb7d78540ab'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signernonce
  nonce: '0xaeeed152462e6f6bec9a70f037c09fb7d78540ab'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: owner
  call: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  fn: owner()(address)
  is: '0xdd9B8C13211aD318440b9bF17E72A8Dc1E18366F'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xdd9b8c13211ad318440b9bf17e72a8dc1e18366f'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
- id: claim
  call: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  fn: claimActive()(bool)
  is: true
  says: claims are active
  for:
  - what
- id: supply
  call: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  fn: totalSupply()(uint256)
  is: '781'
  says: supply is 781
  for:
  - what
- id: cap
  call: '0x5b0086303dfd158e156c254ff7ae3a3ab60896d6'
  fn: MAX_SUPPLY()(uint256)
  is: '4444'
  says: the cap is 4444
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5b008630, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: minting compares the ecrecover result with the stored voucher signer, no
    ERC-1271 branch, the owner can replace it; live at the block; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintMutation (CosmicMutations.sol:44-52) needs claimActive (true), a voucher ecrecover-matched to the stored signer (no ERC-1271 in source), supply 781<4444; owner setVoucherSigner rotates it."
  claims: "db68f93cf367d4b2ea833b0280edc7f4c20a334e98da03e0fd212468854ec8b4"
related: []
---

## What happens

Cosmic Mutations lets a caller mint a token with a voucher that the stored voucher signer signed. A signer account that takes real code stops matching, so new claims fail; an EIP-7702 delegation keeps working. Claims are open and the supply is below its cap now.

## Evidence

- [The voucher check](https://etherscan.io/address/0x5b0086303dfd158e156c254ff7ae3a3ab60896d6#code) compares the ecrecover result with the stored signer and has no ERC-1271 branch.
- [The owner's setter](https://etherscan.io/address/0x5b0086303dfd158e156c254ff7ae3a3ab60896d6#code) replaces the signer.

## Reviewer notes

### Mechanism

mint (mint) requires claims active (claimsrc), validates the voucher (mint, cmp) against the stored signer (signer) and the supply cap (capsrc). The signer account has no code and has sent no transaction (signercode, signernonce). The owner (owner) can replace the signer (set).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the comparison in cmp has none.
- Ruled out: a closed path: claims are active (claim) and supply is below the cap (supply, cap).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
