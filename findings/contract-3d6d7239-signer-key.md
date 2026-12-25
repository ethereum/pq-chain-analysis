---
id: contract-3d6d7239-signer-key
format: 2
title: "BridgeIT pays out ETH on its guardian's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out any ETH held; the guardian can only name a new key, not change the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b"
  has: "60019060a0016020604051602081039080840390855afa15"
  says: "the code calls precompile 0x01 (ecrecover) with all remaining gas"
  for:
  - evidence-1
  - what
- id: "sigmsg"
  bytecode: "0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b"
  has: "42726964676549543a20696e76616c6964207369676e6174757265"
  says: "the code holds the revert text 'BridgeIT: invalid signature'"
  for:
  - evidence-1
- id: "guardian"
  call: "0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b"
  fn: "guardian()(address)"
  is: "0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd"
  says: "the guardian whose signature the withdrawal checks"
  for:
  - evidence-2
  - what
- id: "relayer"
  call: "0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b"
  fn: "relayer()(address)"
  is: "0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd"
  says: "the relayer is the same account as the guardian"
  for:
  - evidence-2
  - what
- id: "wsel"
  bytecode: "0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b"
  has: "635fcd6e64"
  says: "the dispatcher has the signed withdrawal function, selector 0x5fcd6e64 (uint256,address,uint256,bytes)"
  for:
  - what
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b"]
  is: 0
  says: "the bridge holds no ETH"
  for:
  - what
- id: "rotate"
  call: "0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b"
  data: "0x8a0dac4a0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd"
  is: "0x"
  says: "setGuardian(address) succeeds when the guardian calls it"
  for:
  - justification
  - action
- id: "rotate-guard"
  call: "0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b"
  fn: "setGuardian(address)()"
  args: ["0x0000000000000000000000000000000000000001"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "BridgeIT: not guardian"
  says: "setGuardian refuses any caller but the guardian"
  for:
  - justification
  - action
- id: "guardian-key"
  nonce: "0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd"
  is: 0
  says: "the guardian and relayer key has sent no transaction"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The withdrawal pays ETH on the guardian's ECDSA signature; the code is fixed and the guardian can only name another key, so the fix is a new deployment: MEDIUM fits; it holds nothing."
  claims: "830738cf98b0a7ca1d73c91052fc9b93da7beca59e1dd05730c2bbb2d0f89df6"
related:
- contract-3d6d7239-rotate-signer-before-migrating
---

## What happens

This bridge pays out ETH when its relayer sends a withdrawal that the guardian key has signed with ECDSA. One account is both. A quantum attacker who derives that key can withdraw any ETH in the bridge and take over the guardian role.

## Evidence

- The [unverified code](https://etherscan.io/address/0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b#code) calls the ECDSA precompile and reverts with "BridgeIT: invalid signature".
- [guardian() and relayer()](https://etherscan.io/address/0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b#readContract) both return 0x104b3e078b97b1e7e469005a7c0d398f2e57f8dd.

## Reviewer notes

### Mechanism

Unverified code; read from a decompilation and the bytecode. The signed withdrawal (selector 0x5fcd6e64: uint256, address, uint256, bytes) is sent by the relayer and recovers the signature with the ecrecover precompile, reverting 'BridgeIT: invalid signature' unless it is the guardian. guardian and relayer are the same key (slots 0 and 1), which has sent no transaction; setGuardian accepts only the guardian. The bridge holds no ETH, has emitted no log and no token has moved through it. Rated MEDIUM (exposure rubric, step 3): the guardian can sign out what the contract holds, and the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 13,809 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x3d6d72393f1aa42aeb816b6ca43fe821e584f32b: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; described the withdrawal path and added the guardian key check.
