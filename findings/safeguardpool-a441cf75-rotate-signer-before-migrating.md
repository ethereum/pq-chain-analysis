---
id: safeguardpool-a441cf75-rotate-signer-before-migrating
format: 2
title: SafeguardPool quote signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed quotes work until the signer account takes real code; setSigner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  name: SafeguardPool
  code: verified
  code_url: https://etherscan.io/address/0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789#code
  copies: 3
  family: 3cdbb1e3829432dad58ed94b230d48c2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the quote signer with setSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  file: contracts/SafeguardPool.sol
  line: 66
  has: contract SafeguardPool is
  says: the contract is named SafeguardPool
  for:
  - notes
- id: ecdsa
  source: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover and compared with the account, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: swapsig
  source: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  file: contracts/SignatureSafeguard.sol
  line: 134
  has: _srequire(_isValidSignature(signer(), digest, signature)
  says: a swap quote must validate against the stored signer
  for:
  - evidence-1
  - what
- id: allowsig
  source: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  file: contracts/SignatureSafeguard.sol
  line: 185
  has: _srequire(_isValidSignature(signer(), digest, signature)
  says: an allowlist signature must validate against the stored signer
  for:
  - what
- id: setter
  source: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  file: contracts/SafeguardPool.sol
  line: 842
  has: function setSigner(address signer_) external override authenticate whenNotPaused {
  says: setSigner replaces the stored signer behind authenticate and whenNotPaused
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  fn: signer()(address)
  is: '0xb48090fb1565bf264982F36A59Ed8618F5D5bA36'
  says: the stored signer
  for:
  - justification
  - what
- id: signer-code
  code: '0xb48090fb1565bf264982f36a59ed8618f5d5ba36'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xb48090fb1565bf264982f36a59ed8618f5d5ba36'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: paused
  call: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - 'false'
  - '1711535147'
  - '1719311147'
  says: not paused, buffer period ended at 1719311147
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block time, after the buffer period ended
  for:
  - what
- id: allow
  call: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  fn: isAllowlistEnabled()(bool)
  is: 'true'
  says: allowlisting is on
  for:
  - what
- id: route
  source: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  file: '@balancer-labs/v2-pool-utils/contracts/BasePool.sol'
  line: 658
  has: return getVault().getAuthorizer();
  says: the pool delegates permission checks to the Vault authorizer
  for:
  - action
- id: owner
  call: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  fn: getOwner()(address)
  is: '0xBA1BA1ba1BA1bA1bA1Ba1BA1ba1BA1bA1ba1ba1B'
  says: the pool owner is the delegate marker, so every permissioned action goes to the authorizer
  for:
  - action
- id: actionid
  call: '0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789'
  fn: getActionId(bytes4)(bytes32)
  args:
  - '0x6c19e783'
  is: '0x50e9ae094cb34195f4030d010f018432759166be8e6f0b9a40c594691e1695ce'
  says: the action id of setSigner(address) on this pool
  for:
  - action
- id: role-holders
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x50e9ae094cb34195f4030d010f018432759166be8e6f0b9a40c594691e1695ce'
  is: '2'
  says: two accounts hold the role for that action id on the authorizer
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa441cf75, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the card leaves ''what the team can do'' empty; it should say to replace the signer with
    setSigner (2 role holders) before the key holder moves to code (the card was edited after this answer)'
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: swaps and allowlisted joins trust one stored signer checked with ECDSA only
    (no ERC-1271 branch); the pool is not paused; the first refuter''s only objection (the card had no action) was
    fixed by the author with checks that read the setSigner guard and its role''s member count.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureSafeguard.sol:134,185 validate against signer() via EOASignaturesValidator._isValidSignature (ecrecover only); signer has no code, nonce 0; not paused, allowlist on; setSigner at SafeguardPool.sol:842"
  claims: "4c25d56bfdbe67ff006c155624547db594fc946d71a01151610edf8b4530c697"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All fifteen checks re-ran clean at block 26438999. The signature path is real and has no other branch: swaps (SignatureSafeguard.sol:134) and allowlisted joins (:185) both validate against the stored signer, and the validator recovers with bare ecrecover (EOASignaturesValidator.sol:88), no ERC-1271 call. The signer 0xb480...ba36 holds no code and has sent no transactions, so the notice is forward-looking. The signed paths run at the block: not paused with the buffer period long ended, allowlisting on. The fix is fully resolved, unlike the sibling liquiditypool card: setSigner (842) is authenticate whenNotPaused, permissions delegate to the Vault authorizer (BasePool.sol:658, delegate-owner marker 0xBA1B...ba1B), and two accounts hold the role for setSigner's action id. If the signer's account takes code, swaps and allowlisted joins stop until rotation; nothing is taken or locked. Impact liveness and INFORMATIONAL migration-notice fit PQ-17."
  claims: "4c25d56bfdbe67ff006c155624547db594fc946d71a01151610edf8b4530c697"
related: []
---

## What happens

SafeguardPool accepts a swap or an allowlisted join only with an ECDSA signature by its stored signer. The signer account has no code and has sent no transaction; if it took real code, its signatures would stop being accepted. The pool is not paused and allowlisting is on, so the signed paths run.

## Evidence

- [SignatureSafeguard](https://etherscan.io/address/0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789#code) checks each swap quote against the stored signer with ECDSA.
- [setSigner](https://etherscan.io/address/0xa441cf75bcfb5833cb1ba7c93a0721ae9b292789#code) replaces the signer and requires authorisation and an unpaused pool.

## Reviewer notes

### Mechanism

swapsig and allowsig pass the stored signer and the signature to the ECDSA validator (ecdsa), which compares the recovered address with it and has no ERC-1271 branch. setter shows setSigner replacing the stored signer behind an authorisation modifier. signer, signer-code and signer-nonce show who is trusted now. paused, now and allow show the state. route, owner and actionid show setSigner is authorised through the Vault authorizer; role-holders reads the members of that role.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: ecdsa shows the validator only recovers and compares.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
