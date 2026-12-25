---
id: contract-1ad8acbd-signer-quorum
format: 2
title: "USDT bridge verifier approves transfers on four ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys release about 172,000 USDT; only those signers can change the verifier, and they still sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1ad8acbdb3670c72645b54a7df55dcf70bce057a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1ad8acbdb3670c72645b54a7df55dcf70bce057a#code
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
action: "Have the four signers move the bridge to a verifier that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0x1ad8acbdb3670c72645b54a7df55dcf70bce057a"
  has: "60015afa"
  says: "a static call to the ecrecover precompile with all remaining gas"
  for:
  - evidence-1
  - what
- id: "compare"
  bytecode: "0x1ad8acbdb3670c72645b54a7df55dcf70bce057a"
  has: "73ffffffffffffffffffffffffffffffffffffffff80837f290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563015416911603610a5e"
  says: "the recovered address is compared with the stored signer at keccak(0)+i, and a difference leaves the loop"
  for:
  - evidence-1
  - what
- id: "length"
  call: "0x1ad8acbdb3670c72645b54a7df55dcf70bce057a"
  fn: "verify(bytes32,bytes32,bytes[])(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000002", []]
  reverts_with: "Verifier: no signers or signatures length mismatch"
  says: "verify needs one signature per stored signer"
  for:
  - evidence-1
- id: "bridge-verifier"
  call: "0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"
  fn: "verifier()(address)"
  is: "0x1ad8acbdb3670c72645b54a7df55dcf70bce057a"
  says: "the bridge uses this address as its verifier"
  for:
  - evidence-2
  - what
- id: "out-tx"
  tx: "0x7c78e377da14206382f15a178fae47c529b9849357c65fdff967bf0d13724f7a"
  to: "0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"
  ok: true
  says: "a real transfer through the bridge with four signatures succeeded"
  for:
  - evidence-2
- id: "bridge-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"]
  is: 171903739207
  says: "0xa0bb1ebf holds 171,903.74 TetherToken at the block"
  for:
  - evidence-3
  - justification
  - action
- id: "setverifier-owner"
  call: "0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"
  fn: "setVerifier(address,uint256,bytes[],bytes[])()"
  args: ["0x1ad8acbdb3670c72645b54a7df55dcf70bce057a", 99999999999, [], []]
  from: "0xe0d54b1648c876d799353154d48086e1ee28a3eb"
  reverts_with: "Verifier: no signers or signatures length mismatch"
  says: "even the bridge owner's setVerifier needs this verifier's signers"
  for:
  - evidence-3
  - justification
  - action
- id: "signers"
  call: "0x1ad8acbdb3670c72645b54a7df55dcf70bce057a"
  fn: "getSigners()(address[])"
  is: ["0x11d5bbc25ac7441aa3e229cc24ad9fda588c4608", "0x24a996eea7525d3b62e25c1ce7894fa4b400e9f4", "0x8a0d488f7bfbb494bd647674a180aa5a39e718df", "0xcd1b6756e8eb77238d9ffe93466c33fed09f700d"]
  says: "the four stored signers"
  for:
  - what
- id: "count"
  storage: "0x1ad8acbdb3670c72645b54a7df55dcf70bce057a"
  slot: 0
  is: 4
  says: "the signer array in slot 0 holds four entries"
  for:
  - what
- id: "rotate"
  call: "0x1ad8acbdb3670c72645b54a7df55dcf70bce057a"
  fn: "setSigners(address[],uint256,bytes[])()"
  args: [["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002"], 99999999999, []]
  reverts_with: "Verifier: no signers or signatures length mismatch"
  says: "setSigners checks signatures from all current signers before replacing them"
  for:
  - justification
  - action
- id: "op-only"
  source: "0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"
  file: "contracts/Bridge.sol"
  lines: [89, 97]
  has: ") external onlyOp() notUsed(uuid) {"
  says: "the bridge's out(), which this verifier decides, is external and gated by onlyOp"
  for:
  - notes
- id: "op-modifier"
  source: "0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"
  file: "contracts/Bridge.sol"
  lines: [52, 53]
  has: "require(ops[msg.sender] || ops[tx.origin]);"
  says: "onlyOp passes only when the sender or the transaction's origin is an operator"
  for:
  - notes
