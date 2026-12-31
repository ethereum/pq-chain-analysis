---
id: foreignswap-12e54c74-rotate-signer-before-migrating
format: 2
title: "Claims need a signature from one key, but have paid nothing since 2021"
status: confirmed
severity: INFORMATIONAL
justification: "A claim fails if the key's account takes real code, but its payout fell to zero after 350 days, in 2021."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  name: ForeignSwap
  code: verified
  code_url: https://etherscan.io/address/0x3e6aea7bf4eff3dbab596c19101a336063c5ea54#code
  proxy_of: '0x3e6aea7bf4eff3dbab596c19101a336063c5ea54'
  copies: 2
  family: a461edd362dd13300da8abd1064facb2
  upgradeable: 'yes'
  admin: '0x8541e85fe86c6340682cfe135d6fce3cb5bddc65'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Stop relying on the stored key for claims before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x3e6aea7bf4eff3dbab596c19101a336063c5ea54'
  file: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol
  line: 17
  has: contract ForeignSwap is IForeignSwap, Initializable, AccessControlUpgradeable {
  says: the contract is named ForeignSwap
  for:
  - name
- id: ecdsa
  source: '0x3e6aea7bf4eff3dbab596c19101a336063c5ea54'
  file: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol
  lines:
  - 153
  - 160
  has: return ECDSAUpgradeable.recover(messageHash, signature) == signerAddress;
  says: check recovers the signature with ECDSA and compares it with signerAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x3e6aea7bf4eff3dbab596c19101a336063c5ea54'
  file: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol
  lines:
  - 187
  - 190
  has: check(amount, signature),
  says: claimFromForeign requires check to pass
  for:
  - justification
  - what
- id: signer
  call: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  fn: signerAddress()(address)
  is: '0x849d89FfA8F91fF433A3A1D23865d15C8495Cc7B'
  says: the stored signer address
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  is: empty
  says: the signer's account holds no code
  for:
  - action
  - justification
  - what
- id: signernonce
  nonce: '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  is: 44
  says: the signer has sent 44 transactions
  for:
  - notes
- id: implslot
  storage: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003e6aea7bf4eff3dbab596c19101a336063c5ea54'
  says: the proxy's implementation slot names the implementation
  for:
  - proxy_of
- id: adminslot
  storage: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008541e85fe86c6340682cfe135d6fce3cb5bddc65'
  says: the proxy's admin slot names its admin
  for:
  - admin
- id: upgrade
  source: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  file: contracts/proxy/AdminUpgradeabilityProxy.sol
  line: 88
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's upgradeTo is restricted by ifAdmin
  for:
  - upgradeable
- id: capline
  source: '0x3e6aea7bf4eff3dbab596c19101a336063c5ea54'
  file: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol
  lines:
  - 184
  - 185
  has: 'require(finalClaimedAmount <= FINAL_MAX_CLAIMABLE_AMOUNT, "CLAIM: Cannot claim any more.");'
  says: claimFromForeign requires the running total to stay within the cap
  for:
  - what
- id: claimed
  call: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  fn: finalClaimedAmount()(uint256)
  is: 915574089628485870000000000
  says: the running total of claimed amounts
  for:
  - what
- id: cap
  call: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  fn: FINAL_MAX_CLAIMABLE_AMOUNT()(uint256)
  is: 10000000000000000000000000000
  says: the cap
  for:
  - what
- id: steps
  call: "0x12e54c7408ac4d8885070ed7b379fe615e71c2d1"
  fn: "calculateStepsFromStart()(uint256)"
  is: 2195
  says: "2,195 days have passed since claims started"
  for: [what, justification, notes]
- id: period
  call: "0x12e54c7408ac4d8885070ed7b379fe615e71c2d1"
  fn: "stakePeriod()(uint256)"
  is: 350
  says: "a claim loses its whole value over 350 days"
  for: [what, justification, notes]
- id: decay
  source: "0x3e6aea7bf4eff3dbab596c19101a336063c5ea54"
  file: "/home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol"
  lines: [247, 250]
  has: "uint256 delta = amount.mul(daysPassed).div(stakePeriod);"
  says: "the claimer's share falls with each day, to zero after the period"
  for: [what, justification, notes]
- id: started
  call: "0x12e54c7408ac4d8885070ed7b379fe615e71c2d1"
  fn: "start()(uint256)"
  is: 1605251028
  says: "claims started on 13 November 2020"
  for: [justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x12e54c74, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims signed by the stored key stop counting if its account takes real
    code.; the refuter was agree, with no objections. The wording the refuter or reviewer remarked on was fixed
    by the author after that answer and the reviewer accepts it later, so no new refuter was run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: check() (ForeignSwap.sol:153-160) is ECDSA-only against signerAddress, claimFromForeign requires it (187-190); signer has no code; cap read 9.2e26 of 1e28"
  claims: "8b0d5a666ddb0685c73af3804b4a062f7f9757e0da126cea706fe74c0dc95a88"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the ECDSA check against the stored signer in claimFromForeign, the signer and its account, and the cap, all re-read; a claim's value falls to zero 350 days after the start and has been zero since 2021, so nobody loses a claim; INFORMATIONAL stands"
  claims: "2f7ba6e8d87a369c46c318b1fc9dad0ef930c1010bb7d3c8b375f238a3076478"
related: []
---

## What happens

claimFromForeign gives Axion tokens to a user with a signature that ECDSA recovers to one stored key. If that key's account takes real code, claims fail. A claim's value fell day by day to zero over 350 days, and 2,195 have passed, so a claim pays its sender nothing today.

## Evidence

- [check](https://etherscan.io/address/0x3e6aea7bf4eff3dbab596c19101a336063c5ea54#code) compares the ECDSA-recovered address with signerAddress.

## Reviewer notes

### Mechanism

ecdsa and claim show claimFromForeign requires check(), which compares the recovered address with signerAddress. signer, signercode and signernonce read the current signer. capline, claimed and cap read the cap guard.

### Checks

- What a claim is worth: getClaimableAmount (lines 232-253) takes the days since the start, at most 350, over 350 from the amount. After 29 October 2021 the claimer gets zero, so nothing is lost with the key: INFORMATIONAL stays.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: the ecdsa check covers the whole check function and it has no such branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: the signer is set once, at initialization, and users submit its claim signatures; only an upgrade replaces it. Moved from `fixed/` to `triage/`.
- 2026-12-29: the question is answered: a claim pays its sender nothing once 350 days have passed since 13 November 2020, so nobody loses one (#6034).
- 2026-12-31: #6858: confirmed by a second reader (not the finder): the signer check, how the signer is replaced and what a claim or header is worth re-read; INFORMATIONAL stands.
