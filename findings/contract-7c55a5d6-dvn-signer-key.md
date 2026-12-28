---
id: contract-7c55a5d6-dvn-signer-key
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
  address: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  name: DVN
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x7c55a5d6755f8b6f250cb1d2f01896935d772463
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
- id: "quorum"
  call: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  fn: "quorum()(uint64)"
  is: 1
  says: "one signature is enough"
  for: [what, evidence-1, justification, notes]
- id: "size"
  call: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  fn: "signerSize()(uint64)"
  is: 1
  says: "the signer list has 1 address"
  for: [what, notes]
- id: "signers"
  call: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  fn: "getSigners()(address[])"
  is: ["0x9f4feeacdc595a4e2e17894e3dc236bb173b8d2d"]
  says: "the current signers"
  for: [notes]
- id: "recover"
  source: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "each signature is recovered with ECDSA.tryRecover, which calls ecrecover"
  for: [what, evidence-1, justification, notes]
- id: "admin-by-signature"
  source: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  file: "contracts/uln/dvn/DVN.sol"
  line: 137
  has: "function quorumChangeAdmin(ExecuteParam calldata _param) external {"
  says: "whoever holds the signatures may submit the signed call that names a new administrator"
  for: [evidence-1, notes]
- id: "grant-admin"
  source: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  file: "contracts/uln/dvn/DVN.sol"
  line: 159
  has: "_grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));"
  says: "that call grants ADMIN_ROLE to the address it names"
  for: [what, evidence-1, notes]
- id: "execute"
  source: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  file: "contracts/uln/dvn/DVN.sol"
  line: 176
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: "an administrator submits the signed approvals"
  for: [evidence-1, notes]
- id: "set-signer"
  source: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  file: "contracts/uln/dvn/DVN.sol"
  line: 104
  has: "function setSigner(address _signer, bool _active) external onlySelf {"
  says: "only the contract itself can change the signer list, and it takes an address"
  for: [notes]
- id: "set-quorum"
  source: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  file: "contracts/uln/dvn/DVN.sol"
  line: 111
  has: "function setQuorum(uint64 _quorum) external onlySelf {"
  says: "only the contract itself can change the quorum"
  for: [notes]
