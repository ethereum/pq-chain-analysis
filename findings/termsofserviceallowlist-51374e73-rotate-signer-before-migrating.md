---
id: termsofserviceallowlist-51374e73-rotate-signer-before-migrating
format: 2
title: Allow-list signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: One stored key is checked with ECDSA; the owner can replace it before its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51374e732423821ca467147dcf6bd90ebee926e5'
  name: TermsOfServiceAllowList
  code: verified
  code_url: https://etherscan.io/address/0x51374e732423821ca467147dcf6bd90ebee926e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the stored signer with updateConfig before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x51374e732423821ca467147dcf6bd90ebee926e5'
  file: src/v0.8/functions/dev/v1_X/accessControl/TermsOfServiceAllowList.sol
  line: 14
  has: contract TermsOfServiceAllowList is
  says: the contract is named TermsOfServiceAllowList
  for:
  - name
- id: ecdsa
  source: '0x51374e732423821ca467147dcf6bd90ebee926e5'
  file: src/v0.8/functions/dev/v1_X/accessControl/TermsOfServiceAllowList.sol
  line: 102
  has: if (ecrecover(prefixedMessage, v, r, s) != s_config.signerPublicKey) {
  says: the signature is recovered with ecrecover and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: guard1
  source: '0x51374e732423821ca467147dcf6bd90ebee926e5'
  file: src/v0.8/functions/dev/v1_X/accessControl/TermsOfServiceAllowList.sol
  line: 94
  has: if (s_blockedSenders.contains(recipient)) {
  says: a blocked recipient is refused
  for:
  - notes
- id: guard2
  source: '0x51374e732423821ca467147dcf6bd90ebee926e5'
  file: src/v0.8/functions/dev/v1_X/accessControl/TermsOfServiceAllowList.sol
  line: 110
  has: if (msg.sender != recipient
  says: the caller must be the recipient
  for:
  - notes
- id: setter
  source: '0x51374e732423821ca467147dcf6bd90ebee926e5'
  file: src/v0.8/functions/dev/v1_X/accessControl/TermsOfServiceAllowList.sol
  line: 78
  has: function updateConfig(TermsOfServiceAllowListConfig memory config) public onlyOwner {
  says: updateConfig, owner only, stores a new config with the signer
  for:
  - action
  - justification
  - what
- id: ownguard
  source: '0x51374e732423821ca467147dcf6bd90ebee926e5'
  file: src/v0.8/shared/access/ConfirmedOwnerWithProposal.sol
  line: 60
  has: require(msg.sender == s_owner,
  says: owner-only means the caller is the stored owner
  for:
  - action
  - what
- id: signer
  call: '0x51374e732423821ca467147dcf6bd90ebee926e5'
  fn: getConfig()(bool,address)
  is:
  - 'true'
  - '0x79076AF3989C3b64fFcCEa977aFa84f838A3b210'
  says: the config is enabled and the stored signer is the address read
  for:
  - justification
  - what
- id: owner
  call: '0x51374e732423821ca467147dcf6bd90ebee926e5'
  fn: owner()(address)
  is: '0xcc4b5b07316Be81ED6edB44Ca61E4CaB28A1950D'
  says: the owner is the address read
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x79076af3989c3b64ffccea977afa84f838a3b210'
  is: empty
  says: the signer has no code
  for:
  - what
- id: signernonce
  nonce: '0x79076af3989c3b64ffccea977afa84f838a3b210'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x51374e73, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant/closed state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptTermsOfService (TermsOfServiceAllowList.sol:102) decides by ecrecover vs s_config.signerPublicKey; updateConfig is onlyOwner; signer has no code and nonce 0; no gate closes the path."
  claims: "e0af62e39264ff813e41b97a4c241cfa2a785a341a8bcf78a1be28e8913aee99"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: acceptTermsOfService compares ecrecover's result with s_config.signerPublicKey (line 102), the config is enabled with signer 0x79076af3 (no code, nonce 0), and updateConfig is owner-only so the owner can replace the key before its account takes real code. All checks re-ran ok at the block."
  claims: "e0af62e39264ff813e41b97a4c241cfa2a785a341a8bcf78a1be28e8913aee99"
related: []
---

## What happens

Accepting the terms of service needs a signature that recovers to one stored signer address with ECDSA. The signer is an account with no real code that has sent no transaction; if it takes real code, its signatures stop being accepted. The owner can replace the signer.

## Evidence

- [acceptTermsOfService](https://etherscan.io/address/0x51374e732423821ca467147dcf6bd90ebee926e5#code) compares the ecrecover result with the stored signer.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address compared with the stored signer; signer reads the stored signer; setter and ownguard show only the owner replaces it; owner reads the owner. Other conditions of the function are blocked recipient (guard1) and the caller (guard2); the config read shows the signer set, so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: ecdsa shows ecrecover alone decides the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
