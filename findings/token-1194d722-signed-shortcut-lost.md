---
id: token-1194d722-signed-shortcut-lost
format: 2
title: Users lose signed manager approvals if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; approveManager still grants the same right directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1194d7224ce651c5ef08d249e7f8e5a368e2a0c2"
  name: "Token"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1194d7224ce651c5ef08d249e7f8e5a368e2a0c2#code
  proxy_of: "0x6c5a4cc1f7dbef21afb2777aa03a3d508a8c5de4"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x28dad0d28f45e9564dddfdac1212395b0058b794"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have users whose accounts will take real code call approveManager directly instead of signing approvals.
evidence_level: source
checks:
- id: withsig
  source: "0x6c5a4cc1f7dbef21afb2777aa03a3d508a8c5de4"
  file: contracts/Token.sol
  lines: [243, 245]
  has: "if (signatory == address(0) || delegator != signatory) revert Errors.InvalidSignatory();"
  says: approveManagerWithSig recovers the signer with ecrecover and requires the delegator named in the call
  for: [what, evidence-1]
- id: direct
  source: "0x6c5a4cc1f7dbef21afb2777aa03a3d508a8c5de4"
  file: contracts/Token.sol
  lines: [216, 218]
  has: "_approveManager(msg.sender, manager, isAllowed);"
  says: approveManager does the same for the caller, with no signature
  for: [justification, action, evidence-2]
- id: withsig-foreign
  call: "0x1194d7224ce651c5ef08d249e7f8e5a368e2a0c2"
  data: "0x896f122c000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222"
  reverts_with: "0xba0e0fd5"
  says: a signature that does not recover the delegator reverts InvalidSignatory
  for: [what]
- id: direct-call
  call: "0x1194d7224ce651c5ef08d249e7f8e5a368e2a0c2"
  fn: approveManager(address,bool)()
  args: ["0x000000000000000000000000000000000000dead", "true"]
  from: "0x000000000000000000000000000000000000dead"
  is: ""
  says: a user's direct approveManager goes through at the block
  for: [justification, action, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: approveManagerWithSig recovers the delegator with ecrecover; approveManager grants the same right unsigned; matches signed-shortcut-lost."
  claims: "b588e13e5098273e14b8c2c5543a9a24e87d8dd3fc5344a8e4f5411ad0ab8826"
related: []
---

## What happens

This contract lets a user approve a manager of its position by an ECDSA signature, recovered with ecrecover and compared with the user. If the user's account takes real code, the signed approval stops working; approveManager still grants it directly.

## Evidence

- [approveManagerWithSig](https://etherscan.io/address/0x6c5a4cc1f7dbef21afb2777aa03a3d508a8c5de4#code) recovers the signer with ecrecover and requires the delegator named in the call.
- [approveManager](https://etherscan.io/address/0x6c5a4cc1f7dbef21afb2777aa03a3d508a8c5de4#code) grants the same right to the caller, with no signature.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy of Token 0x6c5a4cc1. approveManagerWithSig (lines 227-254) recovers the signer with ecrecover (line 243), requires it to be the delegator named in the call (line 245), checks the nonce and approves the manager for that delegator; approveManager (lines 216-218) does the same for msg.sender. Under EIP-8151 a user with real code is not recovered and has no ERC-1271 path, so it keeps only the direct call.

### Checks

- Header facts at block 26,590,000; row 444 of the post-snapshot proxy rows (#524), family `0x88a3f117`, alone in its family.
- eth_getCode at block 26,590,000: 1,115 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x6c5a4cc1f7dbef21afb2777aa03a3d508a8c5de4
- EIP-1967 admin slot at block 26,590,000: 0x28dad0d28f45e9564dddfdac1212395b0058b794
- Sourcify/Blockscout for 0x1194d7224ce651c5ef08d249e7f8e5a368e2a0c2: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x6c5a4cc1f7dbef21afb2777aa03a3d508a8c5de4: verified, name Token
- value at block 26,590,000: 0.00 ETH + 4 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation (task #561).
