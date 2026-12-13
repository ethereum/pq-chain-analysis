---
id: deposittoken-67a318af-signed-shortcut-lost
format: 2
title: Augmented Finance's deposit token loses permit for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve sets the same allowance,
  so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67a318af38853476bb6027aa70300eabb68d873d'
  name: DepositToken
  project: augmented-finance
  code: verified
  code_url: https://etherscan.io/address/0xedaecd4916d88cccfbb20de7ea72e28c27ed9143#code
  proxy_of: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  copies: 3
  family: c051a90ed6727b16ca4c9793d3a577f6
  upgradeable: 'yes'
  admin: '0x9f60c2b23ff29610318cbc9386c22def81d773db'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell depositors to approve directly once their account takes real code; permit keeps working for an EIP-7702
  delegation.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: guards
  source: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  file: contracts/tools/tokens/ERC20PermitBase.sol
  lines:
  - 61
  - 62
  has: require(owner != address(0), 'INVALID_OWNER'); require(block.timestamp <= deadline, 'INVALID_EXPIRATION');
  says: permit's checks before the recovery are a nonzero owner and an unexpired deadline
  for:
  - notes
- id: recover
  source: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  file: contracts/tools/tokens/ERC20PermitBase.sol
  line: 72
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: the signature is recovered with ecrecover and must be the named owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  file: contracts/tools/tokens/ERC20PermitBase.sol
  lines:
  - 73
  - 74
  has: _nonces[owner] = currentValidNonce + 1; _approveByPermit(owner, spender, value);
  says: permit then sets the allowance through _approveByPermit
  for:
  - what
