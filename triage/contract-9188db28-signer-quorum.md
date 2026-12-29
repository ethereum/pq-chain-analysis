---
id: contract-9188db28-signer-quorum
format: 2
title: "Two forged keys empty custody contracts whose multisig can never change"
status: candidate
severity: CRITICAL
justification: "Two of four forged keys pay out all the money; nothing can change the owners or the contracts that obey them."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9188db2825bd0ad76a2ba3aba21274428dc696e5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2931742
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the money, by the owners' normal payouts, to a contract that checks post-quantum signatures."
evidence_level: executed
checks:
- id: "ecrecover"
  bytecode: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  has: "6020604051602081039080840390855afa"
  says: "the code recovers signatures with ecrecover"
  for: [what, evidence-1, notes]
- id: "threshold"
  call: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "threshold()(uint256)"
  is: 2
  says: "two owner signatures are enough"
  for: [what, justification, notes]
- id: "owner-1"
  call: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "isOwner(address)(bool)"
  args: ["0x359da213f280cdbbeee957e9eeba542cb46233bf"]
  is: true
  says: "owner 1 of four"
  for: [what, notes]
- id: "owner-2"
  call: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "isOwner(address)(bool)"
  args: ["0x3dcbec599e76450fad8b5e4eafaabbdb1b3043c1"]
  is: true
  says: "owner 2 of four"
  for: [what, notes]
- id: "owner-3"
  call: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "isOwner(address)(bool)"
  args: ["0x9fbcee53081378c750ac8dffdfe0381983cffa4f"]
  is: true
  says: "owner 3 of four"
  for: [what, notes]
- id: "owner-4"
  call: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "isOwner(address)(bool)"
  args: ["0xead3f76f61c159ff6270ceda16dfe8e69d1d6132"]
  is: true
  says: "owner 4 of four"
  for: [what, notes]
- id: "owner-plain"
  code: "0x359da213f280cdbbeee957e9eeba542cb46233bf"
  is: "empty"
  says: "an owner is an account with no code"
  for: [notes]
- id: "forged-pays"
  call: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  data: "0x5bebe4ee000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000002a481eb87a34312371164aafb5054d7887ee60418d6e3e95cf00702fbf46f0043c16b34e02e32f7085092bca06113eb82895a762a4724da508bc445538c2bfbd400000000000000000000000000000000000000000000000000000000000000025d2757705d2a247e587bef321138abf9b0d659c804e502d67c8f66bf4cd15d3c0c51a98f9ef7d314d4339aabc77d36803fba6b3974ef6423b09be82fbe9266500000000000000000000000000000000000000000000000000000000000000106f9010399012b2274c1bf56a47103c53d453bac0ddc2760307e0000000085746a5288008307a120941ce24ad9908a0964acc91b8edbd104dd6f9ffac480b8c4de6d6d96000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000babababababababababababababababababababa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000004898f61f8da28654c20180800000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9188db2825bd0ad76a2ba3aba21274428dc696e5":
      stateDiff:
        "0x37c278a828d3f72fa92b83f1fc6a687fc756d330c59f3e06c4574f8bfb4910f0": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x4bbd50e035da7447d21caf8b2a6695326b7b75b86c2645e287ac05831b3d573b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with two test keys as owners, an account with no role has the multisig pay out the custody contract's ETH"
  for: [what, evidence-1, justification, notes]
- id: "real-owners-refuse"
  call: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  data: "0x5bebe4ee000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000002a481eb87a34312371164aafb5054d7887ee60418d6e3e95cf00702fbf46f0043c16b34e02e32f7085092bca06113eb82895a762a4724da508bc445538c2bfbd400000000000000000000000000000000000000000000000000000000000000025d2757705d2a247e587bef321138abf9b0d659c804e502d67c8f66bf4cd15d3c0c51a98f9ef7d314d4339aabc77d36803fba6b3974ef6423b09be82fbe9266500000000000000000000000000000000000000000000000000000000000000106f9010399012b2274c1bf56a47103c53d453bac0ddc2760307e0000000085746a5288008307a120941ce24ad9908a0964acc91b8edbd104dd6f9ffac480b8c4de6d6d96000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000babababababababababababababababababababa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000004898f61f8da28654c20180800000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners listed, the same call is refused"
  for: [evidence-1, notes]
