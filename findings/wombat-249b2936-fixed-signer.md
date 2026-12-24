---
id: wombat-249b2936-fixed-signer
format: 2
title: Wombat contributions stop if its fixed authorization signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, contributors lose their place in the campaign and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  name: Wombat
  code: verified
  code_url: https://etherscan.io/address/0x249b29369ba6b90443437fd020e9f59bed524ff6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1083
  whose: mixed
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the authorization signer without real code (an EIP-7702 delegation keeps working) until the campaign
  fills or its deadline passes.
evidence_level: source
checks:
- id: auth
  source: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  file: src/Wombat.sol
  lines:
  - 147
  - 161
  has: return (recoverError == ECDSA.RecoverError.NoError && recoveredSigner == authorizationSigner);
  says: the voucher must recover to authorizationSigner
  for:
  - evidence-1
  - justification
  - what
- id: contrib
  source: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  file: src/Wombat.sol
  lines:
  - 184
  - 186
  has: if (!isValidAuthorization(msg.sender, inscription_, signature)) {
  says: contribute reverts without a valid voucher
  for:
  - evidence-1
  - what
- id: imm
  source: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  file: src/Wombat.sol
  line: 61
  has: address public immutable authorizationSigner;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  fn: authorizationSigner()(address)
  is: '0xaed75b940e9b4d4b111cd0e9772a726a22252cdd'
  says: the signer is 0xaed7...2cdd
  for:
  - action
- id: signer-code
  code: '0xaed75b940e9b4d4b111cd0e9772a726a22252cdd'
  is: empty
  says: the signer has no code today
  for:
  - action
  - justification
- id: deadline
  call: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  fn: contributionDeadline()(uint256)
  is: 1854566111
  says: contributions are open until timestamp 1854566111
  for:
  - action
  - what
- id: failed
  call: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  fn: hasFailed()(bool)
  is: false
  says: the campaign is still open at the block
  for:
  - what
- id: count
  call: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  fn: contributorCount()(uint16)
  is: 3
  says: three contributors at the block
  for:
  - what
  - whose
- id: max
  call: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  fn: MAX_CONTRIBUTORS()(uint256)
  is: 5000
  says: 5,000 places
  for:
  - what
- id: dev1
  call: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  fn: contributorNumber(address)(uint16)
  args:
  - '0xac94054470c1eb9d389d0aba4def09afd5c9fc1d'
  is: 1
  says: 'the dev address is contributor #1'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  is: 600000000000000000
  says: the contract holds 0.6 ETH
  for:
  - whose
- id: refund-src
  source: '0x249b29369ba6b90443437fd020e9f59bed524ff6'
  file: src/Wombat.sol
  lines:
  - 211
  - 235
  has: '(bool success,) = payable(msg.sender).call{value: CONTRIBUTION_AMOUNT}("");'
  says: after a failed campaign each contributor takes back 0.2 ETH with no signature
  for:
  - justification
  - what
- id: "who-sends"
  source: "0x249b29369ba6b90443437fd020e9f59bed524ff6"
  file: "src/Wombat.sol"
  line: 184
  has: "if (!isValidAuthorization(msg.sender, inscription_, signature)) {"
  says: "the voucher names the sender of contribute: the contributor sends it"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-249b2936, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wombat: contribute() needs a voucher from the immutable authorizationSigner (no code, no setter);
    refund() returns each 0.2 ETH with no signature once the campaign fails after its deadline (timestamp 1,854,566,111;
    it reverts before): liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contributors send the key's signature and lose their place; the signer is constructor-set; refunds need no signature; they cannot make the key vouch"
  claims: "40116183ef7024f6c75ffcdc567121ca1dbaac47eadf6a71311e1551941e0f14"
related: []
---

## What happens

Each 0.2 ETH contribution to Wombat needs an ECDSA voucher from a signer fixed at deployment; 3 of 5,000 places are filled. If its account takes real code, contributors are refused and cannot make it vouch, so the campaign fails at its deadline; refunds need no signature.

## Evidence

- [contribute](https://etherscan.io/address/0x249b29369ba6b90443437fd020e9f59bed524ff6#code) reverts unless isValidAuthorization recovers the immutable authorizationSigner.

## Reviewer notes

### Mechanism

contribute (Wombat.sol 167-206) requires state CONTRIBUTING, a time before contributionDeadline, exactly 0.2 ETH and isValidAuthorization(msg.sender, ...) (184-186), which recovers with ECDSA.tryRecover and compares with the immutable authorizationSigner (147-161). The signer is set only in the constructor (126); the code has no setter or upgrade. At the block 3 of 5,000 places are filled (the dev address is #1), 0.6 ETH is held, and the deadline is 1854566111. If the signer takes real code, no new contribution passes; hasFailed becomes true at the deadline and refund (211-235) returns 0.2 ETH to each contributor by a full-gas call with no signature. Amended text: contributors send the key's signature and lose their place in the campaign when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: refund needs only the caller to be an unrefunded contributor once the deadline passes, and pays with a full-gas call (line 228).
- Ruled out: a direct path for contributions: every contribute call needs the signer's voucher.
- Ruled out: an ERC-1271 route for a signer with code: isValidAuthorization uses ECDSA.tryRecover only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
