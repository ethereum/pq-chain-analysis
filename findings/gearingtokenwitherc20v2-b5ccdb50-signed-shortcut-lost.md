---
id: gearingtokenwitherc20v2-b5ccdb50-signed-shortcut-lost
format: 2
title: TermMax loan holders whose accounts take real code lose the signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to set a delegate is lost, by a holder moving to real code; the direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  name: GearingTokenWithERC20V2
  project: term-structure
  code: verified
  code_url: https://etherscan.io/address/0x09d79cb520548605713d89775c174c00469a1821#code
  proxy_of: '0x09d79cb520548605713d89775c174c00469a1821'
  copies: 214
  family: bc8b378525cc28402d7504f4b776d8b2
  upgradeable: 'no'
  admin: '0x8922f45aaf4a6091bb902e8719c92ff9214d6546'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that the signed delegation stops once their account takes real code; setDelegate does the same
  directly.
evidence_level: source
checks:
- id: clone
  code: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  is: contract
  bytes: 45
  says: this address runs 45 bytes of clone code at the block
  for:
  - notes
- id: clone-target
  bytecode: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  has: 09d79cb520548605713d89775c174c00469a1821
  says: the 45 bytes name the implementation this clone runs
  for:
  - notes
- id: gt-name
  call: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  fn: name()(string)
  is: GT:USDU/WETH@22MAY2026
  says: this clone carries its own market token name
  for:
  - notes
- id: owner
  call: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  fn: owner()(address)
  is: '0x8922F45AAf4A6091bB902E8719C92Ff9214d6546'
  says: its owner is the market contract that can mint here
  for:
  - notes
- id: market-name
  call: '0x8922f45aaf4a6091bb902e8719c92ff9214d6546'
  fn: name()(string)
  is: Termmax Market:USDU/WETH@22MAY2026
  says: the owner is this market's TermMax market contract
  for:
  - notes
- id: supply
  call: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  fn: totalSupply()(uint256)
  is: 0
  says: no loan token exists at the block
  for:
  - evidence-3
  - what
- id: maturity
  call: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  fn: getGtConfig()((address,address,address,address,uint64,(address,uint32,uint32,bool)))
  is:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdde3eC717f220Fc6A29D6a4Be73F91DA5b718e55'
  - '0xD2F680191EFeA512Ec5e3F748033522DF98844b5'
  - '0x719e77027952929ed3060dbFFC5D43EC50c1cf79'
  - 1779415200
  - - '0xE3a31690392E8E18DC3d862651C079339E2c1ADE'
    - 86000000
    - 82000000
    - true
  says: the market's maturity is 1779415200, 22 May 2026
  for:
  - evidence-3
  - what
- id: expired
  call: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  fn: repay(uint256,uint128,bool)
  args:
  - 1
  - 0
  - false
  reverts_with: '0x5f4487ae'
  says: repay reverts GtIsExpired, raised when maturity has passed
  for:
  - evidence-3
  - what