- id: "one-key"
  call: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  data: "0x5bebe4ee000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001a481eb87a34312371164aafb5054d7887ee60418d6e3e95cf00702fbf46f004300000000000000000000000000000000000000000000000000000000000000015d2757705d2a247e587bef321138abf9b0d659c804e502d67c8f66bf4cd15d3c0000000000000000000000000000000000000000000000000000000000000106f9010399012b2274c1bf56a47103c53d453bac0ddc2760307e0000000085746a5288008307a120941ce24ad9908a0964acc91b8edbd104dd6f9ffac480b8c4de6d6d96000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000babababababababababababababababababababa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000004898f61f8da28654c20180800000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9188db2825bd0ad76a2ba3aba21274428dc696e5":
      stateDiff:
        "0x37c278a828d3f72fa92b83f1fc6a687fc756d330c59f3e06c4574f8bfb4910f0": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x4bbd50e035da7447d21caf8b2a6695326b7b75b86c2645e287ac05831b3d573b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "not enough signatures"
  says: "one key is not enough"
  for: [what, evidence-1, notes]
- id: "second-pays"
  call: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  data: "0x5bebe4ee000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000265a1256de060a23cd4dfa9a11b111e2e4aef3a44e4231518afbb48f2e58d50bbae162a690c89c040a632b78a8a79f4cbe687add80b0c5225f4fb5f945653cbf100000000000000000000000000000000000000000000000000000000000000021c65ed4df9463630814055e215041c06b05207383b2855a640e51f5e710102562c9770d4644c8b9709c0ffdefc49e95f55f36255c4ca62700e423ea0c2880c460000000000000000000000000000000000000000000000000000000000000106f9010399012b2274c1bf56a47103c53d453bac0ddc2760307e0000000085746a5288008307a120940ae7106b8022a771bf1e81dcdd1eacd9a5814c9480b8c4de6d6d96000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000babababababababababababababababababababa00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000006aa382b658989ad70180800000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9188db2825bd0ad76a2ba3aba21274428dc696e5":
      stateDiff:
        "0x37c278a828d3f72fa92b83f1fc6a687fc756d330c59f3e06c4574f8bfb4910f0": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x4bbd50e035da7447d21caf8b2a6695326b7b75b86c2645e287ac05831b3d573b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "the same two keys pay out the second contract"
  for: [what, notes]
- id: "direct-refused"
  call: "0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4"
  data: "0xde6d6d96000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000babababababababababababababababababababa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000004898f61f8da28654c2"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the custody contract refuses a payout from any other sender"
  for: [evidence-2, notes]
- id: "direct-multisig"
  call: "0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4"
  data: "0xde6d6d96000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000babababababababababababababababababababa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000004898f61f8da28654c2"
  from: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  is: "0x"
  says: "and pays when the multisig asks"
  for: [evidence-2, notes]
- id: "custody-owner"
  call: "0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4"
  fn: "owner()(address)"
  is: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  says: "the custody contract obeys this multisig"
  for: [what, evidence-2, justification, notes]
- id: "custody-owner-code"
  bytecode: "0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4"
  has: "9188db2825bd0ad76a2ba3aba21274428dc696e5"
  says: "the custody contract has the multisig's address in its code"
  for: [justification, notes]
- id: "second-owner"
  call: "0x0ae7106b8022a771bf1e81dcdd1eacd9a5814c94"
  fn: "owner()(address)"
  is: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  says: "the second contract obeys this multisig"
  for: [what, evidence-2, justification, notes]
- id: "second-owner-code"
  bytecode: "0x0ae7106b8022a771bf1e81dcdd1eacd9a5814c94"
  has: "9188db2825bd0ad76a2ba3aba21274428dc696e5"
  says: "the second contract has the multisig's address in its code"
  for: [justification, notes]
- id: "custody-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4"]
  is: "1339187605138301146306"
  says: "the custody contract holds 1,339.19 ETH"
  for: [what, evidence-2, notes]
- id: "second-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0ae7106b8022a771bf1e81dcdd1eacd9a5814c94"]
  is: "7684129108906253015"
  says: "the second holds 7.68 ETH"
  for: [notes]
- id: "custody-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4"]
  is: "345209184523"
  says: "the custody contract holds 345,209 USDC"
  for: [what, evidence-2, notes]
- id: "custody-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4"]
  is: "437085423827"
  says: "and 437,085 USDT"
  for: [what, evidence-2, notes]
- id: "second-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0ae7106b8022a771bf1e81dcdd1eacd9a5814c94"]
  is: "19285027755"
  says: "the second contract holds 19,285 USDC"
  for: [notes]
- id: "no-upgrade"
  selector: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "upgradeTo(address)"
  absent: true
  says: "the multisig has no upgradeTo function"
  for: [justification, action, notes]
- id: "no-add"
  selector: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "addOwner(address)"
  absent: true
  says: "the multisig has no addOwner function"
  for: [justification, action, notes]
