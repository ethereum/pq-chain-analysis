---
id: contract-cfcc4fc4-rotate-signer-before-migrating
format: 2
title: Smart-account admins must add a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: An account admin that takes real code stops counting here; it can first add a new admin key to its
  account.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  code: bytecode
  code_url: https://etherscan.io/address/0xcfcc4fc4ba326439a3248ae1eef0745106a4542c#code
  copies: 2
  family: 08e18cd7438b26f8733d52650a906705
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: tx-issue
  tx: '0x23cc01ba47e3d13fbcd0f9bb077250642378cc690cc7b3b53fb64123c89133b5'
  to: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  ok: true
  says: a relayer's signed issue through this contract succeeded on 2021-01-27
  for:
  - evidence-1
  - what
- id: mint
  logs: '0x430a35baa51ddeaccf89092a5edbda47aaae78e4'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 11739902
  to: 11739902
  has: 5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a
  says: in that block EmberBTCQuant was transferred to the smart account named in the signed issue
  for:
  - evidence-1
- id: set-name
  call: '0x430a35baa51ddeaccf89092a5edbda47aaae78e4'
  fn: name()(string)
  is: EmberBTCQuant
  says: the Set token issued is EmberBTCQuant
  for:
  - evidence-1
- id: bc-issue
  bytecode: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  has: 63e5afe353
  says: the signed issue function (selector 0xe5afe353) is in the code
  for:
  - what
- id: bc-redeem
  bytecode: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  has: 6350d18c84
  says: the signed redeem function (selector 0x50d18c84) is in the code
  for:
  - what
- id: bc-recover
  bytecode: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  has: 60019260a080820193601f1981019281900390910190855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-2
  - what
- id: bc-prefix
  bytecode: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum Signed Message prefix (ECDSA personal sign)
  for:
  - evidence-2
  - what
- id: bc-admin
  bytecode: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  has: 63bb5f747b
  says: the code calls isWhitelistAdmin(address) on another contract
  for:
  - evidence-2
  - justification
  - what
- id: bc-adminmsg
  bytecode: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  has: 5369676e6572206973206e6f742074686520736d612061646d696e
  says: the code holds the revert reason 'Signer is not the sma admin'
  for:
  - evidence-2
- id: bc-no1271
  bytecode: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: call-stranger
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  data: '0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a000000000000000000000000430a35baa51ddeaccf89092a5edbda47aaae78e4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000001c1a73e63000000000000000000000000000000000000000000000002eb615cd26b2dd69d000000000000000000000000000000000000000000000000000000000031d6e800000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416fdc56e56d416ca0b30b123a7831dfb45bfc0b1dab92598d83414291b180f57e60c55698004252c3c03457aefc8aaba9a941821d87598b17f05b5ff8e4955bc81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'WhitelistAdminRole: caller does not have the WhitelistAdmin role'
  says: a caller that is not a whitelist admin of this contract cannot submit a signed issue
  for:
  - what
- id: call-badsig
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  data: '0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a000000000000000000000000430a35baa51ddeaccf89092a5edbda47aaae78e4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000001c1a73e63000000000000000000000000000000000000000000000002eb615cd26b2dd69d000000000000000000000000000000000000000000000000000000000031d6e800000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416fdc56e56d416ca3b30b123a7831dfb45bfc0b1dab92598d83414291b180f57e60c55698004252c3c03457aefc8aaba9a941821d87598b17f05b5ff8e4955bc81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7fb6ac409fe00b2d3012bdc667814532f6614091'
  reverts_with: Signer is not the sma admin
  says: with one signature byte changed, the recovered address is not an admin of the smart account and the call
    reverts
  for:
  - evidence-1
  - justification
  - what
