---
id: hub2eth-897c27fa-validator-signatures
format: 2
title: Minter Hub bridge pays out on validator keys a quantum computer can forge
status: confirmed
severity: MEDIUM
justification: Forged validator signatures release every token it holds; one guardian can first move them to a new contract.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  name: "Hub2Eth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x897c27fa372aa730d4c75b1243e7ea38879194e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 37644
  whose: users
  basis: held
activity:
  txs_90d: 198
  last: 2026-12-07
impact: funds-loss
action: Deploy a bridge that checks post-quantum signatures, then have the guardian move every token to it with panicHalt.
evidence_level: source
checks:
- id: ecdsa
  source: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  file: Hub2Eth.sol
  line: 641
  has: "return _signer == ecrecover(messageDigest, _v, _r, _s);"
  says: each validator signature is recovered with ecrecover
  for: [what, evidence-1]
- id: power
  source: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  file: Hub2Eth.sol
  line: 703
  has: "cumulativePower > _powerThreshold,"
  says: the signers' power must exceed the threshold
  for: [what, evidence-1]
- id: batch
  source: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  file: Hub2Eth.sol
  line: 791
  has: "function submitBatch("
  says: submitBatch pays a signed batch of transfers
  for: [what, evidence-1]
- id: pays
  source: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  file: Hub2Eth.sol
  line: 887
  has: "IERC20(_tokenContract).safeTransfer(_destinations[i], _amounts[i]);"
  says: after the check, each destination is paid the signed amount
  for: [what, evidence-1]
- id: threshold
  call: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  fn: state_powerThreshold()(uint256)
  is: 2863311530
  says: the threshold is two thirds of 2^32
  for: [what, notes]
- id: guardian-halt
  source: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  file: Hub2Eth.sol
  line: 1073
  has: "require(msg.sender == guardian, \"permission denied\");"
  says: only the guardian can call panicHalt, which sends chosen tokens to a safe address
  for: [justification, action, notes]
- id: guardian-sweeps
  source: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  file: Hub2Eth.sol
  line: 1077
  has: "token.safeTransfer(_safeAddress, token.balanceOf(address(this)));"
  says: panicHalt sends the whole balance of each named token to the address the guardian gives
  for: [justification, action, notes]
- id: guardian
  call: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  fn: guardian()(address)
  is: "0x70ad4814d105bfacc2426deb15b89626e9af53dd"
  says: the guardian at the block
  for: [notes]
- id: guardian-eoa
  code: "0x70ad4814d105bfacc2426deb15b89626e9af53dd"
  is: empty
  says: the guardian is an account without code
  for: [notes]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x897c27fa372aa730d4c75b1243e7ea38879194e2"]
  is: 17141068158
  says: it holds 17,141.07 USDT
  for: [whose, evidence-2]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x897c27fa372aa730d4c75b1243e7ea38879194e2"]
  is: 3327997220
  says: it holds 3,328.00 USDC
  for: [whose, evidence-2]
- id: wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: balanceOf(address)(uint256)
  args: ["0x897c27fa372aa730d4c75b1243e7ea38879194e2"]
  is: 26366133
  says: it holds 0.26 WBTC
  for: [whose, evidence-2]
- id: batch-tx
  tx: "0xafeb2794881ca26ecdf974a4668de4ceb1edf7b28f82256f826f84293d349e05"
  to: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  ok: true
  says: a signed batch was paid in the window, so validators' public keys are on chain
  for: [evidence-2, notes]
- id: no-proxy
  storage: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: no implementation slot; the contract is not a proxy
  for: [justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source ties batch payouts to an ECDSA validator quorum; pinned checks and the cited execution confirm use and holdings, while guardian rescue cannot replace verification."
  claims: "26bd453c1a3c939b17d32a901768891607e298614c1cf54bf446b460d17ae021"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitBatch (Hub2Eth.sol 791) pays after ecrecover power > threshold 2,863,311,530; balances 17,141 USDT, 3,328 USDC, 0.26 WBTC read ok; guardian panicHalt at line 1073."
  claims: "4b980b8284cc8868297679ddefd4728f7ef89b5cc7f7072e2a55320f1edcb7ed"
related: []
---

## What happens

Minter Hub's bridge, a Gravity bridge copy, pays out tokens bridged from Minter Hub when validators holding over two
thirds of the power sign a batch with ECDSA keys. A quantum computer that recovers enough of those keys signs a batch
that pays out what it holds.

## Evidence

- In the [verified source](https://etherscan.io/address/0x897c27fa372aa730d4c75b1243e7ea38879194e2#code), submitBatch pays each destination after checkValidatorSignatures recovers each signature with ecrecover and sums power past the threshold.
- [Batches](https://etherscan.io/tx/0xafeb2794881ca26ecdf974a4668de4ceb1edf7b28f82256f826f84293d349e05) carry those signatures; the contract holds 17,141 USDT, 3,328 USDC and 0.26 WBTC, among others.

## Reviewer notes

### Mechanism

submitBatch (791-900) checks the supplied valset against the stored checkpoint, then checkValidatorSignatures
(667-711) over the batch hash: verifySig (632-642) is ecrecover on the eth_sign digest, and power must exceed
state_powerThreshold (2,863,311,530, two thirds of 2^32). It then pays every destination (880-888, WETH as ETH).
updateValset uses the same check, so forged keys can also install their own set. The contract is not a proxy and has no
owner. The guardian 0x70ad...53dd (no code) can call panicHalt (1072-1079) to send chosen tokens to a safe address, so
one known party can empty the pool into a new bridge, though the check itself cannot change. MEDIUM.

### Checks

- At block 26,588,000: threshold, guardian, implementation slot empty, USDT, USDC and WBTC balances.
- Header value is the scaffold's ($37,644, priced tokens). It also holds 5,073.58 TON (0x582d...47def1) and HUB.
- Activity: calls in XATU traces of the 90 days to the block: 114 submitBatch, 82 transferToChain.

### History

- 2026-12-09: found on issue 324 (foreign validator signatures checked on Ethereum) and filed at block 26,588,000.
- 2026-12-26: the guardian's panicHalt named as the fix, not users moving; MEDIUM kept (#5330, R1 step 2).
