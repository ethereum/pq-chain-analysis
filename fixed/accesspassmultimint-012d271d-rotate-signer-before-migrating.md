---
id: accesspassmultimint-012d271d-rotate-signer-before-migrating
format: 2
title: 'AccessPassMultiMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x012d271dada85af2619f9424d24f85d1512d3a33'
  name: AccessPassMultiMint
  code: verified
  code_url: https://etherscan.io/address/0x012d271dada85af2619f9424d24f85d1512d3a33#code
  copies: 1
  upgradeable: 'no'
  admin: '0x455ad5835b5f732a8c28d0ad79abf7942f586906'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with syncWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x012d271dada85af2619f9424d24f85d1512d3a33'
  file: contracts/WhitelistVerifier.sol
  line: 125
  has: address wouldBeSigner = getSigner(verifiedSlot);
  says: validateVerifiedSlot recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x012d271dada85af2619f9424d24f85d1512d3a33'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x012d271dada85af2619f9424d24f85d1512d3a33'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x012d271dada85af2619f9424d24f85d1512d3a33'
  file: contracts/WhitelistVerifier.sol
  line: 126
  has: if (wouldBeSigner != whiteListSigner) revert UnknownSigner(wouldBeSigner, whiteListSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x012d271dada85af2619f9424d24f85d1512d3a33'
  file: contracts/AccessPassMultiMint.sol
  line: 165
  has: function syncWhitelistSigner
  says: syncWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x012d271dada85af2619f9424d24f85d1512d3a33'
  fn: whiteListSigner()(address)
  is: '0x055525321eaf7d17bef7d88741bbba223cf18e1f'
  says: The signer it keeps in storage is 0x055525321eaf7d17bef7d88741bbba223cf18e1f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x055525321eaf7d17bef7d88741bbba223cf18e1f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateVerifiedSlot ecrecovers and matches stored whiteListSigner (WhitelistVerifier.sol:125-126, 177), no 1271 selector, signer codeless, onlyOwner syncWhitelistSigner rewrites it"
  claims: "a56a8035e2961d0137a7f2c09ba713a858b8187eb80a8be9de2e2647183397bc"
related: []
---

## What happens

AccessPassMultiMint checks an ECDSA signature in validateVerifiedSlot and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. syncWhitelistSigner changes the signer.

## Evidence

- [validateVerifiedSlot](https://etherscan.io/address/0x012d271dada85af2619f9424d24f85d1512d3a33#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [syncWhitelistSigner](https://etherscan.io/address/0x012d271dada85af2619f9424d24f85d1512d3a33#code) changes the signer (through _setWhiteListSigner); only the owner can call it.
- The signer at the block is [0x0555…8e1f](https://etherscan.io/address/0x055525321eaf7d17bef7d88741bbba223cf18e1f), an account without code.

## Reviewer notes

### Mechanism

validateVerifiedSlot (contracts/WhitelistVerifier.sol, line 115) recovers a signer on line 125 and tests it on line 126 against the signer it keeps in storage (whiteListSigner() returns 0x055525321eaf7d17bef7d88741bbba223cf18e1f). Neither isValidSignature selector is in the code, so that account is never asked. _setWhiteListSigner (contracts/WhitelistVerifier.sol, line 97) writes it, called by syncWhitelistSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
