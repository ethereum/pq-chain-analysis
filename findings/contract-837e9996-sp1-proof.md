---
id: contract-837e9996-sp1-proof
format: 2
title: 'ETH-to-XMR swaps pay solvers on quantum-forgeable SP1 payment proofs'
status: confirmed
severity: MEDIUM
justification: 'A forged payment proof pays a solver a swap''s ETH; the verifier is fixed, so only a new deployment fixes it.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x837e999606bd4b637d88e73380ac42862421e345"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x837e999606bd4b637d88e73380ac42862421e345#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move swaps to a deployment on a post-quantum proof system, and let open swaps expire.'
evidence_level: source
checks:
- id: selector
  bytecode: '0x837e999606bd4b637d88e73380ac42862421e345'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: verify
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 229
  has: 'try ISP1Verifier(SP1_VERIFIER).verifyProof(PROGRAM_VKEY, publicValues, proof) { }'
  says: settle checks the solver's payment proof with the SP1 verifier
  for: [what, evidence-1]
- id: payout
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 240
  has: '_sendEthExact(winner, payout);'
  says: settle then pays the winning solver the swap's ETH and bond
  for: [what, evidence-1, justification]
- id: immutable
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 39
  has: 'address public immutable SP1_VERIFIER;'
  says: the verifier's address is fixed at deployment
  for: [action, notes]
- id: verifier
  call: '0x837e999606bd4b637d88e73380ac42862421e345'
  fn: SP1_VERIFIER()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the verifier is Succinct's SP1 gateway
  for: [what, evidence-2]
- id: gateway-in-code
  bytecode: '0x837e999606bd4b637d88e73380ac42862421e345'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: route-selector
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 18
  has: 'bytes4 public constant SP1_VERIFIER_SELECTOR = 0x4388a21c;'
  says: settle accepts only proofs for the v6.1.0 route
  for: [evidence-2, justification, action, notes]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2, justification]
- id: groth16-verification
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: SP1VerifierGroth16.sol
  line: 80
  has: this.verifyProof(proof, inputs);
  says: the v6.1.0 verifier checks the Groth16 proof against the public inputs
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: freeze-route
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: SP1VerifierGateway.sol
  line: 54
  has: 'function freezeRoute(bytes4 selector) external onlyOwner {'
  says: the gateway's owner can freeze a route
  for: [justification, action, notes]
- id: gateway-owner
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: owner()(address)
  is: '0xcafef00d348adbd57c37d1b77e0619c6244c6878'
  says: the gateway's owner, a Safe
  for: [justification, notes]
- id: gateway-owner-safe
  call: '0xcafef00d348adbd57c37d1b77e0619c6244c6878'
  fn: getThreshold()(uint256)
  is: 2
  says: the gateway owner answers as a Safe that needs 2 signatures
  for: [justification, notes]
- id: expire
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 258
  has: '_sendEthExact(user, principal);'
  says: an unsettled swap returns its ETH to the user at expiry
  for: [justification, action, notes]
- id: no-escrow-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x837e999606bd4b637d88e73380ac42862421e345']
  is: '0'
  says: ETH held by the contract at this block, in wei
  for: [notes]
- id: intents
  call: '0x837e999606bd4b637d88e73380ac42862421e345'
  fn: intentCounter()(uint256)
  is: 7
  says: the contract has opened 7 swap intents
  for: [notes]
- id: same-code
  call: '0x1111111111111111111111111111111111111111'
  data: '0x00000000'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x73837e999606bd4b637d88e73380ac42862421e3453f7373f27b7eec07f16ffd2919509093f57a0178d6fa3f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'this contract runs exactly the code of 0x73f27b7e, a Chainjump whose source is verified'
  for: [what, evidence-1, evidence-2, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle (Chainjump.sol 229-240) pays the winner on a gateway proof; the route 0x4388a21c goes to the BN254 Groth16 verifier, and the gateway owner (a 2-of-N Safe) can freeze it, so PQ-7 and LOW hold."
  claims: "d99ba2f718301f129af6c1ef59705e45c13be021b7d81caba889178b8521d66a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: SP1_VERIFIER is immutable, no owner or upgrade path, so the fix is a new deployment; unsettled swaps refund at expiry; Succinct's freeze is not this contract's own fix."
  claims: "773f9270812a1a4c0fc8260936c20c3c80b1190ac84242dc0146068340b3fbca"
related: []
---

## What happens

Users lock ETH here for a swap to Monero; the winning solver gets it once an SP1 proof shows it paid the XMR, checked through Succinct's gateway by a Groth16 verifier. Groth16 runs on BN254, so a quantum computer could forge the proof and take each swap's ETH. It holds none now.

## Evidence

- [settle](https://etherscan.io/address/0x73f27b7eec07f16ffd2919509093f57a0178d6fa#code), in the verified code this contract runs, pays the winning solver the swap's ETH once the SP1 verifier accepts its payment proof.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route, the only one settle accepts, goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

createIntent escrows the user's ETH and solvers bid with a bond. settle (Chainjump.sol 203-241) has no caller check: once an auction has ended and a solver has won, anyone can call it. It builds the public values from the swap and the claimed Monero output, requires the proof to start with the v6.1.0 selector (18, 226-228), calls the gateway (229) and pays the winning solver the principal plus its bond (234-240). A forged proof therefore takes a live swap's ETH. SP1_VERIFIER and PROGRAM_VKEY are immutable (39-40), and the contract has no owner or upgrade path, so only a new deployment changes the proof system. Succinct's gateway owner, a Safe, can freeze the v6.1.0 route (gateway line 54): settle then reverts, and each swap returns its ETH to its user at expiry (258). Succinct isn't this contract's administration, so that isn't its fix; users move to a new deployment: MEDIUM. The contract holds no ETH at this block (no-escrow-now) and has opened 7 intents, so usd stays 0.

### Checks

- eth_getCode at block 26,588,000: 6,259 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Etherscan shows only a Similar Match, so the source checks read 0x73f27b7e, whose code is the same byte for byte
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Value: createIntent locks each swap's ETH in this contract and settle pays it out; it holds none at this block (no-escrow-now), so usd stays 0.
- Runtime code compared byte for byte with chainjump-552252a4-sp1-proof and contract-efbfe80d-sp1-proof on the node: identical. Both read the same gateway, program key (0x006945b6…0796), bond (500 bps) and auction (61 s) as this contract.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read in full by CPerezz:01a1f881 for #668: settle, expiry, the immutables and the fixed route from the verified source. Rated LOW (step 2) as its twins are: the gateway's owner can freeze the only route settle accepts, after which every swap refunds its user at expiry. Basis held and whose users, as the lead ruled for TokenMining on #455.
- 2026-12-26: LOW to MEDIUM: Succinct isn't this contract's administration, so its freeze isn't a fix (AGENTS.md); the verifier is fixed, and an open swap returns to its user at expiry.
