---
id: xy3-fa4d5258-signed-loan-offer
format: 2
title: Paused XY3 loan contract accepts lender offers forgeable through ECDSA
status: confirmed
severity: MEDIUM
justification: Forged lender and broker keys could take lenders' approved tokens if it is reopened; the code cannot change.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  name: "XY3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfa4d5258804d7723eb6a934c11b1bd423bc31623#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep this contract paused and off the transfer delegate for good, so that no forged offer can start a loan here.
evidence_level: source
checks:
- id: ecdsa-first
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  line: 30
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: the signature checker accepts an ECDSA recovery before trying ERC-1271, so a migrated lender stays forgeable
  for: [what, evidence-1, justification]
- id: checker
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/utils/SigningUtils.sol
  line: 43
  has: "SignatureChecker.isValidSignatureNow("
  says: offer signatures go through OpenZeppelin SignatureChecker
  for: [what, evidence-1]
- id: library
  bytecode: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  has: "6a7acf3feb58fcf15f74b73391c78a879f7c9e35"
  says: the code calls the signing library at a fixed address written into it
  for: [notes]
- id: library-code
  code: "0x6a7acf3feb58fcf15f74b73391c78a879f7c9e35"
  is: contract
  says: the signing library has code at the block
  for: [notes]
- id: expiry
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/utils/SigningUtils.sol
  line: 35
  has: "require(block.timestamp <= _signature.expiry, \"Signature expired\");"
  says: each signature carries an expiry its signer chooses
  for: [notes]
- id: lender-sig
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  line: 613
  has: "Lender signature is invalid"
  says: borrow requires the lender's signature on the offer
  for: [what, evidence-1]
- id: broker-sig
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  line: 631
  has: "Signer signature is invalid"
  says: borrow also requires a broker signature
  for: [what, evidence-1, notes]
- id: broker-role
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  line: 493
  has: "hasRole(SIGNER_ROLE, _brokerSignature.signer)"
  says: the broker must hold the signer role
  for: [notes]
- id: lender-guards
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  lines: [488, 499]
  has: "_offerCancelTimestamp[_lender] < _offer.timestamp"
  says: the lender's nonce and cancel time are checked, both chosen by whoever signs as the lender
  for: [notes]
- id: allow-lists
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  lines: [429, 430]
  has: "getERC721Permit(_offer.nftAsset)"
  says: the loan currency and the collateral collection must be on the contract's allow-lists
  for: [notes]
- id: weth-allowed
  call: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  fn: getERC20Permit(address)(bool)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: true
  says: WETH is an allowed loan currency at the block
  for: [notes]
- id: pull
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  line: 130
  has: "IDelegateV3(addressProvider.getTransferDelegate()).erc20Transfer("
  says: the principal is moved from the lender to the borrower through the transfer delegate
  for: [what, evidence-2]
- id: provider
  call: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  fn: getAddressProvider()(address)
  is: "0x21a619115f36de1a71b549e9081022fe84136f65"
  says: the address provider this contract reads
  for: [evidence-2, notes]
- id: delegate
  call: "0x21a619115f36de1a71b549e9081022fe84136f65"
  fn: getTransferDelegate()(address)
  is: "0xef887e8b1c06209f59e8ae55d0e625c937344376"
  says: the transfer delegate named by the provider
  for: [evidence-2, notes]
- id: delegate-pulls
  source: "0xef887e8b1c06209f59e8ae55d0e625c937344376"
  file: contracts/Delegate.sol
  lines: [20, 21]
  has: "IERC20(token).safeTransferFrom(sender, receiver, amount);"
  says: the delegate pulls tokens from the lender's allowance to it, only for holders of its caller role
  for: [what, evidence-2]
- id: delegate-role
  source: "0xef887e8b1c06209f59e8ae55d0e625c937344376"
  file: contracts/Delegate.sol
  line: 20
  has: "onlyRole(DELEGATION_CALLER)"
  says: erc20Transfer is open only to the caller role
  for: [evidence-2, evidence-3]
- id: no-caller-role
  call: "0xef887e8b1c06209f59e8ae55d0e625c937344376"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x7630198b183b603be5df16e380207195f2a065102b113930ccb600feaf615331", "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"]
  is: false
  says: this contract does not hold the delegate's caller role at the block, so borrow cannot pull a lender's tokens
  for: [what, evidence-3, action]
- id: role-revoked
  logs: "0xef887e8b1c06209f59e8ae55d0e625c937344376"
  topic: "0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b"
  from: 19701428
  to: 19701428
  topics: ["0x7630198b183b603be5df16e380207195f2a065102b113930ccb600feaf615331", "0x000000000000000000000000fa4d5258804d7723eb6a934c11b1bd423bc31623"]
  count: 1
  says: the delegate's caller role was revoked from this contract in this block, in the transaction the card links
  for: [evidence-3, notes]
- id: revoke-tx
  tx: "0xd616cbd3131b3fcb180fdac6a6f3b94dedbb139ad5664816e25abada9e73dacb"
  to: "0x3c113749bac6ffccc7a36b63d6c64ce645d50d6d"
  ok: true
  says: the linked transaction, sent to the delegate's admin, succeeded
  for: [evidence-3]
- id: grant
  selector: "0xef887e8b1c06209f59e8ae55d0e625c937344376"
  fn: grantRole(bytes32,address)
  says: the delegate has grantRole, which its admin role can call
  for: [evidence-3, notes]