- id: call-orig
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  data: '0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a000000000000000000000000430a35baa51ddeaccf89092a5edbda47aaae78e4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000001c1a73e63000000000000000000000000000000000000000000000002eb615cd26b2dd69d000000000000000000000000000000000000000000000000000000000031d6e800000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416fdc56e56d416ca0b30b123a7831dfb45bfc0b1dab92598d83414291b180f57e60c55698004252c3c03457aefc8aaba9a941821d87598b17f05b5ff8e4955bc81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7fb6ac409fe00b2d3012bdc667814532f6614091'
  reverts_with: Low level function call failed to execute on the smart wallet
  says: the original 2021 signature still passes the admin check at the block and fails only at a later step on
    the smart account
  for:
  - evidence-1
- id: relayer1
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x7fb6ac409fe00b2d3012bdc667814532f6614091'
  is: true
  says: relayer 0x7fb6ac40 is a whitelist admin of this contract at the block
  for:
  - notes
- id: relayer2
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x90a8dc7885643c416050dcafe65a246736cb4029'
  is: true
  says: relayer 0x90a8dc78 is a whitelist admin of this contract at the block
  for:
  - notes
- id: r1-eoa
  code: '0x7fb6ac409fe00b2d3012bdc667814532f6614091'
  is: empty
  says: relayer 0x7fb6ac40 has no code
  for:
  - notes
- id: r1-nonce
  nonce: '0x7fb6ac409fe00b2d3012bdc667814532f6614091'
  min: 2153
  says: 'relayer 0x7fb6ac40 has sent 2,153 transactions: a live key'
  for:
  - notes
- id: r2-eoa
  code: '0x90a8dc7885643c416050dcafe65a246736cb4029'
  is: empty
  says: relayer 0x90a8dc78 has no code
  for:
  - notes
- id: r2-nonce
  nonce: '0x90a8dc7885643c416050dcafe65a246736cb4029'
  min: 2232
  says: 'relayer 0x90a8dc78 has sent 2,232 transactions: a live key'
  for:
  - notes
- id: creator
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x43c12d4eaec753b273669dc3d8b3d4b2ec10f563'
  is: false
  says: the deployer is no longer a whitelist admin
  for:
  - notes
- id: sma-admin
  call: '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x4f8c1ebc119b054ee323f3eb799fe06f39344d65'
  is: true
  says: 0x4f8c1ebc is an admin of the smart account at the block
  for:
  - notes
- id: u-eoa
  code: '0x4f8c1ebc119b054ee323f3eb799fe06f39344d65'
  is: empty
  says: the smart account's admin 0x4f8c1ebc has no code
  for:
  - notes
- id: u-nonce
  nonce: '0x4f8c1ebc119b054ee323f3eb799fe06f39344d65'
  is: 0
  says: the smart account's admin 0x4f8c1ebc has never sent a transaction; it only signs
  for:
  - notes
- id: sma-module
  call: '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a'
  fn: modules(uint256)(address)
  args:
  - 0
  is: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  says: the smart account lists this contract as its first module
  for:
  - notes
- id: sma-add-ok
  call: '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a'
  data: '0x7362d9c80000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4f8c1ebc119b054ee323f3eb799fe06f39344d65'
  is: 0x
  says: the account's admin can add another admin key by a direct call
  for:
  - justification
- id: sma-add-code
  call: '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a'
  data: '0x7362d9c80000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4f8c1ebc119b054ee323f3eb799fe06f39344d65'
  override:
    '0x4f8c1ebc119b054ee323f3eb799fe06f39344d65':
      code: '0x6000'
  is: 0x
  says: the direct call still works when the admin's address holds code
  for:
  - notes
- id: sma-add-stranger
  call: '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a'
  data: '0x7362d9c80000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'WhitelistAdminRole: caller does not have the WhitelistAdmin role'
  says: only an admin of the smart account can add an admin
  for:
  - justification
- id: sma-withdraw
  call: '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a'
  data: '0x44004cc1000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000004f8c1ebc119b054ee323f3eb799fe06f39344d650000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4f8c1ebc119b054ee323f3eb799fe06f39344d65'
  is: 0x
  says: the account's admin withdraws tokens from the smart account by a direct call, without this contract
  for:
  - notes
