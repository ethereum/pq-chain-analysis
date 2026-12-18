---
id: escrowedilluvium2-7e77dcb1-signed-shortcut-lost
format: 2
title: sILV2 holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Signed delegation stops for holders whose accounts take real code; they can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e77dcb127f99ece88230a64db8d595f31f1b068'
  name: EscrowedIlluvium2
  code: verified
  code_url: https://etherscan.io/address/0x7e77dcb127f99ece88230a64db8d595f31f1b068#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 151
  basis: held
activity:
  txs_90d: 190
impact: liveness
action: Tell holders whose accounts take real code to delegate their votes with delegate() instead of signing a
  delegation.
evidence_level: source
checks:
- id: recover
  source: '0x7e77dcb127f99ece88230a64db8d595f31f1b068'
  file: contracts/EscrowedIlluvium2.sol
  line: 945
  has: address signer = ecrecover(digest, v, r, s);
  says: delegateWithSig recovers the signer of the delegation with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signer-delegates
  source: '0x7e77dcb127f99ece88230a64db8d595f31f1b068'
  file: contracts/EscrowedIlluvium2.sol
  line: 956
  has: __delegate(signer, _to);
  says: the recovered signer's voting power is delegated
  for:
  - evidence-1
  - what
- id: direct
  source: '0x7e77dcb127f99ece88230a64db8d595f31f1b068'
  file: contracts/EscrowedIlluvium2.sol
  lines:
  - 907
  - 912
  has: __delegate(msg.sender, _to);
  says: delegate lets the caller delegate its own voting power without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: features
  call: '0x7e77dcb127f99ece88230a64db8d595f31f1b068'
  fn: isFeatureEnabled(uint256)(bool)
  args:
  - 96
  is: true
  says: both delegation features (0x20 direct, 0x40 by signature) are enabled at the block
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e77dcb1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EscrowedIlluvium2 (verified): the only signature check, delegateWithSig, recovers the holder''s
    own key with ecrecover (no stored signer, no ERC-1271), so the old rotate-signer claim was wrong: moved to signed-shortcut-lost.
    Both delegation features are on (features 0xffff); delegate() stays open directly. Holds 151.1 USDT. PQ-19,
    INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EscrowedIlluvium2 (verified): the only signature check, delegateWithSig, recovers the holder's own key with ecrecover (no stored signer, no ERC-1271), so the old rotate-signer claim was wrong: move..."
  claims: "63c3554bc5aeae31298df34bfb1fb8cbfad7acb9e6a2a69a844b73dfc6d4ac9f"
related: []
---

## What happens

This token lets a holder delegate its voting power by an ECDSA signature that anyone submits, or by calling delegate itself. A holder whose account takes real code can no longer sign a delegation; an EIP-7702 delegation keeps working, and the direct call stays open.

## Evidence

- [delegateWithSig](https://etherscan.io/address/0x7e77dcb127f99ece88230a64db8d595f31f1b068#code) recovers the signer with ecrecover and moves that signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateWithSig (EscrowedIlluvium2.sol, lines 931-957) requires FEATURE_DELEGATIONS_ON_BEHALF (0x40), builds an EIP-712 digest, recovers the signer with ecrecover (line 945), checks it is non-zero, its nonce and the expiry, and calls __delegate(signer, _to). It has no ERC-1271 branch. delegate (lines 907-912) requires FEATURE_DELEGATIONS (0x20) and calls __delegate(msg.sender, _to), so the same act stays open to any account, with or without real code. At block 26,438,999 features() is 65535 (0xFFFF), so both flags are on and the signed path is open. updateFeatures (AccessControl.sol, lines 101-104) goes through updateRole, which requires ROLE_ACCESS_MANAGER (line 122): a holder of that role can switch either flag; which addresses hold it is not read here (it needs RoleUpdated logs). The only recovery in the code is this one; approve has no permit beside it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old root issue (a stored signer key that a function replaces): the recovered address is the token holder itself, compared with nothing stored except its own nonce (lines 945-956); updateRole sets roles, not a signing key, so this is a signed shortcut beside a direct call.
- Ruled out: an ERC-1271 path for holders with code: delegateWithSig has none (lines 931-957).
- Ruled out: a closed path: features() is 65535 at the block, so delegations on behalf (0x40) and direct delegations (0x20) are both enabled.
- Ruled out: a permit: the token has no permit function; approve (line 594) takes no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
