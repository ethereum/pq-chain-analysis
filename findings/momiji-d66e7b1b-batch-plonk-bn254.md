---
id: momiji-d66e7b1b-batch-plonk-bn254
format: 2
title: Offshift Momiji mints XFT on batch proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: 'A forged batch proof mints XFT up to the daily cap; the owner can switch only once a new verifier is built.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd66e7b1b008a560ad8be69494ce101de188fbcd3"
  name: "Momiji"
  project: offshift
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd66e7b1b008a560ad8be69494ce101de188fbcd3#code
  proxy_of: "0x57aa0f70b7ae751916026435625bbf3c4a3786e6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x45a2498da5bb1bc8e66444e714a2f251b64e18a4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last: 2026-08-25
impact: funds-loss
action: Switch Momiji to a hash-based (STARK or WHIR) batch verifier with updateCircuits or an upgrade.
evidence_level: bytecode
checks:
- id: project-token
  call: "0x76bc677d444f1e9d57daf5187ee2b7dc852745ae"
  fn: "name()(string)"
  is: "Offshift"
  says: "XFT, the token this contract mints, is named Offshift on chain"
  for: [project]
- id: proof-gates-batch
  source: "0x57aa0f70b7ae751916026435625bbf3c4a3786e6"
  file: state.sol
  line: 535
  has: "require(verifyProof(_proof, _batch, _accumulator), 'momiji.publish: invalid proof');"
  says: publish takes a batch only if the verifier accepts its proof
  for: [what, evidence-1, justification]
- id: mints-xft
  source: "0x57aa0f70b7ae751916026435625bbf3c4a3786e6"
  file: state.sol
  line: 457
  has: token.mint(_toAddress(_recipients[i]), _xftAmountOut);
  says: a published batch mints XFT to the withdrawal recipients it names
  for: [what, evidence-1, justification]
- id: daily-cap
  source: "0x57aa0f70b7ae751916026435625bbf3c4a3786e6"
  file: state.sol
  line: 431
  has: 'require(_xftForSwap + dailyMint <= (dailyCap * token.totalSupply() / 1000), "momiji._handlePayments: daily cap exceeded");'
  says: mints are capped per day at dailyCap per thousand of XFT's supply
  for: [justification, notes]
- id: cap-value
  call: "0xd66e7b1b008a560ad8be69494ce101de188fbcd3"
  fn: dailyCap()(uint256)
  is: 5
  says: the cap is 5 per thousand (0.5 %) of the supply a day
  for: [justification, notes]
- id: token
  call: "0xd66e7b1b008a560ad8be69494ce101de188fbcd3"
  fn: token()(address)
  is: "0x76bc677d444f1e9d57daf5187ee2b7dc852745ae"
  says: the minted token is XFT (Offshift)
  for: [what, notes]
- id: verifier
  call: "0xd66e7b1b008a560ad8be69494ce101de188fbcd3"
  fn: verifier()(address)
  is: "0x75b34b7cfd59da58ad94b16be8b549c423f61f69"
  says: Momiji uses the verifier at 0x75b3…1f69
  for: [what, evidence-2]
- id: bn254-modulus
  bytecode: "0x75b34b7cfd59da58ad94b16be8b549c423f61f69"
  has: "30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47"
  says: the verifier's code carries the BN254 base-field modulus
  for: [what, evidence-2]
- id: srs-point
  bytecode: "0x75b34b7cfd59da58ad94b16be8b549c423f61f69"
  has: "260e01b251f6f1c7e7ff4e580791dee8ea51d87a358e038b4efe30fac09383c1"
  says: the verifier's code carries a G2 point of the Aztec Ignition BN254 setup used by PLONK verifiers
  for: [evidence-2]
- id: owner-switches
  source: "0x57aa0f70b7ae751916026435625bbf3c4a3786e6"
  file: state.sol
  line: 163
  has: verifier = IVerifier(_toAddress(_circuits[3]));
  says: updateCircuits, which only the owner may call, sets a new verifier
  for: [justification, action]
- id: owner-upgrades
  source: "0x57aa0f70b7ae751916026435625bbf3c4a3786e6"
  file: state.sol
  lines: [129, 131]
  has: onlyOwner
  says: the owner can upgrade the proxy
  for: [action]
- id: last-batch
  logs: "0xd66e7b1b008a560ad8be69494ce101de188fbcd3"
  topic: "0xad6428c585490bbbc6ea9b4a1d150f301530bd4f6374ce30d6a4c44f547d9458"
  from: 25832039
  to: 25832039
  count: 1
  says: a batch was published on 2026-08-25
  for: [notes]
