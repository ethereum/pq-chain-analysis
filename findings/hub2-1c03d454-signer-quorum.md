---
id: hub2-1c03d454-signer-quorum
format: 2
title: Hub bridge pays batches on validators' forgeable ECDSA keys
status: confirmed
severity: MEDIUM
justification: Forged validator keys release the pool; the guardian can sweep every token to a new bridge first.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  name: Hub2
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1c03d454272382aaff97b46fe0f6cd66a65857c1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the guardian move the tokens with panicHalt to a contract that checks post-quantum signatures.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  line: 599
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: a signature counts only if ECDSA recovers the listed validator
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  lines:
  - 672
  - 743
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset installs a new validator set signed by the current one
  for:
  - evidence-2
  - action
  - justification
  - what
- id: events-now
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: state_lastEventNonce()(uint256)
  is: '2'
  says: one event since deployment at the block
  for:
  - evidence-2
- id: quorum
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  lines:
  - 660
  - 663
  has: cumulativePower > _powerThreshold
  says: signing validators must hold more than the threshold power
  for:
  - what
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: events-2022
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: state_lastEventNonce()(uint256)
  at: 14000000
  is: '2'
  says: the same count in January 2022
  for:
  - evidence-2
- id: events-before
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: state_lastEventNonce()(uint256)
  at: 13727844
  is: '1'
  says: no event before block 13,727,845, the valset update
  for:
  - evidence-2
- id: cp
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: state_lastValsetCheckpoint()(bytes32)
  is: '0x191352eada5f51043459c5c34b0b6be7fc57b958f5894f2684ce320f30734114'
  says: the stored validator checkpoint at the block
  for:
  - evidence-2
  - what
- id: vnonce
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: state_lastValsetNonce()(uint256)
  is: '3'
  says: the validator set nonce is 3
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: state_powerThreshold()(uint256)
  is: '43690'
  says: the power threshold is 43,690
  for:
  - what
  - justification
- id: guardian
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: guardian()(address)
  is: '0x70ad4814d105bfacc2426deb15b89626e9af53dd'
  says: the guardian at the block
  for:
  - notes
  - justification
- id: weth
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: wethAddress()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the WETH address the bridge unwraps
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  is: '0'
  says: the bridge holds no WETH
  for:
  - notes
- id: guardian-code
  code: '0x70ad4814d105bfacc2426deb15b89626e9af53dd'
  is: empty
  says: the guardian is a plain account
  for:
  - notes
- id: guardian-nonce
  nonce: '0x70ad4814d105bfacc2426deb15b89626e9af53dd'
  is: 52
  says: the guardian's nonce is 52
  for:
  - notes
- id: valset-log
  logs: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  topic: '0xb119f1f36224601586b5037da909ecf37e83864dddea5d32ad4e32ac1d97e62b'
  from: 13727845
  to: 13727845
  says: the ValsetUpdated event lists validator 0xc9056b69
  for:
  - evidence-2
  - evidence-3
  - what
  count: 1
  has: c9056b69d23bea386a5cbf01a2788470a83faa5f
- id: valset-power
  logs: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  topic: '0xb119f1f36224601586b5037da909ecf37e83864dddea5d32ad4e32ac1d97e62b'
  from: 13727845
  to: 13727845
  says: the first validator's power is 1,586,256,979
  for:
  - what
  - justification
  - evidence-3
  count: 1
  has: 000000000000000000000000000000000000000000000000000000005e8c5c53
- id: valset-min
  logs: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  topic: '0xb119f1f36224601586b5037da909ecf37e83864dddea5d32ad4e32ac1d97e62b'
  from: 13727845
  to: 13727845
  says: the smallest validator power in the event is 238,539
  for:
  - what
  - justification
  - evidence-3
  count: 1
  has: 000000000000000000000000000000000000000000000000000000000003a3cb
- id: batch
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  has: IERC20(_tokenContract).safeTransfer(_destinations[i], _amounts[i]);
  says: submitBatch transfers tokens after the nonce, timeout, checkpoint and signature checks
  for:
  - what
  lines:
  - 749
  - 855
- id: batchnonce
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  has: Batch timeout must be greater than the current block height
  says: submitBatch requires a higher batch nonce and a timeout above the block
  for:
  - what
  - notes
  lines:
  - 770
  - 780
- id: logic
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  has: Address.functionCall(_args.logicContractAddress, _args.payload);
  says: submitLogicCall transfers tokens, makes the call and pays fees after the signature check
  for:
  - what
  - notes
  lines:
  - 866
  - 984
- id: guardian-src
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  has: require(msg.sender == guardian, "permission denied");
  says: changeGuardian and panicHalt require msg.sender == guardian
  for:
  - notes
  - justification
  lines:
  - 1024
  - 1037
- id: impl-slot
  storage: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - what
  - justification
- id: admin-slot
  storage: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - what
  - justification
- id: noupgrade
  selector: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: upgradeTo(address)
  absent: 'true'
  says: the code has no upgradeTo selector
  for:
  - what
  - justification
- id: noupgrade2
  selector: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: upgradeToAndCall(address,bytes)
  absent: 'true'
  says: the code has no upgradeToAndCall selector
  for:
  - what
  - justification
