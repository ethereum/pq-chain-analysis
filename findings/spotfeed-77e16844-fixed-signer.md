---
id: spotfeed-77e16844-fixed-signer
format: 2
title: 'SpotFeed: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77e1684402869bf2b7c70b8bf21e1c7ca7104951'
  name: SpotFeed
  code: verified
  code_url: https://etherscan.io/address/0x77e1684402869bf2b7c70b8bf21e1c7ca7104951#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 823
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x77e1684402869bf2b7c70b8bf21e1c7ca7104951'
  file: src/SwarmFeed.sol
  line: 273
  has: if (_recover(digest, sig) != attester) revert InvalidSignature();
  says: submitAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x77e1684402869bf2b7c70b8bf21e1c7ca7104951'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x77e1684402869bf2b7c70b8bf21e1c7ca7104951'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x77e1684402869bf2b7c70b8bf21e1c7ca7104951'
  file: src/SwarmFeed.sol
  line: 225
  has: attester = attester_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x77e1684402869bf2b7c70b8bf21e1c7ca7104951'
  fn: attester()(address)
  is: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  says: A signer fixed at deployment is 0x5598aa9146215bc13eb26f2c692ad1461fd32982 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x7c25f04cc0d4efefcd7bbecba218842b0fa25d1df6708ea121fde3b465a82dc5'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x77e1684402869bf2b7c70b8bf21e1c7ca7104951'
  file: 'src/SwarmFeed.sol'
  line: 263
  has: 'if (relayer != address(0) && msg.sender != relayer) revert UnauthorizedRelayer();'
  says: 'anyone, or one relayer when it is set, sends the signed attestation'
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
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readers of the feed need the key's signature and lose the fresh price; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "6fb335a5316ece87aa24d7957c1b3f805d09653f3b944db699f97178d6c5a3dd"
related: []
---

## What happens

SpotFeed accepts a call to submitAttestation only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Readers of the feed can't make the key vouch.

## Evidence

- [submitAttestation](https://etherscan.io/address/0x77e1684402869bf2b7c70b8bf21e1c7ca7104951#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x77e1684402869bf2b7c70b8bf21e1c7ca7104951#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x5598…2982](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982), an account without code.

## Reviewer notes

### Mechanism

submitAttestation (src/SwarmFeed.sol, line 262) recovers a signer on line 273 and tests it on line 273 against a signer fixed at deployment (attester() returns 0x5598aa9146215bc13eb26f2c692ad1461fd32982). Neither isValidSignature selector is in the code, so that account is never asked. attester is written on line 225 of src/SwarmFeed.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-11-18, recovering 0x5598…2982; 823 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
