---
id: contract-fb210ac2-single-signer
format: 2
title: "One key signs and sends every payout of a new token bridge"
status: confirmed
severity: LOW
justification: "A forged signature pays only if the owner's account sends it, and the admin can name a safe owner by one call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-28
block: 26726400
contract:
  address: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfb210ac2267dd2f515094282ee2e19ba9ad1acea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Name accounts with post-quantum signing as owner and admin before the bridge takes deposits."
evidence_level: executed
checks:
- id: "minimum"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  fn: "minSignsRequired()(uint256)"
  is: 1
  says: "one signature is enough"
  for: [what, evidence-1, notes]
- id: "signer"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  fn: "signerKey(address)(bool)"
  args: ["0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"]
  is: true
  says: "the deployer key is an approved signer"
  for: [what, evidence-1, notes]
- id: "accepts"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0x1bbdca650000000000000000000000009999999999999999999999999999999999999999000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041ce38fd73d137ebec99f1ff9d206b552edabbf817d3e9c608bd7cf8dc9973073c27ff9eda09267e901566cdf0815fed53fb34d14e5fb05fe0e6d4aa03863ab8331c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  override:
    "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea":
      stateDiff:
        "0x2d75adb8870f47add392db9de2f97f8c9baa0b730efcf1cd112bf454a3f1e46f": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with a test key as approved signer, an unlock on its one signature passes"
  for: [what, evidence-1, notes]
- id: "refuses"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0x1bbdca650000000000000000000000009999999999999999999999999999999999999999000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041ce38fd73d137ebec99f1ff9d206b552edabbf817d3e9c608bd7cf8dc9973073c27ff9eda09267e901566cdf0815fed53fb34d14e5fb05fe0e6d4aa03863ab8331c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  reverts_with: "Signature Verification Failed"
  says: "without that, the same call is refused"
  for: [evidence-1, notes]
- id: "owner-only"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0x1bbdca650000000000000000000000009999999999999999999999999999999999999999000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041ce38fd73d137ebec99f1ff9d206b552edabbf817d3e9c608bd7cf8dc9973073c27ff9eda09267e901566cdf0815fed53fb34d14e5fb05fe0e6d4aa03863ab8331c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea":
      stateDiff:
        "0x2d75adb8870f47add392db9de2f97f8c9baa0b730efcf1cd112bf454a3f1e46f": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "Not the owner"
  says: "another account cannot use the same accepted signature"
  for: [what, evidence-2, justification]
- id: "admin"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  fn: "admin()(address)"
  is: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  says: "the admin is the same account"
  for: [what, justification, notes]
- id: "owner"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  fn: "owner()(address)"
  is: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  says: "the owner is the same account"
  for: [what, notes]
- id: "plain"
  code: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  is: empty
  says: "it is an account with no code"
  for: [what, notes]
- id: "move"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0xa6f9dae10000000000000000000000009999999999999999999999999999999999999999"
  from: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  is: "0x"
  says: "the admin can name another owner"
  for: [evidence-2, justification, action]
- id: "move-other"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0xa6f9dae10000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Not the admin"
  says: "another account cannot"
  for: [notes]
- id: "empty"
  call: "0xe0b0c16038845bed3fcf70304d3e167df81ce225"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"]
  is: 0
  says: "the bridge holds none of its token"
  for: [what, notes]
- id: "no-mint"
  call: "0xe0b0c16038845bed3fcf70304d3e167df81ce225"
  data: "0x40c10f19000000000000000000000000fb210ac2267dd2f515094282ee2e19ba9ad1acea0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  reverts_with: "Ownable: caller is not the owner"
  says: "the token refuses a mint asked by this bridge"
  for: [notes]
- id: "admin-moves"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0x8f2839700000000000000000000000009999999999999999999999999999999999999999"
  from: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  is: "0x"
  says: "the admin can hand its own role to another account"
  for: [justification, action, notes]
- id: "admin-moves-other"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0x8f2839700000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Not the admin"
  says: "another account cannot"
  for: [justification, notes]
- id: "signer-adds"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0xeb12d61e0000000000000000000000009999999999999999999999999999999999999999"
  from: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  is: "0x"
  says: "the admin adds a signer by a direct call"
  for: [notes]
- id: "signer-drops"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0xe0a2f01f00000000000000000000000000a3b4f0688734ef0c6086f126b12d5ffe2070dc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  is: "0x"
  says: "the admin switches a signer off by a direct call"
  for: [notes]
- id: "signer-drops-other"
  call: "0xfb210ac2267dd2f515094282ee2e19ba9ad1acea"
  data: "0xe0a2f01f00000000000000000000000000a3b4f0688734ef0c6086f126b12d5ffe2070dc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Not the admin"
  says: "another account cannot change a signer"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks pass; changeAdmin works from the admin and is refused to others, so the owner-and-admin hand-over the action names is shown, and signer add/drop is backed; LOW holds."
  claims: "672b6dd8e1091d692480bf4db486949b802f485f9d995a1d808458980bed8234"
related:
- bridgeeth-4b301fb9-signer-quorum
---

## What happens

This bridge locks a token for users and pays it back on one ECDSA signature by an approved signer. Only the owner may send a payout. Signer, owner and admin are one plain account, so whoever derives its key can release all that users lock. Nothing is locked yet.

## Evidence

- In a simulation with a test key as signer, [the bridge](https://etherscan.io/address/0xfb210ac2267dd2f515094282ee2e19ba9ad1acea#code) credits a payout on that one signature; without the approval it refuses.
- [The bridge](https://etherscan.io/address/0xfb210ac2267dd2f515094282ee2e19ba9ad1acea#code) refuses the same signature from any account but the owner, and its admin can name another owner by one call.

## Reviewer notes

### Mechanism

Unverified code, read as bytecode; its functions are those of the verified BridgeEth at 0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8, which has its own entry. unlock takes a call from owner() only, counts the ECDSA signatures over the id and credits the user; claimTokens then pays. The signature covers the id alone, not the user or the amount. When a payout exceeds what is locked it asks the token to mint, and the token refuses that to this bridge.

Rated LOW: signatures stay forgeable, but once the owner is an account that signs post-quantum, a forged one is no use, and one known operator makes that change. The admin account needs the same move.

### Checks

- eth_getCode at block 26,726,400: 7,757 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,726,400: 0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc
- Sourcify and Etherscan for 0xfb210ac2267dd2f515094282ee2e19ba9ad1acea: not verified
- value at block 26,726,400: 0.00 ETH + 0 priced tokens = $0
- Its signer under EIP-8151 is covered: the admin adds or drops signers by a direct call.
- The same deployer made 0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa for USDT 5,386 blocks earlier; its code differs in length and it isn't covered here.
- The admin's list of functions names no upgrade; the code is not a proxy.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726400.
- 2026-12-28: filed for #5973, a lead from session 46d3.
- 2026-12-28: added checks that the admin role itself can be handed over and that only the admin changes signers, asked by the census on #6017.
