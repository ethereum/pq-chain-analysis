---
id: megausdminting-7293d7af-rotate-signer-before-migrating
format: 2
title: MegaUSD minting refuses delegated signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Not active at the block; a delegated signer added later is refused once it takes real code, and can
  be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  name: MegaUSDMinting
  code: verified
  code_url: https://etherscan.io/address/0x7293d7afaad2f461c2e87561c222ece165b0f995#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca520ebca297c41f0886bd5402344026bad88b7a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell benefactors to replace any delegated signer before its account moves to real code; benefactors with
  code can sign through ERC-1271.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: contracts/megausd/MegaUSDMinting.sol
  line: 453
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: an EIP712 order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: contracts/megausd/MegaUSDMinting.sol
  line: 454
  has: if (!(signer == order.benefactor || delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED))
  says: the recovered address must be the benefactor or a signer it delegated
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: contracts/megausd/MegaUSDMinting.sol
  lines:
  - 458
  - 463
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes) != EIP1271_MAGICVALUE
  says: the EIP1271 signature type asks the benefactor itself through ERC-1271
  for:
  - action
  - evidence-2
  - justification
- id: ozzero
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: OpenZeppelin 4.9 ECDSA treats an empty recovery as an invalid signature
  for:
  - justification
  - what