- id: sma-invoke
  call: '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a'
  data: '0x8f6f03320000000000000000000000004f8c1ebc119b054ee323f3eb799fe06f39344d65000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4f8c1ebc119b054ee323f3eb799fe06f39344d65'
  reverts_with: Caller is not a valid module
  says: the admin cannot make the smart account call the issuance module itself; only modules such as this contract
    can
  for:
  - notes
- id: nav
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  fn: navIssuanceModule()(address)
  is: '0xcd34f1b92c6d0d03430ec4a410f758f7776a3504'
  says: this contract issues and redeems through Set's NAV issuance module 0xcd34f1b9
  for:
  - evidence-3
  - what
- id: set-init
  call: '0x430a35baa51ddeaccf89092a5edbda47aaae78e4'
  fn: isInitializedModule(address)(bool)
  args:
  - '0xcd34f1b92c6d0d03430ec4a410f758f7776a3504'
  is: false
  says: EmberBTCQuant no longer has that module enabled
  for:
  - notes
- id: set-mods
  call: '0x430a35baa51ddeaccf89092a5edbda47aaae78e4'
  fn: getModules()(address[])
  is:
  - '0xd8EF3cACe8b4907117a45B0b125c68560532F94D'
  - '0x90F765F63E7DC5aE97d6c576BF693FB6AF41C129'
  - '0xaB9a964c6b95fA529CA7F27DAc1E7175821f2334'
  - '0x08f866c74205617B6F3903EF481798EcED10cDEC'
  - '0xbe4aEdE1694AFF7F1827229870f6cf3d9e7a999c'
  says: EmberBTCQuant's modules at the block do not include 0xcd34f1b9
  for:
  - notes
- id: ctrl-mod
  call: '0xa4c8d221d8bb851f83aadd0223a8900a6921a349'
  fn: isModule(address)(bool)
  args:
  - '0xcd34f1b92c6d0d03430ec4a410f758f7776a3504'
  is: true
  says: Set's controller still lists the NAV issuance module, so a Set token can enable it
  for:
  - notes
- id: other1
  call: '0x532777f415735dad24ec97feeac62eb1f15cf128'
  fn: isInitializedModule(address)(bool)
  args:
  - '0xcd34f1b92c6d0d03430ec4a410f758f7776a3504'
  is: true
  says: Set token 0x532777f4 still has the module enabled
  for:
  - notes
- id: other2
  call: '0x6d98808e46f47164e644900bbbe5458046f570b4'
  fn: isInitializedModule(address)(bool)
  args:
  - '0xcd34f1b92c6d0d03430ec4a410f758f7776a3504'
  is: true
  says: Set token 0x6d98808e still has the module enabled
  for:
  - notes
- id: other3
  call: '0x43622f53d5cebd0bf459fc32ffcea852d26982b9'
  fn: isInitializedModule(address)(bool)
  args:
  - '0xcd34f1b92c6d0d03430ec4a410f758f7776a3504'
  is: true
  says: Set token 0x43622f53 still has the module enabled
  for:
  - notes
- id: reentry
  storage: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  slot: '0x33'
  is: 1
  says: the reentrancy flag is in its resting state
  for:
  - notes
- id: live-ica
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  data: '0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a0000000000000000000000006d98808e46f47164e644900bbbe5458046f570b4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e5f4c8f3e300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e19e73f6efbee169dea53819a8bc9de51b97e9b82d70fd43afc5aca7cf60130750f462619c1b76ce123f406a2b3390e1e1f78aa32bccd57b56b4ddb2adb3d3f11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x90a8dc7885643c416050dcafe65a246736cb4029'
  override:
    '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a':
      stateDiff:
        '0x81742da1a297637ed11ef7f4f87f1d886ccf976ec0da343a0325c557e8b715a9': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a relayer's signed issue of ICA - ETH SMARTHODLING (not EmberBTCQuant) for the smart account succeeds at
    the block once the signing key ...
  for:
  - evidence-3
  - what
