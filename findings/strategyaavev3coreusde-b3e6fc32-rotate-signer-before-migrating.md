---
id: strategyaavev3coreusde-b3e6fc32-rotate-signer-before-migrating
format: 2
title: Naturelab's Aave strategy refuses Ethena orders if its signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; the owner Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  name: StrategyAAVEV3CoreUSDe
  project: naturelab
  code: verified
  code_url: https://etherscan.io/address/0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6#code
  proxy_of: '0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc39f1ad02cbdbeb78cec79609d3f43b67f52ee39'
value:
  usd: 1
  basis: held
activity: {}
impact: liveness
action: Replace the order signer with updateOrderSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6'
  file: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol
  lines:
  - 298
  - 304
  has: if (ECDSA.recover(_hash, _signature) == orderSigner) {
  says: isValidSignature returns the ERC-1271 magic value only when ECDSA recovers the stored order signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6'
  file: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol
  lines:
  - 215
  - 219
  has: function updateOrderSigner(address _newOrderSigner) external onlyOwner {
  says: the owner can replace the order signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero
  source: '0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6'
  file: dependencies/@openzeppelin-contracts-5.0.2/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: a recovery that yields no address is an invalid signature, which ECDSA.recover turns into a revert
  for:
  - justification
  - what
- id: revert
  call: '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to no address makes the check revert instead of returning a value
  for:
  - what
- id: ethena
  source: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  file: contracts/EthenaMinting.sol
  lines:
  - 509
  - 514
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes) != EIP1271_MAGICVALUE
  says: Ethena's minting asks the benefactor contract through ERC-1271 for an EIP-1271 order
  for:
  - evidence-3
  - what
- id: eip7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change still returns an account that holds an EIP-7702 delegation indicator
  for:
  - what
- id: const
  source: '0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6'
  file: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol
  line: 76
  has: address internal constant EthenaMinting = 0xe3490297a08d6fC8Da46Edb7B6142E4F461b62D3;
  says: the strategy is built to place orders with Ethena's minting contract
  for:
  - what
- id: whitelisted
  call: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  is: true
  says: Ethena lists this strategy as a whitelisted benefactor at the block
  for:
  - evidence-3
- id: caps
  call: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  fn: globalConfig()(uint128,uint128)
  is:
  - 200000000000000000000000000
  - 20000000000000000000000000
  says: Ethena's per-block mint and redeem caps are not zero at the block
  for:
  - evidence-3
- id: usdt
  call: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  fn: isSupportedAsset(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: Ethena's USDT is an active asset at the block
  for:
  - evidence-3
- id: delegate
  call: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  fn: delegatedSigner(address,address)(uint8)
  args:
  - '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  - '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  is: 0
  says: no delegated signer is accepted for this benefactor and the stored key
  for:
  - evidence-3
- id: signer
  call: '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  fn: orderSigner()(address)
  is: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  says: the stored order signer at the block
  for:
  - evidence-1
- id: signercode
  code: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  is: empty
  says: the order signer has no code at the block
  for:
  - evidence-1
  - what
- id: owner
  call: '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  fn: owner()(address)
  is: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  says: the owner that can call updateOrderSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  is: contract
  bytes: 171
  says: the owner is a deployed contract, not a dead address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs three of its owners to act
  for:
  - action
  - evidence-2
  - what
- id: init
  storage: '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so this address is the one in use
  for:
  - notes
- id: team
  source: '0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6'
  file: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol
  line: 21
  has: '@author Naturelab'
  says: the verified source names Naturelab as its author
  for:
  - project
- id: usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  is: '12251789125681061'
  says: the strategy holds about 0.012 USDe at the block
  for:
  - what
- id: owners
  call: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  fn: getOwners()(address[])
  is:
  - '0xccb7778fe02bad86da729a58a6cf126e302312aa'
  - '0xdffb0db7e7f06575b99b3b8bd3e9558bcd514fbc'
  - '0xae3c283a3dfe137c0ad5dc78f9d2fbc09a2e0456'
  - '0xa1aacbaf5b4e35e809949086a3e66b54acef394f'
  - '0xcd0349248fcb810bb55a45c117d9caaf6eb4433f'
  says: the owner Safe has five owners, three of which must sign
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  is: 7238
  says: the order signer is an active account, with 7,238 transactions sent
  for:
  - notes
- id: shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  is: '231430000000000000000000'
  says: the strategy holds 231,430 SHIB, a spam-sized dust amount, at the block
  for:
  - notes
- id: eip712
  source: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  file: contracts/EthenaMinting.sol
  line: 505
  has: if (!(signer == order.benefactor || delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED))
  says: Ethena's other branch accepts only the benefactor itself or a delegated signer it accepted
  for:
  - notes
- id: aave
  call: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  fn: getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0xb3e6fc32cd058a1dd5ac8b0246e1701737764399'
  is:
  - 0
  - 0
  - 0
  - 0
  - 0
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the strategy has no collateral and no debt on Aave v3 at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b3e6fc32, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-69, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StrategyAaveV3CoreUSDe 0xb3e6fc32, an EIP-1967 proxy whose implementation 0x64c0368e has verified
    source read at the block: its ERC-1271 check accepts an order only when the signature recovers to the stored
    orderSigner 0x994c...776b (StrategyAAVEV3CoreUSDe.sol 298-304), which has no code at the block. Ethena''s minting
    calls the benefactor''s isValidSignature and still lists this strategy as a whitelisted benefactor with non-zero
    caps, so the order path is live; the EIP-712 delegated-signer escape is closed because delegatedSigner[orderSigner][strategy]
    is 0 and no function sets it. A signer whose account takes real code is refused until the owner, a live 3-of-5
    Safe 0x53b3...75e1, calls updateOrderSigner. INFORMATIONAL, PQ-17, impact liveness. The card stays a candidate
    with one open question: the strategy holds about 1 USD of USDe and SHIB dust whose owner cannot be shown with
    a check, since no function moves that dust and withdraw is onlyRebalancer and touches only USDe/sUSDe in Aave,
    so whose is left empty as the gate requires for an unestablished field. Activity is not established. One fresh
    refuter read the card and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (298-304) accepts only ECDSA against the stored orderSigner, replaceable by the 3-of-5 Safe owner via updateOrderSigner (215-219); Ethena whitelists the strategy with non-zero caps."
  claims: "5e533be5ae581e2f411ddef570c8b852416aa794a4958900511a4ac8226aa2ed"
related: []
---

## What happens

This strategy answers Ethena's ERC-1271 order check with a signature from a stored signer its owner Safe can replace. If that signer's account takes real code, orders are refused until a new signer is set; an EIP-7702 delegation keeps working. It holds about 0.012 USDe and has no Aave position.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6#code) returns the ERC-1271 magic value only when ECDSA recovers the stored order signer.
- The [owner Safe](https://etherscan.io/address/0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1) can replace the signer through [updateOrderSigner](https://etherscan.io/address/0x64c0368e496676926cb9b92eecea8f5f8a5bd2e6#code).
- [Ethena's minting contract](https://etherscan.io/address/0xe3490297a08d6fc8da46edb7b6142e4f461b62d3#code) asks the benefactor through ERC-1271 and lists this strategy as a whitelisted benefactor.

## Reviewer notes

### Mechanism

The proxy 0xb3e6...4399 runs StrategyAAVEV3CoreUSDe (implementation 0x64c0368e..., Initializable version 1). orderSigner (line 84, commented 'For ethena order') is the key Ethena orders are signed with. isValidSignature (lines 298-304) returns 0x1626ba7e only when OpenZeppelin ECDSA.recover of the hash equals orderSigner; ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover yields no address (ECDSA.sol 142-144, 167), which is what EIP-8151 returns for an account with real code. EthenaMinting.verifyOrder (lines 509-514) calls the benefactor's isValidSignature for an EIP-1271 order, and this strategy is a whitelisted benefactor with mint and redeem caps above zero at the block. Its only other branch, EIP-712, needs the signer to be the benefactor or an accepted delegate; the strategy never calls setDelegatedSigner and delegatedSigner[orderSigner][strategy] is 0. updateOrderSigner (lines 215-219, onlyOwner) sets any non-zero address; the owner is the Safe 0x53b3...75e1 (1.4.1, threshold 3 of its 5 owners). So the owner Safe can rotate the key before the signer's account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: isValidSignature (lines 298-304) only compares the ECDSA result with orderSigner and reverts when recovery gives no address.
- Ruled out: a second signing path for this benefactor: Ethena's EIP-712 branch accepts only the benefactor itself or a delegated signer it accepted (EthenaMinting.sol 505), setDelegatedSigner records msg.sender (lines 348-349), delegatedSigner[0x994c...776b][this strategy] is 0, and the strategy has no function that calls setDelegatedSigner.
- Ruled out: an unused address: the proxy is initialized (Initializable slot is 1) with its own owner, rebalancer and order signer.
- Ruled out: an unset or dead key: orderSigner is 0x994c...776b, an account with no code and 7,238 transactions sent at the block.
- Ruled out: locked funds: the signed check gates only Ethena mint and redeem; the rebalancer moves funds with sendToken, swap, deposit and withdraw without a signature, so the loss is liveness, not funds. At the block the strategy holds about 0.012 USDe and 231,430 SHIB, dust, and has no Aave position.
- Ruled out: a fixed gas amount on the recovery: the code calls the ecrecover builtin through OpenZeppelin ECDSA, which forwards all gas, so no 3,000-gas budget is fixed.
- Ruled out: a rated issue beside the notice: the dossier lists no replay or trace for this code, so no sender-gas or gas-budget issue is claimed.

### Questions

- Whose the about 1 USD of USDe and SHIB dust here is: no function moves that dust, and withdraw is onlyRebalancer and touches only USDe/sUSDe in Aave.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
