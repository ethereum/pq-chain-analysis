---
id: kyfv2-0e96fc0c-rotate-signer-before-migrating
format: 2
title: Dormant ARC KYFV2 stops verifying if its verifier's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant; breaks only if a verifier the owner sets takes real code, and the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  name: KYFV2
  project: arcx
  code: verified
  code_url: https://etherscan.io/address/0x0e96fc0c76b5f5013d28150e273035310648e08e#code
  copies: 3
  family: bf1541bc0afaffbefd395e174f19fabb
  upgradeable: 'no'
  admin: '0xe4fbf25aa95363eff2ff6459476763b34f7c190b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier with setVerifier before that key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  file: KYFV2.sol
  lines:
  - 225
  - 230
  has: address recoveredAddress = ecrecover(
  says: verify recovers the signer of the user's digest with ecrecover, with no gas argument
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  file: KYFV2.sol
  lines:
  - 232
  - 235
  has: recoveredAddress == verifier,
  says: verify reverts unless the recovered address equals the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: mark
  source: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  file: KYFV2.sol
  line: 237
  has: isVerified[_user] = true;
  says: the only line that marks a user verified, inside verify
  for:
  - what
- id: capcheck
  source: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  file: KYFV2.sol
  lines:
  - 205
  - 208
  has: count < hardCap,
  says: verify requires count below hardCap
  for:
  - justification
  - what
- id: setverifier
  source: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  file: KYFV2.sol
  lines:
  - 266
  - 274
  has: verifier = _verifier;
  says: setVerifier, owner only, replaces the verifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setcap
  source: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  file: KYFV2.sol
  lines:
  - 276
  - 284
  has: hardCap = _hardCap;
  says: setHardCap, owner only, sets the cap
  for:
  - what
- id: team
  source: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  file: KYFV2.sol
  line: 15
  has: https://github.com/arcxgame/contracts/blob/master/contracts/global/KYFV2.sol
  says: the verified source names ARC's repository as its origin
  for:
  - project
  - what
- id: verifier
  call: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  fn: verifier()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the verifier is unset
  for:
  - evidence-2
  - justification
  - what
- id: hardcap
  call: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  fn: hardCap()(uint256)
  is: 0
  says: the cap is 0
  for:
  - evidence-2
  - justification
  - what
- id: count
  call: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  fn: count()(uint256)
  is: 0
  says: count is 0
  for:
  - notes
- id: sim
  call: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  fn: verify(address,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Hard cap reached
  says: verify reverts on the cap at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  fn: owner()(address)
  is: '0xe4fbf25aa95363eff2ff6459476763b34f7c190b'
  says: the owner who can call setVerifier and setHardCap
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xe4fbf25aa95363eff2ff6459476763b34f7c190b'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0xe4fbf25aa95363eff2ff6459476763b34f7c190b'
  is: 550
  says: the owner has sent 550 transactions
  for:
  - justification
  - what
- id: ownernonce-deploy
  nonce: '0xe4fbf25aa95363eff2ff6459476763b34f7c190b'
  is: 7
  at: 10773895
  says: the owner had sent 7 transactions at the deployment block
  for:
  - notes
- id: before
  code: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  is: empty
  at: 10773894
  says: no code at block 10,773,894
  for:
  - notes
- id: deployed
  code: '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  is: contract
  at: 10773895
  says: the contract exists from block 10,773,895
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0e96fc0c76b5f5013d28150e273035310648e08e'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0e96fc0c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KYFV2 (ARC) at 0x0e96fc0c: verify ecrecovers an eth-signed hash of the user address and requires
    it to equal the stored verifier, then sets isVerified and increments count; no ERC-1271, no other way to mark
    a user verified. setVerifier and setHardCap are onlyOwner. At block 26,438,999 verifier is zero, hardCap 0,
    count 0, so verify reverts ''Hard cap reached'' (simulated). Owner 0xe4fb...190b is an EOA with an EIP-7702
    delegation, nonce 550 (7 at deployment block 10,773,895), so it can restart the contract. Holds no ETH. Dormant,
    INFORMATIONAL PQ-17 migration notice: replace the verifier before its account takes real code. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only verification and owner-controlled rotation; pinned reads establish dormancy with a live owner able to reopen it, and no duplicate is filed."
  claims: "52a9858db7d1cadf6dad95495db28814bbd21fc2cb70a18a634024083a7169f6"
related: []
---

## What happens

ARC's KYFV2 marks a user verified only with an ECDSA signature from its stored verifier. At block 26,438,999 the verifier is unset and the cap is 0, so verify reverts; the owner can set both. If a set verifier's account takes real code, verify reverts until the owner sets a new verifier.

## Evidence

- [verify](https://etherscan.io/address/0x0e96fc0c76b5f5013d28150e273035310648e08e#code) requires the ECDSA recovery to equal the stored verifier; setVerifier, owner only, replaces it.
- verifier() is the zero address and hardCap() is 0 at block 26,438,999, so [verify](https://etherscan.io/address/0x0e96fc0c76b5f5013d28150e273035310648e08e#code) reverts.

## Reviewer notes

### Mechanism

verify (lines 196-242) requires count < hardCap and an unverified user, hashes the user address into an eth-signed digest, recovers it with ecrecover (line 225) and requires the result to equal the stored verifier (line 233); it then sets isVerified for the user and increments count. Under EIP-8151 a verifier whose account has real code makes ecrecover return zero, which differs from the non-zero verifier, so verify reverts with 'Invalid signature'; an EIP-7702 delegation still recovers. setVerifier (lines 266-274) and setHardCap (lines 276-284) are owner only. At block 26,438,999 verifier is the zero address, hardCap and count are 0, so verify reverts with 'Hard cap reached'. The owner 0xe4fb...190b holds an EIP-7702 delegation and has sent 550 transactions, 543 since the contract's deployment at block 10,773,895, and can set a verifier and a cap.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: verify compares only the ecrecover result with verifier (line 233).
- Ruled out: a direct way to mark a user verified: isVerified is set true only at line 237, inside verify; the owner functions remove users or change settings.
- Ruled out: a path closed for good: the owner is an account with an EIP-7702 delegation, not real code, that can call setVerifier and setHardCap.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with no gas argument (line 225).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
