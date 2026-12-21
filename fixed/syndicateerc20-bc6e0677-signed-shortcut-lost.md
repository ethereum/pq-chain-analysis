---
id: syndicateerc20-bc6e0677-signed-shortcut-lost
format: 2
title: SYNR holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation is lost, and only if a holder moves to real code; direct delegate still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc6e06778708177a18210181b073da747c88490a'
  name: SyndicateERC20
  code: verified
  code_url: https://etherscan.io/address/0xbc6e06778708177a18210181b073da747c88490a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1455
  whose: users
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Tell holders that delegateWithSig stops once their account takes real code; a direct delegate call keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0xbc6e06778708177a18210181b073da747c88490a'
  file: contracts/token/SyndicateERC20.sol
  line: 1086
  has: address signer = ecrecover(digest, v, r, s);
  says: delegateWithSig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: nonce
  source: '0xbc6e06778708177a18210181b073da747c88490a'
  file: contracts/token/SyndicateERC20.sol
  line: 1090
  has: require(_nonce == nonces[signer], "invalid nonce");
  says: the recovered address is checked only against its own nonce
  for:
  - justification
- id: apply
  source: '0xbc6e06778708177a18210181b073da747c88490a'
  file: contracts/token/SyndicateERC20.sol
  line: 1097
  has: __delegate(signer, _to);
  says: the signer's own voting power is delegated
  for:
  - evidence-1
  - what
  - whose
- id: delegate-fn
  source: '0xbc6e06778708177a18210181b073da747c88490a'
  file: contracts/token/SyndicateERC20.sol
  lines:
  - 1041
  - 1046
  has: __delegate(msg.sender, _to);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: features
  call: '0xbc6e06778708177a18210181b073da747c88490a'
  fn: features()(uint256)
  is: '103'
  says: features 0x67 include FEATURE_DELEGATIONS (0x20) and FEATURE_DELEGATIONS_ON_BEHALF (0x40)
  for:
  - action
  - justification
  - what
- id: sel-delegate
  selector: '0xbc6e06778708177a18210181b073da747c88490a'
  fn: delegate(address)
  says: delegate is in the runtime code
  for:
  - action
  - evidence-2
  - what
- id: sel-sig
  selector: '0xbc6e06778708177a18210181b073da747c88490a'
  fn: delegateWithSig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: delegateWithSig is in the runtime code
  for:
  - what
- id: no-1271
  says: the code never asks an account through ERC-1271
  selector: '0xbc6e06778708177a18210181b073da747c88490a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xbc6e06778708177a18210181b073da747c88490a'
  fn: symbol()(string)
  is: SYNR
  says: the token is SYNR
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc6e0677, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SyndicateERC20 (verified): delegateWithSig checks the signature only with ecrecover against the
    signer''s own nonce (lines 1086-1097), with no ERC-1271 selector; the direct delegate() (lines 1041-1046) does
    the same delegation, and features() reads 103 at the block, which turns both on. Moved rotate-signer-before-migrating
    LOW -> signed-shortcut-lost INFORMATIONAL PQ-19, liveness: no stored key is checked. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateWithSig recovers signer via ecrecover (SyndicateERC20.sol:1086), no ERC-1271; direct delegate (1041-1046) stays open; features()=0x67 enables both on the node"
  claims: "446f39e0f98cf0623859f9348f5a823dbdb83b3a086a71bded0e9d0c14b02652"
related: []
---

## What happens

The SYNR token lets a holder delegate its voting power with an ECDSA-signed message or with a direct delegate call; both are switched on at the block. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- [delegateWithSig](https://etherscan.io/address/0xbc6e06778708177a18210181b073da747c88490a#code) recovers the signer with ECDSA and moves that signer's own votes; it never asks the account.
- [delegate](https://etherscan.io/address/0xbc6e06778708177a18210181b073da747c88490a#code) moves the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateWithSig (SyndicateERC20.sol, lines 1065-1098) requires FEATURE_DELEGATIONS_ON_BEHALF, builds an EIP-712 digest of (delegate, nonce, expiry), recovers the signer with ecrecover, requires it non-zero with a matching nonce and an unexpired deadline, then calls __delegate(signer, _to). The recovered address is the holder whose voting power moves; no stored key is involved. delegate (lines 1041-1046) requires FEATURE_DELEGATIONS and calls __delegate(msg.sender, _to). features() returns 103 (0x67) at the block, which includes both 0x20 and 0x40.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer key that must be rotated (the old row's claim): the recovered address is compared only with the nonce of that same address and becomes the delegator (lines 1086-1097); updateRole manages roles that delegateWithSig never reads.
- Ruled out: an ERC-1271 path for holders with code: the runtime code does not contain the selector 0x1626ba7e.
- Ruled out: a disabled direct path: features() is 103, so FEATURE_DELEGATIONS (0x20) is on; an access manager could switch it off later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
