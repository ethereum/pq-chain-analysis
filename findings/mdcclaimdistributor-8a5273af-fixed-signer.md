---
id: mdcclaimdistributor-8a5273af-fixed-signer
format: 2
title: MDC claim campaign stops paying if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  name: MDCClaimDistributor
  code: verified
  code_url: https://etherscan.io/address/0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Close the campaign or deploy a new distributor before the claim signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  file: src/MDCClaimDistributor.sol
  lines:
  - 111
  - 112
  has: if (error != ECDSA.RecoverError.NoError || signer != authorizedSigner) revert InvalidSignature();
  says: claim recovers the signature with ECDSA and reverts unless it equals authorizedSigner
  for:
  - evidence-1
  - justification
  - what
- id: immut
  source: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  file: src/MDCClaimDistributor.sol
  line: 34
  has: address public immutable authorizedSigner;
  says: the signer is an immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: amount
  source: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  file: src/MDCClaimDistributor.sol
  line: 89
  has: claimAmount = 10 ether;
  says: each claim is 10 MDC
  for:
  - what
- id: close
  source: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  file: src/MDCClaimDistributor.sol
  lines:
  - 148
  - 153
  has: function close() external onlyAdmin {
  says: the admin can close the campaign without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reclaim
  source: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  file: src/MDCClaimDistributor.sol
  lines:
  - 155
  - 160
  has: if (amount != 0) mdc.safeTransfer(promotionTreasury, amount);
  says: after closing, the admin sends the remaining MDC to the promotion treasury
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: admin
  call: '0x771375f4696649b59ddcf7111c73a8c0bf03f4b5'
  fn: getThreshold()(uint256)
  is: '1'
  says: the campaign admin is a live Safe with threshold 1
  for:
  - what
- id: closed
  call: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  fn: closed()(bool)
  is: 'false'
  says: the campaign is not closed
  for:
  - what
- id: enabled
  call: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  fn: claimEnabled()(bool)
  is: 'true'
  says: claims are enabled
  for:
  - what
- id: count
  call: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  fn: claimCount()(uint256)
  is: '0'
  says: no claim has been paid
  for:
  - what
- id: bal
  call: '0xd6b160672fad1376943f1e6d60c41adb103aed33'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  is: '1000000000000000000000'
  says: the distributor holds 1,000 MDC
  for:
  - what
  - whose
- id: signer
  code: '0xeb68aea5dc1da1832ec12edbf1b5362df912dc7f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signer-set
  call: '0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a'
  fn: authorizedSigner()(address)
  is: '0xeb68aea5dc1da1832ec12edbf1b5362df912dc7f'
  says: the authorized signer at the block
  for:
  - notes
- id: "who-sends"
  source: "0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a"
  file: "src/MDCClaimDistributor.sol"
  line: 106
  has: "function claim(ClaimAuthorization calldata authorization, bytes calldata signature) external {"
  says: "claim doesn't limit who sends it: any account can bring the signature"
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
- who: r-8a5273af, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MDCClaimDistributor (verified): claim pays only when the recovered signer equals authorizedSigner,
    fixed at deployment, with no ERC-1271 path. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL;
    not PQ-15, as claimants give nothing for their claims and the admin (a 1-of-1 Safe) can close the campaign and
    return the MDC to the treasury. Open, no claims yet, holds 1,000 unpriced MDC; whose operator. The old note
    described other code. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: claim reverts unless ecrecover equals immutable authorizedSigner (src 111-112, 34); no setter or proxy; node confirms open campaign, 1,000 MDC held, signer codeless"
  claims: "ae6526164ff15ca97041cdf82dd36f9635470c676acd4f88ac1614aa28293ded"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable signer; the 1,000 MDC are the operator's and a live admin Safe can close and reclaim them without a signature (checked). Only refused claims are lost."
  claims: "41149bc9799cf54533f577d6529aab1828fe21d8a47080a19ca134d5ccd988c2"
related: []
---

## What happens

This distributor pays 10 MDC per claim signed with ECDSA by one signer fixed at deployment. It is open, holds 1,000 MDC and has paid no claim. If the signer's account takes real code, claims fail. Claimants cannot make it vouch. The admin can still close it and return the MDC.

## Evidence

- [claim](https://etherscan.io/address/0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a#code) recovers the signature and rejects it unless it matches the immutable authorizedSigner.
- [reclaimRemainingMDC](https://etherscan.io/address/0x8a5273afabc1205b594d6dcf90fdbfbbe653af7a#code) lets the admin send the remaining MDC to the promotion treasury after closing.

## Reviewer notes

### Mechanism

claim (lines 106-134) builds an EIP-712 digest of the authorization, recovers it with ECDSA.tryRecoverCalldata (plain ecrecover, all gas forwarded) and reverts InvalidSignature unless the result equals authorizedSigner, an immutable set in the constructor (lines 34, 92). There is no setter and no proxy, so only a new deployment changes the signer. If that account takes real code, ecrecover returns nothing under EIP-8151 and every claim reverts. close (148-153) and reclaimRemainingMDC (155-160) are onlyAdmin and need no signature: the admin, a Safe 1.5.0 with one owner, can close the campaign and send the MDC to the fixed promotion treasury. At the block the campaign is open and enabled, claimCount is 0 and it holds its full 1,000 MDC allocation; the signer is an account without code (nonce 2). Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for the signer: claim has only the ecrecover comparison (line 112).
- Ruled out: a fixed gas amount: OpenZeppelin's tryRecoverCalldata calls the ecrecover builtin, which forwards all gas (ECDSA.sol line 190 path).
- Ruled out: a signature another party holds and relies on: an unused authorization pays nothing until claimed and the claimer has no funds at stake here, so this is a notice, not a rated finding.
- Ruled out: the old note's EthBridge bridgeIn and CANISTER: that is other code; this address runs MDCClaimDistributor.
- Ruled out: a direct path for claimers: the admin functions only pause, resume, close and reclaim to the treasury; none pays a claimer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