- id: "no-remove"
  selector: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "removeOwner(address)"
  absent: true
  says: "the multisig has no removeOwner function"
  for: [justification, action, notes]
- id: "no-threshold"
  selector: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "changeThreshold(uint256)"
  absent: true
  says: "the multisig has no changeThreshold function"
  for: [justification, action, notes]
- id: "real-execute"
  tx: "0x617d1c9b0018a5b1f6fd0eef5b65658ce80a23c9f590e161da3bf5f000dd1cf1"
  to: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  ok: true
  says: "a real call with two owner signatures"
  for: [evidence-1, notes]
- id: "record"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1956c47fa105ef0cb3b9c88f65f3d299c3542222/custody-leads/README.md"
  says: "the fork runs: all ETH, USDC and USDT of both contracts were paid to an account with no role"
  for: [evidence-1, justification, notes]
- id: not-a-proxy
  storage: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-owner
  selector: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: custody-not-a-proxy
  storage: "0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the larger custody contract stores no implementation: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: custody-no-delegatecall
  bytecode: "0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4"
  has: "5af4"
  absent: true
  says: "the larger custody contract never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: second-not-a-proxy
  storage: "0x0ae7106b8022a771bf1e81dcdd1eacd9a5814c94"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the second custody contract stores no implementation: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: second-no-delegatecall
  bytecode: "0x0ae7106b8022a771bf1e81dcdd1eacd9a5814c94"
  has: "5af4"
  absent: true
  says: "the second custody contract never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: multisig-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x9188db2825bd0ad76a2ba3aba21274428dc696e5"]
  is: "0"
  says: "the multisig itself holds no ETH"
  for: [notes]
- id: multisig-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x9188db2825bd0ad76a2ba3aba21274428dc696e5"]
  is: "0"
  says: "nor USDC"
  for: [notes]
- id: multisig-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x9188db2825bd0ad76a2ba3aba21274428dc696e5"]
  is: "0"
  says: "nor USDT"
  for: [notes]
- id: received
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/486a462b260f009037f976607707675d94d752ba/holdings/README.md"
  says: "every token the multisig ever received: USDC, now gone, and three that strangers sent it"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-9188db28-signature-rechecked
---

## What happens

This multisig controls two contracts that hold ETH, USDC and USDT. It pays them out on two ECDSA signatures from four fixed owners, and anyone may send the call. A quantum attacker who forges two of those keys takes everything, and nobody can replace the owners.

## Evidence

- [The multisig](https://etherscan.io/address/0x9188db2825bd0ad76a2ba3aba21274428dc696e5#code) takes two owners' signatures. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/1956c47fa105ef0cb3b9c88f65f3d299c3542222/custody-leads/README.md), an account with no role emptied both contracts with two forged ones.
- [The larger contract](https://etherscan.io/address/0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4) held 1,339.19 ETH, 345,209 USDC and 437,085 USDT. It pays out only when this multisig calls.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and run. execute(uint8[],bytes32[],bytes32[],bytes) hashes the signed data, recovers two signatures with ecrecover, requires two different members of the owner mapping (slot 0) in ascending order, and calls the target the data names. The data carries fullNonce(msg.sender), the sender's own nonce, so a forger signs for its own account. There is no delay. The keys of the owners can be recovered from the signatures already on chain.

The larger contract 0x1ce24ad9 has four functions that move money or call out (withdraw, withdrawToken, callExternal, 0xd5290296), and each checks that the sender is the multisig, a constant in its code. The second, 0x0ae7106b, has other code and the same gate. No function changes the owners, the threshold or the code of any of the three.

Rated CRITICAL (exposure rubric, step 3). Something that could be done: two owners can pay everything out to a new contract, as they pay every day. AGENTS.md, "A fix", does not count a payout by the forgeable signers. If the operator says it will do this, the card becomes MEDIUM (step 5).

The PQ-17 card on this address covers what happens if the owners' accounts take code.

### Checks

- eth_getCode at block 26,734,000: 4,808 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,734,000: no answer
- Sourcify and Etherscan for 0x9188db2825bd0ad76a2ba3aba21274428dc696e5: not verified
- Value: what the two contracts hold in ETH and priced tokens, $2,900,306 and $31,436. The multisig itself holds no ETH, USDC or USDT.

### Questions

- Who runs this multisig, and how much of the money belongs to customers? Nothing on chain records a depositor's claim, so `whose` stays empty.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734000.
- 2026-12-29: filed for #209; found by parithosh:01a257b2-46d3 when it read which cards show too little of what they guard.
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
- 2026-12-29: what the multisig itself holds is now checked (#6034).
