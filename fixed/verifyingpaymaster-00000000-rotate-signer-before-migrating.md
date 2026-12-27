---
id: verifyingpaymaster-00000000-rotate-signer-before-migrating
format: 2
title: Paymaster's verifying signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Sponsorship stops if the signer takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000804ff442be7d200445362c46a008add'
  name: VerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x084d630715520df7be84ed75cf7b5b4744669868#code
  proxy_of: '0x084d630715520df7be84ed75cf7b5b4744669868'
  copies: 3
  family: f441c4cb49a72abfcfc0ccbd58df3d5d
  upgradeable: 'yes'
  admin: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26337
impact: liveness
action: Replace the verifying signer with updateVerifyingSigner before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x000000000804ff442be7d200445362c46a008add'
  fn: verifyingSigner()(address)
  is: '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  says: the stored verifying signer
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x000000000804ff442be7d200445362c46a008add'
  fn: owner()(address)
  is: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  says: the owner that can replace the signer
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  min: 127
  says: the owner key has sent transactions
  for:
  - justification
- id: rotate
  selector: '0x084d630715520df7be84ed75cf7b5b4744669868'
  fn: updateVerifyingSigner(address)
  says: the implementation has a function that replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: validate
  selector: '0x084d630715520df7be84ed75cf7b5b4744669868'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the implementation is an ERC-4337 v0.7 paymaster
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x084d630715520df7be84ed75cf7b5b4744669868'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call in the implementation
  for:
  - evidence-1
- id: entry
  call: '0x000000000804ff442be7d200445362c46a008add'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the entry point that calls the paymaster
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x000000000804ff442be7d200445362c46a008add'
  fn: updateVerifyingSigner(address)()
  args: &id001
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  is: []
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x000000000804ff442be7d200445362c46a008add'
  fn: updateVerifyingSigner(address)()
  args: *id001
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0804ff44, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VerifyingPaymaster behind an EIP-1967 proxy (implementation 0x084d6307, verified): sponsorship
    needs an ECDSA signature from one stored verifying signer, no ERC-1271; the owner, a live key account, replaces
    it with updateVerifyingSigner. Re-rated from LOW to INFORMATIONAL PQ-17; a candidate on bytecode checks. The
    refuter agrees. The card check rejected the first header (code ''decompiled'', no name) and then the notes''
    ''unverified implementation'': both now say verified, VerifyingPaymaster.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and the verified source (VerifyingPaymaster.sol lines 112, 221, 289, 333) show sponsorship recovers an ECDSA signature compared with the stored verifyingSigner, which the owner (a live key account) can replace with updateVerifyingSigner; that fits PQ-17, migration-notice, INFORMATIONAL, impact liveness."
  claims: "a4f48869b53c0c4ce61df6cc2aa34d169529ec4c1e58120b8c0caa9c69a91ee4"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored or fixed signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "d34b19271729d6cd67f9f0158216a734bc661c959249df1c60262c880c6e4aba"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: updateVerifyingSigner (0x93b94121) is owner-only behind the proxy; the live owner replaces the signer by a direct call; owner call returns empty, a stranger reverts (new checks ok)."
  claims: "328281a99a26ba2c34dcbb5b5b9eb6dd91992a272165fe023c49546e5e9a460a"
related: [entrypoint-4337084d-bundle-signer-code]
---

## What happens

This paymaster sponsors user operations only when a stored signer signs them with ECDSA. If that signer's account takes real code, sponsoring stops until the owner sets another signer: the recovery runs before any code of the signer. An EIP-7702 delegation keeps working.

## Evidence

- [Implementation code](https://etherscan.io/address/0x084d630715520df7be84ed75cf7b5b4744669868#code) has verifyingSigner, updateVerifyingSigner and validatePaymasterUserOp, and no ERC-1271 call.

## Reviewer notes

### Mechanism

VerifyingPaymaster, a verified implementation behind an EIP-1967 proxy; the checks read its bytecode. validatePaymasterUserOp (0x52b7512c) is callable only by the stored entry point; it hashes the operation with the paymaster data and recovers a 65-byte ECDSA signature, compared with verifyingSigner (storage slot 1). updateVerifyingSigner (0x93b94121) lets the owner set a new non-zero signer. The owner is an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation bytecode has no 0x1626ba7e selector.
- Ruled out: an unset signer: verifyingSigner is a non-zero account with no code at the block.
- Ruled out: a dead owner: owner() is an account with no code and a nonce of at least 127.

### Questions

- Whose funds back the sponsorship (the paymaster's deposit at the entry point) is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: #5704 ruling (AGENTS.md ruling 1 of 2026-12-23): the live owner replaces the signer by a direct call behind an owner check, so the card is covered; unfixed dropped.
