---
id: ethenaminting-e13a984d-rotate-signer-before-migrating
format: 2
title: Test USDe minter refuses order signers whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an order signer moves to real code, and the benefactor can delegate another
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe13a984deea627fe332d164d54ddb828cdd978c3'
  name: EthenaMinting
  code: verified
  code_url: https://etherscan.io/address/0xe13a984deea627fe332d164d54ddb828cdd978c3#code
  copies: 2
  family: 52e8e94467ddeb85a218254cc8b6a617
  upgradeable: 'no'
  admin: '0xd7b51dac85c8545b3f7a464b810716528af16285'
value:
  usd: 396
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a new delegated signer with setDelegatedSigner before a benefactor or its signer moves its account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe13a984deea627fe332d164d54ddb828cdd978c3'
  file: contracts/EthenaMinting.sol
  line: 410
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xe13a984deea627fe332d164d54ddb828cdd978c3'
  file: contracts/EthenaMinting.sol
  line: 411
  has: signer == order.benefactor || delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED
  says: the recovered address must be the benefactor or a delegate the benefactor accepted
  for:
  - evidence-1
  - justification
  - what
- id: setdeleg
  source: '0xe13a984deea627fe332d164d54ddb828cdd978c3'
  file: contracts/EthenaMinting.sol
  lines:
  - 284
  - 287
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor names a delegated signer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm
  source: '0xe13a984deea627fe332d164d54ddb828cdd978c3'
  file: contracts/EthenaMinting.sol
  lines:
  - 290
  - 296
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the named signer confirms the delegation
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xe13a984deea627fe332d164d54ddb828cdd978c3'
  file: contracts/EthenaMinting.sol
  lines:
  - 299
  - 302
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor removes a delegated signer
  for:
  - action
  - evidence-2
- id: redeem
  source: '0xe13a984deea627fe332d164d54ddb828cdd978c3'
  file: contracts/EthenaMinting.sol
  lines:
  - 247
  - 256
  has: _transferToBeneficiary(order.beneficiary, order.collateral_asset, order.collateral_amount);
  says: redeem, open to the redeemer role, checks the order and pays collateral to the beneficiary
  for:
  - what
- id: redeemer
  call: '0xe13a984deea627fe332d164d54ddb828cdd978c3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x44ac9762eec3a11893fefb11d028bb3102560094137c3ed4518712475b2577cc'
  - '0x1d475dd6312d21b80eb6123937fe7abc4640ada5'
  is: true
  says: an account holds the redeemer role at the block
  for:
  - what
- id: minter
  call: '0x2dfaf238b8255826a160432126e0bc5db20c33e9'
  fn: minter()(address)
  is: '0x8a39215693aab95038727fb31ebe19ce18903885'
  says: the test USDe this contract mints names another minter
  for:
  - what
- id: mintreverts
  call: '0x2dfaf238b8255826a160432126e0bc5db20c33e9'
  fn: mint(address,uint256)
  args:
  - '0xd7b51dac85c8545b3f7a464b810716528af16285'
  - 1
  from: '0xe13a984deea627fe332d164d54ddb828cdd978c3'
  reverts_with: '0x9cdc2ed5'
  says: a mint of the test USDe called by this contract reverts with the error OnlyMinter()
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e13a984d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TEST Ethena Minting: each order''s ECDSA signature must come from the benefactor or a signer
    it delegated, replaceable with setDelegatedSigner. Minting off at the block (the test USDe names another minter),
    redemptions open. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder ECDSA-recovers and requires the benefactor or an ACCEPTED delegate (EthenaMinting.sol:410-411); setDelegatedSigner/confirm/remove (284-302) let it name another signer"
  claims: "c5dc91718652cfefe205212e52e640994ecf256829102a690a1a66fa3a88326c"
related: []
---

## What happens

This test contract redeems USDe for collateral when its redeemer key submits an order signed with ECDSA by the benefactor or a signer it delegated. A signer whose account takes real code stops counting until the benefactor delegates another. Mints revert today: the test USDe names another minter.

## Evidence

- [verifyOrder](https://etherscan.io/address/0xe13a984deea627fe332d164d54ddb828cdd978c3#code) recovers the order signature with ECDSA and accepts the benefactor or a signer it delegated.
- [setDelegatedSigner](https://etherscan.io/address/0xe13a984deea627fe332d164d54ddb828cdd978c3#code) lets a benefactor name a new signer, who confirms; removeDelegatedSigner drops one.

## Reviewer notes

### Mechanism

redeem (lines 243-265, onlyRole(REDEEMER_ROLE)) and mint/mintWETH (onlyRole(MINTER_ROLE)) call verifyOrder (lines 403-418), which recovers the EIP-712 order hash with OpenZeppelin ECDSA.recover (line 410) and requires the recovered address to be order.benefactor or a delegate with status ACCEPTED in delegatedSigner[signer][benefactor] (line 411). The benefactor writes that mapping by a direct call (setDelegatedSigner, lines 284-287; removeDelegatedSigner, lines 299-302) and the delegate confirms (lines 290-296), so a benefactor or delegate whose account takes real code can be replaced by another signer. At the block: the redeemer EOA 0x1d47...ada5 holds REDEEMER_ROLE and MINTER_ROLE; maxRedeemPerBlock is 2.5e23; the contract holds 0.11 ETH and about 0.099 stETH (a supported asset). The test USDe 0x2dfa...33e9 names 0x8a39...3885 as minter, so usde.mint from this contract reverts OnlyMinter; that token's owner is the same Safe (1.3.0, 1 of 6) that is this contract's admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: verifyOrder has none (lines 403-418).
- Ruled out: the role keys (minter, redeemer, gatekeeper, admin) are checked through msg.sender, not signatures, so EIP-8151 does not touch them.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas to the precompile.
- Ruled out: a signature that another party relied on earlier: the order is checked in the same call that uses it.
- Ruled out: a team name: the source calls itself TEST Ethena Minting, but its admin Safe is not the owner of the production USDe (0xe8dc...7c94), so the project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
