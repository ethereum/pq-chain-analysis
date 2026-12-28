---
id: bronpaymaster-1b41ffac-rotate-signer-before-migrating
format: 2
title: Bron paymaster stops sponsoring if its quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the quote signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  name: BronPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x1b41ffaca6450020e0e6c757db91fcbef327dce1#code
  copies: 2
  family: b22797544c6e62cbce16b6579fac13a9
  upgradeable: 'no'
  admin: '0xa5b7329fd4bb374672c4dda903ec4758c4be4ad7'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 5448
impact: liveness
action: Replace the quote signer with setVerifyingSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  file: project/contracts/BronPaymaster.sol
  line: 192
  has: bool sigOk = signature.length == 65 && verifyingSigner == ECDSA.recover(hash, signature);
  says: a quote counts only when ECDSA recovers the stored verifying signer
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  file: project/contracts/BronPaymaster.sol
  lines:
  - 197
  - 198
  has: validationData = _packValidationData(!(sigOk && capOk && bundlerOk), validUntil, validAfter);
  says: a failed signature sets the failure bit, so the EntryPoint rejects the operation
  for:
  - what
- id: setter
  source: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  file: project/contracts/BronPaymaster.sol
  lines:
  - 85
  - 87
  has: function setVerifyingSigner(address newSigner) external onlyOwner {
  says: the owner can replace the verifying signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  fn: owner()(address)
  is: '0xa5b7329fd4bb374672c4dda903ec4758c4be4ad7'
  says: the owner that can replace the signer
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xa5b7329fd4bb374672c4dda903ec4758c4be4ad7'
  min: 20
  says: the owner has sent transactions, so it is a live key
  for:
  - notes
- id: signer
  call: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  fn: verifyingSigner()(address)
  is: '0xfa0b384d00e7d62df4c5d79cfccb51381fe72ffd'
  says: the stored verifying signer
  for:
  - what
- id: signer-code
  code: '0xfa0b384d00e7d62df4c5d79cfccb51381fe72ffd'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: running
  call: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  fn: paused()(bool)
  is: false
  says: sponsorship is not paused
  for:
  - what
- id: deposit
  call: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  fn: getDeposit()(uint256)
  is: 461811168449972298
  says: the paymaster's ETH is its deposit at the EntryPoint
  for:
  - whose
- id: withdraw
  source: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  file: npm/accountabstraction@0.9.0/contracts/core/BasePaymaster.sol
  lines:
  - 118
  - 121
  has: ) public onlyOwner {
  says: only the owner withdraws the deposit
  for:
  - whose
- id: validate-sel
  bytecode: '0x1b41ffaca6450020e0e6c757db91fcbef327dce1'
  has: '52b7512c'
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
  call: "0x1b41ffaca6450020e0e6c757db91fcbef327dce1"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0xa5b7329fd4bb374672c4dda903ec4758c4be4ad7"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x1b41ffaca6450020e0e6c757db91fcbef327dce1"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b41ffac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x1b41ffac is BronPaymaster (verified), an ERC-4337 verifying paymaster: it sponsors gas only
    for quotes that ECDSA recovers to the stored verifyingSigner (line 192), with no ERC-1271 path; the signer has
    no code at the block, and the owner, a live key, replaces it with setVerifyingSigner. The study''s replay works
    under EIP-8151 alone and fails only with real code at the signer. PQ-17, INFORMATIONAL (re-rated from LOW);
    the EntryPoint deposit is the operator''s. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: line 192 recovers quotes only to stored verifyingSigner, no ERC-1271 path; setVerifyingSigner (line 85, onlyOwner) is the rotation the card says; all checks ok, none filed for this address"
  claims: "0694574ed6cbf8817984b628a8f768bc56b1381417f44aa719f9452df9d6c666"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored verifying signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "3c55891be82cccb80290b4a0d6251c4bc8d24b9f003496bc8aafaa5865cbb849"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "f18a2b430d519139c8550f899c512ed5e3cd3bb5278876bc4cdd714f56279b46"
related: []
---

## What happens

This paymaster pays gas for user operations that carry a price quote signed by its stored verifying signer, checked with ECDSA only. If that signer's account takes real code, every quote fails and sponsorship stops until the owner sets a new signer; no vouch can be set in the bundler's validation.

## Evidence

- The [verified source](https://etherscan.io/address/0x1b41ffaca6450020e0e6c757db91fcbef327dce1#code) accepts a quote only when ECDSA recovers the stored verifyingSigner; the owner can replace it with setVerifyingSigner.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (lines 176-219, whenNotPaused) parses the quote from paymasterAndData, hashes it with getHash and the EIP-191 prefix, and sets sigOk only when the signature is 65 bytes and ECDSA.recover returns verifyingSigner (line 192). On failure it returns validationData with the signature-failure bit (lines 197-198), so the EntryPoint rejects the operation. setVerifyingSigner (line 85, onlyOwner) replaces the signer through _setVerifyingSigner (lines 283-287), which refuses only the zero address. At the block the owner is an account without code that has sent 20 transactions, pendingOwner is zero, the paymaster is not paused and the signer is an account without code. The paymaster's ETH sits as its EntryPoint deposit (about 0.46 ETH), which only the owner withdraws (withdrawTo, onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: line 192 uses ECDSA.recover only.
- Ruled out: breaking by itself: the study's replay of a real sponsored transaction succeeds under EIP-8151 alone and fails only when the signer is given real code; the recovery uses the library's full-gas call, no fixed gas.
- Ruled out: a paused or closed path: paused() is false at the block and the signer is set; 5,448 transactions called the address in the 90 days to the block.
- Ruled out: another copy of this code (the row counts 2 addresses); this card covers this address only.
- Covered: the owner 0xa5b7…4ad7 replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
