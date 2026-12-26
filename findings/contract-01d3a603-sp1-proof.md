---
id: contract-01d3a603-sp1-proof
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
  address: "0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f#code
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
- id: gateway-in-code
  bytecode: '0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-1, evidence-2]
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
  call: "0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f"
  fn: "wrappedToken()(address)"
  is: "0x540fda223a2198690d31920a921a0b9dff335dbf"
  says: the contract names the wrapped token 0x540f…5dbf it mints and releases
  for: [what, evidence-1]
- id: controller
  call: "0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f"
  fn: "controller()(address)"
  is: "0x2c7db4c2ff8514334f62e6630226e95e72fa6056"
  says: its controller is 0x2c7d…6056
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
  call: '0x2c7db4c2ff8514334f62e6630226e95e72fa6056'
  fn: receiptVerifier()(address)
  is: '0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f'
  says: 'the controller trusts this contract as its receipt verifier'
  for: [what, justification, action, notes]
- id: mint-paused
  call: '0x2c7db4c2ff8514334f62e6630226e95e72fa6056'
  fn: mintPaused()(bool)
  is: true
  says: 'minting is paused at the block'
  for: [what, justification, action, notes]
- id: controller-locked
  call: '0x540fda223a2198690d31920a921a0b9dff335dbf'
  data: '0x20db81d6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the token has locked its controller for good'
  for: [justification, notes]
- id: supply
  call: '0x540fda223a2198690d31920a921a0b9dff335dbf'
  fn: totalSupply()(uint256)
  is: '5001000000'
  says: 'the wrapped token has a supply of 5,001.00'
  for: [notes]
- id: governance
  call: '0x2c7db4c2ff8514334f62e6630226e95e72fa6056'
  fn: governance()(address)
  is: '0xf77b1876803c01967c5a62ef28c5f6de4574f7e1'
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
  note: "tools/verify_card.py, another model, from --prepare: bridge-purpose and controller name the Optimism-style bridge minting 0x540f\u20265dbf, and gateway-owner shows Succinct alone can freeze the v6.1.0 route it uses."
  claims: "816ba856f2a2c468f1c8d022b4daaa406f9a7292e80990ba684f0e02560cde8f"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: bridge's verifier and minter can't change (controller locked); Succinct's freeze and the pause only close it, so a new bridge is the fix; 5,001 wrapped supply"
  claims: "6b55ead4feacfd78536ad3f13d476a904193c2732c97be65df59dc67a37c66d6"
related: []
---

## What happens

This contract checks SP1 proofs for a token bridge. On a valid one, the bridge's controller mints the wrapped token 0x540f…5dbf. The proofs are Groth16 over BN254, so a quantum computer could forge one. Minting is paused at the block; one account can resume it.

## Evidence

- [Contract 0x01d3a603](https://etherscan.io/address/0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f#code) holds the SP1 verifier's address in its code, names a wrapped token and a controller, and its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- That [gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) belongs to 0xcafe…6878, which alone can freeze the route.

## Reviewer notes

### Mechanism

Unverified bytecode of 8,257 bytes; its selectors name a controller (0xf77c4791), a wrapped token (0x996c6cc3), a
destination chain id (0xb0750611), createOptimismMintableERC20(bytes32,string,string) and SP1's verifyProof. So it
is the Ethereum side of an Optimism-style token bridge that mints the wrapped token when a v6.1.0 proof passes.
Starting from the four proof-taking entries in the dispatcher, no CALL opcode (0xf1) is executed: the contract can
neither send ETH nor call a token, so a false proof can only mint the wrapped token it already may mint. It holds no
ETH. The gateway's owner alone sets routes (addRoute, freezeRoute, both onlyOwner).

### Checks

- Block 26,588,000: 8,257 bytes; the code holds the gateway address and the v6.1.0 route selector.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector, so not a proxy.
- owner() and admin() at the block: no answer; no owner function in the dispatcher.
- Not verified on Sourcify or Blockscout; value at the block: 0.00 ETH + 0 priced tokens = $0.
- 3 transactions to it, all from the EOA 0xF77B1876, the last at block 26,430,248.
- Succinct can freeze route 0x4388a21c, which stops every v6.1.0 proof, but it doesn't administer this bridge, so that isn't the bridge's fix. The controller holds this contract's address in its code, and the token can't change its controller any more (controller-locked).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 with heimdall 0.9.2; same eight selectors as contract-b79ff97e.
- 2026-12-09: fifth reading for #850: the wrappedToken and controller calls name the purpose, the code makes no CALL, and
  the gateway's owner can freeze the route; confirmed LOW.
- 2026-12-26: LOW to MEDIUM: Succinct's freeze isn't this bridge's fix, and nothing in the bridge can switch the verifier.
