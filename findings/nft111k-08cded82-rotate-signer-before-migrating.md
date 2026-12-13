---
id: nft111k-08cded82-rotate-signer-before-migrating
format: 2
title: 111K redemptions stop if the quote signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  name: NFT111K
  code: verified
  code_url: https://etherscan.io/address/0x08cded8258730bda384ff198001e47a1b50f7f9d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5682
impact: liveness
action: Set a new quote signer with setQuoteSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  file: src/NFT111K.sol
  line: 1001
  has: if (ECDSA.recoverCalldata(digest, signature) != quoteSigner) revert InvalidAuthorization();
  says: a quote is accepted only if its ECDSA signer is the stored quoteSigner
  for:
  - evidence-1
  - justification
  - what
- id: use-redeem
  source: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  file: src/NFT111K.sol
  lines:
  - 411
  - 438
  has: _checkSignature(digest, signature);
  says: redeemForDelivery checks the quote signature
  for:
  - evidence-1
  - what
- id: use-claim
  source: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  file: src/NFT111K.sol
  lines:
  - 465
  - 476
  has: _checkSignature(digest, signature);
  says: claimCrateReceipt checks the quote signature
  for:
  - evidence-1
  - what
- id: holder-redeem
  source: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  file: src/NFT111K.sol
  line: 444
  has: if (holder != msg.sender) revert WrongOwner();
  says: only the holder of the tokens redeems them
  for:
  - what
  - whose
- id: holder-claim
  source: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  file: src/NFT111K.sol
  line: 956
  has: if (holder != msg.sender) revert WrongOwner();
  says: only the holder of a crate receipt claims it
  for:
  - what
  - whose
- id: setter
  source: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  file: src/NFT111K.sol
  lines:
  - 709
  - 713
  has: quoteSigner = signer;
  says: setQuoteSigner, owner only, replaces the quote signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: renounce
  source: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  file: src/NFT111K.sol
  lines:
  - 645
  - 647
  has: revert OwnershipRenunciationDisabled();
  says: the owner cannot renounce ownership
  for:
  - evidence-2
- id: owner
  call: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  fn: owner()(address)
  is: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
  says: the owner that can replace the quote signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - action
  - evidence-2
- id: safe-owners
  call: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
  fn: getOwners()(address[])
  is:
  - '0xe26067c76fdbe877f48b0a8400cf5db8b47af0fe'
  - '0xe4790dd79c334e3f848904975272ec17f9f70366'
  - '0xe938ebb66b92692ab01f76c99cfac1928482e7b9'
  says: the Safe has 3 owners
  for:
  - evidence-2
- id: signer
  call: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  fn: quoteSigner()(address)
  is: '0x43c829cbb3648cc5eb8ebaa15fb7cfab21ecc2ea'
  says: the stored quote signer at the block
  for:
  - what
- id: signer-code
  code: '0x43c829cbb3648cc5eb8ebaa15fb7cfab21ecc2ea'
  is: empty
  says: the quote signer has no code today
  for:
  - notes
- id: paused
  call: '0x08cded8258730bda384ff198001e47a1b50f7f9d'
  fn: redemptionsPaused()(bool)
  is: 'false'
  says: redemptions are open at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08cded82, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x08cded82 is NFT111K (verified): redeemForDelivery and claimCrateReceipt need a quote that ECDSA
    recovers to the stored quoteSigner (line 1001), with no ERC-1271 path; the signer has no code, redemptions are
    not paused, and the owner, a 2-of-3 Safe that cannot renounce, replaces the key with setQuoteSigner. PQ-17,
    INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: redemption-stop claim holds: line 1001 recovers ECDSA to stored quoteSigner only, both redeem paths call it, no ERC-1271 or direct path; owner-only setQuoteSigner can rotate first"
  claims: "fdc1d66fbb56228f57f72b600fc91616774bdc4ea64f3910120152cf52fb9745"
related: []
---

## What happens

Holders of 111K tokens redeem them for delivery or claim crate receipts only with a quote signed by one stored key, checked with ECDSA. If that key's account takes real code, both stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x08cded8258730bda384ff198001e47a1b50f7f9d#code) recovers each quote signature with ECDSA and requires it to equal the stored quoteSigner.
- setQuoteSigner replaces the key; the [owner](https://etherscan.io/address/0x72d0c5623a05033f9ee4495d408bc6c05df8367d) is a 2-of-3 Safe, and renouncing ownership is disabled.

## Reviewer notes

### Mechanism

redeemForDelivery (lines 411-463) and claimCrateReceipt (lines 465-490) build an EIP-712 digest and call _checkSignature (lines 438, 476), which requires ECDSA.recoverCalldata(digest, signature) == quoteSigner (line 1001). There is no ERC-1271 or code-size branch. Both functions also require that the caller holds the tokens (lines 444, 956), so the redemption is the holders' own act; quotes live at most 10 minutes (_checkDeadline). setQuoteSigner (lines 709-713, onlyOwner) replaces the key with any non-zero address. At block 26,438,999 quoteSigner is 0x43c8...c2ea, an account with no code and nonce 0 (it signs off chain only); redemptionsPaused is false; the owner is a Safe 1.5.0 with threshold 2 of 3 owners; renounceOwnership reverts (line 646).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _checkSignature has only ECDSA (line 1001).
- Ruled out: a direct path for holders without a quote: redeemForDelivery and claimCrateReceipt both require the signature; the owner has no function that redeems for holders.
- Ruled out: a closed path: redemptionsPaused is false and quoteSigner is set at the block.
- Ruled out: a signature rechecked later: quotes expire within 10 minutes and the holder uses them at once, so a migrating signer voids nothing a party already acted on.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA (ecrecover with all gas); the scanner found no gas constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
