---
id: mainchaingatewayv3-64192819-operator-signatures
format: 2
title: Ronin's Ethereum gateway pays out on keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged operator signatures release the gateway's ETH and tokens; the fix is an upgrade through the bridge manager.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x64192819ac13ef72bf6b5ae239ac672b43a9af08"
  name: "MainchainGatewayV3"
  project: ronin
  label:
  code: verified
  code_url: https://etherscan.io/address/0x64192819ac13ef72bf6b5ae239ac672b43a9af08#code
  proxy_of: "0x5019d41b0737e39b51fd6da4859f3e27579e4e69"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb"
value:
  usd: 933272
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Ronin's bridge operators to post-quantum signatures and upgrade the gateway through the bridge manager.
evidence_level: source
checks:
- id: recover
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: MainchainGatewayV3.sol
  line: 284
  has: 'signer = ECDSA.recover({ hash: receiptDigest, v: sig.v, r: sig.r, s: sig.s });'
  says: each operator signature on a withdrawal receipt is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: weight
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: MainchainGatewayV3.sol
  line: 293
  has: if (accumWeight >= minimumWeight) {
  says: the signers' operator weights must reach the minimum vote weight
  for:
  - what
  - evidence-1
- id: pay
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: MainchainGatewayV3.sol
  line: 310
  has: receipt.info.handleAssetOut(payable(receipt.mainchain.addr), tokenAddr, wrappedNativeToken);
  says: the gateway then sends the receipt's asset to its recipient
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: lock
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: MainchainGatewayV3.sol
  line: 304
  has: withdrawalLocked[id] = true;
  says: a high-tier withdrawal is recorded as locked instead of paid, until unlockWithdrawal releases it
  for:
  - what
  - evidence-2
- id: submit
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: MainchainGatewayV3.sol
  line: 136
  has: function submitWithdrawal(Transfer.Receipt calldata _receipt, Signature[] calldata _signatures) external virtual whenNotPaused returns (bool _locked) {
  says: anyone can submit a signed withdrawal receipt
  for:
  - what
- id: docs
  ref: https://github.com/ronin-chain/bridge-contract/blob/a305964635dfeadc67861cc941268ff178a5ca45/script/20240805-upgrade-v3.2.2-fix-mainnet/20240805-hotfix-v3.2.2-mainchain.s.sol
  says: Ronin's own upgrade script names this address as the mainchain gateway and 0x2cf3cfb1 as the mainchain bridge manager
  for:
  - project
  - evidence-3
  - action
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, weight, submit and pay show withdrawals pay on ECDSA operator signatures reaching the minimum weight; ref names the bridge manager"
  claims: "1aa9a6b612707f599a8b58942d9ffd3f7dcf3597fcf96b68783c3fa3e3c17e75"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: submitWithdrawal recovers operator ECDSA signatures and sums weights to the minimum, pays or locks the asset, and the bridge manager can upgrade; no other card covers this issue."
  claims: "9168597db01d0d8082388001eab9612dc587a3672896338adb0b12b5b57a7459"
related: [mainchaingatewayv3-64192819-rotate-signer-before-migrating, gnosissafe-51f6696a-admin-owner-keys]
---

## What happens

Ronin's gateway on Ethereum holds the ETH and tokens bridged to Ronin and pays a withdrawal when bridge operators whose weight reaches the minimum sign its receipt with ECDSA. A quantum attacker who derives enough operator keys can sign withdrawals that empty it.

## Evidence

- [submitWithdrawal](https://etherscan.io/address/0x5019d41b0737e39b51fd6da4859f3e27579e4e69#code) recovers each operator signature with ECDSA and adds operator weights up to the minimum.
- It then [sends the asset](https://etherscan.io/address/0x5019d41b0737e39b51fd6da4859f3e27579e4e69#code) to the receipt's recipient; large withdrawals wait for an unlock.
- The gateway's admin is Ronin's [bridge manager](https://etherscan.io/address/0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb), which can upgrade it.

## Reviewer notes

### Mechanism

submitWithdrawal(receipt, signatures) checks the receipt's chain and id, refuses ERC20 amounts over the daily limit, computes the minimum vote weight from the total operator weight (higher for high-tier amounts, which also lock the withdrawal until an unlocker releases it), recovers each signature with ECDSA in ascending order and sums _operatorWeight until it reaches the minimum (lines 282-297), then records the withdrawal and calls handleAssetOut to send ETH or tokens to the recipient (line 310). Operator weights are pushed from the MainchainBridgeManager (0x2cf3cfb1), which is also the proxy's admin; the manager changes operators and upgrades on proposals signed by Ronin governors.

### Checks

- eth_getCode at block 26,598,000: 2,608 bytes
- EIP-1967 implementation slot at block 26,598,000: 0x5019d41b0737e39b51fd6da4859f3e27579e4e69
- EIP-1967 admin slot at block 26,598,000: 0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb
- Sourcify/Blockscout for 0x64192819ac13ef72bf6b5ae239ac672b43a9af08: verified, name TransparentUpgradeableProxyV2
- Sourcify/Blockscout for 0x5019d41b0737e39b51fd6da4859f3e27579e4e69: verified, name MainchainGatewayV3
- value at block 26,598,000: 597.83 ETH + 4 priced tokens = $933,272
- Header facts: proxy of 0x5019d41b, admin 0x2cf3cfb1 (scaffold). Value: the header's $933,272 counts ETH (597.83) and priced tokens; unpriced tokens are not counted.
- Daily withdrawal limits and the high-tier lock slow a forged quorum but do not stop it; I did not read their values.
- Separate issue on this contract: the PQ-17 card (operators must rotate before migrating).
- Rated MEDIUM: a fix needs an upgrade through the bridge manager and operators with post-quantum keys (several parties).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
- 2026-12-31: linked to the card of Ronin's Safe 0x51f6696a, whose forged owner keys can take this money too (#6848).
