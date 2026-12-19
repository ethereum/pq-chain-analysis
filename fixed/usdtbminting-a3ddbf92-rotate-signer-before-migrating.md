---
id: usdtbminting-a3ddbf92-rotate-signer-before-migrating
format: 2
title: 'USDtb minting: replace a delegated order signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a delegated signer moves its account to real code; its benefactor can name another
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  name: USDtbMinting
  code: verified
  code_url: https://etherscan.io/address/0xa3ddbf92077b850e29c4805df0a2459ae048416a#code
  copies: 2
  family: 128cc9cd95b267aff2ea226160670055
  upgradeable: 'no'
  admin: '0xe897d8620d5eba2c8ecaaf0ada191a23230ab8ec'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask benefactors to name a new delegate with setDelegatedSigner before a delegated signer's account takes
  real code.
evidence_level: source
checks:
- id: doc
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  line: 19
  has: '@notice This contract mints and redeems USDtb'
  says: the contract mints and redeems USDtb
  for:
  - what
- id: mint-role
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  line: 220
  has: onlyRole(MINTER_ROLE)
  says: only a minter may call mint
  for:
  - what
- id: mint-verify
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  line: 225
  has: verifyOrder(order, signature);
  says: mint checks the benefactor's order signature
  for:
  - what
- id: redeem-role
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  line: 255
  has: onlyRole(REDEEMER_ROLE)
  says: only a redeemer may call redeem
  for:
  - what
- id: redeem-verify
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  line: 260
  has: verifyOrder(order, signature);
  says: redeem checks the benefactor's order signature
  for:
  - what
- id: ecdsa
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  line: 453
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: the EIP712 branch recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  lines:
  - 453
  - 457
  has: if (!(signer == order.benefactor || delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED))
  says: the recovered address must be the benefactor or a delegate it accepted, else the order reverts
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  lines:
  - 457
  - 463
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes)
  says: the EIP1271 branch asks the benefactor's own code, never a delegate
  for:
  - evidence-1
  - justification
  - what
- id: set-delegate
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  lines:
  - 298
  - 301
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a delegate by a direct call, with no role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm-delegate
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  lines:
  - 304
  - 310
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed delegate confirms by a direct call
  for:
  - action
  - evidence-2
- id: remove-delegate
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: contracts/usdtb/USDtbMinting.sol
  lines:
  - 313
  - 316
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor removes a delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: oz-zero
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  for:
  - what
- id: oz-throw
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: recover raises the error
  for:
  - what
- id: oz-revert
  source: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts, so the order reverts
  for:
  - what
- id: set-delegate-call
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  data: '0x53863613000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5'
  is: 0x
  says: a whitelisted benefactor can propose a new delegate at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-delegate-call
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  data: '0x40e49216000000000000000000000000796ee28ce42bf7bd43a09acd43fad0aacd7c3b29'
  from: '0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5'
  is: 0x
  says: a whitelisted benefactor can remove its delegate at the block
  for:
  - action
  - evidence-2
  - justification
- id: confirm-plain
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  data: '0x157a40280000000000000000000000002b5ab59163a6e93b4486f6055d33ca4a115dd4d5'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x7b5afc0c'
  says: an address the benefactor did not propose cannot confirm itself (DelegationNotInitiated)
  for:
  - action
  - evidence-2
- id: confirm-tx
  tx: '0x9ff174fd3e4da5dd1e01b8024ef57b50facd874fad546ff845932db401843e5b'
  to: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  ok: true
  says: a delegate confirmed its delegation here
  for:
  - evidence-3
- id: dlg1
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: delegatedSigner(address,address)(uint8)
  args:
  - '0x796ee28ce42bf7bd43a09acd43fad0aacd7c3b29'
  - '0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5'
  is: '2'
  says: 0x796e...3b29 is an accepted delegate of 0x2b5a...d4d5
  for:
  - evidence-3
