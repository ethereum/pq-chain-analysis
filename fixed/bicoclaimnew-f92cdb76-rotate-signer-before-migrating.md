---
id: bicoclaimnew-f92cdb76-rotate-signer-before-migrating
format: 2
title: BICO voucher signers must hand over before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a voucher signer's account takes real code, and the owner can add a new admin
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf92cdb7669a4601dd76b728e187f2a98092b6b7d'
  name: BicoClaimNew
  code: verified
  code_url: https://etherscan.io/address/0xf92cdb7669a4601dd76b728e187f2a98092b6b7d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x129443ca2a9dec2020808a2868b38dda457eacc7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new voucher signer with setAdmin before the owner's or an admin's signing account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xf92cdb7669a4601dd76b728e187f2a98092b6b7d'
  file: BicoClaimNew.sol
  line: 703
  has: return digest.recover(voucher.signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  source: '0xf92cdb7669a4601dd76b728e187f2a98092b6b7d'
  file: BicoClaimNew.sol
  line: 679
  has: require(isAdmin(signer) || signer == owner()
  says: the recovered signer must be an admin or the owner
  for:
  - evidence-1
  - justification
  - what
- id: set-admin
  source: '0xf92cdb7669a4601dd76b728e187f2a98092b6b7d'
  file: BicoClaimNew.sol
  lines:
  - 362
  - 364
  has: function setAdmin(address admin, bool isEnabled) external onlyOwner
  says: the owner adds or removes admins by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf92cdb7669a4601dd76b728e187f2a98092b6b7d'
  fn: owner()(address)
  is: '0x129443ca2a9dec2020808a2868b38dda457eacc7'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x129443ca2a9dec2020808a2868b38dda457eacc7'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x129443ca2a9dec2020808a2868b38dda457eacc7'
  is: 421
  says: the owner has sent 421 transactions
  for:
  - justification
- id: token
  call: '0xf92cdb7669a4601dd76b728e187f2a98092b6b7d'
  fn: tokenAddress()(address)
  is: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  says: the token the claims pay
  for:
  - what
- id: token-name
  call: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  fn: symbol()(string)
  is: BICO
  says: that token is BICO
  for:
  - what
- id: paused
  call: '0xf92cdb7669a4601dd76b728e187f2a98092b6b7d'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - what
- id: balance
  call: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf92cdb7669a4601dd76b728e187f2a98092b6b7d'
  is: 0
  says: the contract holds no BICO
  for:
  - what
- id: transfer-empty
  call: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x129443ca2a9dec2020808a2868b38dda457eacc7'
  - 1
  from: '0xf92cdb7669a4601dd76b728e187f2a98092b6b7d'
  reverts_with: transfer amount exceeds balance
  says: a BICO transfer from the contract reverts for lack of balance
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
- who: r-f92cdb76, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BICO claim contract pays vouchers signed with ECDSA by the owner or an admin; no ERC-1271 path.
    The owner (a live account) adds or removes signers with setAdmin, so it breaks only if a signer migrates unprepared:
    a migration notice, PQ-17 INFORMATIONAL (was LOW). The owner can withdraw or pause without migrating, so a held
    voucher is no rated case. It holds no BICO or ETH at the block. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimVoucher recovers an ECDSA signer (line 703) accepted only from admin or owner (679); owner EOA can add signers via setAdmin (362); unpaused, 0 BICO held"
  claims: "98572ec79b16b01bd54c98464827dee84f3b9e0a3f6f548e36135788021fc828"
related: []
---

## What happens

This contract pays BICO to a caller who presents a voucher that the owner or an admin signed with ECDSA. If that signer's account takes real code, its vouchers stop working; an EIP-7702 delegation keeps working. It is not paused but holds no BICO, so no claim can pay until it is refilled.

## Evidence

- [claimVoucher](https://etherscan.io/address/0xf92cdb7669a4601dd76b728e187f2a98092b6b7d#code) recovers the voucher's signer with ECDSA and accepts it only from an admin or the owner.
- [setAdmin](https://etherscan.io/address/0xf92cdb7669a4601dd76b728e187f2a98092b6b7d#code) lets the owner, an account without code at the block, add or remove admins.

## Reviewer notes

### Mechanism

claimVoucher (lines 669-692) builds an EIP-712 digest of recipient and amount in _verify (lines 694-704) and recovers the signer with OpenZeppelin ECDSA.recover (line 703, which calls ecrecover at line 558). Line 679 requires isAdmin(signer) or signer == owner(); there is no ERC-1271 path. On success it records the voucher amount for the caller and transfers the difference (times 1e18) of the token at tokenAddress, BICO, capped by bicoHardLimit. setAdmin (line 362, onlyOwner) adds or removes admins; transferOwnership (line 333) moves the owner. Both are direct calls by the owner, so an owner whose account takes real code can still add an admin key that signs. withdrawTokens (line 710) lets the owner take the BICO out; pause (line 733) lets an admin or the owner stop claims.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claimVoucher and _verify have none (lines 669-704).
- Ruled out: a rated voucher finding: the owner can already empty the contract with withdrawTokens (line 710) or pause it (line 733) without migrating, and at the block it holds no BICO, so migrating takes nothing a voucher holder can count on.
- Ruled out: a gas amount fixed in the code: the recovery is the Solidity ecrecover builtin (line 558), which forwards the gas it needs.
- Ruled out: a closed path: the contract is not paused and the owner is an account without code with 421 transactions, so it can refill the contract and claims would resume.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
