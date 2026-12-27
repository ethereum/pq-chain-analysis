---
id: contract-b79ff97e-sp1-proof
format: 2
title: A bridge mints a wrapped token on SP1 proofs a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: 'The bridge''s verifier and minter can''t be changed; minting is paused, and only a new bridge users move to fixes it.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb79ff97ecc11574a8a78d0b5a9d7c8c2a94bf96a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb79ff97ecc11574a8a78d0b5a9d7c8c2a94bf96a#code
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
action: 'Keep minting paused, and move the token to a new bridge that checks a post-quantum proof.'
evidence_level: bytecode
checks:
- id: selector
  bytecode: '0xb79ff97ecc11574a8a78d0b5a9d7c8c2a94bf96a'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0xb79ff97ecc11574a8a78d0b5a9d7c8c2a94bf96a'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: bridge-purpose
  call: "0xb79ff97ecc11574a8a78d0b5a9d7c8c2a94bf96a"
  fn: "wrappedToken()(address)"
  is: "0xee4c92edb03efdd9b519339edc19ad70c69a9be5"
  says: the contract names the wrapped token it mints
  for: [what, evidence-1]
- id: controller
  call: "0xb79ff97ecc11574a8a78d0b5a9d7c8c2a94bf96a"
  fn: "controller()(address)"
  is: "0x9a0262c0572fb4db08765408eb225e207f40c3d9"
  says: its controller
  for: [what, evidence-1]
- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway's owner, the one address that can freeze the route this contract's proofs take
  for: [justification, action, evidence-3]
- id: freeze-owner
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: "src/SP1VerifierGateway.sol"
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the gateway's owner can freeze a route, which stops every proof through it
  for: [justification, action]
- id: receipt-verifier
  call: '0x9a0262c0572fb4db08765408eb225e207f40c3d9'
  fn: receiptVerifier()(address)
  is: '0xb79ff97ecc11574a8a78d0b5a9d7c8c2a94bf96a'
  says: 'the controller trusts this contract as its receipt verifier'
  for: [what, justification, action, notes]
- id: mint-paused
  call: '0x9a0262c0572fb4db08765408eb225e207f40c3d9'
  fn: mintPaused()(bool)
  is: true
  says: 'minting is paused at the block'
  for: [what, justification, action, notes]
- id: controller-locked
  call: '0xee4c92edb03efdd9b519339edc19ad70c69a9be5'
  data: '0x20db81d6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the token has locked its controller for good'
  for: [justification, notes]
- id: supply
  call: '0xee4c92edb03efdd9b519339edc19ad70c69a9be5'
  fn: totalSupply()(uint256)
  is: '31418438511'
  says: 'the wrapped token has a supply of 31,418.44'
  for: [notes]
- id: governance
  call: '0x9a0262c0572fb4db08765408eb225e207f40c3d9'
  fn: governance()(address)
  is: '0x1455bd7fbfbf92a171ef36025e13959e3b0ad8c0'
  says: 'one account governs the controller and can pause or resume minting'
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge-purpose and controller name the Optimism-style bridge minting 0xee4c\u20269be5, and gateway-owner shows Succinct alone can freeze the v6.1.0 route it uses."
  claims: "52abbd2496541f215453ca59ffcfae0453583207c183b1fa3cd11ac259d5ce5e"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: no admin, controller locked for good, minting paused with one account able to resume; fix is a new bridge users move to; Succinct's freeze isn't this bridge's fix."
  claims: "8170098a9cff57a1017d865f7271ceb7c105857cf03f5ecb35b157f2a837be5c"
related: []
---

## What happens

This contract checks SP1 proofs for a token bridge. On a valid one, the bridge's controller mints the wrapped token 0xee4c…9be5. The proofs are Groth16 over BN254, so a quantum computer could forge one. Minting is paused at the block; one account can resume it.

## Evidence

- [Contract 0xb79ff97ecc11574a8a78d0b5a9d7c8c2a94bf96a](https://etherscan.io/address/0xb79ff97ecc11574a8a78d0b5a9d7c8c2a94bf96a#code) holds the SP1 verifier's address in its code, names a wrapped token and a controller, and its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- That [gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) belongs to 0xcafe…6878, which alone can freeze the route.

## Reviewer notes

### Mechanism

Unverified bytecode of 7003 bytes; its selectors name a controller (0xf77c4791), a wrapped token (0x996c6cc3), a
destination chain id (0xb0750611), createOptimismMintableERC20(bytes32,string,string) and SP1's verifyProof. So it is
the Ethereum side of an Optimism-style token bridge that mints its wrapped token when a v6.1.0 proof passes. No CALL
opcode (0xf1) runs on that path: the contract can neither send ETH nor call a token, so a false proof can only mint
the wrapped token it may already mint. It holds no ETH. The gateway's owner alone sets routes (addRoute and
freezeRoute, both onlyOwner).

### Checks

- Block 26,588,000: 7003 bytes; the code holds the gateway address and the v6.1.0 route selector.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector, so not a proxy.
- owner() and admin() at the block: no answer; no owner function in the dispatcher.
- Not verified on Sourcify or Blockscout; value at the block: 0.00 ETH + 0 priced tokens = $0.
- 40 transactions to it, the last at block 26094163.
- Succinct can freeze route 0x4388a21c, which stops every v6.1.0 proof, but it doesn't administer this bridge, so that isn't the bridge's fix. The controller holds this contract's address in its code, and the token can't change its controller any more (controller-locked).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 with heimdall 0.9.2.
- 2026-12-09: fifth reading for #850: the wrapped token and controller name the purpose, no CALL runs on the proof path,
  and the gateway's owner can freeze the route; confirmed LOW.
- 2026-12-26: LOW to MEDIUM: Succinct's freeze isn't this bridge's fix, and nothing in the bridge can switch the verifier.
