---
id: reefrunjackpot-0cfa2d27-rotate-signer-before-migrating
format: 2
title: ReefRunJackpot score signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Scores stop being accepted if the signer account takes real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cfa2d2702523dd7c95bb90d8c4015018fd7315d'
  name: ReefRunJackpot
  code: verified
  code_url: https://etherscan.io/address/0x5ae36c20c366e7dbc9d729e31847c8839d4da724#code
  proxy_of: '0x5ae36c20c366e7dbc9d729e31847c8839d4da724'
  copies: 2
  family: 61b76c7da2a5aba4831cf286b46980c6
  upgradeable: 'yes'
  admin: '0x13031dc2dc848a985ccb6532956f7b8f3487772a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the score signer with setScoreSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x5ae36c20c366e7dbc9d729e31847c8839d4da724'
  file: src/ReefRunJackpot.sol
  line: 230
  has: require(_recover(digest, sig) == scoreSigner, "bad sig");
  says: the recovered address must equal the stored score signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5ae36c20c366e7dbc9d729e31847c8839d4da724'
  file: src/ReefRunJackpot.sol
  line: 328
  has: return ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5ae36c20c366e7dbc9d729e31847c8839d4da724'
  file: src/ReefRunJackpot.sol
  line: 164
  has: function setScoreSigner(address s) external onlyOwner {
  says: only the owner replaces the score signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x5ae36c20c366e7dbc9d729e31847c8839d4da724'
  file: src/ReefRunJackpot.sol
  line: 214
  has: whenNotPaused
  says: submitScore runs only while not paused
  for:
  - what
- id: owner
  call: '0x0cfa2d2702523dd7c95bb90d8c4015018fd7315d'
  fn: owner()(address)
  is: '0x13031dC2dC848A985cCb6532956f7B8f3487772A'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0cfa2d2702523dd7c95bb90d8c4015018fd7315d'
  fn: scoreSigner()(address)
  is: '0x76E3A2e1FE1414DF51fF7baA1A348ce9155977c1'
  says: the stored score signer
  for:
  - action
  - what
- id: paused
  call: '0x0cfa2d2702523dd7c95bb90d8c4015018fd7315d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: signercode
  code: '0x76e3a2e1fe1414df51ff7baa1a348ce9155977c1'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x76e3a2e1fe1414df51ff7baa1a348ce9155977c1'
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
- who: r-0x0cfa2d27, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that only
    the owner can replace; the signer''s account state and the live/dormant state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitScore requires bare ecrecover == scoreSigner (lines 230, 328); setScoreSigner is onlyOwner (164); signer has no code, nonce 0; paused false, so live"
  claims: "0c9052b84b1d5f54096e98f548db37266145595999c703a78d9e3a9dbb455a24"
related: []
---

## What happens

submitScore accepts a score only if the signature recovers, with ecrecover, to the stored score signer. The signer account has no code and has sent no transaction; the owner can replace it with setScoreSigner. The contract is not paused, so the path is live.

## Evidence

- [submitScore](https://etherscan.io/address/0x5ae36c20c366e7dbc9d729e31847c8839d4da724#code) requires the recovered address to equal the stored score signer.
- [setScoreSigner](https://etherscan.io/address/0x5ae36c20c366e7dbc9d729e31847c8839d4da724#code) is restricted to the owner.

## Reviewer notes

### Mechanism

cmp: the recovered address is compared with the stored signer. recover: the recovery is a bare ecrecover with no ERC-1271 branch. setter: only the owner replaces the signer; owner shows who that is. signer, signercode, signernonce show the stored signer, its code and its nonce. paused and gate show the path is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: recover shows a bare ecrecover and cmp a plain address comparison.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
