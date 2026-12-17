---
id: xy3-2855b04c-signed-loan-offer
format: 2
title: NFT loan contract starts loans on forgeable ECDSA lender signatures
status: confirmed
severity: MEDIUM
justification: Forged lender and broker keys spend a lender's approved tokens; the check cannot change, so the team must redeploy.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  name: "XY3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Pause this contract or revoke its broker signer, and deploy a loan contract that asks ERC-1271 before ECDSA.
evidence_level: source
checks:
- id: ecdsa-first
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  line: 30
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: the signature checker accepts an ECDSA recovery before trying ERC-1271, so a migrated lender stays forgeable
  for: [what, evidence-1, justification]
- id: checker
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/utils/SigningUtils.sol
  line: 32
  has: "SignatureChecker.isValidSignatureNow("
  says: offer signatures go through OpenZeppelin SignatureChecker
  for: [what, evidence-1]
- id: lender-sig
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/XY3.sol
  line: 252
  has: "Lender signature is invalid"
  says: borrow requires the lender's signature on the offer
  for: [what, evidence-1]
- id: broker-sig
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/XY3.sol
  line: 256
  has: "Signer signature is invalid"
  says: borrow also requires a broker signature, checked the same way
  for: [what, evidence-1, notes]
- id: broker-role
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/XY3.sol
  line: 229
  has: "hasRole(SIGNER_ROLE, _brokerSignature.signer)"
  says: the broker must hold the signer role
  for: [what, notes, action]
- id: pull
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/XY3.sol
  line: 238
  has: "IDelegate(delegate).erc20Transfer(_lender, msg.sender, _loanDetail.borrowAsset, _loanDetail.borrowAmount);"
  says: the principal is moved from the lender to the borrower through the transfer delegate
  for: [what, evidence-2, justification]
- id: delegate-pull
  source: "0xcd685c422948d26f6bc46145ebac0e08d4fe84d5"
  file: contracts/Delegate.sol
  lines: [20, 21]
  has: "IERC20(token).safeTransferFrom(sender, receiver, amount);"
  says: the delegate pulls the tokens with the lender's approval to the delegate, for role holders only
  for: [evidence-2, whose, notes]
- id: delegate
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: delegate()(address)
  is: "0xcd685c422948d26f6bc46145ebac0e08d4fe84d5"
  says: the transfer delegate this contract calls
  for: [evidence-2, notes]
- id: delegate-caller
  call: "0xcd685c422948d26f6bc46145ebac0e08d4fe84d5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x7630198b183b603be5df16e380207195f2a065102b113930ccb600feaf615331", "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"]
  is: true
  says: this contract holds the delegate's DELEGATION_CALLER role, so its transfers run
  for: [what, notes]
- id: minter
  call: "0x7f90dcdc4d897743c770c983815f74e4a3def7ec"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9", "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"]
  is: true
  says: this contract may mint the lender's loan ticket, so borrow does not revert there
  for: [what, notes]
- id: weth-allowed
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: getERC20Permit(address)(bool)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: true
  says: WETH is an allowed loan currency
  for: [notes]
- id: broker-holder
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40", "0xfe015e27cd4252a1124132690992fb7d6d3377dd"]
  is: true
  says: 0xfe015e27 holds the signer role
  for: [what, notes]
- id: broker-signed
  tx: "0x8f410cc89a4ea31603f5ffb8bd235c242ac189a25989f755786780949059311e"
  to: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  ok: true
  says: a borrow carrying signatures of lender 0xab330494 and broker 0xfe015e27 succeeded, so both public keys are on chain
  for: [notes]
- id: lender-allowance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: allowance(address,address)(uint256)
  args: ["0xab330494b905ee5231a3a41b1f89d6817a0d4991", "0xcd685c422948d26f6bc46145ebac0e08d4fe84d5"]
  is: 98835399900000000000
  says: that lender still approves the delegate to pull its WETH
  for: [whose, notes]
- id: lender-balance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xab330494b905ee5231a3a41b1f89d6817a0d4991"]
  is: 0
  says: that lender holds no WETH at the block
  for: [notes]
- id: paused
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: paused()(bool)
  is: false
  says: borrow (whenNotPaused) can run at the block
  for: [what, notes]
- id: pause-role
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/Config.sol
  line: 51
  has: "function pause() external onlyRole(MANAGER_ROLE)"
  says: a manager-role holder can pause borrowing
  for: [notes, action]