- id: owner-absent
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: owner()(address)
  reverts: 'true'
  says: 'owner() reverts: the contract has no owner function'
  for:
  - what
  - justification
- id: sweep-fn
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  line: 1030
  has: function panicHalt(address[] memory _tokenContracts, address _safeAddress) public {
  says: panicHalt takes the tokens and the address, and requires the guardian
  for:
  - justification
  - action
  - notes
- id: sweep
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  line: 1035
  has: token.safeTransfer(_safeAddress, token.balanceOf(address(this)));
  says: panicHalt sends the whole balance of each listed token to an address the guardian names
  for:
  - justification
  - action
  - notes
- id: sweep-call
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: panicHalt(address[],address)()
  args:
  - - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x000000000000000000000000000000000000bebe'
  from: '0x70ad4814d105bfacc2426deb15b89626e9af53dd'
  is: []
  says: the guardian calls panicHalt at the block and the call succeeds
  for:
  - what
  - justification
  - action
  - notes
- id: sweep-no
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: panicHalt(address[],address)()
  args:
  - - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x000000000000000000000000000000000000bebe'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: permission denied
  says: panicHalt reverts for an account that is not the guardian
  for:
  - what
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Checks hold: threshold 43,690 is below every validator''s power; no proxy or owner; guardian can panicHalt; no ETH or WETH; last set change December 2021.'
  claims: 1c5f845f73cf5c98eb3d2143c3bf13eb296e00d6917b84dffc250d042378dfae
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: panicHalt sends every listed token's whole balance to the guardian's address; its call succeeds at the block; rated MEDIUM."
  claims: "7c8e7ae47cc067cc289b53465dd41bca7e8f3cc4036fdb9492a0686846749248"
related:
- hub2-1c03d454-rotate-signer-before-migrating
---

## What happens

This bridge pays out batches and runs logic calls when validators above a 43,690 power threshold sign with ECDSA; one key passes. Its guardian can call panicHalt to send every listed token's whole balance to any address. A quantum attacker who derives one key can release the tokens.

## Evidence

- [verifySig](https://etherscan.io/address/0x1c03d454272382aaff97b46fe0f6cd66a65857c1#code) compares each validator's address with the address ECDSA recovers from its signature.
- Only the validators' own signatures [install a new set](https://etherscan.io/address/0x1c03d454272382aaff97b46fe0f6cd66a65857c1#code); the last change was in December 2021.
- The [last set](https://etherscan.io/tx/0x0872a60f692a2391fe21a7b41b708459ec738b90cc131e76064f01ff23a89c13) has eight validators; the first holds 1,586,256,979 power against a 43,690 threshold.

## Reviewer notes

### Mechanism

checkValidatorSignatures (625-667) calls verifySig (590-600), which requires ecrecover to return the listed validator, and sums powers until above state_powerThreshold (43,690). The current set of eight validators has powers summing 4,294,967,290, the smallest 238,539, so any one validator alone passes. submitBatch (749-855) checks the token batch nonce, a timeout above the block, arrays, the checkpoint, then signatures, and transfers tokens (unwrapping WETH if that token). submitLogicCall (866-984) checks a timeout, invalidation nonce, arrays, checkpoint and signatures, transfers listed tokens to a logic contract, makes its call and pays fees to the sender. updateValset (672-743) requires a higher nonce and signatures of the current set over the new checkpoint. The guardian (0x70ad4814, a plain account with nonce 52) can change the guardian and call panicHalt (1030-1037): for each token in the list it sends the contract's whole balance to the safe address it names, and both functions require msg.sender == guardian. At the block the guardian's panicHalt call succeeds; another account's call reverts. There is no owner, admin or upgrade path. The last set change was block 13,727,845 (December 2021), valset nonce 3; event nonce 2 shows no batch, logic call or deposit since. At the block it holds no ETH, no WETH and no priced token. submitBatch and submitLogicCall do not check msg.sender; a forger sends them and names its own recipients, and users lose the tokens held. A quantum attacker who derives the guardian key can also move all listed tokens through panicHalt. Rated MEDIUM (exposure rubric, step 3): the guardian, one operator, can move every token to a new contract with panicHalt; the code itself cannot change.

### Checks

- eth_getCode at block 26,700,000: 9,388 bytes
- EIP-1967 implementation and admin slots zero; owner() reverts; no upgradeTo or upgradeToAndCall selector; not a proxy
- Sourcify for 0x1c03d454272382aaff97b46fe0f6cd66a65857c1: verified, name Hub2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0; no WETH
- state_lastValsetNonce 3, state_lastEventNonce 2, state_powerThreshold 43,690; checkpoint 0x1913...
- ValsetUpdated event at block 13,727,845 lists eight validators; the first has 1,586,256,979 power; all powers exceed 43,690
- guardian 0x70ad4814 is a plain account with nonce 52; panicHalt (1030-1037) sends each listed token's whole balance to the address it names; its call succeeds at the block and a non-guardian call reverts
- Ruled out: a way to pass the check without a validator key: verifySig compares ecrecover with each validator; no ERC-1271.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.
- 2026-12-25: re-rated CRITICAL to MEDIUM (step 3, the lead's ruling on live signers on #5187): the guardian, one operator, can move every token with panicHalt; the code itself cannot change.