- id: live-ica-min
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  data: '0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a0000000000000000000000006d98808e46f47164e644900bbbe5458046f570b4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000c9f2c9cd04674edea40000000000000000000000000000000000000000000000000000000000000e5f4c8f3e300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041529225a2a674be4fd45137549de41b57b75da0f988b0b25b381bcd116496b7b216446a4d4b3187e18261df6b1b661532bf92938f31c6004aaa0c70f8eb03247c1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x90a8dc7885643c416050dcafe65a246736cb4029'
  override:
    '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a':
      stateDiff:
        '0x81742da1a297637ed11ef7f4f87f1d886ccf976ec0da343a0325c557e8b715a9': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Low level function call failed to execute on the smart wallet
  says: 'the same issue asking for an impossible minimum fails inside the smart wallet''s call: the NAV issuance
    module really runs the issue'
  for:
  - evidence-3
  - what
- id: live-ica-nosig
  call: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  data: '0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a0000000000000000000000006d98808e46f47164e644900bbbe5458046f570b4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e5f4c8f3e300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e19e73f6efbee169dea53819a8bc9de51b97e9b82d70fd43afc5aca7cf60130750f462619c1b76ce123f406a2b3390e1e1f78aa32bccd57b56b4ddb2adb3d3f11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x90a8dc7885643c416050dcafe65a246736cb4029'
  reverts_with: Signer is not the sma admin
  says: 'without the admin entry the same call fails only on the signer check: the signature is what gates it'
  for:
  - what
- id: admin-slot
  storage: '0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a'
  slot: '0xc80e4de454cecb9b3fa33f6831d2134ee02372d8b0a2184c0a3d5f2a8ccb8e84'
  is: 1
  says: 'slot 151 of the smart account holds its admin role mapping: the real admin 0x4f8c1ebc is set there, as
    the override sets the test key'
  for:
  - what
- id: ica-mod
  call: '0x6d98808e46f47164e644900bbbe5458046f570b4'
  fn: isInitializedModule(address)(bool)
  args:
  - '0xcd34f1b92c6d0d03430ec4a410f758f7776a3504'
  is: true
  says: ICA - ETH SMARTHODLING has Set's NAV issuance module enabled
  for:
  - evidence-3
  - what
- id: ica-name
  call: '0x6d98808e46f47164e644900bbbe5458046f570b4'
  fn: name()(string)
  is: ICA - ETH SMARTHODLING
  says: the other Set token's name
  for:
  - evidence-3
  - what
