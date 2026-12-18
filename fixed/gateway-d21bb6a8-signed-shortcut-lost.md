---
id: gateway-d21bb6a8-signed-shortcut-lost
format: 2
title: Users of this Across Gateway lose signed funding when accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a user's account takes real code, and the direct transfer-from call still funds
  the same step.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  name: Gateway
  project: across-protocol
  code: verified
  code_url: https://etherscan.io/address/0xe23d26fb40e102a15324d942c5f8954aa2f26d2c#code
  proxy_of: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  copies: 2
  family: 49631e439a88e8f1f0955f0676dfaedd
  upgradeable: 'yes'
  admin: '0x718648c8c531f91b528a7757dd2be813c3940608'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have users whose accounts take real code fund steps with a direct transfer-from entry instead of a signed
  one.
evidence_level: source
checks:
- id: impl
  storage: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e23d26fb40e102a15324d942c5f8954aa2f26d2c'
  says: the proxy's EIP-1967 implementation slot names 0xe23d26fb40e102a15324d942c5f8954aa2f26d2c
  for:
  - evidence-3
- id: proxy-code
  code: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  is: contract
  bytes: 141
  says: the address holds 141 bytes of proxy code
  for:
  - evidence-3
- id: domain
  call: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  says: the proxy's EIP-712 domain is Gateway version 1 at this address, so it is initialized
  is:
  - '0x0f'
  - Gateway
  - '1'
  - 1
  - '0xd21Bb6a8d7510034855B967592c15bFDbe018Ab7'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  for:
  - evidence-3
- id: owner
  call: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  fn: owner()(address)
  says: the owner that can upgrade the Gateway is 0x718648c8c531f91b528a7757dd2be813c3940608
  is: '0x718648C8c531F91b528A7757dD2bE813c3940608'
  for:
  - evidence-3
- id: owner-code
  code: '0x718648c8c531f91b528a7757dd2be813c3940608'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x718648c8c531f91b528a7757dd2be813c3940608'
  is: 741
  says: the owner account has sent 741 transactions, so it is live
  for:
  - notes
- id: authorize-upgrade
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/Gateway.sol
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can authorize an upgrade of the Gateway
  line: 74
  for:
  - notes
- id: team
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/Gateway.sol
  has: Single upgradeable entry point for all Across V5 step submissions.
  says: the verified source names Across V5 as the protocol this Gateway serves
  line: 16
  for:
  - project
- id: execute-fn
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/Gateway.sol
  has: function execute(Step step, SubmitterInputs calldata submitterInputs, FundingEntry[] calldata funding) external
    payable override
  says: execute is external and payable with no access check
  lines:
  - 34
  - 38
  for:
  - what
- id: funding-loop
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/Gateway.sol
  has: _pullFunding(stepId, funding[i], executor);
  says: execute sends each funding entry to the path's executor through _pullFunding
  lines:
  - 54
  - 56
  for:
  - notes
- id: executor
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/Gateway.sol
  has: 'IAcrossV5Executor(executor).executeAcrossV5{value: address(this).balance}('
  says: after funding, the Gateway calls the path's executor
  lines:
  - 63
  - 64
  for:
  - notes
- id: type1-const
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: uint8 constant FUNDING_TRANSFER_FROM = 1;
  says: FUNDING_TRANSFER_FROM is funding type 1
  line: 17
  for:
  - notes
- id: type1
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: _pullTransferFrom(entry.data, to);
  says: funding type 1 routes to the direct transfer-from pull
  lines:
  - 83
  - 84
  for:
  - action
- id: type6-const
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: uint8 constant FUNDING_SIGNED_TRANSFER_FROM = 6;
  says: FUNDING_SIGNED_TRANSFER_FROM is funding type 6
  line: 26
  for:
  - notes
- id: type6
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: _pullSignedTransferFrom(stepId, entry.data, to);
  says: funding type 6 routes to the signed transfer-from pull
  lines:
  - 94
  - 95
  for:
  - notes