- id: sig-fn
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/lib/DelegateAble.sol
  lines:
  - 72
  - 77
  has: function setDelegateWithSignature(DelegateParameters memory params, Signature memory signature) external
    virtual {
  says: setDelegateWithSignature is external and takes the delegator's signature
  for:
  - action
  - what
- id: recover
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/lib/DelegateAble.sol
  line: 83
  has: address recoveredAddress = ecrecover(digest, signature.v, signature.r, signature.s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/lib/DelegateAble.sol
  line: 84
  has: if (recoveredAddress == address(0) || recoveredAddress != params.delegator) {
  says: the recovered address must be the delegator
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/lib/DelegateAble.sol
  lines:
  - 56
  - 61
  has: function setDelegate(address delegatee, bool isDelegate_) external virtual {
  says: setDelegate writes the same delegation for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: read
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/AbstractGearingTokenV2.sol
  line: 87
  has: if (msgSender != owner && !isDelegate(owner, msgSender)) {
  says: the delegation is read only where owner-or-delegate is checked
  for:
  - notes
- id: mat-augment
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/AbstractGearingTokenV2.sol
  line: 209
  has: if (config.maturity <= block.timestamp) {
  says: augmentDebt checks maturity before acting
  for:
  - evidence-3
  - what
- id: mat-merge
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/AbstractGearingTokenV2.sol
  line: 255
  has: if (config.maturity <= block.timestamp) {
  says: merge checks maturity before acting
  for:
  - evidence-3
  - what
- id: mat-flash
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/AbstractGearingTokenV2.sol
  line: 339
  has: if (config.maturity <= block.timestamp) {
  says: both flashRepay overloads check maturity here
  for:
  - evidence-3
  - what
- id: mat-repay-remove
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/AbstractGearingTokenV2.sol
  line: 398
  has: if (config.maturity <= block.timestamp) {
  says: repayAndRemoveCollateral checks maturity before acting
  for:
  - evidence-3
  - what
- id: mat-remove
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/AbstractGearingTokenV2.sol
  line: 432
  has: if (config.maturity <= block.timestamp) {
  says: removeCollateral checks maturity before acting
  for:
  - evidence-3
  - what
- id: repay-mat
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/AbstractGearingTokenV2.sol
  lines:
  - 283
  - 285
  has: revert GearingTokenErrorsV2.GtIsExpired();
  says: repay reverts GtIsExpired once maturity has passed
  for:
  - notes
- id: init
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/AbstractGearingTokenV2.sol
  line: 119
  has: _config = config_;
  says: the whole config, maturity included, is written once in the initializer
  for:
  - notes
- id: upd
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/GearingTokenWithERC20V2.sol
  lines:
  - 40
  - 43
  has: collateralCapacity = abi.decode(configData, (uint256));
  says: the only later config write sets collateralCapacity alone
  for:
  - notes
- id: no-1271
  bytecode: '0x09d79cb520548605713d89775c174c00469a1821'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - what
- id: sig-live
  call: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  data: '0x21e439ef00000000000000000000000058dd288abd6a9a5105132a2f6039d9fe29d93598000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c37fd05f51d9a096152be103a8c78e35f8442ae2ba0a8d2295f0e4bb28158375b094baa15f9ff6840fe8ad13a896c8ec2e356c2558b033becc29e88686864183a'
  is: 0x
  says: a valid delegator signature sets the delegation at the block
  for:
  - what
- id: sig-wrong
  call: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  data: '0x21e439ef0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c37fd05f51d9a096152be103a8c78e35f8442ae2ba0a8d2295f0e4bb28158375b094baa15f9ff6840fe8ad13a896c8ec2e356c2558b033becc29e88686864183a'
  reverts_with: '0x8baa579f'
  says: a signature that recovers another address is refused
  for:
  - what
- id: direct-live
  call: '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  data: '0x4a994eef000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x58DD288aBD6A9A5105132A2F6039D9fE29d93598'
  is: 0x
  says: the direct call succeeds from the delegator's own address
  for:
  - evidence-2
  - what
- id: team
  source: '0x09d79cb520548605713d89775c174c00469a1821'
  file: contracts/v2/tokens/GearingTokenWithERC20V2.sol
  line: 8
  has: '@author Term Structure Labs'
  says: the verified source names Term Structure Labs
  for:
  - project
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  is: 0
  says: it holds none of its collateral token
  for:
  - notes
- id: usdu-bal
  call: '0xdde3ec717f220fc6a29d6a4be73f91da5b718e55'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  is: 0
  says: it holds none of its debt token
  for:
  - notes
- id: ft-bal
  call: '0xd2f680191efea512ec5e3f748033522df98844b5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166'
  is: 0
  says: it holds none of its bond token
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x09d79cb520548605713d89775c174c00469a1821'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - notes
- id: no-permit
  selector: '0x09d79cb520548605713d89775c174c00469a1821'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no ERC-20 permit function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5ccdb50, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GearingTokenWithERC20V2 clone 0xb5ccdb50: a PQ-19 migration notice, kept. The 45-byte clone runs
    0x09d79cb5 and is initialized with its own name GT:USDU/WETH@22MAY2026 and owner 0x8922…6546, not the implementation.
    setDelegateWithSignature recovers the signer with ecrecover and requires the delegator named in the call, and
    a real valid delegator signature executes while a mismatched one reverts; setDelegate sets the same delegation
    directly, so a holder whose account takes real code loses only the signed way. The market matured on 22 May
    2026, 180 days before the block, totalSupply is 0 and every delegate-gated function reverts GtIsExpired, so
    a delegation set now grants nothing, which the card states. No ERC-1271 path, $0 held, no fixed gas, no replay.
    INFORMATIONAL, PQ-19. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the clone runs 0x09d79cb5, setDelegateWithSignature recovers with ecrecover and requires the delegator (a valid signature executes, a mismatched one reverts), setDelegate sets the same delegation directly, the market matured on 22 May 2026 with totalSupply 0 so a delegation grants nothing now, and there is no ERC-1271 path or held value. A holder whose account takes real code loses only the signed way, which is the PQ-19 notice, and the card states the expiry."
  claims: "3239e0529bc196b33a667cca3057277ee29684a00b6759332515ce3d9dfc4675"
related: []
---

## What happens

This GearingToken lets a loan holder set a delegate by signature or by a direct call. A delegate's powers end at maturity; this market matured on 22 May 2026 and no loan tokens exist. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [setDelegateWithSignature](https://etherscan.io/address/0x09d79cb520548605713d89775c174c00469a1821#code) recovers the signer with ECDSA and requires it to equal the delegator.
- [setDelegate](https://etherscan.io/address/0x09d79cb520548605713d89775c174c00469a1821#code) sets the same delegation from the caller without a signature.
- [This market](https://etherscan.io/address/0xb5ccdb5089d7988d4a6c2a62bea4b99e77d6d166) matured on 22 May 2026 and has no loan tokens; every function a delegate could call reverts after maturity.

## Reviewer notes

### Mechanism

setDelegateWithSignature (DelegateAble.sol, lines 72-77) calls _checkSignature: the deadline must not have passed (line 80), the nonce must equal nonces(delegator) (line 81), and ecrecover over the EIP-712 digest must return the delegator (lines 83-84); it then bumps the nonce and writes _delegateMapping[delegator].isDelegate[delegatee]. setDelegate (lines 56-61) writes the same mapping for msg.sender, with no signature. The mapping is read in _checkIsOwnerOrDelegate (AbstractGearingTokenV2.sol, line 87) and by the public isDelegate view; _checkIsOwnerOrDelegate guards augmentDebt, merge, both flashRepay overloads, repayAndRemoveCollateral and removeCollateral, and each of those checks config.maturity <= block.timestamp and reverts GtIsExpired (lines 209, 255, 339, 398, 432). maturity is written once, in the initializer (line 119); the later config writes set only collateralCapacity (GearingTokenWithERC20V2.sol, lines 40-43) or the treasurer (AbstractGearingTokenV2.sol, line 129), and neither touches maturity. The market's maturity is 1779415200 (22 May 2026), 180 days before the block, and totalSupply() is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 214 addresses run this code.
- Ruled out: An ERC-1271 path for a delegator with real code: neither isValidSignature selector is in the implementation's 23,149 bytes; the only recovery is DelegateAble.sol line 83.
- Ruled out: Another signed function left out of the card: the only ecrecover line in the verified source is DelegateAble.sol line 83; there is no permit, and neither ERC-1271 selector is in the code.
- Ruled out: An unused implementation: this address is a 45-byte clone of 0x09d79cb520548605713d89775c174c00469a1821 with its own name, owner and maturity, initialized on its own; the implementation is a different address with its own row.
- Ruled out: A live loan book: totalSupply() is 0 and the market matured on 22 May 2026, so a delegation set at the block grants nothing; the card says so instead of speaking as if the market were running.
- Ruled out: A rated finding: nothing here fails with nobody migrating; the source gives the recovery no gas amount (DelegateAble.sol line 83), and the dossier holds no replay of a transaction of this contract.
- Ruled out: A signature another party relies on: it is checked in the same call that sets the delegation, and the delegator can revoke it with a direct call, so no other party holds it.
- Ruled out: Value at the block: the contract holds 0 ETH, 0 WETH (its collateral), 0 USDU (its debt token) and 0 bond tokens; no logs were read, so the card does not claim it never held another token.
- Ruled out: The 213 other addresses running this code keep their own state and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
