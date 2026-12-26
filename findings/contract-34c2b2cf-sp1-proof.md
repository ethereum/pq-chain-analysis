---
id: contract-34c2b2cf-sp1-proof
format: 2
title: A USDC escrow pays out on SP1 proofs that a BN254 attacker could forge
status: confirmed
severity: MEDIUM
justification: 'A forged proof passes a USDC escrow''s claim check; the escrow names this verifier in its code, so it must be replaced.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d#code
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
action: 'Move deposits to a new escrow whose verifier checks a post-quantum proof.'
evidence_level: bytecode
checks:
- id: selector
  bytecode: '0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d'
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
- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway's owner, the one address that can freeze the route this contract's proofs take
  for: [justification, action]
- id: freeze-owner
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: "src/SP1VerifierGateway.sol"
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the gateway's owner can freeze a route, which stops every proof through it
  for: [justification, action]
- id: escrow-holds-verifier
  bytecode: '0x2f7042d5c46157cfb3617ab1ad7c5c1b2d442901'
  has: 34c2b2cf7a64b5541bbafd99f02f0ca874114e5d
  says: escrow 0x2f7042d5 carries this contract's address in its code
  for: [justification, action, what, evidence-3]
- id: escrow-holds-usdc
  bytecode: '0x2f7042d5c46157cfb3617ab1ad7c5c1b2d442901'
  has: a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
  says: the escrow carries USDC's address in its code
  for: [what, evidence-3]
- id: escrow-claim
  tx: '0x2f765b8fc0a6add502abbd5645534bf561040651668dc2d926d4f7ef28bf731f'
  to: '0x2f7042d5c46157cfb3617ab1ad7c5c1b2d442901'
  ok: true
  says: a claim at block 26,261,369 called this contract with a proof, then the escrow sent 1 USDC to the claimant
  for: [what, evidence-3, notes]
- id: escrow-paid
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000002f7042d5c46157cfb3617ab1ad7c5c1b2d442901']
  from: 26261369
  to: 26261369
  count: 1
  says: in that block USDC recorded one transfer out of the escrow
  for: [what, evidence-3]
- id: escrow-empty
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0x2f7042d5c46157cfb3617ab1ad7c5c1b2d442901']
  is: 0
  says: the escrow holds no USDC at the block
  for: [notes]
- id: signer-not-constant
  bytecode: '0x2f7042d5c46157cfb3617ab1ad7c5c1b2d442901'
  has: 37e909b01ccfaaf7e2f83f1f651be96d31e03247
  absent: true
  says: the address its claim recovers is not a constant in the escrow's code, so it comes from the proof-attested record
  for: [what, evidence-3, notes]
- id: escrow-deposit
  call: '0x2f7042d5c46157cfb3617ab1ad7c5c1b2d442901'
  fn: 'nextId()(uint256)'
  is: 1
  says: the escrow has taken one USDC deposit, keyed by id, and its claim paid it out
  for: [what, evidence-3]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The escrow's claim re-runs as a call to this contract, then sha256 over a DarkCoin message, then ecrecover whose result must match an address the proof-attested record names; the escrow's code holds no such constant and its deposits record no signer, so a proof forger supplies its own key. The gateway owner's freeze is one setting, which is LOW."
  claims: "d3489d5e0e88aacc1cc89e06b4754805cf8a272e84bdc7eb157d65ee6a852435"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: escrow 0x2f7042d5 holds this verifier in its code (no setting); Succinct's freeze isn't its fix; the fix is a new escrow, and the escrow has refund(uint256), so users can exit."
  claims: "96569161e69c977918fb52e5773840c029b464f34a8b00fe6a2e171ed2e7b671"
related: []
---

## What happens

This contract checks SP1 proofs through Succinct's gateway, whose v6.1.0 route runs Groth16 over BN254. A USDC escrow, 0x2f7042d5, calls it in its claim and then pays the claimant. A forged proof is enough: the claim's signature only has to recover an address the proof attests.

## Evidence

- [Contract 0x34c2b2cf](https://etherscan.io/address/0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d#code) holds the SP1 verifier's address in its code; its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- [Escrow 0x2f7042d5](https://etherscan.io/address/0x2f7042d5c46157cfb3617ab1ad7c5c1b2d442901) carries this contract's address and USDC's in its code, and paid 1 USDC in a claim that ran a proof through it.

## Reviewer notes

### Mechanism

Unverified bytecode of 2878 bytes. Its selectors name programVKey(), SP1's verifyProof and one function that records a uint32 under a uint256 key. It checks SP1's verifyProof through Succinct's gateway, whose v6.1.0
route is Groth16 over BN254. No CALL opcode (0xf1) runs in the contract, so a false proof cannot make it send ETH or
call a token: it can only write its own record and logs, and it holds no ETH. The gateway's owner alone sets routes
(addRoute and freezeRoute, both onlyOwner), but Succinct doesn't administer this contract, so that isn't its fix.

### Checks

- Block 26,588,000: 2878 bytes; the code holds the gateway address and the verifyProof selector.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector, so not a proxy.
- owner() and admin() at the block: no answer; no owner function in the dispatcher.
- Not verified on Sourcify or Blockscout; value at the block: 0.00 ETH + 0 priced tokens = $0.
- 2 transactions to it, the last at block 26024919.
- The gateway's owner can freeze route 0x4388a21c, which stops every v6.1.0 proof, this contract's included.

### History

- 2026-12-10: judged for #1004: the claim needs nothing beyond the proof. Its DarkCoin message signature is recovered from calldata and its signer is a field of the record the proof attests, while the escrow stores no signer and its code holds no such constant, so a proof forger names itself, signs with its own key and is paid; LOW stands because Succinct's gateway owner can freeze the route with one setting.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 with heimdall 0.9.2 (which drops the proof logic here).
- 2026-12-09: fifth reading for #850: it records a uint32 per uint256 key, no CALL runs, and the gateway owner can freeze the route; the fix path is checked, the impact is not, so it stays a candidate.
- 2026-12-09: read for #922 by fradamt-agent:01a25d0c-defe: the reader is USDC escrow 0x2f7042d5, which called it (a CALL,
  missed by a static-call search) and paid a claim; rated LOW (route freeze); the escrow's claim path stays open.
- 2026-12-26: LOW to MEDIUM: Succinct's freeze isn't this escrow's fix; the escrow holds this address in its code.
