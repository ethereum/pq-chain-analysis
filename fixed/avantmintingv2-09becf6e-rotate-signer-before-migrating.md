---
id: avantmintingv2-09becf6e-rotate-signer-before-migrating
format: 2
title: avETH minting refuses order signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves to real code; a benefactor can delegate a new signer or sign through ERC-1271.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  name: AvantMintingV2
  code: verified
  code_url: https://etherscan.io/address/0x09becf6e5e297825d19aa14ed6081a03524532d7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd4d23209aae8630bf386b7393763a5b7865e57cb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 116
impact: liveness
action: Tell benefactors to delegate a signer without real code, or to make sure new code answers ERC-1271, before
  their account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  line: 390
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: an EIP712 order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  line: 391
  has: if (signer != order.benefactor && delegatedSigner[signer][order.benefactor] != DelegatedSignerStatus.ACCEPTED)
    {
  says: the recovered address must be the benefactor or a signer it delegated
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  lines:
  - 396
  - 398
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes) != EIP1271_MAGICVALUE
  says: the EIP1271 signature type asks the benefactor itself through ERC-1271
  for:
  - action
  - justification
  - what
- id: ozzero
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - what
- id: setdel
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  lines:
  - 258
  - 259
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a delegated signer by a direct call
  for:
  - action
  - justification
  - what