- id: "signer-1"
  code: "0x11d5bbc25ac7441aa3e229cc24ad9fda588c4608"
  is: "empty"
  says: "signer 1 has no code"
  for:
  - notes
  - justification
- id: "signer-2"
  code: "0x24a996eea7525d3b62e25c1ce7894fa4b400e9f4"
  is: "empty"
  says: "signer 2 has no code"
  for:
  - notes
  - justification
- id: "signer-3"
  code: "0x8a0d488f7bfbb494bd647674a180aa5a39e718df"
  is: "empty"
  says: "signer 3 has no code"
  for:
  - notes
  - justification
- id: "signer-4"
  code: "0xcd1b6756e8eb77238d9ffe93466c33fed09f700d"
  is: "empty"
  says: "signer 4 has no code"
  for:
  - notes
  - justification
- id: "no-owner"
  selector: "0x1ad8acbdb3670c72645b54a7df55dcf70bce057a"
  fn: "owner()"
  absent: true
  says: "no owner function"
  for:
  - notes
  - justification
- id: "old-verifier"
  bytecode: "0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"
  has: "4272696467653a20696e76616c6964207369676e617475726520666f72206f6c"
  says: "the bridge's setVerifier reverts 'Bridge: invalid signature for old verifier', so a new verifier needs this one's signers"
  for:
  - notes
  - justification
- id: "out-via-verifier"
  call: "0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"
  fn: "out(bytes16,address,uint256,uint256,address,bytes,bytes[])()"
  args: ["0x11111111111111111111111111111111", "0xdac17f958d2ee523a2206206994597c13d831ec7", 1, 99999999999, "0x0000000000000000000000000000000000000001", "0x", []]
  from: "0xd0b149352e4bd7c956362f39e4a8373ea43812e1"
  reverts_with: "Verifier: no signers or signatures length mismatch"
  says: "out() called by an operator is decided by this verifier"
  for:
  - notes
  - justification
- id: "no-withdraw"
  selector: "0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"
  fn: "withdraw(address,uint256)"
  absent: true
  says: "no owner withdrawal on the bridge"
  for:
  - notes
  - justification
- id: "no-upgrade"
  selector: "0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26"
  fn: "upgradeTo(address)"
  absent: true
  says: "the bridge cannot be upgraded"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: four signer keys all required, bridge holds 171,903 USDT at the block (amount corrected), only the signers replace the verifier; MEDIUM per step 3."
  claims: "42d8edf2c6f123d16c3f8a7fb07abcd6b00b8a3abfbab40d954cfc815bc09ac7"
related:
- contract-1ad8acbd-rotate-signer-before-migrating
---

## What happens

A bridge that holds USDT asks this contract whether a transfer is approved. All four stored signers must sign with ECDSA. A quantum attacker who derives the four keys and the operator's can send itself the bridge's USDT.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1ad8acbdb3670c72645b54a7df55dcf70bce057a#code) recovers each signature with ECDSA and compares it with the stored signer at the same position.
- A [real transfer](https://etherscan.io/tx/0x7c78e377da14206382f15a178fae47c529b9849357c65fdff967bf0d13724f7a) through the [bridge](https://etherscan.io/address/0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26) carries four signatures checked here.
- The [bridge](https://etherscan.io/address/0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26) holds 171,903 USDT, and only the same signers can change its verifier.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. setSigners(address[],uint256,bytes[]) hashes SET_SIGNERS_TYPEHASH, the new list and a deadline under the domain separator and runs the same check against the current signers, reverting 'Verifier: invalid signatures' otherwise; no owner or other setter exists. The bridge at 0xa0bb1ebf... stores this address as verifier() (slot 4) and calls verify in out(...); its setVerifier needs signatures for the old verifier as well, and has no owner bypass in its revert path. Rated MEDIUM (exposure rubric, step 3): the four signers sign in a new verifier. At the block the bridge holds 171,903.74 USDT and uses this verifier; the four signers are key accounts without code, the verifier has no owner, and the bridge has no owner withdrawal or upgrade, so only the signers can sign in a new verifier.

### Checks

- eth_getCode at block 26,700,000: 3,783 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x1ad8acbdb3670c72645b54a7df55dcf70bce057a: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signers, the bridge verifier, its USDT and its setVerifier read at the block; the USDT amount corrected to the block (171,903, not 255,098) and a sentence about the migration notice removed; MEDIUM kept (exposure rubric, step 3: the signers sign in a new verifier).