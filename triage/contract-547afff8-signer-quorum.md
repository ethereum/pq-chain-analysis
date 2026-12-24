---
id: contract-547afff8-signer-quorum
format: 2
title: "Old bridge's ETH waits on three fixed peers' forgeable signatures"
status: confirmed
severity: CRITICAL
justification: "Forged peer signatures take the ETH; the code and its three peers cannot change, and users cannot move it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x547afff8e3d9b678dbb3ae55d2994a4978859ffc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pay the ETH out to its depositors now, if the peer keys are still held."
evidence_level: bytecode
checks:
- id: "sel-withdraw"
  selector: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  fn: "withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)"
  says: "the runtime code has the withdraw selector, the function that pays out ETH and tokens"
  for: [what, evidence-1]
- id: "peer-check"
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: "6040016000205460ff161515600114"
  says: "a recovered address counts only when its entry in the peers mapping is 1"
  for: [what, evidence-1]
- id: "peers-count"
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: "the contract counts 3 peers, so the quorum peersCount - (peersCount - 1) / 3 is 3"
  for: [what]
- id: "peer-1"
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x5bed244cef4f7602bde39701d517fa41531dc933bb71b55d9c2f7abc054849db"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0xf0e85920 is marked as a peer"
  for: [what]
- id: "peer-2"
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x314f29690b4cbfa13111c963b8d768e2e05d1986008cdbe190210c02ca04be38"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x02179c40 is marked as a peer"
  for: [what]
- id: "peer-3"
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x1de92cf1c073a7e3772d1a23008b109843c439c631dbd6a4899563396393b298"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x3d655228 is marked as a peer"
  for: [what]
- id: "peer-1-nonce"
  nonce: "0xf0e85920f12ac99c1c1bfc54ee20c0cef2aa6166"
  is: 0
  says: "the peer 0xf0e85920 has never sent a transaction; its key only signs"
  for: [notes]
- id: "peer-2-nonce"
  nonce: "0x02179c40794d48142a392fc242f428c86321d8be"
  is: 0
  says: "the peer 0x02179c40 has never sent a transaction; its key only signs"
  for: [notes]
- id: "peer-3-nonce"
  nonce: "0x3d655228d464ddacbddbae600bf154d0d3d80afb"
  is: 0
  says: "the peer 0x3d655228 has never sent a transaction; its key only signs"
  for: [notes]
- id: "peer-write"
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: "600160a060020a03166000908152600160208190526040909120805460ff191682179055"
  says: "the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer"
  for: [evidence-3, justification]
- id: "flag"
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the adding-disabled flag in slot 8 is set"
  for: [evidence-3, justification]
- id: "flag-write"
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: "6008805460ff19166001179055"
  says: "the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it"
  for: [evidence-3, justification]
- id: "addpeer-closed"
  call: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  fn: "addPeer(address)(uint256)"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  reverts: true
  says: "addPeer reverts even for the owner now that adding is disabled"
  for: [evidence-3, justification]
- id: "owner"
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x0"
  is: "0x000000000000000000000000180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  says: "the owner in slot 0, which may only add tokens now"
  for: [notes]
- id: "prefix"
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: "19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: "the withdrawal hash carries the Ethereum Signed Message prefix"
  for: [notes]
- id: "pay"
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: "156108fc02"
  says: "withdraw sends ETH to the recipient with a 2,300-gas transfer"
  for: [what, evidence-1]