- id: confirm
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  lines:
  - 264
  - 269
  has: delegatedStatus[_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed signer accepts the delegation itself
  for:
  - action
  - what
- id: mintrole
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  line: 191
  has: onlyRole(MINTER_ROLE)
  says: only a minter may call mint
  for:
  - what
- id: mintverify
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  line: 193
  has: verifyOrder(order, signature);
  says: mint checks the order signature
  for:
  - what
- id: redeemrole
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  line: 225
  has: onlyRole(REDEEMER_ROLE)
  says: only a redeemer may call redeem
  for:
  - what
- id: redeemverify
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  line: 227
  has: verifyOrder(order, signature);
  says: redeem checks the order signature
  for:
  - what
- id: pull
  source: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  file: contracts/AvantMintingV2.sol
  line: 526
  has: token.safeTransferFrom(benefactor, addresses[i], amountToTransfer);
  says: the collateral of a mint comes from the benefactor
  for:
  - whose
- id: avcoin
  call: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  fn: avantcoin()(address)
  args: []
  is: '0x9469470c9878bf3d6d0604831d9a3a366156f7ee'
  says: the token this contract mints
  for:
  - evidence-2
  - what
- id: avname
  call: '0x9469470c9878bf3d6d0604831d9a3a366156f7ee'
  fn: symbol()(string)
  args: []
  is: avETH
  says: that token is avETH
  for:
  - what
- id: avminter
  call: '0x9469470c9878bf3d6d0604831d9a3a366156f7ee'
  fn: minters(address)(bool)
  args:
  - '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  is: 'true'
  says: avETH still lets this contract mint
  for:
  - evidence-2
  - what
- id: minter
  call: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xaf6fd55a83b0f85b4f330e2b25512c2b669786d2'
  is: 'true'
  says: an account holds MINTER_ROLE at the block
  for:
  - what
- id: redeemer
  call: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x44ac9762eec3a11893fefb11d028bb3102560094137c3ed4518712475b2577cc'
  - '0xaf6fd55a83b0f85b4f330e2b25512c2b669786d2'
  is: 'true'
  says: an account holds REDEEMER_ROLE at the block
  for:
  - what
- id: maxmint
  call: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  fn: maxMintPerBlock()(uint256)
  args: []
  is: '5000000000000000000000'
  says: up to 5,000 avETH (18 decimals) may be minted per block
  for:
  - evidence-2
  - what
- id: maxredeem
  call: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  fn: maxRedeemPerBlock()(uint256)
  args: []
  is: '5000000000000000000000'
  says: up to 5,000 avETH (18 decimals) may be redeemed per block
  for:
  - evidence-2
  - what
- id: weth
  call: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  fn: isSupportedAsset(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: 'true'
  says: WETH is a supported collateral at the block
  for:
  - what
- id: mintok
  tx: '0xca790969edcbedb7fb9686adcd17af10283b53f9a62fe2a472bddaca961d3889'
  to: '0x09becf6e5e297825d19aa14ed6081a03524532d7'
  ok: true
  says: a mint through a signed order succeeded
  for:
  - whose
- id: signercode
  code: '0x3d461625dc02f1d4c8b14601439357be2ec07904'
  is: empty
  says: the benefactor that signed that order has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09becf6e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the 5,000 avETH per-block mint and redeem caps belong to this contract (maxMintPerBlock/maxRedeemPerBlock),
    not avETH; say ''this contract allows 5,000 avETH…'' and link its read page (the card was edited after this
    answer)'
- who: reader-66, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, corrected by the reader on the refuter''s objection: evidence-2 credited the per-block limits
    (5,000 avETH of minting and of redeeming) to the avETH token; they are this contract''s maxMintPerBlock and
    maxRedeemPerBlock (AvantMintingV2.sol lines 103-126), and the bullet now links this contract''s own read page.
    AvantMintingV2 0x09becf6e mints and redeems avETH only on orders signed with ECDSA by a benefactor or a signer
    it delegated; a benefactor keeps ERC-1271 and direct delegation, a delegated signer has no ERC-1271 path: PQ-17,
    INFORMATIONAL. Minting and redeeming are live at the block.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder (AvantMintingV2.sol:390-391) checks ECDSA against the benefactor or its delegated signer; roles, 5,000 avETH limits, WETH and avETH minters(this) read at the block show it live"
  claims: "ae2d8f8635b13c92e66920768051d0c29c0b3911aeed599a345c9b0ee6e95364"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder offers an EIP712 type (ECDSA to the benefactor or an accepted delegate) and an EIP1271 type; the delegated signer has no ERC-1271 path, so the rotation notice applies; roles held and limits non-zero at the block"
  claims: "ae2d8f8635b13c92e66920768051d0c29c0b3911aeed599a345c9b0ee6e95364"
related: []
---

## What happens

This contract mints and redeems avETH on orders that a benefactor, or a signer it delegated, signs with ECDSA; minting and redeeming are live. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Benefactors can delegate anew or sign by ERC-1271.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x09becf6e5e297825d19aa14ed6081a03524532d7#code) recovers the order signer with ECDSA and accepts the benefactor or a signer it delegated.
- [avETH](https://etherscan.io/address/0x9469470c9878bf3d6d0604831d9a3a366156f7ee#readContract) still lets this contract mint, and [this contract](https://etherscan.io/address/0x09becf6e5e297825d19aa14ed6081a03524532d7#readContract) allows 5,000 avETH of minting and of redeeming per block.

## Reviewer notes

### Mechanism

mint (line 191) needs MINTER_ROLE and redeem (line 225) needs REDEEMER_ROLE; both call verifyOrder (lines 193, 227). verifyOrder (lines 384-416) takes a signature type chosen by the submitter. EIP712: OpenZeppelin ECDSA.recover, which reverts on an empty recovery (ECDSA.sol lines 142-144); the recovered address must be order.benefactor or have delegatedSigner[signer][benefactor] == ACCEPTED (lines 390-393). EIP1271: asks order.benefactor isValidSignature(bytes32,bytes) (lines 396-400); a delegated signer has no such path. A benefactor proposes a delegate with setDelegatedSigner (lines 258-261), the delegate accepts with confirmDelegatedSigner (264-271), removeDelegatedSigner revokes (274-277); all are direct calls, no admin. Mint pulls the collateral from the benefactor to custodians (lines 513-534) and has avETH mint to the beneficiary; redeem burns the benefactor's avETH and pays collateral from this contract. State at block 26,438,999: 0xaf6fd55a... holds MINTER_ROLE and REDEEMER_ROLE, maxMintPerBlock and maxRedeemPerBlock are 5,000 avETH, WETH is supported, avETH's minters(this) is true, so the path is live. A gatekeeper can set both limits to zero (disableMintRedeem, lines 252-255) and the admin can raise them again. In the recent transactions read (mint 0xca790969..., 0x7b54823c..., redeem 0xa4915cb8...), each benefactor signed its own order, and the signer 0x3d461625... has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call doing the same act: mint and redeem require MINTER_ROLE or REDEEMER_ROLE and always call verifyOrder (lines 191-193, 225-227); no other function mints avETH or pays out against a burn.
- Ruled out: a signature others relied on before (PQ-15): the order signature is checked in the same call that uses it.
- Ruled out: something breaking with nobody migrating: the recovery is Solidity ecrecover through OpenZeppelin ECDSA with all gas forwarded, and the dossier's EIP-8151 run of mint 0xca790969... succeeds; that replay is not in the study's published record, so it is not cited.
- Ruled out: a benefactor with real code: the EIP1271 signature type asks the benefactor itself (lines 396-400), and it can still delegate a signer by a direct call (lines 258-271).
- Ruled out: a closed or dormant path: roles held, limits above zero, WETH supported and avETH minting rights read at the block.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132 (the rotate-signer pass's "a stranger's call passes too" bucket): setDelegatedSigner is self-scoped, each caller only writes its own delegatedSigner[_][msg.sender] entry; no authorization bypass. Holds.
