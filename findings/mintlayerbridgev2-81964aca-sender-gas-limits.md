---
id: mintlayerbridgev2-81964aca-sender-gas-limits
format: 2
title: Mintlayer bridge withdrawals sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Real withdrawals run out at their senders' own gas limits under the change; the code fixes no gas
  amount.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  name: MintlayerBridgeV2
  code: verified
  code_url: https://etherscan.io/address/0x81964aca18bc56a4494a9203fb8eed9fa44d9330#code
  copies: 1
  admin: '0xfe50faddda6f2ff3a06e6fe7067867ec8d02f265'
value:
  usd: 38
  whose: users
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: 'Re-estimate withdraw gas limits under EIP-8151 before the fork: two real withdrawals ran out at the limits
  their sender set.'
evidence_level: executed
checks:
- id: name
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 51
  has: contract MintlayerBridgeV2 is Ownable2Step, ReentrancyGuard {
  says: the verified contract is MintlayerBridgeV2
  for:
  - name
- id: quorum
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  lines:
  - 223
  - 231
  has: require(sigs.length >= validatorThreshold, "Insufficient signatures");
  says: a withdrawal needs at least the threshold of signatures, each from a distinct validator (lines 227-229)
  for:
  - evidence-1
  - what
- id: recover
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  lines:
  - 227
  - 228
  has: address signer = ECDSA.recover(digest, sigs[i]);
  says: each signature is recovered with ECDSA and must be a validator
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which gives the precompile all remaining gas
  for:
  - action
  - justification
  - what
- id: payout
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  lines:
  - 196
  - 202
  has: IERC20(auth.token).safeTransfer(auth.to, auth.amount); // escrow release
  says: after the quorum check, escrowed tokens go to the signed recipient
  for:
  - whose
- id: escrow
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  lines:
  - 170
  - 172
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: deposits escrow the depositor's own tokens
  for:
  - whose
- id: rotate
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  lines:
  - 334
  - 346
  has: validators[validator] = true;
  says: executeValidatorChange (owner only) adds and removes validators once scheduled
  for:
  - what
- id: timelock
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 56
  has: uint256 public constant ROTATION_TIMELOCK = 48 hours;
  says: a scheduled change waits 48 hours
  for:
  - what
- id: sweep
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  lines:
  - 418
  - 421
  has: IERC20(token).safeTransfer(coldWalletAddress, amount);
  says: the owner can move escrow to the cold wallet without validator signatures
  for:
  - what
- id: owner
  call: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  fn: owner()(address)
  is: '0xfe50faddda6f2ff3a06e6fe7067867ec8d02f265'
  says: the owner is the Safe 0xfe50...f265
  for:
  - what
- id: safe-owners
  call: '0xfe50faddda6f2ff3a06e6fe7067867ec8d02f265'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe is live, with a threshold of 2
  for:
  - what
- id: threshold
  call: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  fn: validatorThreshold()(uint256)
  is: 2
  says: two validator signatures are needed
  for:
  - what
- id: validators
  call: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  fn: activeValidators()(address[])
  is:
  - '0x58b57502c48804eb93fbd0aad6afd622c1ffc658'
  - '0x985f5297ad9e3ad641aa71e35e7fdde34ae9c7d5'
  - '0xc6d2360db0a42be368687bc35836f9818cca9709'
  says: three validators are set
  for:
  - what
- id: usdc
  call: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  fn: supportedTokens(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is supported at the block
  for:
  - what
- id: weth
  call: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  fn: supportedTokens(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: WETH is supported at the block
  for:
  - what
- id: v1-code
  code: '0x58b57502c48804eb93fbd0aad6afd622c1ffc658'
  is: empty
  says: validator 0x58b5 has no code
  for:
  - evidence-1
- id: v2-code
  code: '0x985f5297ad9e3ad641aa71e35e7fdde34ae9c7d5'
  is: empty
  says: validator 0x985f has no code
  for:
  - evidence-1
- id: v3-code
  code: '0xc6d2360db0a42be368687bc35836f9818cca9709'
  is: empty
  says: validator 0xc6d2 has no code
  for:
  - evidence-1
- id: tx1
  tx: '0x28029177672f17cc50fd6df5061bdd3ea95810b1e9fa785575e7baff7e57fb19'
  to: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  ok: true
  says: a direct USDC withdraw call to this bridge succeeded
  for:
  - action
  - evidence-2
- id: tx2
  tx: '0xc3f786011d484d1ca05627e17447b7d4d5ad78aeb4a00602b6807655d9744e2c'
  to: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  ok: true
  says: a direct WETH withdraw call to this bridge succeeded
  for:
  - action
- id: r1-today
  replay: '0x28029177672f17cc50fd6df5061bdd3ea95810b1e9fa785575e7baff7e57fb19'
  run: today
  ok: true
  says: the engine reproduces the USDC withdrawal today
  for:
  - evidence-2
  - justification
- id: r1-8151
  replay: '0x28029177672f17cc50fd6df5061bdd3ea95810b1e9fa785575e7baff7e57fb19'
  run: eip8151
  ok: false
  says: under EIP-8151 the USDC withdrawal runs out of gas at its own limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r1-deleg
  replay: '0x28029177672f17cc50fd6df5061bdd3ea95810b1e9fa785575e7baff7e57fb19'
  run: eip8151_signer_delegated
  ok: false
  says: 'it fails the same way with a 7702 delegation at the signer: the price fails it'
  for:
  - evidence-2
- id: r2-today
  replay: '0xc3f786011d484d1ca05627e17447b7d4d5ad78aeb4a00602b6807655d9744e2c'
  run: today
  ok: true
  says: the engine reproduces the WETH withdrawal today
  for:
  - justification
- id: r2-8151
  replay: '0xc3f786011d484d1ca05627e17447b7d4d5ad78aeb4a00602b6807655d9744e2c'
  run: eip8151
  ok: false
  says: under EIP-8151 the WETH withdrawal runs out of gas at its own limit
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-81964aca, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: MintlayerBridgeV2: two real withdrawals (spare 5,107 and 4,980 gas) fail under EIP-8151''s 6,200
    extra for two recoveries; recovery passes all gas, so PQ-18 LOW candidate (no more-gas replay). Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MintlayerBridgeV2: two real withdrawals leave less spare gas than EIP-8151 adds for two recoveries; recovery passes all gas. Receipt and source checks; no more-gas replay, stays candidate. PQ-18 LOW."
  claims: "626aab656dd913b714f3857dc33ebcffc96638e09edd446b8f5c7ec87bdacc8f"
related: []
---

## What happens

Mintlayer's bridge pays out escrowed tokens when at least two of its three validators sign a withdrawal; the path is live at the block. Under EIP-8151 two real withdrawals run out of gas at their senders' own limits. The owner Safe can rotate validators after 48 hours and sweep escrow without them.

## Evidence

- [withdraw](https://etherscan.io/address/0x81964aca18bc56a4494a9203fb8eed9fa44d9330#code) recovers each signature with ECDSA and requires distinct validators; the three validators have no code.
- A [real USDC withdrawal](https://etherscan.io/tx/0x28029177672f17cc50fd6df5061bdd3ea95810b1e9fa785575e7baff7e57fb19) succeeds today and runs out of gas under EIP-8151, also with a delegated signer.

## Reviewer notes

### Mechanism

withdraw (lines 187-205) checks the deadline, the nonce, that the token is supported and the recipient, then _verifyQuorum (223-232) requires at least validatorThreshold signatures and recovers each with OpenZeppelin ECDSA.recover, which calls Solidity ecrecover with all remaining gas (ECDSA.sol line 142); each signer must be a validator and strictly increasing. Escrowed tokens are then sent to auth.to (line 202). At block 26,438,999 the threshold is 2, the validators are 0x58b5...c658, 0x985f...c7d5 and 0xc6d2...9709 (all without code), and USDC and WETH are supported. Transactions 0x2802...fb19 (USDC, gas limit 107,756, used 102,649) and 0xc3f7...4e2c (WETH, limit 96,975, used 91,995), both direct withdraw calls sent by validator 0x985f, recover two signatures each; under EIP-8151 both run out of gas exactly at their limits. The owner is the Safe 0xfe50...f265 (2 of 3, the same three addresses); it can schedule and, after 48 hours, execute a validator change (302-364), and can sweep escrow to the cold wallet (418-423).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery is Solidity ecrecover with all remaining gas (ECDSA.sol line 142), the scanner records no gas constant, and both EIP-8151 runs used exactly their transactions' gas limits (107,756 and 96,975), so the sender's limit is what runs out.
- Ruled out: a signer with code: the delegated-signer run fails the same way (out of gas), so the price fails it; the run with real code at the signer reverts, which is a separate migration notice for the validators (the Safe can rotate them), not folded here.
- Ruled out: another step failing: both replays are direct withdraw calls whose other steps are token transfers that check no signature.
- Ruled out: an ERC-1271 path or second release path: _verifyQuorum has none; only the owner's sweep moves escrow without signatures, to the cold wallet.
- Ruled out: path closed: USDC and WETH are supported at the block, the threshold is reachable, and the address had 43 calling transactions in 90 days.
- Ruled out: copies or proxies: none are recorded; the contract has no upgrade path.

### Questions

- The study's record has no run with more gas for these withdrawals: does 0x2802...fb19 succeed under EIP-8151 with 300,000 more gas? That a higher limit fixes it rests on the code forwarding all gas to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