- id: other-dispatch
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: function _pullFunding(bytes32 stepId, FundingEntry calldata entry, address to) internal {
  says: the funding dispatcher routes permit, Permit2, EIP-3009 and funder entries to external calls
  lines:
  - 80
  - 100
  for:
  - notes
- id: signed-recover
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: address signer = ECDSA.recover(digest, signature);
  says: the signed transfer-from recovers its signer with ECDSA
  line: 195
  for:
  - evidence-1
  - what
- id: signed-check
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: if (signer != from) revert IGateway.InvalidSignedTransferSignature();
  says: the recovered signer must equal the from address named in the entry
  line: 196
  for:
  - evidence-1
  - what
- id: signed-pull
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: IERC20(token).safeTransferFrom(from, to, amount);
  says: after the check, the Gateway pulls the tokens from from to the executor
  line: 199
  for:
  - what
- id: signed-used
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: $.signedTransferAuthUsed[structHash] = true;
  says: each signed transfer-from authorization is marked used before the pull
  lines:
  - 187
  - 198
  for:
  - notes
- id: direct-pull
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: src/modules/GatewayFunding.sol
  has: IERC20(token).safeTransferFrom(msg.sender, to, amount);
  says: a direct transfer-from entry pulls the caller's own tokens with no signature
  lines:
  - 105
  - 107
  for:
  - action
  - evidence-2
  - what
- id: ecrecover
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover gets the signer from the ecrecover precompile
  line: 148
  for:
  - notes
- id: ecrecover-zero
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: if (signer == address(0)) {
  says: a recovery that returns no address is treated as an invalid signature
  lines:
  - 148
  - 151
  for:
  - notes
- id: recover-reverts
  source: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when the recovery yields no address
  lines:
  - 169
  - 174
  for:
  - what
- id: no-1271
  selector: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: no-1271-legacy
  selector: '0xe23d26fb40e102a15324d942c5f8954aa2f26d2c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: signed-call
  call: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  fn: execute(bytes32,((uint256,bytes32,bytes32,bytes),bytes32[],bytes),(uint256,bytes)[])()
  says: with a stubbed executor and WETH balance and allowance, a relayer's signed transfer-from entry succeeds
  args:
  - '0x99c784b1ec5f53a7bd12b0603726a4f881e73962a89d4633ba9f4c8993aa69c8'
  - - - 1
      - '0x0000000000000000000000000000000000000000000000000000000000000000'
      - '0x000000000000000000000000000000000000000000000000000000000000dead'
      - 0x
    - []
    - 0x
  - - - 6
      - '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ea3e759120709472a5bd30890da481bc7557d50d679bc038c92627e4ca6c3c8d4e2f7b944d91fbd4442d80ffe3bd1f215fa6d1cb6e512df80345b978a80e599f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x00000000000000000000000000000000000000000000000000000000000186a0'
        '0xa6d40439b5565f9590391ec538f5873fb66fb36eda4afa3ac333dc42d62e2274': '0x00000000000000000000000000000000000000000000000000000000000186a0'
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000f3'
  is: 0x
  for:
  - justification
- id: direct-call
  call: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  fn: execute(bytes32,((uint256,bytes32,bytes32,bytes),bytes32[],bytes),(uint256,bytes)[])()
  says: with the same stub and WETH balance, the test account's direct transfer-from entry succeeds with no signature
  args:
  - '0x99c784b1ec5f53a7bd12b0603726a4f881e73962a89d4633ba9f4c8993aa69c8'
  - - - 1
      - '0x0000000000000000000000000000000000000000000000000000000000000000'
      - '0x000000000000000000000000000000000000000000000000000000000000dead'
      - 0x
    - []
    - 0x
  - - - 1
      - '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x00000000000000000000000000000000000000000000000000000000000186a0'
        '0xa6d40439b5565f9590391ec538f5873fb66fb36eda4afa3ac333dc42d62e2274': '0x00000000000000000000000000000000000000000000000000000000000186a0'
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000f3'
  is: 0x
  for:
  - evidence-2
  - justification
  - what
- id: signed-wrong
  call: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  fn: execute(bytes32,((uint256,bytes32,bytes32,bytes),bytes32[],bytes),(uint256,bytes)[])()
  says: a signed entry whose signer is not the named from reverts with InvalidSignedTransferSignature
  args:
  - '0x99c784b1ec5f53a7bd12b0603726a4f881e73962a89d4633ba9f4c8993aa69c8'
  - - - 1
      - '0x0000000000000000000000000000000000000000000000000000000000000000'
      - '0x000000000000000000000000000000000000000000000000000000000000dead'
      - 0x
    - []
    - 0x
  - - - 6
      - '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041aeac5107082303a877d17f84e51efa0acf182d152901ef21682782230fbc72446e1d3e8a05ac67829bd5fc4573bbfe7a30d6138cb1dbd7e410351627a1169d4d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x00000000000000000000000000000000000000000000000000000000000186a0'
        '0xa6d40439b5565f9590391ec538f5873fb66fb36eda4afa3ac333dc42d62e2274': '0x00000000000000000000000000000000000000000000000000000000000186a0'
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000f3'
  reverts_with: '0x97965ff6'
  is: null
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  says: the Gateway holds no ETH
  args:
  - '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  is: '0'
  for:
  - notes
- id: permit2
  call: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  fn: permit2()(address)
  says: the Permit2 funding type calls the canonical Permit2 at 0x000000000022D473030F116dDEE9F6B43aC78BA3
  is: '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  for:
  - notes
- id: logs
  logs: '0xd21bb6a8d7510034855b967592c15bfdbe018ab7'
  topic: '0xbfaace7f8cacff136c141bc1e2fe47b7b4f342f392b7d21b6090ced86ad1d364'
  from: 26437000
  to: 26438999
  count: 0
  says: no step was executed through this Gateway in the 2,000 blocks before the pinned block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d21bb6a8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1: the signed pull also needs the user''s ERC-20 allowance to the Gateway (safeTransferFrom
    at line 199), which the card does not name; the loss and the direct-path comparison do not change; header: the
    row reports 0 transactions in 90 days and the author''s own check saw no StepExecuted log in the 2,000 blocks
    before the block, so the notice describes a Gateway not yet seen in use; ''Activity: not established'' covers
    it, but the reader should know the signed path has never been seen used on c'
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as an INFORMATIONAL PQ-19 migration notice: Across V5 Gateway UUPS proxy (impl 0xe23d26fb, owner
    live) - the signed type-6 transfer-from funding entry recovers via ECDSA.recover (GatewayFunding.sol:195-196)
    and an account with real code cannot pass it; the direct type-1 transfer-from funding and 7702 delegations keep
    working, both re-run as full executes at the block by the refuter. PQ-19 not PQ-16 because the direct path funds
    the same act. Refuter agreed, 17 checks; notes: the signed pull also needs the users ERC-20 allowance (the card
    does not name it; the loss comparison is unaffected) and the signed path has never been seen used on chain (0
    txs in 90d, no StepExecuted log in 2,000 blocks). The author also flagged that the team docs name a different
    live Gateway and this proxy is idle - left as stated on the card.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok at the block. The signed type-6 funding entry recovers with ECDSA and requires the signer to equal the named from (GatewayFunding.sol:195-196); the direct type-1 entry pulls from the caller with no signature, and the refuter re-ran both as full executes. An INFORMATIONAL PQ-19 migration notice is the right rating."
  claims: "9b872a41e364e1b99f07cc4444461ad6157b543d128b6696b3d502a54d9121a3"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Gateway signed type-6 entry recovers the signer and pulls from the named from; the direct type-1 entry pulls from the caller with no signature; the card notes the signed path has never been seen on chain"
  claims: "9b872a41e364e1b99f07cc4444461ad6157b543d128b6696b3d502a54d9121a3"
related: []
---

## What happens

The Gateway can pull a user's tokens on that user's ECDSA-signed transfer-from authorization, which anyone may submit. A user whose account takes real code loses this signed path; a direct transfer-from entry pulling from the caller still funds the same step, and an EIP-7702 delegation keeps it.

## Evidence

- [The verified source](https://etherscan.io/address/0xe23d26fb40e102a15324d942c5f8954aa2f26d2c#code) recovers the signer of a signed transfer-from entry with ECDSA and requires it to be the named from.
- [The same source](https://etherscan.io/address/0xe23d26fb40e102a15324d942c5f8954aa2f26d2c#code) pulls from the caller in a direct transfer-from entry, so a user can fund a step with no signature.
- [The proxy](https://etherscan.io/address/0xd21bb6a8d7510034855b967592c15bfdbe018ab7#code) runs the Gateway code at 0xe23d26fb40e102a15324d942c5f8954aa2f26d2c and is initialized with an owner.

## Reviewer notes

### Mechanism

A 141-byte UUPS proxy whose implementation slot names 0xe23d26fb40e102a15324d942c5f8954aa2f26d2c (Gateway). execute (Gateway.sol lines 34-64) is external payable with no access control: it verifies the caller-supplied path against the step Merkle root and calls _pullFunding(stepId, funding[i], executor) for each funding entry (lines 54-56). Type 6 goes to _pullSignedTransferFrom (GatewayFunding.sol lines 94-95, 179-200): it decodes (from, token, amount, deadline, signature), checks the deadline and the replay map, hashes (from, token, amount, deadline, stepId) under this proxy's EIP-712 domain, recovers the signer with ECDSA.recover (line 195), requires signer == from (line 196), marks it used and pulls from from (line 199). ECDSA.recover calls ecrecover (ECDSA.sol line 148) and reverts on address(0); under EIP-8151 ecrecover returns nothing for an account with real code, so the signed entry fails for that from; an EIP-7702 delegation still recovers. Type 1 calls _pullTransferFrom (lines 83-84, 105-107), safeTransferFrom(msg.sender, to, amount): the caller funds the same executor directly. The owner, an EOA with no code, can upgrade via _authorizeUpgrade (Gateway.sol line 74).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a stored or fixed signer: the recovered signer must equal the from named in the entry (signed-recover, signed-check).
- Ruled out: Not an exit that needs the signature: type 1 pulls from msg.sender with no signature (type1, direct-pull, direct-call).
- Ruled out: No ERC-1271 path: only ECDSA.recover is called; neither ERC-1271 selector is in the implementation (signed-recover, no-1271, no-1271-legacy).
- Ruled out: No fixed gas limit: the ecrecover builtin forwards all gas; the dossier lists no replay (ecrecover).
- Ruled out: The signed path is live: execute has no pause or access check; a signed entry succeeds and a wrong signer reverts (execute-fn, signed-call, signed-wrong).
- Ruled out: Other funding types check signatures in the token, Permit2 or the funder (other-dispatch).
- Ruled out: No fault usable today: a signature from the named from is required and marked used; a wrong signer reverts (signed-check, signed-used, signed-wrong).
- Ruled out: The owner is a live EOA without code and can upgrade via _authorizeUpgrade (owner, owner-code, owner-nonce, authorize-upgrade).
- Ruled out: Quiet, not closed: no ETH held, no StepExecuted log in the last 2,000 blocks, and no call in the study's 90-day table; the team's docs name a different live Gateway, carded as gateway-998d7c17 (bal, logs).
- Ruled out: The row's family has 2 addresses; this card covers this proxy alone (impl, proxy-code).
- Ruled out: Re-rated from the study's LOW to INFORMATIONAL: a notice, with nothing locked (eip, direct-pull).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