- id: "forge"
  call: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  data: "0xf3b4ebd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000650000000000000000000000007c55a5d6755f8b6f250cb1d2f01896935d77246300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000041f4f09acafdc29398964c589f6a965352de1ffc141e8dfb29a6a31d4aa2d3ca7b1069cf3a080fe75c02238d4dea5867a8fdbf2217eb5181108ca0100fc2731f061b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x7c55a5d6755f8b6f250cb1d2f01896935d772463": {"stateDiff": {"0x303866c57e9aadae03db9815978b6b026d4b836aeff73fdcd88da210c5b735fc": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "with a test key on the signer list, any account that holds the signature becomes administrator"
  for: [what, evidence-1, justification, notes]
- id: "forge-refused"
  call: "0x7c55a5d6755f8b6f250cb1d2f01896935d772463"
  data: "0xf3b4ebd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000650000000000000000000000007c55a5d6755f8b6f250cb1d2f01896935d77246300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000041f4f09acafdc29398964c589f6a965352de1ffc141e8dfb29a6a31d4aa2d3ca7b1069cf3a080fe75c02238d4dea5867a8fdbf2217eb5181108ca0100fc2731f061b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x15ecadee"
  says: "without that change of the signer list the same call is refused"
  for: [what, evidence-1, justification, notes]
- id: "config-5196"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000519639a31ace9bf7f9c2646531ec0fb4be9a063a000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007c55a5d6755f8b6f250cb1d2f01896935d7724630000000000000000000000000000000000000000000000000000000000000000"
  says: "message counter 0x519639a3, endpoint 30110: 1 verifiers required, 0 of 0 optional ones; this one is required"
  for: [what, justification, notes, whose, evidence-2]
- id: "config-5196-30101"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000519639a31ace9bf7f9c2646531ec0fb4be9a063a0000000000000000000000000000000000000000000000000000000000007595"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007c55a5d6755f8b6f250cb1d2f01896935d7724630000000000000000000000000000000000000000000000000000000000000000"
  says: "message counter 0x519639a3, endpoint 30101: 1 verifiers required, 0 of 0 optional ones; this one is required"
  for: [notes]
- id: "peer-5196-30110"
  call: "0x519639a31ace9bf7f9c2646531ec0fb4be9a063a"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000008e4e714728c5840ea786d8cfdbd55b328c55083d"
  says: "the counter names a peer on Arbitrum (endpoint 30110), so it accepts its messages"
  for: [what, evidence-2, notes]
- id: "peer-5196-30101"
  call: "0x519639a31ace9bf7f9c2646531ec0fb4be9a063a"
  fn: "peers(uint32)(bytes32)"
  args: [30101]
  is: "0x000000000000000000000000519639a31ace9bf7f9c2646531ec0fb4be9a063a"
  says: "the counter names itself as its peer on Ethereum (endpoint 30101)"
  for: [notes]
- id: "lib-5196"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x519639a31ace9bf7f9c2646531ec0fb4be9a063a", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "messages from that endpoint come through the library that holds this configuration"
  for: [notes, evidence-2]
- id: "delegate-5196"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x519639a31ace9bf7f9c2646531ec0fb4be9a063a"]
  is: "0x45813da61888a9908938f40604a87eab8e608447"
  says: "the account that can change the settings of message counter 0x519639a3"
  for: [justification, action, notes, evidence-3]
- id: "drop-5196"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000519639a31ace9bf7f9c2646531ec0fb4be9a063a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x45813da61888a9908938f40604a87eab8e608447"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [justification, action, notes, evidence-3]
- id: "drop-other-5196"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000519639a31ace9bf7f9c2646531ec0fb4be9a063a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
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
- who: "skylenet:T-01a2ae13-3a94-7308-90db-0f4c0845d292, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Quorum 1 of 1 with signer 0x9f4feeac and ECDSA.tryRecover at MultiSig.sol:104; the OmniCounter alone names it, its owner 0x45813da6 can setConfig without it, value $0."
  claims: "15468732e410a355d69e1cc4fdee3529bbf9dfa92c56427ee0d4ec27247b440f"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one ECDSA signer approves packets (DVN.sol:137,176; MultiSig.sol:104); a verifier is rated by design, as any app can require it (#5863): MEDIUM"
  claims: "7a983f9e350f411f92028e6dd5301c9b0452226cceb446f670fb3cba1ea77423"
related: []
---

## What happens

This LayerZero verifier approves cross-chain messages on one ECDSA signature. A quantum attacker who derives the key can approve fake ones. One message counter, a test application that holds no token, trusts it alone. A fake message changes its count and takes nothing.

## Evidence

- The [verifier](https://sourcify.dev/#/lookup/0x7c55a5d6755f8b6f250cb1d2f01896935d772463) accepts one signature, checked with ecrecover, to approve messages or to name a new administrator.
- [The counter](https://etherscan.io/address/0x519639a31ace9bf7f9c2646531ec0fb4be9a063a) accepts a message from Arbitrum on the approval of this verifier alone.
- [The counter's owner](https://etherscan.io/address/0x45813da61888a9908938f40604a87eab8e608447) can drop this verifier by a setter call.

## Reviewer notes

### Mechanism

Verified source. quorumChangeAdmin (DVN.sol line 137) checks expiration, target, vid, the quorum signatures and usedHashes, then grants ADMIN_ROLE to the address in callData (line 159); whoever holds the signatures may submit it. An admin calls execute (line 176), which checks the same signatures per instruction and calls the target, in practice ReceiveUln302.verify. verifySignatures (MultiSig.sol lines 93-111) requires quorum x 65 bytes and runs ECDSA.tryRecover, i.e. ecrecover, on each slice (line 104). At block 26,700,000 the quorum is 1 of 1 with signer 0x9f4feeacdc595a4e2e17894e3dc236bb173b8d2d. setSigner and setQuorum are onlySelf (DVN.sol lines 104 and 111) and take an address and uint64, so the operator can rotate keys but stays on ECDSA.

0x519639a3 is LayerZero's OmniCounter example, which counts messages. It is the only application on Ethereum that names this verifier: UlnConfigSet on ReceiveUln302 names it as required DVN for 0x519639a3 on endpoints 30101 and 30110 (5 confirmations, 0 optional), no ReadLib1002 config names it, and no default config does. The counter holds no ETH or token and a forged message only changes its count; it mints nothing. Its owner and admin is one account, 0x45813da6 (an EOA), who can setConfig without this verifier; no owner counts under #5330's 13:18 reading, and one known operator can change the setting.

Rated MEDIUM (exposure rubric, step 3; the census ruling on #5863, 2026-12-27): a verifier is rated by design, since any application can require it with one setting. The counter's owner can drop it by a setter call, but there is no post-quantum verifier to switch to yet.

### Checks

- eth_getCode at block 26,700,000: 20,004 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x7c55a5d6755f8b6f250cb1d2f01896935d772463: verified, name DVN (match on creation and runtime); Etherscan shows only a Similar Match of 0x5d93bb673d001498e515617ade09904d71929334, a lead whose constructor arguments differ
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Applications: UlnConfigSet logs on ReceiveUln302 and ReadLibConfigSet logs on ReadLib1002 from deployment to block 26,700,000, decoded and filtered for this verifier, then the settings re-read at the block; default configs for all 198 supported endpoints checked.
- setConfig was simulated without this verifier, from the controller and from another account.
- value.usd is 0: the counter holds no token.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for issue #5279.
- 2026-12-25: confirmed for issue #5397; source verified on Sourcify.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on its one application being a test counter, and use never changes a rating.
