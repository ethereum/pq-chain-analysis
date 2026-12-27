---
id: candidepaymaster09v4-ca944fb7-rotate-signer-before-migrating
format: 2
title: 'CandidePaymaster09V4: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca944fb73fa5191969014ded9bb075381d59c7de'
  name: CandidePaymaster09V4
  code: verified
  code_url: https://etherscan.io/address/0xca944fb73fa5191969014ded9bb075381d59c7de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3cfdc212769c890907bce93d3d8c2c53de6a7a89'
value:
  usd: 6
  basis: held
  whose: operator
activity:
  txs_90d: 1823
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xca944fb73fa5191969014ded9bb075381d59c7de'
  file: project/contracts/CandidePaymaster09V4.sol
  line: 123
  has: if (owner() != _hash.recover(paymasterSignature)) {
  says: _validatePaymasterUserOp recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xca944fb73fa5191969014ded9bb075381d59c7de'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xca944fb73fa5191969014ded9bb075381d59c7de'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xca944fb73fa5191969014ded9bb075381d59c7de'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xca944fb73fa5191969014ded9bb075381d59c7de'
  fn: owner()(address)
  is: '0x3cfdc212769c890907bce93d3d8c2c53de6a7a89'
  says: Its owner is 0x3cfdc212769c890907bce93d3d8c2c53de6a7a89 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3cfdc212769c890907bce93d3d8c2c53de6a7a89'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x89b2d7b2876a6db04e6df5e119eb8c65833403dfc3749899ada6824bd5df51ce'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: validate-sel
  bytecode: '0xca944fb73fa5191969014ded9bb075381d59c7de'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: whose
  call: '0xca944fb73fa5191969014ded9bb075381d59c7de'
  fn: withdrawTo(address,uint256)()
  args:
  - '0x3cfdc212769c890907bce93d3d8c2c53de6a7a89'
  - 1
  from: '0x3cfdc212769c890907bce93d3d8c2c53de6a7a89'
  is: ''
  says: the owner can withdraw the EntryPoint deposit, so what the paymaster holds is the operator's
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0xca944fb73fa5191969014ded9bb075381d59c7de"
  data: "0xf2fde38b000000000000000000000000abababababababababababababababababababab"
  from: "0x3cfdc212769c890907bce93d3d8c2c53de6a7a89"
  is: "0x"
  says: the owner replaces the signer by a direct call (transferOwnership), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0xca944fb73fa5191969014ded9bb075381d59c7de"
  data: "0xf2fde38b000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call and the new owner's acceptOwnership the contract reads the new signer"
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
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers its owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "4a6b828aaed0d27a4bd6b784452fe913b78f882e2e5b91db4e71b5682fc436bb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "a7ab2469d8d525a3f9089f71030574958d1fe09cfbd1c4b759342a0ee038f6b2"
related: []
---

## What happens

CandidePaymaster09V4 checks an ECDSA signature in _validatePaymasterUserOp and accepts only its owner; transferOwnership changes the signer. If that account takes real code its signatures are refused; the check runs in the bundler's transaction, before the signer's code can, so no vouch can be set.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0xca944fb73fa5191969014ded9bb075381d59c7de#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0xca944fb73fa5191969014ded9bb075381d59c7de#code) changes the signer.
- The signer at the block is [0x3cfd…7a89](https://etherscan.io/address/0x3cfdc212769c890907bce93d3d8c2c53de6a7a89), an account without code.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (project/contracts/CandidePaymaster09V4.sol, line 83) recovers a signer on line 123 and tests it on line 123 against its owner (owner() returns 0x3cfdc212769c890907bce93d3d8c2c53de6a7a89). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-11-18, recovering 0x3cfd…7a89; 1,823 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.
- Covered: the owner 0x3cfd…7a89 replaces the signer by transferOwnership, a direct call, then acceptOwnership from the new one (its owner is its signer) (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
