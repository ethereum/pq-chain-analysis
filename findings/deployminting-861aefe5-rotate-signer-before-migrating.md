---
id: deployminting-861aefe5-rotate-signer-before-migrating
format: 2
title: 'dUSD minting: replace a delegated order signer before it takes real code'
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
  address: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  name: DeployMinting
  code: verified
  code_url: https://etherscan.io/address/0x861aefe51bb94cb2936cd77c5396f846a148657a#code
  copies: 5
  family: 218655d7772b89ddd26cdd0f98e14928
  upgradeable: 'no'
  admin: '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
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
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  line: 20
  has: '@notice This contract mints and redeems Deploy tokens'
  says: the contract mints and redeems the team's tokens
  for:
  - what
- id: mint-role
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  line: 238
  has: onlyRole(MINTER_ROLE)
  says: only a minter may call mint
  for:
  - what
- id: mint-verify
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  line: 243
  has: verifyOrder(order, signature);
  says: mint checks the benefactor's order signature
  for:
  - what
- id: redeem-role
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  line: 308
  has: onlyRole(REDEEMER_ROLE)
  says: only a redeemer may call redeem
  for:
  - what
- id: redeem-verify
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  line: 313
  has: verifyOrder(order, signature);
  says: redeem checks the benefactor's order signature
  for:
  - what
- id: ecdsa
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  line: 504
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: the EIP712 branch recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  lines:
  - 505
  - 508
  has: delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED
  says: the recovered address must be the benefactor or a delegate it accepted, else the order reverts
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  lines:
  - 509
  - 514
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes)
  says: the EIP1271 branch asks the benefactor's own code, never a delegate
  for:
  - evidence-1
  - justification
  - what
