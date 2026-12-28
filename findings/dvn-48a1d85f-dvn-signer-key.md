---
id: dvn-48a1d85f-dvn-signer-key
format: 2
title: "LayerZero message verifier rests on one key an attacker could forge"
status: confirmed
severity: MEDIUM
justification: "One forged key approves any message; its users can drop it, but no post-quantum verifier exists to switch to."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a#code
  proxy_of:
  copies: 68
  family: '0xd0ea859fedd3f99f736b36d9dd4e2c59a9297182bb2a5c66cd627f537fa9e99b'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Replace this verifier by one that checks a post-quantum signature, and have the applications that list it switch."
evidence_level: executed
checks:
- id: "recover"
  source: "0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "each signature is recovered with ECDSA.tryRecover, which calls ecrecover"
  for: [what, evidence-1, justification, notes, action]
- id: "admin-by-signature"
  source: "0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a"
  file: "contracts/uln/dvn/DVN.sol"
  line: 137
  has: "function quorumChangeAdmin(ExecuteParam calldata _param) external {"
  says: "anyone may submit the signed call that names a new administrator"
  for: [evidence-1, notes]
- id: "execute"
  source: "0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a"
  file: "contracts/uln/dvn/DVN.sol"
  line: 176
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: "an administrator submits the signed approvals"
  for: [evidence-1, notes]
- id: "quorum"
  call: "0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a"
  fn: "quorum()(uint64)"
  is: 1
  says: "one signature is enough"
  for: [what, evidence-1, justification, notes]
- id: "size"
  call: "0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a"
  fn: "signerSize()(uint64)"
  is: 1
  says: "the signer list has 1 address"
  for: [what, notes]
- id: "signers"
  call: "0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a"
  fn: "getSigners()(address[])"
  is: ["0x8b5202f9b6498aeb89e1c6e130e3865d05dd00bd"]
  says: "the current signers"
  for: [notes]
- id: "forge"
  call: "0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a"
  data: "0xf3b4ebd00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006500000000000000000000000048a1d85fa0c2279285c0e5b22a2b684d603bf92a00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000041cfdeb5331c205c53b2ba3f4dcf8469e7c2a1b29fa756141927b18b3bb01e06473f4a1056942e5a4473d7d6238b3206b49cf9728ecbb56c6a56e19d96f8fcccec1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a": {"stateDiff": {"0x303866c57e9aadae03db9815978b6b026d4b836aeff73fdcd88da210c5b735fc": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "with a test key on the signer list, any account that holds the signature becomes administrator"
  for: [what, evidence-1, justification, notes]
- id: "forge-refused"
  call: "0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a"
  data: "0xf3b4ebd00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006500000000000000000000000048a1d85fa0c2279285c0e5b22a2b684d603bf92a00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000041cfdeb5331c205c53b2ba3f4dcf8469e7c2a1b29fa756141927b18b3bb01e06473f4a1056942e5a4473d7d6238b3206b49cf9728ecbb56c6a56e19d96f8fcccec1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x15ecadee"
  says: "without that change of the signer list the same call is refused"
  for: [what, evidence-1, justification, notes]
- id: "config-e87f"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e87fb1e8e0deb5f5ac388965d202002cb7432f94000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000048a1d85fa0c2279285c0e5b22a2b684d603bf92a0000000000000000000000000000000000000000000000000000000000000000"
  says: "message counter 0xe87fb1e8, endpoint 30110: 1 verifiers required, 0 of 0 optional ones; this one is required"
  for: [what, justification, notes, whose, evidence-2]
- id: "lib-e87f"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe87fb1e8e0deb5f5ac388965d202002cb7432f94", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "messages from that endpoint come through the library that holds this configuration"
  for: [notes, evidence-2]
- id: "delegate-e87f"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe87fb1e8e0deb5f5ac388965d202002cb7432f94"]
  is: "0x45813da61888a9908938f40604a87eab8e608447"
  says: "the account that can change the settings of message counter 0xe87fb1e8"
  for: [justification, action, notes, evidence-3]
- id: "drop-e87f"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e87fb1e8e0deb5f5ac388965d202002cb7432f94000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x45813da61888a9908938f40604a87eab8e608447"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [justification, action, notes, evidence-3]
- id: "drop-other-e87f"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e87fb1e8e0deb5f5ac388965d202002cb7432f94000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  says: "the same call from another account is refused"
  for: [justification, action, notes, evidence-3]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ac94-7bcf-754a-9072-ea4a5ab734dd, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quorum 1 on DVN.sol; the OmniCounter is the only application requiring it, and its owner's setConfig without it passes"
  claims: "554419b58ea16102cbc5ef52f574e6f3a0f1aa3d94f97f457eab23ecfebb9b88"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one ECDSA signer approves packets (DVN.sol:176; MultiSig.sol:94-104); a verifier is rated by design, as any app can require it (#5863): MEDIUM"
  claims: "65dd2d109e6457f484bf309618ef64e5f1734ee038e8ac810043408dc546e1ab"
related: []
---

## What happens

This LayerZero verifier approves cross-chain messages on one ECDSA signature. A quantum attacker who derives the key can approve fake ones. One message counter, a test application that holds no token, trusts it alone. A fake message changes its count and takes nothing.

## Evidence

- The [verifier](https://etherscan.io/address/0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a#code) accepts one signature, checked with ecrecover, to approve messages or to name a new administrator.
- [The counter](https://etherscan.io/address/0xe87fb1e8e0deb5f5ac388965d202002cb7432f94) accepts a message from Arbitrum on the approval of this verifier alone.
- [The counter's owner](https://etherscan.io/address/0x45813da61888a9908938f40604a87eab8e608447) can drop this verifier by a setter call.

## Reviewer notes

### Mechanism

DVN.execute (ADMIN_ROLE, DVN.sol line 176) checks MultiSig.verifySignatures: exactly quorum x 65 bytes (line 94), each slice recovered with ECDSA.tryRecover (line 104), signers ascending and on the stored list. It then makes the signed call, in practice ReceiveUln302.verify. quorumChangeAdmin (line 137) is open to anyone who holds the signatures and names a new administrator, so the signer keys are enough for both. setSigner is onlySelf and takes an address, so new signers are ECDSA keys too.

0xe87fb1e8 is LayerZero's OmniCounter example, which counts messages. No other application on Ethereum names this verifier.

Rated MEDIUM (exposure rubric, step 3; the census ruling on #5863, 2026-12-27): a verifier is rated by design, since any application can require it with one setting. The counter's owner can drop it by a setter call, but there is no post-quantum verifier to switch to yet.

### Checks

- eth_getCode at block 26,700,000: 20,004 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x48a1d85fa0c2279285c0e5b22a2b684d603bf92a: verified, name DVN
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Applications: the latest UlnConfigSet event per application and chain in LayerZero's two receive libraries that names this verifier, then the settings re-read at the block.
- setConfig was simulated without this verifier, from the controller and from another account.
- value.usd is 0: the counter holds no token.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for issue #5279.
- 2026-12-25: confirmed for issue #5302.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on its one application being a test counter, and use never changes a rating.
