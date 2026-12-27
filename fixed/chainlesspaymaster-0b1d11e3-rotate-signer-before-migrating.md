---
id: chainlesspaymaster-0b1d11e3-rotate-signer-before-migrating
format: 2
title: 'ChainlessPaymaster: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b1d11e34e3e8a6e3958b7657fc335f9505a64a4'
  name: ChainlessPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x3902133c2a39295ad7e70170548a576a9919c2c2#code
  proxy_of: '0x3902133c2a39295ad7e70170548a576a9919c2c2'
  copies: 2
  family: 96d059873da819174911f1fc2223fc21
  upgradeable: 'yes'
  admin: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3902133c2a39295ad7e70170548a576a9919c2c2'
  file: src/Paymaster.sol
  line: 106
  has: address signedBy = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(msgHash), signature);
  says: validatePaymasterUserOp recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3902133c2a39295ad7e70170548a576a9919c2c2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3902133c2a39295ad7e70170548a576a9919c2c2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3902133c2a39295ad7e70170548a576a9919c2c2'
  file: src/Paymaster.sol
  line: 108
  has: if (signedBy != signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3902133c2a39295ad7e70170548a576a9919c2c2'
  file: src/Paymaster.sol
  line: 228
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0b1d11e34e3e8a6e3958b7657fc335f9505a64a4'
  fn: signer()(address)
  is: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  says: The signer it keeps in storage is 0x18d53b8a3b31a247604ab8aec13980688e8d8294 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: validate-sel
  bytecode: '0x3902133c2a39295ad7e70170548a576a9919c2c2'
  has: 'f465c77e'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x0b1d11e34e3e8a6e3958b7657fc335f9505a64a4"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0x18d53b8a3b31a247604ab8aec13980688e8d8294"
  is: "0x"
  says: the owner replaces the signer by a direct call (setSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x0b1d11e34e3e8a6e3958b7657fc335f9505a64a4"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "0664c4fa1f78ec9b45ecd66e11b3746579d75f553ef1f07774c118dd441865c9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "7387c16fb10f8128cb2591f2d167058722099c6c429d53c19ab49ea0101a142c"
related: []
---

## What happens

ChainlessPaymaster checks an ECDSA signature in validatePaymasterUserOp and accepts only the signer it keeps in storage; setSigner changes it. If that account takes real code its signatures are refused; no vouch can be set in the bundler's validation.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0x3902133c2a39295ad7e70170548a576a9919c2c2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x3902133c2a39295ad7e70170548a576a9919c2c2#code) changes the signer; only the owner can call it.
- The signer at the block is [0x18d5…8294](https://etherscan.io/address/0x18d53b8a3b31a247604ab8aec13980688e8d8294), an account without code.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (src/Paymaster.sol, line 85) recovers a signer on line 106 and tests it on line 108 against the signer it keeps in storage (signer() returns 0x18d53b8a3b31a247604ab8aec13980688e8d8294). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/Paymaster.sol, line 228) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; 2 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.
- Covered: the owner 0x18d5…8294 replaces the signer by setSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