- id: manager-holder
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c", "0xab019a69079ce5663c3acf9e124a0736eb71f8e7"]
  is: true
  says: 0xab019a69 holds the manager role
  for: [notes, action]
- id: manager-live
  nonce: "0xab019a69079ce5663c3acf9e124a0736eb71f8e7"
  min: 1
  says: the manager key has sent transactions
  for: [notes]
- id: admin-holder
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x264cd48911d19a337794dcc204dd1368c0c043ab"]
  is: true
  says: 0x264cd489 holds the default admin role, which grants and revokes the signer role
  for: [notes, action]
- id: admin-live
  nonce: "0x264cd48911d19a337794dcc204dd1368c0c043ab"
  min: 1
  says: the admin key has sent transactions
  for: [notes]
- id: loans
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: totalNumLoans()(uint32)
  is: 3
  says: three loans were ever started here
  for: [notes]
- id: loan-1
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: getLoanState(uint32)(uint64,uint8)
  args: [1]
  is: [11835013467461111092, 2]
  says: loan 1 is resolved
  for: [notes]
- id: loan-2
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: getLoanState(uint32)(uint64,uint8)
  args: [2]
  is: [7959696937347696246, 2]
  says: loan 2 is resolved
  for: [notes]
- id: loan-3
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: getLoanState(uint32)(uint64,uint8)
  args: [3]
  is: [5090491477132029331, 2]
  says: loan 3 is resolved, so no collateral is escrowed
  for: [notes]
- id: copy-size
  code: "0xc28f7ee92cd6619e8eec6a70923079fbafb86196"
  is: contract
  bytes: 15478
  says: 0xc28f7ee9 has code of the same size
  for: [notes]
- id: copy-paused
  call: "0xc28f7ee92cd6619e8eec6a70923079fbafb86196"
  fn: paused()(bool)
  is: true
  says: 0xc28f7ee9 is paused
  for: [notes]
- id: copy-loans
  call: "0xc28f7ee92cd6619e8eec6a70923079fbafb86196"
  fn: totalNumLoans()(uint32)
  is: 4854
  says: 0xc28f7ee9 started 4,854 loans
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lender's or signer's ECDSA check, what it moves, the pause or in-use state and who can change it all rest on passing checks of the source and the node at the block."
  claims: "a22b7c727a9211baf4ac1945af58e59ad9658cf81efebc8391cee2575763e2af"
related: []
---

## What happens

This NFT loan contract starts a loan on a lender's signed offer and a broker's signature, accepting an ECDSA match before the signer's own code. Forging both keys borrows the lender's approved tokens, even after it migrated. It is not paused at the block.

## Evidence

- [offerSignatureIsValid](https://etherscan.io/address/0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9#code) uses OpenZeppelin's SignatureChecker, which accepts an ECDSA recovery first, for the lender and the broker.
- [borrow](https://etherscan.io/address/0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9#code) moves the principal from the lender through the [transfer delegate](https://etherscan.io/address/0xcd685c422948d26f6bc46145ebac0e08d4fe84d5#code), which spends the lender's approval.

## Reviewer notes

### Mechanism

borrow (whenNotPaused) checks the lender's signature (XY3.sol line 252) and a broker signature from a signer-role account (lines 256 and 229), each through SignatureChecker.isValidSignatureNow (SigningUtils.sol line 32), whose OpenZeppelin 4.7.1 code tries ECDSA.tryRecover first (line 30). Other guards: lender nonce and cancel timestamp, signature expiry, allowed currency and collection. It then has delegate 0xcd685c42 move the principal from the lender's approval to the caller (line 238; Delegate.sol lines 20-21). The caller must post an NFT of an allowed collection. repay and liquidate take no signature.

### Checks

- At the block: not paused; this contract holds the delegate's caller role and the ticket's minter role; WETH is allowed; 0xfe015e27 holds the signer role and signed a borrow on chain (tx 0x8f410cc8).
- Lender 0xab330494 of that borrow still approves the delegate for WETH and holds none: the funds at risk are lenders' own.
- Three loans, all resolved: no escrowed NFT. Value $0.
- Not a proxy; no upgrade. Manager 0xab019a69 can pause; admin 0x264cd489 can revoke the signer role; both keys have sent transactions.
- 0xc28f7ee9, code of the same size, is paused with 4,854 loans.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; dropped the unbacked X2Y2 name, set whose to users from a lender's allowance, added the path's live roles, loans, keys and the pause or revoke action; MEDIUM kept (step 3: the verification needs a new deployment).
