---
id: layerzerotellerwithratelimiting-d445c65e-dvn-mint
format: 2
title: "Forged bridge messages mint liquidBeraETH vault shares"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"
  name: "LayerZeroTellerWithRateLimiting"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd445c65e4821dbd4ed0114ecdf6325c69fad7653#code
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
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"
  file: "src/base/Roles/CrossChain/CrossChainTellerWithGenericBridge.sol"
  line: 168
  has: 'vault.enter(address(0), ERC20(address(0)), 0, m.to, m.shareAmount);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: symbol
  call: "0x83599937c2c9bea0e0e8ac096c6f32e86486b410"
  fn: "symbol()(string)"
  is: "liquidBeraETH"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x83599937c2c9bea0e0e8ac096c6f32e86486b410"
  fn: "totalSupply()(uint256)"
  is: 589599817261243440696
  says: "the supply here is 589.59 liquidBeraETH"
  for: [evidence-3, notes]
- id: peer
  call: "0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"
  fn: "peers(uint32)(bytes32)"
  args: [30362]
  is: "0x000000000000000000000000d445c65e4821dbd4ed0114ecdf6325c69fad7653"
  says: "a sender is set for Berachain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd445c65e4821dbd4ed0114ecdf6325c69fad7653", 30362]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Berachain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d445c65e4821dbd4ed0114ecdf6325c69fad7653000000000000000000000000000000000000000000000000000000000000769a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Berachain counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: allowed
  source: "0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"
  file: "src/base/Roles/CrossChain/Bridges/LayerZero/LayerZeroTellerWithRateLimiting.sol"
  line: 215
  has: 'if (!source.allowMessagesFrom) revert LayerZeroTeller__MessagesNotAllowedFrom(_origin.srcEid);'
  says: "a message counts only from a chain the teller allows"
  for: [notes]
- id: chain
  call: "0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30362]
  is: [true, true, 100000]
  says: "Berachain is allowed to send"
  for: [what, notes]
- id: limit-line
  source: "0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"
  file: "src/base/Roles/CrossChain/Bridges/LayerZero/LayerZeroTellerWithRateLimiting.sol"
  line: 217
  has: '_checkAndUpdateInboundRateLimit(_origin.srcEid, message.uint256ToMessage().shareAmount);'
  says: "each message counts against an inbound limit"
  for: [what, notes]
- id: limit
  call: "0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"
  fn: "inboundRateLimits(uint32)(uint256,uint256,uint256,uint256)"
  args: [30362]
  is: [992815030152141558, 1789920107, 2000000000000000000000, 14400]
  says: "the limit for Berachain: 2,000 shares per 14,400 seconds"
  for: [what, notes]
- id: not-paused
  call: "0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"
  fn: "isPaused()(bool)"
  is: false
  says: "the teller is not paused"
  for: [notes]
- id: vault
  call: "0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"
  fn: "vault()(address)"
  is: "0x83599937c2c9bea0e0e8ac096c6f32e86486b410"
  says: "the vault whose shares it mints"
  for: [what, notes]
- id: may-enter
  call: "0x5979f753b417c17fcd8f8c87b86154a0eb0e2c17"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xd445c65e4821dbd4ed0114ecdf6325c69fad7653", "0x83599937c2c9bea0e0e8ac096c6f32e86486b410", "0x39d6ba32"]
  is: true
  says: "the vault's authority lets the teller call enter"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd445c65e4821dbd4ed0114ecdf6325c69fad7653"]
  is: "0xf8553c8552f906c19286f21711721e206ee4909e"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d445c65e4821dbd4ed0114ecdf6325c69fad7653000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf8553c8552f906c19286f21711721e206ee4909e"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d445c65e4821dbd4ed0114ecdf6325c69fad7653000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0xf8553c8552f906c19286f21711721e206ee4909e"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0xf8553c8552f906c19286f21711721e206ee4909e"
  min: 12278
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/run-2.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every mint-path guard is read: peer, 2 required verifiers, allowed chain, 2,000/4h limit, not paused, vault's enter right; the delegate is a live plain key (nonce 12,278) that can switch verifiers."
  claims: "5f80860241fe3770d3454b2f26a7ddd6890a4a1f6e6c8446cafd8c05ded8a52d"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only route (Berachain) needs 3 keys; delegate 0xf8553c85 is a plain key with 12,278 transactions; switch passes, a stranger reverts; the one-key run mints and refuses a stranger."
  claims: "1ce857eeae905ff7799d762b693ddaa89b8baa67107ccd78c70d70e9a036041a"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This LayerZero teller of the liquidBeraETH vault mints shares on messages from Berachain that two verifiers sign with ECDSA. With three keys, or the plain key 0xf8553c85, which can first switch the verifiers, a quantum attacker can mint 2,000 shares every four hours, more than the 589.59 that exist.

## Evidence

- [Its code](https://etherscan.io/address/0xd445c65e4821dbd4ed0114ecdf6325c69fad7653#code) mints the shares a delivered message states, through the vault's enter function.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Berachain through once two verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/run-2.txt), test keys in the verifiers' place mint 589.59 liquidBeraETH, as many as existed.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at CrossChainTellerWithGenericBridge.sol line 168. On the route run, Berachain, that takes two required verifiers, no optional one: 0x589dedbd, 0xa59ba433. Together they need three keys. Each verifier is a contract that recovers its own signers with ECDSA. The teller takes a message only from a chain whose allowMessagesFrom is set, as it is for Berachain, and counts it against an inbound limit of 2,000 shares per four hours. It is not paused, and the vault's authority lets it call enter.

Who can change it: 0xf8553c85, a plain account, sets the verifiers. It has sent 12,278 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 20,352 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xd445c65e4821dbd4ed0114ecdf6325c69fad7653: verified, name LayerZeroTellerWithRateLimiting
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 589.59 liquidBeraETH; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0xf8553c85 can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
