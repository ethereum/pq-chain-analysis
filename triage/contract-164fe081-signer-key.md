---
id: contract-164fe081-signer-key
format: 2
title: "Old bridge's ETH waits on one fixed peer's forgeable signature"
status: confirmed
severity: CRITICAL
justification: "Forged peer signatures take the ETH; the code and its one peer cannot change, and users cannot move it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x164fe081694ccf1963060f3d1ae34ced15629416#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 31
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pay the ETH out to its depositors now, if the peer key is still held."
evidence_level: bytecode
checks:
- id: "sel-withdraw"
  selector: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  fn: "withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)"
  says: "the runtime code has the withdraw selector, the function that pays out ETH and tokens"
  for: [what, evidence-1]
- id: "peer-check"
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: "6040016000205460ff161515600114"
  says: "a recovered address counts only when its entry in the peers mapping is 1"
  for: [what, evidence-1]
- id: "peers-count"
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the contract counts 1 peer"
  for: [what]
- id: "peer-1"
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0xc3d1ccaefbc6ee8a7f7b9cd014176c1ed3e29bfadb6d404b237e16a528fecb23"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x7432fc60 is marked as a peer"
  for: [what]
- id: "peer-1-nonce"
  nonce: "0x7432fc601d81362f9924ded6d4a670bcd25970d0"
  is: 0
  says: "the peer 0x7432fc60 has never sent a transaction; its key only signs"
  for: [notes]
- id: "peer-write"
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: "600160a060020a03166000908152600160208190526040909120805460ff191682179055"
  says: "the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer"
  for: [evidence-3, justification]
- id: "flag"
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the adding-disabled flag in slot 8 is set"
  for: [evidence-3, justification]
- id: "flag-write"
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: "6008805460ff19166001179055"
  says: "the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it"
  for: [evidence-3, justification]
- id: "addpeer-closed"
  call: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  fn: "addPeer(address)(uint256)"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  reverts: true
  says: "addPeer reverts even for the owner now that adding is disabled"
  for: [evidence-3, justification]
- id: "owner"
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0x0"
  is: "0x000000000000000000000000180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  says: "the owner in slot 0, which may only add tokens now"
  for: [notes]
- id: "prefix"
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: "19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: "the withdrawal hash carries the Ethereum Signed Message prefix"
  for: [notes]
- id: "pay"
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: "156108fc02"
  says: "withdraw sends ETH to the recipient with a 2,300-gas transfer"
  for: [what, evidence-1]
