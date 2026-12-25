---
id: viagatewayv1-daa038ad-signer-key
format: 2
title: "Message gateway delivers calls on one signer's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "Forged keys fake any message; the owner can replace the signer by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  name: "ViaGatewayV1"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdaa038adb967a9af11570d13af8d723007eef7ec#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x64e55d137fed646da9c14a4b69ca7fbf51f8a74a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum signer signature and move the projects to it."
evidence_level: bytecode
checks:
- id: "process-fn"
  selector: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  fn: "process(uint256,uint64,uint64,bytes32,bytes32,bytes,bytes,bytes[],uint256)"
  says: "the delivery function a relayer calls is in the runtime code"
  for: [evidence-1, what, notes]
- id: "set-signer"
  selector: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  fn: "setSigner(address,address,uint8,bool)"
  says: "an owner function that writes one signer key is in the runtime code"
  for: [justification, notes]
- id: "recover-gas"
  bytecode: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  has: "60015afa"
  says: "the recovery calls the ECDSA precompile with all gas, not a fixed amount"
  for: [what, notes]
- id: "signer-live"
  call: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  fn: "signers(address)(address,bool,uint8)"
  args: ["0x1e973d285b386539fc0e2606859415ebae83617a"]
  is: ["0x0000000000000000000000000000000000000000", true, 1]
  says: "the key that signed the last delivery is an enabled kind-1 signer"
  for: [what, justification, action, notes]
- id: "owner-only"
  call: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  fn: "setSigner(address,address,uint8,bool)"
  args: ["0x1e973d285b386539fc0e2606859415ebae83617a", "0x0000000000000000000000000000000000000000", 1, true]
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "Ownable: caller is not the owner"
  says: "an account other than the owner cannot register a signer"
  for: [what, justification, notes]
- id: "owner-can"
  call: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  from: "0x64e55d137fed646da9c14a4b69ca7fbf51f8a74a"
  is: "0x"
  says: "the owner can register or replace a signer key"
  data: "0xa54aa73e0000000000000000000000001e973d285b386539fc0e2606859415ebae83617a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  for: [justification, notes]
- id: "delivery-no-signer"
  call: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  data: "0x5b1c64cb00000000000000000000000000000000000000073bd55e5d2b3d7331b7800008000000000000000000000000000000000000000000000000000000000057734b0000000000000000000000000000000000000000000000000000000000000001abcbfa5d9b388ad908b316af4ba9db37c0fb914cd63eccbe82866aa5582e616400000000000000000000000064f47b4a956daff307333f6a99ddb70bec9144e600000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000d6dd4ec26ac00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000001a055690d9db8000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000014eb0e8aec5de2312788aeb352d3c4baf105b26e8c000000000000000000000000000000000000000000000000000000000000000000000000000000000000001166726f6e74656e64207472616e736665720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041f339bec383795c1f883288d285da2c00763409740548b3e16e4f1c07277a6b656a00ee14f898df4318b3bd69f9adfde14e66f9d21fe1f06e6e6f62eae245639e1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1e973d285b386539fc0e2606859415ebae83617a"
  override: {"0xdaa038adb967a9af11570d13af8d723007eef7ec": {"stateDiff": {"0x9d98d28c72bbf436cc48bb0687a0bc38fbe8202a1273463ccc0f5bff38c0e4a1": "0x0000000000000000000000000000000000000000000000000000000000000000", "0xed21028a8cd3af8c0bc5955499bb2c3ae20cb83552f10045ca45be1ff6fc6f7b": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  reverts_with: "0xd2454c24"
  says: "with the signer's entry cleared the same delivery reverts: no valid signature"
  for: [evidence-1, what, justification, action, notes]
- id: "delivery-bad-sig"
  call: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  data: "0x5b1c64cb00000000000000000000000000000000000000073bd55e5d2b3d7331b7800008000000000000000000000000000000000000000000000000000000000057734b0000000000000000000000000000000000000000000000000000000000000001abcbfa5d9b388ad908b316af4ba9db37c0fb914cd63eccbe82866aa5582e616400000000000000000000000064f47b4a956daff307333f6a99ddb70bec9144e600000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000d6dd4ec26ac00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000001a055690d9db8000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000014eb0e8aec5de2312788aeb352d3c4baf105b26e8c000000000000000000000000000000000000000000000000000000000000000000000000000000000000001166726f6e74656e64207472616e736665720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041f339bec383795c1f883288d285da2c00763409740548b3e16e4f1c07277a6b656a00ee14f898df4318b3bd69f9adfde14e66f9d21fe1f06e6e6f62eae245639e1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1e973d285b386539fc0e2606859415ebae83617a"
  override: {"0xdaa038adb967a9af11570d13af8d723007eef7ec": {"stateDiff": {"0x9d98d28c72bbf436cc48bb0687a0bc38fbe8202a1273463ccc0f5bff38c0e4a1": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  reverts_with: "0xd2454c24"
  says: "a signature that recovers another address does not count, though the sender is unchanged"
  for: [what, notes]
- id: "project"
  call: "0x64f47b4a956daff307333f6a99ddb70bec9144e6"
  fn: "gateway()(address)"
  is: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  says: "a project contract on this chain names this gateway as its gateway"
  for: [evidence-2, what, notes]
- id: "delivery-tx"
  tx: "0xb2654f2db5b8cf13b79480c354a87c23133f9f7946548b14a159bcc913bab15e"
  to: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  ok: true
  says: "the relayer's delivery transaction to this gateway succeeded"
  for: [what, notes]
- id: "name"
  bytecode: "0xdaa038adb967a9af11570d13af8d723007eef7ec"
  has: "566961476174657761795631"
  says: "the runtime code names the contract ViaGatewayV1"
  for: [name, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: message gateway delivers calls on one signer's forgeable signature."
  claims: "d380db775441e3503bab8cc993f0b4e98c232a20531e8be55319a326d2b67779"
related:
- viagatewayv1-daa038ad-rotate-signer-before-migrating
---

## What happens

Projects use this gateway to receive messages from other chains. It delivers one that a registered relayer sends with an ECDSA signature of a registered signer. A quantum attacker who derives both keys can fake messages to every project that trusts the gateway.

## Evidence

- The delivery function counts only registered signers; with the signer's entry cleared the same call reverts ([code](https://etherscan.io/address/0xdaa038adb967a9af11570d13af8d723007eef7ec#code)).
- A [project contract](https://etherscan.io/address/0x64f47b4a956daff307333f6a99ddb70bec9144e6) on this chain names this gateway as its gateway.

## Reviewer notes

### Mechanism

Unverified code. process (0x5b1c64cb) needs msg.sender == tx.origin and a relayer entry for the recipient, recovers each signature over an eth_sign hash with ecrecover and counts signers[recovered] that are enabled and of kind 1; one is enough at the block. Then it calls the recipient. setSigner is the owner's. No proxy. The signed path is live: the signer is enabled and process requires the sender to be its own origin. Rated MEDIUM (exposure rubric, step 3): a new gateway; the owner can replace the signer meanwhile.

### Checks

- eth_getCode at block 26,700,000: 12,701 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x64e55d137fed646da9c14a4b69ca7fbf51f8a74a
- Sourcify and Etherscan for 0xdaa038adb967a9af11570d13af8d723007eef7ec: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a signature alone being enough: the sender must be a registered relayer, whose key is as exposed.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