- id: dlg2
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: delegatedSigner(address,address)(uint8)
  args:
  - '0x796ee28ce42bf7bd43a09acd43fad0aacd7c3b29'
  - '0x915e2215f57d4373a5c94f0139b6fbddca4de4ca'
  is: '2'
  says: 0x796e...3b29 is an accepted delegate of 0x915e...e4ca
  for:
  - evidence-3
- id: dlg3
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: delegatedSigner(address,address)(uint8)
  args:
  - '0xa2c29d38d7ba83cfcf17ccf795cb5aef4c4068d8'
  - '0x634f099c09ce9d3cee09b2acb1bd3ead91d1f084'
  is: '2'
  says: 0xa2c2...68d8 is an accepted delegate of 0x634f...f084
  for:
  - evidence-3
- id: dlg4
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: delegatedSigner(address,address)(uint8)
  args:
  - '0xec1d879ff04e760b444a72fb84e85a662aa66e6c'
  - '0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5'
  is: '2'
  says: 0xec1d...6e6c is an accepted delegate of 0x2b5a...d4d5
  for:
  - evidence-3
- id: s1-code
  code: '0x796ee28ce42bf7bd43a09acd43fad0aacd7c3b29'
  is: empty
  says: delegate 0x796e...3b29 is a plain key
  for:
  - evidence-3
- id: s2-code
  code: '0xa2c29d38d7ba83cfcf17ccf795cb5aef4c4068d8'
  is: empty
  says: delegate 0xa2c2...68d8 is a plain key
  for:
  - evidence-3
- id: s3-code
  code: '0xec1d879ff04e760b444a72fb84e85a662aa66e6c'
  is: empty
  says: delegate 0xec1d...6e6c is a plain key
  for:
  - evidence-3
- id: b1-code
  code: '0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5'
  is: contract
  says: benefactor 0x2b5a...d4d5 is a contract
  for:
  - evidence-3
- id: b2-code
  code: '0x915e2215f57d4373a5c94f0139b6fbddca4de4ca'
  is: contract
  says: benefactor 0x915e...e4ca is a contract
  for:
  - evidence-3
- id: b3-code
  code: '0x634f099c09ce9d3cee09b2acb1bd3ead91d1f084'
  is: contract
  says: benefactor 0x634f...f084 is a contract
  for:
  - evidence-3
- id: b1-wl
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5'
  is: true
  says: 0x2b5a...d4d5 is a whitelisted benefactor
  for:
  - evidence-3
- id: b2-wl
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x915e2215f57d4373a5c94f0139b6fbddca4de4ca'
  is: true
  says: 0x915e...e4ca is a whitelisted benefactor
  for:
  - evidence-3
- id: b3-wl
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x634f099c09ce9d3cee09b2acb1bd3ead91d1f084'
  is: true
  says: 0x634f...f084 is a whitelisted benefactor
  for:
  - evidence-3
- id: bf-count
  storage: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000082'
  says: 130 benefactors are whitelisted
  for:
  - notes
- id: b1-minter
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5'
  is: false
  says: that benefactor does not hold the minter role
  for:
  - notes
- id: minter
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x3a02f201a2a366ec344588e5a6da68e0e9a70a8b'
  is: true
  says: a sender of past mints holds the minter role at the block
  for:
  - notes
- id: token-minter
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5e60f7acd354195c64e1c2c1e3ac5d68aea74bb6f1bf6b3a464c08e4b2fce804'
  - '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  is: true
  says: the USDtb token lets this contract mint (MINTER_CONTRACT)
  for:
  - notes
- id: global
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: globalConfig()(uint128,uint128)
  is:
  - '10500000000000000000000000'
  - '2050000000000000000000000'
  says: minting and redeeming are not disabled at the block
  for:
  - notes
