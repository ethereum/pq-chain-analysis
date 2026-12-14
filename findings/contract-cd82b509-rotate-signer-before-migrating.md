---
id: contract-cd82b509-rotate-signer-before-migrating
format: 2
title: A basic account verifies signers with raw ecrecover only
status: confirmed
severity: INFORMATIONAL
justification: The signed meta path stops for a signer whose account takes real code; the direct path stays and the key is replaceable.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  name: "basicaccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3500b5a7b73d691b32cec7bb7346dc16e78808a3#code
  proxy_of:
  copies: 1
  family: "0x417a57b54862fbe843a73d6114e0517f84db602477d6dfa4e42209d1e97bf7c1"
  upgradeable: no
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Re-key the signer's wallet with updateWallet before its account takes code, or use the direct path that checks msg.sender.
evidence_level: source
checks:
- id: proxy-code
  code: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  is: contract
  says: the address is a contract, a per-user basic account
  for: [what, whose]
- id: delegate-target
  bytecode: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  has: "3500b5a7b73d691b32cec7bb7346dc16e78808a3"
  says: the runtime delegates to 0x3500b5a7 fixed in code
  for: [what, evidence-1]
- id: no-eip1967-slot
  bytecode: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  has: "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  absent: true
  says: the runtime holds no EIP-1967 implementation-slot constant
  for: [upgradeable, admin]
- id: eip712
  bytecode: "0x3500b5a7b73d691b32cec7bb7346dc16e78808a3"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-2]
- id: verify-chain
  source: "0x3500b5a7b73d691b32cec7bb7346dc16e78808a3"
  file: EngineBlox.sol
  lines: [1849, 1868]
  has: "recoveredSigner != metaTx.params.signer"
  says: checks a per-signer sequential nonce, the handler binding, both roles, then compares recovery to the signed signer
  for: [what, evidence-2]
- id: raw-ecrecover
  source: "0x3500b5a7b73d691b32cec7bb7346dc16e78808a3"
  file: EngineBlox.sol
  lines: [1985, 1985]
  has: "address signer = ecrecover(messageHash, v, r, s);"
  says: recovery is raw ecrecover over the EIP-712 digest, with no ERC-1271 fallback for an account with code
  for: [what, notes]
- id: rekey-path
  source: "0x3500b5a7b73d691b32cec7bb7346dc16e78808a3"
  file: EngineBlox.sol
  lines: [1034, 1055]
  has: "walletRoles[newWallet].add(role)"
  says: updateWallet replaces a role's wallet, so a signer key can be replaced
  for: [action, evidence-3]
- id: direct-path
  source: "0x3500b5a7b73d691b32cec7bb7346dc16e78808a3"
  file: EngineBlox.sol
  lines: [477, 488]
  has: "msg.sender"
  says: the direct approval path validates permissions against msg.sender without any signature
  for: [action, justification, evidence-3]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim is backed: the proxy runtime carries the implementation address fixed in code with no EIP-1967 slot, the verified EngineBlox source shows the raw-ecrecover compare to the signed signer, and updateWallet plus the msg.sender direct path back the action"
  claims: "c66e9b6530c71459bf70a4be31515adffa95682ae67b9237cfc65cb29d508037"
- who: "skylenet:T-01a2633e-06a3-75ad-983c-ed17f7faef1c, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EngineBlox recovers with raw ecrecover compared to the signed signer (source line 1985), and the proxy runtime holds no EIP-1967 slot constant, so the delegation cannot be retargeted"
  claims: "c74a56e50118874efb3514c008df7753c8aa363a0fc6475f58c3e77b11e08b11"
related: []
---

## What happens

The account is a thin proxy that delegatecalls a verified EngineBlox implementation. Its meta path checks the signer's stored roles, then recovers the signature with raw ecrecover and compares it to the signed signer. A signer whose account takes real code is refused until the wallet is re-keyed.

## Evidence

- The account's [runtime](https://etherscan.io/address/0xcd82b509a099b69e612ebc8c20bbe9f900b17402#code) delegatecalls 0x3500b5a7, [whose verified source](https://etherscan.io/address/0x3500b5a7b73d691b32cec7bb7346dc16e78808a3#code) it carries fixed in code.
- [EngineBlox.sol](https://etherscan.io/address/0x3500b5a7b73d691b32cec7bb7346dc16e78808a3#code) checks the signer's roles and recovers the signature with raw ecrecover, comparing to the signed signer address.
- [txDelayedApproval](https://etherscan.io/address/0x3500b5a7b73d691b32cec7bb7346dc16e78808a3#code) approves from msg.sender without a signature, and updateWallet replaces a role's wallet.

## Reviewer notes

### Mechanism

The account's runtime pushes the implementation address as a constant and delegatecalls it; nothing can retarget the delegation. The EngineBlox meta-transaction entries (txApprovalWithMetaTx, txCancellationWithMetaTx, requestAndApprove) run `_verifyMetaTxCommon`: signature length, chain id, deadline, gas price, a strictly sequential per-signer nonce, the signed handler contract bound to the account, and a role check on both the handler and the execution selector. It then builds the EIP-712 digest (domain "Bloxchain") and recovers with raw ecrecover, comparing to `metaTx.params.signer`. Under EIP-8151 a signer whose account takes real code can no longer be authenticated this way, so the meta path reverts until `updateWallet` replaces the role's wallet; the direct path (`txDelayedApproval`) checks msg.sender's roles without any signature.

### Checks

- Read the proxy's runtime at block 26,590,000: it carries the implementation address as a PUSH20 constant, executes DELEGATECALL, and has no EIP-1967 implementation slot.
- Read the implementation's runtime: it staticcalls the ecrecover precompile.
- Read the verified source lines for the verification chain, the raw recovery, the wallet replacement and the direct path.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: established the hard-wired delegatecall to 0x3500b5a7, the raw-ecrecover compare and the re-key path from the implementation's verified source; the standalone-hook frame became a per-user basic account proxy.
- 2026-12-11: the no-EIP-1967-slot claim now rests on a boolean absence check (the old `absent` held a hex string that
  the tool ignored) and re-ran clean at the block (task #1649).