- id: owner-eoa
  code: "0x45a2498da5bb1bc8e66444e714a2f251b64e18a4"
  is: empty
  says: the owner is an account without code
  for: [notes]
- id: xft-supply
  call: "0x76bc677d444f1e9d57daf5187ee2b7dc852745ae"
  fn: totalSupply()(uint256)
  is: 8669061796434911765007173
  says: XFT's supply is 8,669,061.8
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publish is public and requires verifier.verify (state.sol:535); _handlePayments mints XFT within dailyCap 5 per 1000 of supply a day (431-457); owner EOA can set verifier (159-164)"
  claims: "764642d7465c7e5cc8830cf04c86e8a1b01e316feabb3391c5460bb8d3a43884"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publish is public and requires verifier.verify (state.sol:535); _handlePayments mints XFT within dailyCap 5 per 1000 of supply a day (431-457); owner EOA can set verifier (159-164)"
  claims: "ea0a2649389cd1d414b78586475c9f4b65da24a83c055041957388f107f28e1c"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: Offshift's site offshift.io presents XFT as powered by the Momiji protocol and lists XFT at 0x76bc...45ae, the"
  claims: "a68cc6844229c5693cad23134aec10156e6ecb08f119a6fe34b275a6ddf391a6"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team is read on chain: the token this contract mints, XFT, answers name() with Offshift at the block; the batch, cap, owner and supply checks re-run too."
  claims: "6688fd02ec1d6d41077e818b079fc6b9e00a3cf753e0f89e271a4bee2bb045c5"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateCircuits (state.sol:159, onlyOwner; owner is a code-less key) sets a new verifier; a forged BN254 batch mints XFT up to 0.5%/day: a setting naming a verifier kind, MEDIUM."
  claims: "7eaca99538cfbf76b2826d42951575ea4aac09f0ac25a6c5581528f3073eae2e"
related: []
---

## What happens

Momiji is Offshift's shielded batch system for XFT. A batch of private transactions is accepted on a PLONK proof over the BN254 curve, and its withdrawals mint XFT. A quantum attacker who recovers the setup's secret can prove a batch that mints XFT from nothing, up to 0.5 % of the supply a day.

## Evidence

- [publish](https://etherscan.io/address/0x57aa0f70b7ae751916026435625bbf3c4a3786e6#code) mints XFT for a batch's withdrawals and requires the verifier to accept the batch proof.
- The [verifier](https://etherscan.io/address/0x75b34b7cfd59da58ad94b16be8b549c423f61f69#code) (no verified source) carries BN254 constants and a point of the Aztec Ignition setup.

## Reviewer notes

### Mechanism

`publish` (state.sol lines 496-536) checks the batch's key hashes and roots, runs `_handlePayments` (line 373), which mints XFT for swap and withdrawal payments within `dailyCap` per thousand of the supply a day (lines 431-457), updates the state, and at the end requires `verifyProof` (line 535): 17 public inputs passed to `verifier.verify` (lines 296-305). The verifier 0x75b3…1f69 is unverified; its bytecode holds the BN254 base-field modulus, the scalar-field modulus and the Ignition G2 x-coordinate, the shape of a Noir/Aztec PLONK verifier. With the setup's secret recovered, a false batch verifies and its withdrawals mint XFT to any recipient. The owner, an account without code, can set a new verifier with `updateCircuits` (line 159) or upgrade the proxy (line 129).

### Checks

- Block 26,588,000: UUPS proxy over 0x57aa…86e6; owner 0x45A2…18a4 (no code, nonce 134); the proxy holds 0.00005 ETH and no priced tokens; XFT supply 8,669,061.8.
- Activity: the last batch Blockscout lists is in block 25,832,039 (2026-08-25); the 90-day count was not measured.
- Not checked: whether the verifier is UltraPlonk or Honk; the swap path's price limit.
- Team: Offshift's site offshift.io presents XFT as powered by the Momiji protocol and lists XFT at 0x76bc...45ae, the token this contract mints; its app at momiji.offshift.io embeds this contract's address (both read 2026-12-09).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000; filed as a candidate, MEDIUM (exposure rubric: the fix is a new verifier set by the owner).
- 2026-12-09: re-rated MEDIUM to LOW after the second reading (#338), step 2: the owner's `updateCircuits` sets the verifier directly, one known operator changing a setting.
- 2026-12-09: team name checked for #582.
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).
