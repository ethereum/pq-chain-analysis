---
id: contract-00406f6f-7702-own-key-only
format: 2
title: BatchCallAndSponsor account loses its signed batches if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00406f6f3abb58682e490aacc0fd905becaa25a1'
  code: verified
  code_url: https://etherscan.io/address/0xfa84bccfcebb26e039e472ee89f1d313bdbe7571#code
  copies: 42
  family: '0x95dffa89a8b6ee8d0e7c9f90e77bd1f8645bfb52a4ce442f98f2284ed24053ce'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x00406f6f3abb58682e490aacc0fd905becaa25a1'
  is: delegation
  target: '0xfa84bccfcebb26e039e472ee89f1d313bdbe7571'
  says: the account's code is an EIP-7702 delegation to 0xfa84bccf
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x00406f6f3abb58682e490aacc0fd905becaa25a1'
  is: 1
  says: the account has a nonce of 1
  for:
  - evidence-2
  - whose
- id: cnonce
  call: '0x00406f6f3abb58682e490aacc0fd905becaa25a1'
  fn: nonce()(uint256)
  args: []
  is: '1'
  says: 'the logic''s batch nonce at the account is 1: one signed batch has run'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00406f6f3abb58682e490aacc0fd905becaa25a1'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
  - what
- id: name
  source: '0xfa84bccfcebb26e039e472ee89f1d313bdbe7571'
  file: src/BatchCallAndSponsor.sol
  line: 7
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - what
- id: rec
  source: '0xfa84bccfcebb26e039e472ee89f1d313bdbe7571'
  file: src/BatchCallAndSponsor.sol
  line: 30
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xfa84bccfcebb26e039e472ee89f1d313bdbe7571'
  file: src/BatchCallAndSponsor.sol
  line: 31
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00406f6f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account on BatchCallAndSponsor: own-key ECDSA only; PQ-20 INFORMATIONAL, impact liveness.
    Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The account delegates to verified BatchCallAndSponsor, whose execute needs ECDSA recovery to address(this), so it breaks only if the account takes the logic as real code. Holds nothing, so impact is liveness. PQ-20 INFORMATIONAL."
  claims: "738998f3903549917378df6fdf1837958f4cfddad75361e79841e0484a3a7130"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 42, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "1c119bd325a27d41bec493388ce12802b91a4de491f922aa2ca42378e0f558aa"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with an ECDSA signature that recovers to the account itself. As real code its key would recover nothing and it could not send transactions; it holds no ETH.

## Evidence

- The [verified logic](https://etherscan.io/address/0xfa84bccfcebb26e039e472ee89f1d313bdbe7571#code) runs a batch only when ECDSA recovers the account's own address.
- The [account](https://etherscan.io/address/0x00406f6f3abb58682e490aacc0fd905becaa25a1) delegates to this logic, has a nonce of 1, has run one signed batch and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xfa84bccfcebb26e039e472ee89f1d313bdbe7571 (verified). execute(calls, signature) hashes the account's stored nonce with the packed calls, applies the eth-signed-message prefix, recovers with OpenZeppelin ECDSA.recover (ECDSA.sol, last updated v5.1.0; ECDSA only, no ERC-1271 or SignatureChecker) and requires the result to equal address(this) (lines 26-31). It then increments the nonce and makes each call (lines 36-50). The only other entry points are an empty payable fallback and receive (lines 52-53). No stored key, owner or module stands beside the own key, and there is no unsigned path for the account's own calls. As a delegation the account keeps recovering under EIP-8151 and can also send its own transactions. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so nothing could move what it holds. At the block it holds no ETH and the tool read no priced tokens; the stored nonce is 1, so one signed batch has run.

### Checks

- Header facts: this address alone, at block 26,438,999; 42 accounts delegate to this code.
- Ruled out: an ERC-1271 or code-first path: execute calls ECDSA.recover only (line 30) and compares with address(this) (line 31); the library is OpenZeppelin ECDSA v5.1.0, not SignatureChecker.
- Ruled out: a direct-call path for the same act (patterns.md, Choosing between patterns, step 3, PQ-19): the logic has no unsigned execute or self-call branch; the fallback and receive are empty (lines 52-53). Today the delegated EOA can still send its own transactions, which ends once it has real code (EIP-3607).
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA calls ecrecover with all gas (ECDSA.sol line 148); the dossier lists no replay for this code.
- Ruled out: other copies: the dossier names 43 addresses with this code; this card covers this account alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 43 -> 42, every account on the delegate at block 26,438,999 (#3670).