- id: "live"
  call: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000005b93a0af2724c74649ffd6ebd28efcd6f0a6aad40000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003e022b3c83269ae93cefb17ec2d5db49e9a53dd6a0a8cc6ec6551b0aa0390046bd4c8959cd2c0e64b9813bf8acd98eab1c9a3e3cadc5c56a56bf0221172f522ada423d2a06bcc938c0deca236e9f5d62b686708dde3d581af94c405c46c499f1a00000000000000000000000000000000000000000000000000000000000000034831e75184461af47d5929100e495473e64cb2c4f4b2886bca8c3114662cd37e546271901b12fd0d4de7075cc5455d55c3f9b87ed3500613270cd44fc9c915ba1db3179deb06a6807ffe14e780f6b883131cff2a5eab2fc5bb33bdf89b9b78ee"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x"
  override: {"0x547afff8e3d9b678dbb3ae55d2994a4978859ffc": {"stateDiff": {"0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xcce53676fa63a2bae457cd7275a6d9dcab66e5d3e8f497d46839f64f5f53527c": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xdad1829e1879dc5c352d0ace0ad0d38f50682aa23ae54fe6c93f1d1638d10e4c": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "a withdrawal of 1e12 wei signed by three test keys passes when the peers mapping marks them"
  for: [what, evidence-1, justification, action]
- id: "deployed"
  call: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000005b93a0af2724c74649ffd6ebd28efcd6f0a6aad40000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003e022b3c83269ae93cefb17ec2d5db49e9a53dd6a0a8cc6ec6551b0aa0390046bd4c8959cd2c0e64b9813bf8acd98eab1c9a3e3cadc5c56a56bf0221172f522ada423d2a06bcc938c0deca236e9f5d62b686708dde3d581af94c405c46c499f1a00000000000000000000000000000000000000000000000000000000000000034831e75184461af47d5929100e495473e64cb2c4f4b2886bca8c3114662cd37e546271901b12fd0d4de7075cc5455d55c3f9b87ed3500613270cd44fc9c915ba1db3179deb06a6807ffe14e780f6b883131cff2a5eab2fc5bb33bdf89b9b78ee"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "the same withdrawal reverts with the deployed peers"
  for: [what, evidence-1]
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"]
  is: "10000000000000000"
  says: "the contract holds 0.01 ETH"
  for: [what, action]
- id: "disable-tx"
  tx: "0x4cb8b8a7e3e69ac0770942ab4e5e4f398149a4d223f2cca6312c28983d271cf9"
  to: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  ok: true
  says: "the owner disabled adding peers in 2018"
  for: [evidence-3]
- id: "owner-code"
  code: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  is: "empty"
  says: "the owner is a plain account"
  for: [notes]
- id: "last"
  tx: "0xda0b6d80798061cf1ebbb3a184c5d191862040995408de8dac6a473787b42b0e"
  ok: true
  says: "the last withdrawal from this address, in block 6,563,243 (2018)"
  for: [evidence-2, justification]
- id: "deposit"
  tx: "0x393eeffc64f80ab44d6990d1a19ebe3dd9bb9c156547bc3eca4544b73ef0dbe0"
  to: "0xb13138c5051a670365e64fc74cf9cbc52590bfa2"
  ok: true
  says: "the 0.01 ETH the contract still holds reached it from a relay"
  for: [whose]
- id: "impl-slot"
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [justification, notes]
- id: "admin-slot"
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: "the EIP-1967 admin slot is empty"
  for: [justification, notes]
- id: "no-upgrade"
  selector: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for: [justification, action]
- id: "no-upgrade2"
  selector: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for: [justification, action]
- id: "no-upgrade3"
  selector: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 0.01 ETH held; withdraw pays on three peers' ecrecover signatures (3 of 3); peers mapping and disable flag only written to 1, addPeer reverts; proxy slots empty, no upgrade selector; test-key withdrawal needs the peer slot set."
  claims: "f060aea62ef539a9b2a686f4e58575b643c894aa79e08c00a41f11fd95fba42b"
related:
- contract-547afff8-fixed-peers
---

## What happens

This 2018 bridge holds 0.01 ETH and pays it out when all three of its peers sign a withdrawal with ECDSA. The peers are fixed and the code cannot change. A quantum attacker who derives the three keys can sign the ETH over to any address.

## Evidence

- [withdraw](https://etherscan.io/address/0x547afff8e3d9b678dbb3ae55d2994a4978859ffc#code) recovers the peers' signatures with ecrecover and pays the recipient they name.
- The [last signed withdrawal](https://etherscan.io/tx/0xda0b6d80798061cf1ebbb3a184c5d191862040995408de8dac6a473787b42b0e) was in 2018.
- [Adding peers](https://etherscan.io/tx/0x4cb8b8a7e3e69ac0770942ab4e5e4f398149a4d223f2cca6312c28983d271cf9) was switched off in 2018, and nothing removes one.

## Reviewer notes

### Mechanism

Unverified code. withdraw(token, amount, to, txHash, v, r, s, from) (0xeea29e3e) recovers each signature over the packed payout with the Ethereum Signed Message prefix, counts a recovered address once and only when peers[address] is 1, needs peersCount - (peersCount - 1) / 3 of them (3 of 3 here), and pays. isWhiteListed(from, to) refuses only a registered relay another payee, so a from that isn't registered passes. addPeer reverts once the disable function (0xd486885a) ran; the flag in slot 8 is only ever written to 1, and the peers mapping is only written in addPeer. There is no proxy and no upgrade selector, and the owner in slot 0 can only add tokens. No withdrawal ran after 2018 (all calls to this address up to block 26.7 million were listed), so nothing shows that the peers can still move the ETH. Rated CRITICAL (exposure rubric): forging the three peer keys takes the pooled ETH (step 1); the verification cannot change and users cannot move the ETH (steps 2 and 4).

### Checks

- eth_getCode at block 26,700,000: 3,431 bytes; identical runtime code to 0x164fe081694ccf1963060f3d1ae34ced15629416
- EIP-1967 implementation and admin slots empty; no upgradeTo, upgradeToAndCall or upgrade selector
- disassembly: no DELEGATECALL, CALLCODE or SELFDESTRUCT; the peers mapping (slot 1) has one write, in addPeer; slot 8 has one write, which sets it to 1
- the contract has no owner() or admin() getter; slot 0 holds owner 0x180b900f9e08fef6fb8d93e0b77359c9e3071d41, an account with no code
- Sourcify and Routescan for 0x547afff8e3d9b678dbb3ae55d2994a4978859ffc: not verified
- value at block 26,700,000: 0.01 ETH + 0 priced tokens = $16; the 0.01 ETH reached it through a relay
- ruled out: an owner path to the ETH: the owner's functions only add tokens
- ruled out: a signer change: addPeer reverts for the owner, and nothing removes or replaces a peer
- checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: confirmed CRITICAL (steps 1-4); added checks for the empty implementation and admin slots, the missing upgrade selectors, and the peers and flag writes.
