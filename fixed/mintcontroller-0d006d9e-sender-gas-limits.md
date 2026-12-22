---
id: mintcontroller-0d006d9e-sender-gas-limits
format: 2
title: Wrapped POKT mints sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real mint left 1,093 gas spare, below the 15,500 that five cold recoveries add; its sender can
  raise the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  name: MintController
  label: 'deployed by POKT Network: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x0d006d9e862b362180eb602e5973fd1fdb6f78dd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 178
impact: liveness
action: 'Re-estimate mint gas limits under EIP-8151 rules: a replayed five-signature mint used 15,500 more gas than
  today.'
evidence_level: onchain
checks:
- id: entry
  source: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  file: src/MintController.sol
  lines:
  - 158
  - 161
  has: function mintWrappedPocket(MintData calldata data, bytes[] calldata signatures) external {
  says: 'mintWrappedPocket is external with no sender check: anyone may send a mint with the validators'' signatures'
  for:
  - evidence-2
  - what
- id: mint
  source: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  file: src/MintController.sol
  line: 164
  has: wPokt.mint(data.recipient, data.amount, data.nonce);
  says: a verified mint creates wrapped POKT for the recipient
  for:
  - what
  - whose
- id: loop
  source: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  file: src/MintController.sol
  lines:
  - 195
  - 196
  has: currentSigner = ECDSA.recover(digest, _signatures[i]);
  says: every supplied signature is recovered
  for:
  - evidence-2
  - justification
  - what
- id: ret
  source: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  file: src/MintController.sol
  line: 206
  has: return validSignatures > 0 && validSignatures >= signerThreshold;
  says: the mint needs at least signerThreshold validator signatures
  for:
  - evidence-2
  - what
- id: ecr
  source: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover
  for:
  - what
- id: gasall
  bytecode: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  has: 6020604051602081039080840390855afa
  says: 'the call to the recovery precompile takes GAS: all remaining gas, no fixed amount'
  for:
  - action
  - what
- id: threshold
  call: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  fn: signerThreshold()(uint256)
  is: '5'
  says: five validator signatures are required at the block
  for:
  - evidence-2
  - justification
  - what
- id: tight
  tx: '0xc56f7834bca005a86eb9957238b30a3ccb9f90aa8cee066180240f3ab4c20857'
  to: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  ok: true
  says: the mint calls this contract and succeeded today; the node shows gas limit 129,697 and gas used 128,604
  for:
  - evidence-1
  - justification
  - what
- id: today
  replay: '0xbf0a90c92afc660935167990b44f90bfba9e831c7c5117408ac5111f824515e4'
  run: today
  ok: true
  says: the five-signature mint passes today (145,716 gas recorded)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: e8151
  replay: '0xbf0a90c92afc660935167990b44f90bfba9e831c7c5117408ac5111f824515e4'
  run: eip8151
  ok: true
  says: the same mint passes under EIP-8151 within its 220,316 limit (161,216 gas recorded, 15,500 more)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v1
  call: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  fn: validators(address)(bool)
  args:
  - '0x12e08268e155756012bd10163417bd04ecd22b3b'
  is: 'true'
  says: a signer of the tight mint is a validator
  for:
  - evidence-1
- id: v2
  call: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  fn: validators(address)(bool)
  args:
  - '0x754ffd7817e391a16c8d141029823a18e025404c'
  is: 'true'
  says: a signer of the tight mint is a validator
  for:
  - evidence-1
- id: v3
  call: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  fn: validators(address)(bool)
  args:
  - '0x96383b08dafd38e05566cd6941881a503afbfc85'
  is: 'true'
  says: a signer of the tight mint is a validator
  for:
  - evidence-1
- id: v4
  call: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  fn: validators(address)(bool)
  args:
  - '0x974af2ea43b329ef27bee5a9d8e5af02bf4d58fb'
  is: 'true'
  says: a signer of the tight mint is a validator
  for:
  - evidence-1
- id: v5
  call: '0x0d006d9e862b362180eb602e5973fd1fdb6f78dd'
  fn: validators(address)(bool)
  args:
  - '0xdd1a209a52da5a98f61c85e7add9f4f2aafa4d37'
  is: 'true'
  says: a signer of the tight mint is a validator
  for:
  - evidence-1
- id: c1
  code: '0x12e08268e155756012bd10163417bd04ecd22b3b'
  is: empty
  at: 26434373
  says: the signer has no code, so its recovery succeeds and costs the cold surcharge
  for:
  - evidence-1
- id: c2
  code: '0x754ffd7817e391a16c8d141029823a18e025404c'
  is: empty
  at: 26434373
  says: the signer has no code
  for:
  - evidence-1
- id: c3
  code: '0x96383b08dafd38e05566cd6941881a503afbfc85'
  is: empty
  at: 26434373
  says: the signer has no code
  for:
  - evidence-1
- id: c4
  code: '0x974af2ea43b329ef27bee5a9d8e5af02bf4d58fb'
  is: empty
  at: 26434373
  says: the signer has no code
  for:
  - evidence-1
- id: c5
  code: '0xdd1a209a52da5a98f61c85e7add9f4f2aafa4d37'
  is: empty
  at: 26434373
  says: the signer has no code
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d006d9e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: Recorded data settles the question: tx 0xc56f78... (gas limit 129,697, gas used 128,604, 1,093
    spare) recovers 5 distinct validators (0x12e0..., 0x754f..., 0x9638..., 0x974a..., 0xdd1a...), none of them
    the sender, the target, the block''s miner or in the (empty) access list, so all 5 are cold: under EIP-8151
    it needs at least 15,500 more gas (3,100 per cold recovery, the study''s price; the recorded replay of 0xbf0a90...
    of the same function with 5 signatures measures exactly +15,500, 145,716 ->  (the card was edited after this
    answer)'
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: wPokt MintController: tx 0xc56f78… (5 cold validator recoveries, 1,093 gas spare of 129,697) runs
    out of gas under EIP-8151 at its sender''s limit (3,100 per cold recovery, 15,500 total, the same +15,500 measured
    in the recorded replay of 0xbf0a90…, which passes); recovery forwards all gas, so a higher limit fixes it. PQ-18,
    LOW, candidate (no replay of 0xc56f78… itself). Correction: the author first answered question; the refuter
    showed the records settle it, the reader agreed, and the author wrote this card. A rotate-validators notice
    is not filed here.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: 0xc56f78 used 128,604 of 129,697 gas, empty access list; its 5 signatures recover to code-less validators (not sender, target or coinbase), so +15,500 cold exceeds 1,093 spare"
  claims: "3b24e995ee82739f9df8e7f08af49bc63a7fa46fa00f82e11268771cfabf6b47"
related: []
---

## What happens

MintController mints wrapped POKT to a recipient when at least five validators sign; anyone can send the mint. It recovers every signature with all the gas left, so under EIP-8151 a five-signature mint costs 15,500 more, and one sent with a tight limit runs out of gas.

## Evidence

- [A mint](https://etherscan.io/tx/0xc56f7834bca005a86eb9957238b30a3ccb9f90aa8cee066180240f3ab4c20857) signed by five validators used 128,604 of its 129,697 gas limit.
- [mintWrappedPocket](https://etherscan.io/address/0x0d006d9e862b362180eb602e5973fd1fdb6f78dd#code) recovers every signature given and requires five validators.
- [A five-signature mint](https://etherscan.io/tx/0xbf0a90c92afc660935167990b44f90bfba9e831c7c5117408ac5111f824515e4) with a wider gas limit passes under EIP-8151.

## Reviewer notes

### Mechanism

mintWrappedPocket (lines 158-166) calls _verify, which builds the EIP-712 digest and recovers every supplied signature with OpenZeppelin ECDSA.recover (lines 195-196), i.e. Solidity's ecrecover, a STATICCALL that forwards all remaining gas (GAS STATICCALL in the runtime code). A signature counts when its signer is a validator and signers ascend; the mint needs validSignatures >= signerThreshold, which is 5 at the block. Transaction 0xc56f78... (block 26,434,373, empty access list) carries five signatures; recovered off chain against the digest they give 0x12e0..., 0x754f..., 0x9638..., 0x974a..., 0xdd1a..., all validators with no code, none the sender or the target, so all five recoveries are cold. The node shows gas limit 129,697 and gas used 128,604. The study's change adds 3,100 gas per cold successful recovery, 15,500 for five; the recorded replay of 0xbf0a90... (same function, five signatures) measured 145,716 today and 161,216 under EIP-8151, exactly 15,500 more, and passes. 0xc56f78... therefore runs out of gas as sent; with a higher limit it would pass like 0xbf0a90....

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only precompile call takes GAS, so nothing here caps the recovery's gas.
- Ruled out: an ERC-1271 path: _verify has none; a validator whose account takes real code stops counting, which is a separate migration notice (the admin of wPOKT can replace validators with addValidator and removeValidator, lines 91-120), not this card. The recorded eip8151_signer_code run of 0xbf0a90... reverts for that reason.
- Ruled out: copies: the dossier lists none; this address is in use (178 calls in the 90 days to the block).

### Questions

- No replay of 0xc56f7834bca005a86eb9957238b30a3ccb9f90aa8cee066180240f3ab4c20857 itself is recorded; its failure under EIP-8151 at its own limit, and its success with more gas, rest on the five cold recoveries and the recorded replay of 0xbf0a90.... A replay with runs today, eip8151 and eip8151_more_gas would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