- id: "live"
  call: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000ffef454230bd8ae8d13060d02729047fc68db62a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001104d768f632aa73aa117f7a3e7d476eb412f9ff4d1961ec36ed31e2d7d2b482100000000000000000000000000000000000000000000000000000000000000016021e0e9722e0984b52229afb825dbecb324a41cf996d85e7927db2f205be336"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x"
  override: {"0x164fe081694ccf1963060f3d1ae34ced15629416": {"stateDiff": {"0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "a withdrawal of 1e12 wei signed by a test key passes when the peers mapping marks it"
  for: [what, evidence-1, justification, action]
- id: "deployed"
  call: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000ffef454230bd8ae8d13060d02729047fc68db62a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001104d768f632aa73aa117f7a3e7d476eb412f9ff4d1961ec36ed31e2d7d2b482100000000000000000000000000000000000000000000000000000000000000016021e0e9722e0984b52229afb825dbecb324a41cf996d85e7927db2f205be336"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "the same withdrawal reverts with the deployed peers"
  for: [what, evidence-1]
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x164fe081694ccf1963060f3d1ae34ced15629416"]
  is: "20000000000000000"
  says: "the contract holds 0.02 ETH"
  for: [what, action]
- id: "disable-tx"
  tx: "0xaf6ec1444cdab8016cdc238c090b6e4fd655d1bbd45bc1c332d5f280a5e9337a"
  to: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  ok: true
  says: "the owner disabled adding peers in 2018"
  for: [evidence-3]
- id: "owner-code"
  code: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  is: "empty"
  says: "the owner is a plain account"
  for: [notes]
- id: "last"
  tx: "0xe2e1bfc948f13c3cf7d69bd08f5dbb31de28f0fdb6c10aab614bb2ff321cdce0"
  ok: true
  says: "the last withdrawal from this address, in block 6,476,986 (2018)"
  for: [evidence-2, justification]
- id: "deposit"
  tx: "0x56e7f1330cc7e939067a12349d842821dd2947791943ca8e4696203a9a5cde5b"
  to: "0xdced78b0dc4ab68194693b31969d1ab0dcd5af79"
  ok: true
  says: "a deposit reached the contract from a user's relay"
  for: [whose]
- id: "direct"
  tx: "0xaa76547dafc67373fc967bdbad9560d3c2489debe7aa763b1344f5f74b4e7820"
  to: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  ok: true
  says: "0x0c9fbc1d sent 0.01 ETH straight to the contract, not through a relay"
  for: [whose]
- id: "owner-funded"
  tx: "0x1369903a3da523f34c656f6646be8a849c7c3c843de4bc18211f3545789f4d99"
  to: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  ok: true
  says: "0x0c9fbc1d funded the owner's account before the owner deployed this contract"
  for: [whose]
- id: "impl-slot"
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [justification, notes]
- id: "admin-slot"
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: "the EIP-1967 admin slot is empty"
  for: [justification, notes]
- id: "no-upgrade"
  selector: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for: [justification, action]
- id: "no-upgrade2"
  selector: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for: [justification, action]
- id: "no-upgrade3"
  selector: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  fn: "upgrade(address)"
  absent: true
  says: "the code has no upgrade function"
  for: [justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-cbd3-7648-84eb-25b39702001e, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 0.02 ETH held; withdraw pays on the peer's ecrecover signature (1 of 1); peers mapping and disable flag only written to 1, addPeer reverts; proxy slots empty, no upgrade selector; test-key withdrawal needs the peer slot."
  claims: "0c42ddc01ab60abc9aa62e6806cab17fa407eed554ca4b10b5ec3b495cb6b016"
related:
- contract-164fe081-fixed-peers
---

## What happens

This 2018 bridge holds 0.02 ETH and pays it out when its one peer signs a withdrawal with ECDSA. The peer is fixed and the code cannot change. A quantum attacker who derives the peer's key can sign the ETH over to any address.

## Evidence

- [withdraw](https://etherscan.io/address/0x164fe081694ccf1963060f3d1ae34ced15629416#code) recovers the peer's signature with ecrecover and pays the recipient it names.
- The [last signed withdrawal](https://etherscan.io/tx/0xe2e1bfc948f13c3cf7d69bd08f5dbb31de28f0fdb6c10aab614bb2ff321cdce0) was in 2018.
- [Adding peers](https://etherscan.io/tx/0xaf6ec1444cdab8016cdc238c090b6e4fd655d1bbd45bc1c332d5f280a5e9337a) was switched off in 2018, and nothing removes one.

## Reviewer notes

### Mechanism

Unverified code. withdraw(token, amount, to, txHash, v, r, s, from) (0xeea29e3e) recovers each signature over the packed payout with the Ethereum Signed Message prefix, counts a recovered address once and only when peers[address] is 1, needs peersCount - (peersCount - 1) / 3 of them (1 of 1 here), and pays. isWhiteListed(from, to) refuses only a registered relay another payee, so a from that isn't registered passes. addPeer reverts once the disable function (0xd486885a) ran; the flag in slot 8 is only ever written to 1, and the peers mapping is only written in addPeer. There is no proxy and no upgrade selector, and the owner in slot 0 can only add tokens. No withdrawal ran after 2018 (all calls to this address up to block 26.7 million were listed), so nothing shows that the peer can still move the ETH. Rated CRITICAL (exposure rubric): forging the one peer key takes the pooled ETH (step 1); the verification cannot change and users cannot move the ETH (steps 2 and 4).

### Checks

- eth_getCode at block 26,700,000: 3,431 bytes; identical runtime code to 0x547afff8e3d9b678dbb3ae55d2994a4978859ffc
- EIP-1967 implementation and admin slots empty; no upgradeTo, upgradeToAndCall or upgrade selector
- disassembly: no DELEGATECALL, CALLCODE or SELFDESTRUCT; the peers mapping (slot 1) has one write, in addPeer; slot 8 has one write, which sets it to 1
- the contract has no owner() or admin() getter; slot 0 holds owner 0x180b900f9e08fef6fb8d93e0b77359c9e3071d41, an account with no code
- Sourcify and Etherscan for 0x164fe081694ccf1963060f3d1ae34ced15629416: not verified
- value at block 26,700,000: 0.02 ETH + 0 priced tokens = $31; 0.01 ETH sent straight by 0x0c9fbc1d, who funded the owner, and 0.01 ETH through a user's relay
- ruled out: an owner path to the ETH: the owner's functions only add tokens
- ruled out: a signer change: addPeer reverts for the owner, and nothing removes or replaces a peer
- checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: confirmed CRITICAL (steps 1-4); added checks for the empty implementation and admin slots, the missing upgrade selectors, and the peers and flag writes.