- id: delegate-admin
  call: "0xef887e8b1c06209f59e8ae55d0e625c937344376"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x3c113749bac6ffccc7a36b63d6c64ce645d50d6d"]
  is: true
  says: the account that revoked the role holds the delegate's admin role, so it can grant it again
  for: [what, evidence-3, notes]
- id: delegate-other
  call: "0xef887e8b1c06209f59e8ae55d0e625c937344376"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x7630198b183b603be5df16e380207195f2a065102b113930ccb600feaf615331", "0xb81965ddfdda3923f292a47a1be83ba3a36b5133"]
  is: true
  says: the delegate still serves another caller at the block
  for: [notes]
- id: paused
  call: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  fn: paused()(bool)
  is: true
  says: borrow, which is whenNotPaused, cannot run at the block
  for: [what, evidence-3, action]
- id: paused-log
  logs: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 17284502
  to: 17284502
  has: "ab02aa09b99d0ad18d7c01c788c8e596563b5891"
  count: 1
  says: the contract was paused in this block by 0xab02…5891, in the transaction the card links
  for: [evidence-3, notes]
- id: pause-tx
  tx: "0x5b3016505f84c122681f8114fc01d28e86fce7db4d5aa9356e5208c08929bb2c"
  to: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  ok: true
  says: the linked pause transaction succeeded
  for: [evidence-3]
- id: unpause
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/Config.sol
  line: 83
  has: "function unpause() external onlyRole(MANAGER_ROLE)"
  says: the manager role can unpause
  for: [what, evidence-3, notes]
- id: manager
  call: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c", "0xab02aa09b99d0ad18d7c01c788c8e596563b5891"]
  is: true
  says: the account that paused it still holds the manager role
  for: [what, evidence-3, notes]
- id: manager-eoa
  code: "0xab02aa09b99d0ad18d7c01c788c8e596563b5891"
  is: empty
  says: the manager is a key, not a contract
  for: [notes]
- id: manager-live
  nonce: "0xab02aa09b99d0ad18d7c01c788c8e596563b5891"
  min: 139
  says: the manager key has sent transactions
  for: [notes]
- id: no-proxy
  storage: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification]
- id: loans-start
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/LoanStatus.sol
  line: 21
  has: "uint32 public totalNumLoans = 10000;"
  says: loan ids start after 10000
  for: [notes]
- id: loans
  call: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  fn: totalNumLoans()(uint32)
  is: 17056
  says: the loan counter at the block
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
  claims: "6d70ebd4d483d018e19077066b4c2c6239dcc218d033f4e49a900ddaec9608cf"
related: []
---

## What happens

This XY3 loan contract lends on a lender's signed offer and a broker signature, accepting an ECDSA match before the account's own code. Forging both keys would take a lender's approved tokens, even after it migrated. It is paused and cut off from the transfer delegate; role holders can reopen it.

## Evidence

- [offerSignatureIsValid](https://etherscan.io/address/0xfa4d5258804d7723eb6a934c11b1bd423bc31623#code) checks the lender and the broker with OpenZeppelin's SignatureChecker, which accepts an ECDSA recovery first.
- [borrow](https://etherscan.io/address/0xfa4d5258804d7723eb6a934c11b1bd423bc31623#code) pulls the principal from the lender through its [transfer delegate](https://etherscan.io/address/0xef887e8b1c06209f59e8ae55d0e625c937344376#code), which serves only callers it lists.
- It was [paused](https://etherscan.io/tx/0x5b3016505f84c122681f8114fc01d28e86fce7db4d5aa9356e5208c08929bb2c) and [dropped by the delegate](https://etherscan.io/tx/0xd616cbd3131b3fcb180fdac6a6f3b94dedbb139ad5664816e25abada9e73dacb); holders of its manager role and of the delegate's admin role can undo both.

## Reviewer notes

### Mechanism

borrow (whenNotPaused) checks the allow-listed currency and collection (XY3.sol 429-430), the lender's nonce and cancel time (488-499), the broker's signer role (493), then the lender's and broker's signatures (613, 631) through the linked SigningUtils library at 0x6a7acf3f (SigningUtils.sol 43; expiry at line 35), whose OpenZeppelin SignatureChecker tries ECDSA.tryRecover first (line 30). It then pulls the principal from the lender through the transfer delegate 0xef887e8b named by the provider 0x21a61911 (line 130); the delegate's erc20Transfer is onlyRole(DELEGATION_CALLER) (Delegate.sol 20). A CRQC that forges a lender key and a signer-role key can borrow any of that lender's allowance to the delegate in an allowed currency (WETH is one) against an NFT of an allowed collection, and default.

### Checks

- paused() is true; it was paused in block 17,284,502 by 0xab02…5891, an EOA with 139 transactions that still holds the manager role, which can unpause (Config.sol 83).
- The delegate's caller role was revoked from this contract in block 19,701,428; 0x3c11…0d6d, which holds the delegate's admin role, can grant it again. The delegate still serves another caller, 0xb819…5133.
- Path dormant, not closed: reopening needs both role holders. Neither is shown unable to act.
- totalNumLoans is 17,056 from a start of 10,000: 7,056 loans were made here.
- No EIP-1967 slot and no upgradeTo; the signing library's address is written into the code, so the verification cannot change. Rubric step 3: the fix is a new deployment, MEDIUM, as the finder rated.
- Value: 0 ETH and 0 priced tokens; collateral NFTs of open loans were not counted.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; added that the path is dormant (paused, delegate role revoked) with who can reopen it, upgradeable from storage, and a new action; the team name, backed by no check, is left out; MEDIUM kept.