- id: emb-mod
  call: '0x430a35baa51ddeaccf89092a5edbda47aaae78e4'
  fn: isInitializedModule(address)(bool)
  args:
  - '0xcd34f1b92c6d0d03430ec4a410f758f7776a3504'
  is: false
  says: EmberBTCQuant no longer has the module enabled
  for:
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
- who: r-cfcc4fc4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: not dormant and not tied to EmberBTCQuant: the Set token is a signed parameter, and a
    signed issue of ICA - ETH SMARTHODLING (NAV module enabled) runs here today; say the path stays live for any
    Set token with Set''s NAV issuance module; evidence-3: true but supports the wrong claim; replace with the live
    issue of another Set token or drop it (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified relay for Set tokens (bytecode, so a candidate): relayers issue and redeem Set tokens
    for smart accounts, and each call needs an ECDSA signature that the smart account''s isWhitelistAdmin accepts.
    There is no ERC-1271 path. An admin can add another admin key by a direct call, even after it has code. LOW
    -> INFORMATIONAL PQ-17, liveness. The refuter objected to the dormancy sentence; the reader agreed. The Set
    token is a signed parameter of each call, so the path is live for any Set token with the NAV issuance module
    on: a signed issue of ICA - ETH SMARTHODLING runs at the block, under a state override for the admin key. Corrected
    what-3, evidence-3 and the mechanism, with the refuter''s checks live-ica, live-ica-min, live-ica-nosig, admin-slot,
    ica-mod, ica-name and emb-mod. whose and action stay empty, with the author''s two questions open (who holds
    the admin keys; which other smart accounts use this module).'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Bytecode and pinned checks establish ECDSA admin gating, replaceable keys and a live ICA issuance path; no duplicate is filed."
  claims: "00a9c912c5642fc90a308c15d132059377c49cb8e04abe3bdd6a3310c73dfe92"
related: []
---

## What happens

Relayers issue and redeem Set tokens here for smart accounts, each call ECDSA-signed by an admin of the account. An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is live for any Set token whose NAV issuance module is on; EmberBTCQuant left that module.

## Evidence

- [A signed issue](https://etherscan.io/tx/0x23cc01ba47e3d13fbcd0f9bb077250642378cc690cc7b3b53fb64123c89133b5) minted EmberBTCQuant; with one signature byte changed it now reverts as not the account's admin.
- [The code](https://etherscan.io/address/0xcfcc4fc4ba326439a3248ae1eef0745106a4542c#code) recovers the signer with ECDSA and asks the account isWhitelistAdmin; it has no ERC-1271 path.
- [ICA - ETH SMARTHODLING](https://etherscan.io/address/0x6d98808e46f47164e644900bbbe5458046f570b4) still has that module on, and a signed issue of it for the smart account runs at the block.

## Reviewer notes

### Mechanism

The signed issue (selector 0xe5afe353) and redeem (0x50d18c84) take a smart account, a Set token, the reserve asset, amounts, a nonce and a 65-byte signature. Each first requires the caller to be a whitelist admin of this contract (two live relayer keys hold it at the block; the deployer gave it up). It hashes the arguments with this contract's address, adds the Ethereum Signed Message prefix and recovers the signer through the ecrecover precompile with all remaining gas, then asks the smart account isWhitelistAdmin(signer) and reverts with 'Signer is not the sma admin' otherwise. It then has the account record the nonce, whitelists the account here for the call, and has the account invoke Set's NAV issuance module 0xcd34f1b9 to issue or redeem, then removes the whitelist entry. The account's admin set is replaceable: an admin adds another with addWhitelistAdmin by a direct call, which still works when the admin's address holds code. State at the block: the 2021 signature of admin 0x4f8c1ebc still passes the admin check; the account lists this contract as a module; but EmberBTCQuant no longer has module 0xcd34f1b9 enabled, so its signed issue and redeem fail there. Set's controller still lists the module and three other Set tokens have it enabled, so the path is live, not closed. The Set token is a signed parameter of each call, so the path is live for any Set token with the NAV issuance module on (ICA - ETH SMARTHODLING at the block), not only EmberBTCQuant.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for admins with code: the code has no isValidSignature selector, and the only check is isWhitelistAdmin on the recovered address.
- Ruled out: a gas fault: the recovery and the admin query forward all remaining gas.
- Ruled out: the relayers as signers: they are checked as the caller, not by signature, so their migration changes nothing here.
- Ruled out: a direct path for the same act: the account's admin cannot make the account call the issuance module (only a module can), though it withdraws the account's tokens by a direct call, so nothing is locked.
- Ruled out: a closed path: Set's controller still lists the module and three other Set tokens have it enabled; this contract's relayer keys are live.
- Ruled out: the row's second copy of this code: the dossier lists none; EmberBTCQuant's later module and hook run other code and are not this card.

### Questions

- Who holds the smart accounts' admin keys (each user, or the operator)? 0x4f8c1ebc has never sent a transaction. Without this the action stays empty.
- Which other smart accounts list this contract as a module? That needs the account factory's logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