- id: setdel
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: contracts/megausd/MegaUSDMinting.sol
  lines:
  - 298
  - 301
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a delegated signer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: contracts/megausd/MegaUSDMinting.sol
  lines:
  - 304
  - 310
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed signer accepts the delegation itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: contracts/megausd/MegaUSDMinting.sol
  lines:
  - 313
  - 316
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor revokes a delegated signer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whitelisted
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: contracts/megausd/MegaUSDMinting.sol
  line: 467
  has: if (!_whitelistedBenefactors.contains(order.benefactor)) {
  says: the benefactor of an order must be whitelisted
  for:
  - what
- id: mintfn
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: contracts/megausd/MegaUSDMinting.sol
  line: 234
  has: MegaUSD.mint(order.beneficiary, order.megausd_amount);
  says: mint issues MegaUSD to the beneficiary
  for:
  - what
- id: redeemfn
  source: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  file: contracts/megausd/MegaUSDMinting.sol
  line: 265
  has: MegaUSD.burnFrom(order.benefactor, order.megausd_amount);
  says: redeem burns the benefactor's MegaUSD
  for:
  - what
- id: owner
  call: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  fn: owner()(address)
  args: []
  is: '0xca520ebca297c41f0886bd5402344026bad88b7a'
  says: the owner at the block is 0xca52...8b7a
  for:
  - evidence-3
- id: wl
  call: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0xca520ebca297c41f0886bd5402344026bad88b7a'
  is: true
  says: the owner is a whitelisted benefactor at the block
  for:
  - evidence-3
- id: minter
  call: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xca520ebca297c41f0886bd5402344026bad88b7a'
  is: true
  says: the owner holds MINTER_ROLE at the block
  for:
  - evidence-3
- id: usdccfg
  call: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  fn: tokenConfig(address)(uint8,bool,uint128,uint128)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - 0
  - true
  - '500000000000000000000000'
  - '500000000000000000000000'
  says: USDC is an active collateral with per-block limits
  for:
  - evidence-3
- id: global
  call: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  fn: globalConfig()(uint128,uint128)
  args: []
  is:
  - '2500000000000000000000000'
  - '2500000000000000000000000'
  says: the global per-block mint and redeem limits are set above zero
  for:
  - evidence-3
- id: megausd
  call: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  fn: MegaUSD()(address)
  args: []
  is: '0xb26a3fb08d803b7b6a9776c4f3b0ab3270ca21de'
  says: the token this contract mints and redeems
  for:
  - what
- id: tokenname
  call: '0xb26a3fb08d803b7b6a9776c4f3b0ab3270ca21de'
  fn: name()(string)
  args: []
  is: MegaUSD
  says: that token is named MegaUSD
  for:
  - what
- id: nodelegated
  logs: '0x7293d7afaad2f461c2e87561c222ece165b0f995'
  topic: '0xed6a1f03e365a374bf7e9fe68b09cf74960528af699108cb461241efc5ded909'
  from: 23396758
  count: 0
  says: the contract emitted no DelegatedSignerAdded event from its deployment block to the block, so no delegated
    signer is accepted
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7293d7af, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: MegaUSDMinting 0x7293d7afaad2f461c2e87561c222ece165b0f995 verifies EIP-712
    orders with ECDSA.recover and accepts the recovered address only when it is order.benefactor or an accepted
    delegated signer (MegaUSDMinting.sol 453-454); a benefactor with real code can sign through ERC-1271 (458-463).
    The delegated-signer path is not active at the block: no DelegatedSignerAdded event was emitted from deployment
    (block 23,396,758) to the block; setDelegatedSigner (benefactor), confirmDelegatedSigner (delegate) and removeDelegatedSigner
    (benefactor) are direct calls. The mint path is live: the owner 0xca52...8b7a is a whitelisted benefactor with
    MINTER_ROLE, USDC is active, and the global limits are set. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: verifyOrder (MegaUSDMinting.sol:453-454) accepts only order.benefactor or a stored delegatedSigner==ACCEPTED via ECDSA.recover, so a signer taking real code is refused; ERC-1271 asks only the benefactor, and set/remove/confirm (298-316) let it be replaced."
  claims: "8c892b77709f0972c5fc9382b565f9cd6d2e4b46d4134f4e2b46ccac172b65bc"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: verifyOrder (MegaUSDMinting.sol:453-454) accepts only order.benefactor or a stored delegatedSigner==ACCEPTED via ECDSA.recover, so a signer taking real code is refused; ERC-1271 asks only the benefactor, and set/remove/confirm (298-316) let it be replaced."
  claims: "8c892b77709f0972c5fc9382b565f9cd6d2e4b46d4134f4e2b46ccac172b65bc"
related: []
---

## What happens

It mints and redeems MegaUSD on ECDSA orders from a benefactor or its delegate. The delegated-signer path is not active at the block; benefactor: setDelegatedSigner, removeDelegatedSigner; delegate: confirmDelegatedSigner; direct calls. One with real code is refused; an EIP-7702 delegation works.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x7293d7afaad2f461c2e87561c222ece165b0f995#code) recovers an ECDSA order signer and accepts the benefactor or a signer it delegated.
- [No delegated signer is accepted at the block](https://etherscan.io/address/0x7293d7afaad2f461c2e87561c222ece165b0f995); the ERC-1271 path asks only the benefactor, and direct calls let a benefactor set or remove a delegated signer and the delegate confirm it.
- [At the block](https://etherscan.io/address/0x7293d7afaad2f461c2e87561c222ece165b0f995#readContract) the owner is a whitelisted benefactor with minter rights, USDC is an active collateral, and the global limits are set.

## Reviewer notes

### Mechanism

mint and redeem require MINTER_ROLE or REDEEMER_ROLE (MegaUSDMinting.sol lines 216-225, 251-260) and each calls verifyOrder. verifyOrder (lines 445-484) takes a signature type chosen by the submitter. EIP712: OpenZeppelin 4.9 ECDSA.recover (ECDSA.sol lines 139-142: an empty recovery is address(0) and reverts), then the recovered address must equal order.benefactor or have delegatedSigner[signer][benefactor] == ACCEPTED (line 454). EIP1271: asks order.benefactor isValidSignature(bytes32,bytes) (lines 458-463); this is a separate path chosen by the submitter, not a code-first check, and it asks only the benefactor, never a delegated signer. A benefactor sets a delegate with setDelegatedSigner (lines 298-301), the delegate accepts with confirmDelegatedSigner (lines 304-310), and removeDelegatedSigner revokes it (lines 313-316); all are direct calls with no admin. Then the benefactor must be whitelisted (line 467), beneficiary approved, stable price limits, expiry. At block 26438999 the mint path is live: the owner is a whitelisted benefactor, holds MINTER_ROLE, USDC is active with per-block limits, and the global limits are set. No DelegatedSignerAdded event was emitted from deployment (block 23,396,758) to the block, so no delegated signer is accepted and the delegated-signer path is not active at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call doing the same act: mint and redeem require MINTER_ROLE or REDEEMER_ROLE and always call verifyOrder (lines 216-225, 251-260); a benefactor has no unsigned path.
- Ruled out: PQ-15: the order signature is checked in the same call that uses it, so nobody acts on it beforehand.
- Ruled out: a benefactor with real code: the EIP1271 signature type asks the benefactor through ERC-1271 (lines 458-463), so it keeps signing if its new code answers isValidSignature(bytes32,bytes); a delegated signer has no such path.
- Ruled out: something breaking with nobody migrating: the recovery is a Solidity ecrecover call given all gas; the dossier lists no replay that fails.
- Ruled out: the delegated-signer path is active at the block: no DelegatedSignerAdded event was emitted from deployment block 23,396,758 to block 26,438,999, so no delegated signer is accepted; the setters remain open direct calls (lines 298-316).
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setDelegatedSigner is self-scoped, each caller only writes its own delegatedSigner[_][msg.sender] entry; no authorization bypass. Holds.