- id: approve
  source: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  file: contracts/tools/tokens/ERC20AllowanceBase.sol
  lines:
  - 13
  - 16
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(msg.sender,
    spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: same-allowance
  source: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  file: contracts/protocol/tokenization/base/DepositTokenBase.sol
  lines:
  - 272
  - 277
  has: function _approveByPermit( address owner, address spender, uint256 amount ) internal override { _approve(owner,
    spender, amount);
  says: a permit writes the same allowance that approve writes
  for:
  - justification
  - what
- id: pool-mint
  source: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  file: contracts/protocol/tokenization/base/DepositTokenBase.sol
  lines:
  - 82
  - 87
  has: function mint( address user, uint256 amount, uint256 index, bool repayOverdraft ) external override onlyLendingPool
    returns (bool firstBalance) {
  says: only the lending pool mints the token
  for:
  - what
- id: no-1271
  bytecode: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply-zero
  call: '0x67a318af38853476bb6027aa70300eabb68d873d'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - evidence-3
  - what
- id: scaled-supply
  call: '0x67a318af38853476bb6027aa70300eabb68d873d'
  fn: scaledTotalSupply()(uint256)
  is: 0
  says: the scaled supply is zero too
  for:
  - notes
- id: not-paused
  call: '0x67a318af38853476bb6027aa70300eabb68d873d'
  fn: isPaused()(bool)
  is: false
  says: the token's emergency pause is off
  for:
  - notes
- id: approve-runs
  call: '0x67a318af38853476bb6027aa70300eabb68d873d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: the direct approve call runs at the proxy with no signature
  for:
  - action
  - evidence-2
- id: permit-refuses
  call: '0x67a318af38853476bb6027aa70300eabb68d873d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNATURE
  says: permit is callable at the proxy and refuses a signature that does not recover to the owner
  for:
  - evidence-1
- id: reserve-active
  call: '0x9276635ec39c72866f3cf70298efe501eb5dcdf1'
  fn: getConfiguration(address)(uint256)
  args:
  - '0xccF4429DB6322D5C611ee964527D42E5d685DD6a'
  is: 1208925893974489318037360
  says: the pool's configuration word for the asset has bit 56 set and bit 57 clear
  for:
  - what
- id: bit-56
  source: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  file: contracts/protocol/libraries/types/DataTypes.sol
  has: '//bit 56: Reserve is active //bit 57: reserve is frozen'
  says: the configuration word marks bit 56 as active and bit 57 as frozen
  lines:
  - 34
  - 35
  for:
  - what
- id: project
  source: '0xedaecd4916d88cccfbb20de7ea72e28c27ed9143'
  file: contracts/protocol/tokenization/DepositToken.sol
  line: 9
  has: Augmented Finance protocol
  says: the verified source names the protocol it serves
  for:
  - project
  - what
- id: pool
  call: '0x67a318af38853476bb6027aa70300eabb68d873d'
  fn: POOL()(address)
  is: '0x9276635Ec39C72866f3cF70298eFe501EB5dcDf1'
  says: the token's lending pool is the pool the reserve read uses
  for:
  - notes
- id: underlying
  call: '0x67a318af38853476bb6027aa70300eabb68d873d'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0xccF4429DB6322D5C611ee964527D42E5d685DD6a'
  says: the token's underlying asset is 0xccF4429D
  for:
  - what
- id: symbol-cwbtc
  call: '0xccf4429db6322d5c611ee964527d42e5d685dd6a'
  fn: symbol()(string)
  is: cWBTC
  says: the underlying asset is cWBTC
  for:
  - what
- id: name
  call: '0x67a318af38853476bb6027aa70300eabb68d873d'
  fn: name()(string)
  is: Augmented Deposit CWBTC
  says: the proxy is initialized with a token name
  for:
  - notes
- id: impl-slot
  storage: '0x67a318af38853476bb6027aa70300eabb68d873d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000edaecd4916d88cccfbb20de7ea72e28c27ed9143'
  says: the EIP-1967 implementation slot names the code read here
  for:
  - notes
- id: deposit-mints
  source: '0xbcb7549e7af77bce0d1bca1a5ef679594e9f2a87'
  file: contracts/protocol/lendingpool/LendingPool.sol
  line: 81
  has: bool isFirstDeposit = IDepositToken(depositToken).mint(onBehalfOf, amount, liquidityIndex, false);
  says: a deposit mints the reserve's deposit token
  for:
  - what
- id: pool-not-paused
  call: '0x9276635ec39c72866f3cf70298efe501eb5dcdf1'
  fn: isPaused()(bool)
  is: false
  says: the lending pool's emergency pause is off
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-67a318af, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified source behind the proxy: permit sets an allowance only from an ECDSA recovery (a bad signature
    reverts INVALID_SIGNATURE and no ERC-1271 selector exists in the implementation), while approve writes the same
    allowance by a direct call, so an account that takes real code loses only the signed shortcut. Permit is dormant
    at the block because totalSupply and scaledTotalSupply are 0, and the path reopens through the pool''s deposit,
    which mints and is open to any caller while the pool and the cWBTC reserve are unpaused, active and not frozen.
    The refuter re-read the permit checks, the approve path, the supply and the pool gates and agreed with no objection.
    Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit recovers with ECDSA only while approve writes the same allowance directly, the card says permit is dormant with zero supply and names the pool deposit that reopens it."
  claims: "0ca5b8799ed19b8ad1a21492598a22f6772451ecacd03e9c39caa46d6e6a6078"
related: []
---

## What happens

Augmented Finance's cWBTC deposit receipt. A holder sets an allowance by ECDSA permit or by calling approve; an account with real code loses only permit, and an EIP-7702 delegation keeps it. Permit is dormant at the block: the token has no supply, and a new deposit would mint it again.

## Evidence

- [permit](https://etherscan.io/address/0xedaecd4916d88cccfbb20de7ea72e28c27ed9143#code) recovers the signer with ecrecover and requires it to be the named owner; the code never asks that account.
- [approve](https://etherscan.io/address/0xedaecd4916d88cccfbb20de7ea72e28c27ed9143#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x67a318af38853476bb6027aa70300eabb68d873d#readContract) is 0 at the block: the token has no supply, so no holder loses the signed path today.

## Reviewer notes

### Mechanism

permit (contracts/tools/tokens/ERC20PermitBase.sol, lines 52-75) requires a nonzero owner (61) and an unexpired deadline (62), recovers the signer with ecrecover and requires it to be the named owner (72), then increments the nonce and calls _approveByPermit (73-74). DepositTokenBase.sol overrides _approveByPermit (272-277) to call _approve(owner, spender, amount), the same allowance mapping that approve writes for msg.sender (ERC20AllowanceBase.sol, 13-16). The implementation has no ERC-1271 path: selectors 1626ba7e and 20c13b0b are absent from its 21,944 bytes, and permit has no branch on the owner's code. At block 26,438,999 the token is not paused (isPaused() false), totalSupply() and scaledTotalSupply() are 0, and the pool's configuration word for cWBTC (1208925893974489318037360) has bit 56 set and bit 57 clear: active and not frozen. Only the lending pool mints (DepositTokenBase.sol, 82-87), the pool is not paused, and its deposit calls mint (LendingPool.sol, 81), so a new deposit would mint supply again.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector is in the implementation, and permit's source has no such branch.
- Ruled out: a direct call that replaces the permit: approve exists, which is what the card says remains; that is the pattern's definition, not a reason to remove the card.
- Ruled out: a closed or paused path: isPaused() is false and the pool's reserve is active, so nothing shuts permit; the zero supply leaves it dormant, not closed.
- Ruled out: a gas amount that fails on its own: the ecrecover call forwards all gas, and the dossier lists no replay for this code.
- Ruled out: an unused implementation: the EIP-1967 slot names 0xedaecd49 as the code, and name() returns a set name, so this proxy is initialized; the pool names it as the reserve's deposit token.
- Ruled out: another signed function left out of the card: the implementation holds one ecrecover, in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