- id: whitelist
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  line: 518
  has: if (!_whitelistedBenefactors.contains(order.benefactor)) {
  says: only whitelisted benefactors' orders pass
  for:
  - what
- id: set-delegate
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  lines:
  - 348
  - 351
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm-delegate
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  lines:
  - 354
  - 360
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed delegate confirms by a direct call
  for:
  - action
  - evidence-2
- id: remove-delegate
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: src/DeployMinting.sol
  lines:
  - 363
  - 366
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor removes a delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oz-zero
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 140
  - 141
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  for:
  - what
- id: oz-revert
  source: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover then reverts, so the order reverts
  for:
  - what
- id: set-delegate-call
  call: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  data: '0x53863613000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: any address can propose a delegate at the block, with no role
  for:
  - action
  - evidence-2
  - justification
- id: confirm-plain
  call: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  data: '0x157a402800000000000000000000000027150e9b3290015fdfbe43ff60cff866a124baa0'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x7b5afc0c'
  says: an address nobody proposed cannot confirm itself (DelegationNotInitiated)
  for:
  - action
  - evidence-2
- id: bf-count
  storage: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the whitelisted-benefactor set is empty at the block
  for:
  - evidence-3
  - what
- id: dusd-supply
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  fn: totalSupply()(uint256)
  is: '0'
  says: dUSD has no supply
  for:
  - evidence-3
- id: dusd-minter
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  fn: minter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: dUSD names no minter
  for:
  - evidence-3
  - what
- id: dusd-mint-refused
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  data: '0x40c10f1900000000000000000000000027150e9b3290015fdfbe43ff60cff866a124baa00000000000000000000000000000000000000000000000000000000000000001'
  from: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  reverts_with: '0x9cdc2ed5'
  says: dUSD refuses a mint from this contract (OnlyMinter)
  for:
  - evidence-3
  - what
- id: admin-role
  call: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  is: true
  says: 0x2715...baa0 holds the admin role
  for:
  - evidence-3
- id: admin-code
  code: '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  is: delegation
  says: the admin is an account with an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: admin-nonce
  nonce: '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  min: 150
  says: the admin has sent transactions
  for:
  - notes
- id: add-bf-call
  call: '0x861aefe51bb94cb2936cd77c5396f846a148657a'
  data: '0x16255c43000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  is: 0x
  says: the admin can whitelist a benefactor at the block
  for:
  - evidence-3
- id: set-minter-call
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  data: '0xfca3b5aa000000000000000000000000861aefe51bb94cb2936cd77c5396f846a148657a'
  from: '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  is: 0x
  says: the same account can set this contract as dUSD's minter at the block
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x861aefe51bb94cb2936cd77c5396f846a148657a'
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
- who: r-861aefe5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DeployMinting: dUSD mint and redeem orders signed with ECDSA by a benefactor or by a signer the benefactor
    delegated; a benefactor is asked through ERC-1271, a delegate never is, so a delegate whose account takes real
    code is refused until the benefactor names a new one with setDelegatedSigner. Kept as an INFORMATIONAL PQ-17
    migration notice (the row had LOW); the card states that the contract is dormant at the block (no benefactor
    whitelisted, no dUSD supply or minter) and that its admin can reopen it. The refuter agreed; no correction.
    The row stands for 5 addresses running this code.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: all claims settled: verifyOrder recovers and requires benefactor or ACCEPTED delegate (504-508), ERC-1271 asks only the benefactor (509-514); node confirms dormancy and reopen paths"
  claims: "2d8a20c6e514a19c1db6ff7a97e5ca30216abca54cbb826b98d6985b74f652db"
related: []
---

## What happens

Minters fill a dUSD order only if ECDSA recovers its benefactor or a signer it delegated; a benefactor with real code uses ERC-1271. A delegate with real code is refused until replaced; an EIP-7702 delegation keeps working. It is dormant: no benefactor is whitelisted and dUSD names no minter.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x861aefe51bb94cb2936cd77c5396f846a148657a#code) takes an ECDSA signature of the benefactor or its accepted delegate, or the benefactor's ERC-1271 answer.
- [setDelegatedSigner](https://etherscan.io/address/0x861aefe51bb94cb2936cd77c5396f846a148657a#code) and removeDelegatedSigner let a benefactor change its delegate by direct call; the new one confirms.
- [DeployMinting](https://etherscan.io/address/0x861aefe51bb94cb2936cd77c5396f846a148657a#code) whitelists no benefactor; its dUSD has no supply and refuses its mints, though the admin can reopen both.

## Reviewer notes

### Mechanism

mint and mintWETH (lines 234-297) are minter-only and redeem (304-329) redeemer-only; each calls verifyOrder (496-535). For type EIP712 it recovers the order hash with OpenZeppelin ECDSA.recover (504), which reverts when ecrecover gives no address, and requires the benefactor or a delegate with delegatedSigner[signer][benefactor] == ACCEPTED (505-508). For type EIP1271 it asks the benefactor's own isValidSignature (509-514); a delegate is never asked that way. Under EIP-8151 a benefactor with real code keeps the ERC-1271 branch; a delegate with real code is refused until its benefactor names a new one (348-351, confirmed 354-360) or removes it (363-366), by direct calls with no admin step. At the block the contract is dormant: the whitelisted-benefactor set is empty (slot 4 length 0) and dUSD's minter is unset, so dUSD.mint called by this contract reverts OnlyMinter. The admin 0x2715...baa0 (an account with an EIP-7702 delegation, nonce 150) holds the admin role here, can add benefactors (addWhitelistedBenefactor, 437-442), and as dUSD's owner can set this contract as minter; both calls succeed from it at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: the benefactor's own signature: a benefactor with real code is asked through ERC-1271 (lines 509-514), so it is not a notice for benefactors.
- Ruled out: a direct path: mint and redeem need the minter or redeemer role (lines 238, 308), so a benefactor cannot act without a signed order; not a signed-shortcut notice.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls ecrecover with all remaining gas; no fixed gas amount.
- Ruled out: closed for good: no benefactor is whitelisted and dUSD has no minter, but the live admin can whitelist benefactors and, as dUSD's owner, set the minter (calls succeed at the block), so the path can reopen.
- Ruled out: delegates in use: none can exist in effect, since no benefactor is whitelisted; delegations recorded earlier are not listable without logs and do not change the notice.
- Ruled out: whose: the contract holds no ETH and no priced token; dUSD has no supply, so nobody's funds rest on it at the block.
- Ruled out: copies: the row names a family of 5 addresses, but the dossier lists none; each copy has its own state and is not judged here.
- Ruled out: the older rating LOW: a key holder that must move its own account to code first is a migration notice, INFORMATIONAL, as on the filed USDmMinting card with the same order check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