- id: usdc-config
  call: '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  fn: tokenConfig(address)(uint8,bool,uint128,uint128)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - '0'
  - true
  - '10500000000000000000000000'
  - '2500000000000000000000000'
  says: USDC is an active collateral
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa3ddbf92077b850e29c4805df0a2459ae048416a'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-a3ddbf92, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ethena''s USDtbMinting (verified): verifyOrder (lines 445-484) accepts a benefactor''s order
    only if ECDSA recovers the benefactor or a signer it delegated with setDelegatedSigner and the delegate confirmed;
    a benefactor with real code already signs through ERC-1271. A delegated signer that takes real code is refused
    until its benefactor names another: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL,
    impact liveness. It holds nothing. The row''s ''copies: 2'' could not be confirmed: only this address is in
    its family. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder (USDtbMinting.sol:453-463) takes a delegate only by ECDSA, never by ERC-1271; setDelegatedSigner/removeDelegatedSigner rotate it; node shows four accepted delegations of plain keys."
  claims: "c57cf0e1e6ece653b877b3e3a00eaa997b52ba244459ea9a0eca3757de199e46"
related: []
---

## What happens

Minters fill a benefactor's USDtb order only if ECDSA recovers the benefactor or a signer it delegated; a benefactor with real code signs through ERC-1271. A delegated signer with real code is refused until its benefactor names another; an EIP-7702 delegation keeps working.

## Evidence

- [verifyOrder](https://etherscan.io/address/0xa3ddbf92077b850e29c4805df0a2459ae048416a#code) takes an ECDSA signature of the benefactor or its accepted delegate, or the benefactor's ERC-1271 answer.
- [setDelegatedSigner](https://etherscan.io/address/0xa3ddbf92077b850e29c4805df0a2459ae048416a#code) and removeDelegatedSigner let a benefactor change its delegate by direct call; the new one confirms.
- Four [delegations](https://etherscan.io/tx/0x9ff174fd3e4da5dd1e01b8024ef57b50facd874fad546ff845932db401843e5b) are accepted at the block: plain keys signing for three whitelisted contract benefactors.

## Reviewer notes

### Mechanism

mint (lines 216-249) needs MINTER_ROLE and redeem (251-277) REDEEMER_ROLE; each calls verifyOrder (445-484). For type EIP712 it recovers the order hash with OpenZeppelin ECDSA.recover (453), which reverts when ecrecover gives no address, and requires the benefactor itself or a delegate with delegatedSigner[signer][benefactor] == ACCEPTED (454-457). For type EIP1271 it asks only the benefactor's own isValidSignature (457-463); a delegate is never asked that way. Under EIP-8151 a benefactor with real code keeps the ERC-1271 branch; a delegate whose account takes real code is refused until its benefactor proposes a new delegate (setDelegatedSigner, 298-301), the new one confirms (304-310), or the benefactor removes it (313-316): direct calls with no role. 130 benefactors are whitelisted (slot 5). At the block four delegations are ACCEPTED: 0x796e...3b29 for 0x2b5a...d4d5 and 0x915e...e4ca, 0xa2c2...68d8 for 0x634f...f084, 0xec1d...6e6c for 0x2b5a...d4d5; the delegates have no code, the benefactors have contract code. The contract holds USDtb's MINTER_CONTRACT role, minting limits are not zero and USDC is an active collateral.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a benefactor's own signature: a benefactor with real code is asked through ERC-1271 (lines 457-463), so only delegates are affected.
- Ruled out: a direct path for the delegate or benefactor: mint and redeem need MINTER_ROLE or REDEEMER_ROLE (lines 220, 255); none of the benefactors or delegates read holds MINTER_ROLE, so this is not a signed-shortcut notice.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls the ecrecover builtin, which forwards all gas.
- Ruled out: a closed path: globalConfig limits are 1.05e25 and 2.05e24, USDC's config is active, the contract still holds USDtb's MINTER_CONTRACT role and four addresses that minted or redeemed in October 2025 still hold both roles. Public explorer history shows no call after 2025-10-13, matching zero calls in 90 days.
- Ruled out: delegations listed from the DelegatedSignerAdded events of this address (Blockscout, up to the block): four, each read ACCEPTED at the block.
- Ruled out: value: no ETH and no priced tokens at the block; whose is not established.
- Ruled out: copies: the study lists two addresses for this code family; the dossier names no other address, so none is reviewed here.
- Ruled out: the older card rated LOW; a key holder that must move its own account to code first is a migration notice, INFORMATIONAL, as for the USDm minting card on the same order check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
