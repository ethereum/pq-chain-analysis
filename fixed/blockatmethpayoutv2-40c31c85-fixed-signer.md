---
id: blockatmethpayoutv2-40c31c85-fixed-signer
format: 2
title: BlockATM proxy payouts stop if the fixed finance key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The only payout path open at the block needs a key nothing can replace; it breaks only if that account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  name: BlockATMEthPayoutV2
  project: blockatm
  code: verified
  code_url: https://etherscan.io/address/0x40c31c859eb6d1a25ee288372672864fe2d15da6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b9251a1c8dcc8bf319afb3415184d230eb602c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Have the owner enable finance operations before the finance account takes real code, or redeploy with a
  replaceable signer.
evidence_level: source
checks:
- id: payout-path
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  lines:
  - 993
  - 1008
  has: function payoutByProxy(
  says: payoutByProxy takes the batch, one signature and pays it out
  for:
  - evidence-1
  - what
- id: proxy-gate
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  line: 1031
  has: require(isProxyAddress, "Not a User address");
  says: the submitting proxy must be registered with the factory
  for:
  - what
- id: batch-transfer
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  lines:
  - 912
  - 913
  has: _batchTransferInline(params.safe, payoutToken, recipients, amounts);
  says: the batch transfers the payout token from this contract to the recipients
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  line: 1119
  has: address signer = ecrecover(messageHash, v, r, s);
  says: each batch signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: zero-check
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  line: 1120
  has: require(signer != address(0), "Invalid signature");
  says: an empty recovery reverts the payout call
  for:
  - justification
  - what
- id: finance-check
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  line: 1057
  has: require(financeMap[signer], "Not the finance");
  says: the recovered address must be in the stored finance map
  for:
  - evidence-1
  - justification
  - what
- id: fixed-at-deploy
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  lines:
  - 740
  - 742
  has: processList(newFinanceList, financeMap);
  says: the finance list is set once, from the deployment arguments
  for:
  - action
  - evidence-1
  - justification
  - what
- id: list-one
  call: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  fn: getOwnerAddressList()(address[])
  is:
  - '0xbe414353b29d82135de98ba669e849d0694bd76d'
  says: the finance list holds exactly this one address at the block
  for:
  - what
- id: finance-flag
  call: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  fn: getOwnerAddressFlag(address)(bool)
  args:
  - '0xbe414353b29d82135de98ba669e849d0694bd76d'
  is: true
  says: that address is enabled in the finance map
  for:
  - what
- id: finance-eoa
  code: '0xbe414353b29d82135de98ba669e849d0694bd76d'
  is: empty
  says: the finance key's account has no code at the block
  for:
  - what
- id: switch-off
  call: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  fn: financeOperationsEnabled()(bool)
  is: false
  says: the direct payout calls are switched off at the block
  for:
  - justification
- id: direct-finance
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  lines:
  - 974
  - 979
  has: require(financeOperationsEnabled, "Finance operations disabled");
  says: the finance address's direct payout needs the owner's switch on
  for:
  - notes
- id: enable-switch
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  lines:
  - 816
  - 818
  has: function enableFinanceOperations() external onlyOwner {
  says: only the owner can switch the direct payout calls on
  for:
  - action
- id: owner-live
  call: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  fn: owner()(address)
  is: '0x0b9251a1c8dcc8bf319afb3415184d230eb602c9'
  says: the deployer is still the immutable owner at the block
  for:
  - action
- id: owner-eoa
  code: '0x0b9251a1c8dcc8bf319afb3415184d230eb602c9'
  is: empty
  says: the owner is an account without code, so it can still send transactions
  for:
  - action
- id: no-ec1271
  selector: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no ERC-1271 signature validator
  for:
  - notes
- id: last-payout-tx
  tx: '0xf4310dea9b37d8cf736a0640bf212ba959b9ceafbfc50331330bdda0c2d01422'
  to: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  ok: true
  says: a payout transaction to this contract succeeded days before the block
  for:
  - evidence-2
  - what
- id: payout-event
  logs: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  topic: '0xd500b3832812bc32dc074c9377324b417e79c8f51d5d86b5157d929a56e6cf33'
  from: 26397322
  to: 26397322
  count: 1
  says: the batch payout event left the contract in that block
  for:
  - evidence-2
  - what
- id: tx-shape
  call: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  data: '0x1529bec0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000047fb5fc88a64550000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fb9161d0dc1145ee1527037721a63631a7ed1940000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000006af6c6ea00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041cea350139635389944a3d4386c0471373733eb9242cdd7bcf512846c5cb63f3d3e3a0d159bfc1bde6e71da7fc37838081cddae41898f68511cee30ce0105eca61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xE8BE4Ae3AEbf3462e9Fde26edeFc64193Ea35830'
  at: 26397322
  reverts_with: Nonce too small
  says: the calldata is a payoutByProxy call whose proxy check passed at its own block
  for:
  - evidence-2
  - what
- id: project
  source: '0x40c31c859eb6d1a25ee288372672864fe2d15da6'
  file: BlockATMEthPayoutV2.sol
  line: 1159
  has: contract BlockATMEthPayoutV2
  says: the deployed contract's own name carries the BlockATM product name
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40c31c85, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BlockATMEthPayoutV2, a payout contract (verified source): proxy-signed payouts recover the batch
    signature with a plain ecrecover call (no gas stipend, so not the fixed-gas issue) and require membership in
    a finance map written once by the constructor - no other line writes the map or list, the contract has no proxy
    or upgrade path, and _recoverSigner asks no ERC-1271. The finance list holds exactly one address (a codeless
    nonce-0 EOA) at the block. PQ-17 fixed-signer, INFORMATIONAL (the row was LOW): if that account takes real code,
    the recovery returns empty and every proxy payout reverts, with nothing able to install another key - only a
    new deployment restores a signed path. The same act is not open by direct call until financeOperationsEnabled
    is set: it reads false at the block, both direct paths are gated (lines 979, 880), and the live owner (an EOA,
    55 transactions) can enable them with enableFinanceOperations - the escape hatch the card''s action names. The
    last real payout is check-backed by its receipt, its payout event, and a re-run of its calldata at its own block.
    project=blockatm comes from a check. Refuter agreed with no objections (21 checks); reader settled from the
    sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: payoutByProxy validates the submitting proxy against the factory, the deadline and the nonce, then recovers the batch signature with a plain ecrecover call (line 1119, no gas stipend so not PQ-14), requires a non-zero result and membership in the finance map (lines 1120, 1057 re-read), and the batch moves the contract's own token balance. financeMap and financeList are written only by processList in the constructor (lines 740-742 re-read), no other line writes either, the contract has no proxy or upgrade path, and the finance list holds exactly one address (0xbe414353..., a codeless nonce-0 EOA) at the block. No ERC-1271 ask exists in _recoverSigner. Under EIP-8151, once that account holds real code the recovery returns empty, line 1120 reverts every payoutByProxy call, and nothing can install another key - a new deployment would be needed, which is the fixed-signer shape. The direct paths (payoutByContract, withdrawByFinancial) check only msg.sender against the same map and require financeOperationsEnabled (false at the block), which the live owner (an EOA, 55 transactions) can set - so the same act is not open by direct call until then, which is what keeps this PQ-17 rather than PQ-19, as the author explains. The last real payout is check-backed by its receipt, its payout event, and a re-run of its calldata at its own block. project=blockatm comes from a check. INFORMATIONAL fits; whose is honestly absent. No other card covers this address."
  claims: "e7ee14d2efc72245c58c168894f436b9587b5497df763c5f17c8ea28e2b86499"
related: []
---

## What happens

The contract pays out tokens it holds in batches a proxy submits with one signature. The signature must recover the finance address fixed at deployment; nothing can change that list. If that account takes real code, the recovery returns nothing and proxy payouts stop.

## Evidence

- [payoutByProxy](https://etherscan.io/address/0x40c31c859eb6d1a25ee288372672864fe2d15da6#code) recovers the batch signature with ecrecover and requires the recovered address to be in the finance list fixed at deployment.
- A [payout submitted by a proxy](https://etherscan.io/tx/0xf4310dea9b37d8cf736a0640bf212ba959b9ceafbfc50331330bdda0c2d01422) succeeded days before the pinned block, paying a batch from the contract's balance.

## Reviewer notes

### Mechanism

payoutByProxy (lines 993-1010) validates the submitting address against the factory (line 1031) and the deadline and nonce (line 1037), then recovers the batch signature in _validateSignature (lines 1040-1058): _recoverSigner calls ecrecover (line 1119), the recovery must be non-zero (line 1120) and must sit in financeMap (line 1057); the batch then moves the contract's own token balance. financeMap and financeList are written only by processList in the constructor (lines 741-742); no other line writes either, the contract has no proxy or upgrade path, and no onlyOwner function moves tokens out. _recoverSigner asks no ERC-1271. At the block the finance list holds exactly 0xbe414353…, an EOA that has never sent a transaction (empty code, nonce 0), and financeOperationsEnabled is false. Under EIP-8151, once that account holds real code, ecrecover returns empty, line 1120 reverts every payoutByProxy call, and nothing can install another key: only a new deployment restores a signed path. A 7702 delegation still recovers. The direct paths payoutByContract (lines 974-979) and withdrawByFinancial (lines 879-880) check only msg.sender against the same map, so the migrated account can still call them once the owner (0x0b9251a1…, an EOA) has set financeOperationsEnabled with enableFinanceOperations (lines 816-818). The last payout (tx 0xf4310dea…, block 26397322) came from a registered proxy; replaying its calldata at its own block reverts at the nonce gate, past the proxy check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: none in _recoverSigner (lines 1109-1122), and the isValidSignature selector is absent from the code.
- Ruled out: A signature rechecked after others relied on it: it is recovered and spent in the same call that pays the batch, and nothing checks it later.
- Ruled out: A fixed gas amount at the precompile: the source passes no gas to ecrecover, so nothing fails on activation day.
- Ruled out: A second key or a key setter: the map's only writer is the constructor (lines 741-742); the getter returns exactly the one address, flag true.
- Ruled out: A direct call already open (which would make this a signed-shortcut case): financeOperationsEnabled is false, so the direct payout paths revert until the owner enables them.
- Ruled out: A replay with code at the signer: the study's record lists no run for this family, so the break rests on the code lines and the state reads.
- Ruled out: The owner moving the balance itself: no onlyOwner function transfers tokens or ETH, so the payout paths are the only ways value leaves.
- Ruled out: The address being unused or implementation code: it was called 13 times in the 90 days to the block, and the last payout succeeded at block 26397322.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
