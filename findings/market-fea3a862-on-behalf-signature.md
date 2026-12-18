---
id: market-fea3a862-on-behalf-signature
format: 2
title: A forged user signature withdraws a borrower's collateral from this market
status: confirmed
severity: HIGH
justification: Borrowers' collateral stays forgeable after they migrate, and nobody can change the signed check
  or move the escrows.
category: quantum-exposure
pattern: PQ-1
study: null
as_of: 2026-12-16
block: 26640000
contract:
  address: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  name: Market
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: escrow
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Deploy markets whose signed withdraw and borrow take ERC-1271 or a post-quantum scheme, and move borrowers
  to them.
evidence_level: source
checks:
- id: code
  code: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  is: contract
  bytes: 12841
  says: the market is a contract of 12,841 bytes at the block
  for:
  - notes
- id: withdraw-fn
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 504
  has: function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public
    {
  says: withdrawOnBehalf takes a user, an amount and an ECDSA signature
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 507
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  lines:
  - 530
  - 531
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from,
    msg.sender, amount);
  says: the recovered signer must be the named user, and the withdrawal goes to the caller
  for:
  - what
  - evidence-1
  - justification
- id: pay-caller
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 473
  has: escrow.pay(to, amount);
  says: withdrawInternal pays from the user's escrow to the given recipient
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  lines:
  - 456
  - 457
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); borrowInternal(from,
    msg.sender, amount);
  says: borrowOnBehalf accepts the named user's ECDSA signature and borrows for that user to the caller
  for:
  - what
  - evidence-2
  - justification
- id: borrow-recover
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 433
  has: address recoveredAddress = ecrecover(
  says: borrowOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 407
  has: dola.transfer(to, amount);
  says: borrowInternal sends the market's DOLA to the recipient
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: test-withdraw
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '27'
  - '0x415e48340b914cf033c05773a55f6c0f546ebf9c616517648431b617c9950d5a'
  - '0x41f38007822ba52da151b7bd6985ebcbb03ab6f0f84d2622552687dedb3a1e11'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0xade453309185d74f8d831a2072d01c9ddae8c10f':
      code: '0x60206000f3'
    '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000ade453309185d74f8d831a2072d01c9ddae8c10f'
  says: a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '27'
  - '0x415e48340b914cf033c05773a55f6c0f546ebf9c616517648431b617c9950d5a'
  - '0x41f38007822ba52da151b7bd6985ebcbb03ab6f0f84d2622552687dedb3a1e11'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0xade453309185d74f8d831a2072d01c9ddae8c10f':
      code: '0x60206000f3'
    '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000ade453309185d74f8d831a2072d01c9ddae8c10f'
  says: the same signature offered for another user is refused
  for:
  - what
  - notes
- id: test-borrow
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0xf0cca2c76405e519cefa0429edeb686c8c624d21c17db3529a3e69dcb6a49a04'
  - '0x0a9e82094be24b242550df98f8f6aac0f9cf6763fa73a3fd3658bb46dfc99048'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Borrowing is paused
  override:
    '0xade453309185d74f8d831a2072d01c9ddae8c10f':
      code: '0x60206000f3'
    '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000ade453309185d74f8d831a2072d01c9ddae8c10f'
  says: a borrow signed by the test key passes the signature and stops at the pause
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0xf0cca2c76405e519cefa0429edeb686c8c624d21c17db3529a3e69dcb6a49a04'
  - '0x0a9e82094be24b242550df98f8f6aac0f9cf6763fa73a3fd3658bb46dfc99048'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0xade453309185d74f8d831a2072d01c9ddae8c10f':
      code: '0x60206000f3'
    '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000ade453309185d74f8d831a2072d01c9ddae8c10f'
  says: the same borrow signature offered for another user is refused
  for:
  - what
  - notes
- id: withdraw-max
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  lines:
  - 571
  - 572
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from,
    msg.sender, getWithdrawalLimitInternal(from));
  says: withdrawMaxOnBehalf withdraws the named user's whole limit to the caller on the same check
  for:
  - notes
- id: test-withdraw-max
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '27'
  - '0x6e898cdb6868dec96dc4ec477316909844011f3407ad7b1b9ad040634da0c90e'
  - '0x112f6a6085657431b74823ca3a596cf3587741234fbfde3a24303cacb7b12725'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0xade453309185d74f8d831a2072d01c9ddae8c10f':
      code: '0x60206000f3'
    '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000ade453309185d74f8d831a2072d01c9ddae8c10f'
  says: a full withdrawal signed by the test key goes through with the stub escrow
  for:
  - notes
- id: limit-guard
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 470
  has: require(limit >= amount, "Insufficient withdrawal limit");
  says: a withdrawal is capped by the user's withdrawal limit
  for:
  - notes
- id: deficit-guard
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 471
  has: require(dbr.deficitOf(from) == 0
  says: a withdrawal needs the user to have no DBR deficit
  for:
  - notes
- id: pause-guard
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: borrowing stops while borrowPaused is set
  for:
  - notes
- id: paused
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: borrowPaused()(bool)
  is: 'true'
  says: borrowing is paused at the block
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 222
  has: require(msg.sender == pauseGuardian || msg.sender == gov
  says: the pause guardian or governance can pause borrowing
  for:
  - notes
  - action
- id: unpause-who
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: governance alone unpauses borrowing
  for:
  - notes
- id: gov
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: gov()(address)
  is: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  says: governance is the timelock
  for:
  - notes
  - action
  - justification
- id: timelock-delay
  call: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  fn: delay()(uint256)
  is: '172800'
  says: the timelock waits two days
  for:
  - notes
- id: guardian
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: pauseGuardian()(address)
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: the pause guardian of the market
  for:
  - notes
- id: controller
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: borrowController()(address)
  is: '0xeebea1ed06eeb120cbf72fad195683746b5a5245'
  says: the borrow controller the market asks
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  is: '0'
  says: the DOLA the market holds for borrowers
  for:
  - notes
- id: total-debt
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: totalDebt()(uint256)
  is: '0'
  says: the debt booked in the market
  for:
  - notes
- id: collateral
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: collateral()(address)
  is: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  says: the collateral token of the market
  for:
  - notes
- id: collateral-symbol
  call: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  fn: symbol()(string)
  is: sFRAX
  says: the collateral token's symbol
  for:
  - notes
- id: no-upgrade
  selector: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: upgradeTo(address)
  absent: true
  says: the market has no upgrade function, so a fix is a new market
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
  - justification
- id: deposit-escrow
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 288
  has: collateral.transferFrom(msg.sender, address(escrow), amount);
  says: a deposit goes into the escrow of the user it is made for, so each escrow holds that user's own collateral
  for:
  - notes
- id: value-fn
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 323
  has: return collateralBalance * oracle.viewPrice(address(collateral), collateralFactorBps) / 1 ether;
  says: getCollateralValue prices a user's escrow balance at the market oracle's dollar price
  for:
  - notes
- id: escrow-value
  call: '0x0000000000000000000000000000000000005e55'
  data: '0x8406d171000000000000000000000000fea3a862ee4b3f9b6015581d6d2d25af816c54f10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000d000000000000000000000000009295caab4611da42760d69db981b7ff0ef5f0500000000000000000000000017359937bc169a348aaea90871765aca4071c8d30000000000000000000000001e121993b4a8bc79d18a4c409db84c100fff25f500000000000000000000000027b5491b519e72ce52f0dc9ccc9d7dc3d1e7b96400000000000000000000000034a7a276ed77c6fe866c75bbc8d79127c4e14a090000000000000000000000004cc47062a8c94550489fedebd7229a59a1b92ae00000000000000000000000004daf8ce9d729ca4f121381ec4b22123627c1c0040000000000000000000000009c0d1f4a029c46265831d120dee9cdc72f0ab3c3000000000000000000000000aac0aa431c237c2c0b5f041c8e59b3f1a43ac78f000000000000000000000000cc1d834533db49d3f2ce9632ced272a74a89de74000000000000000000000000d3e0be9c7f600f1a55f4e8f46c247b383f22a442000000000000000000000000ed9376094ce37635827e0cfddc23bfbb6d788469000000000000000000000000f8710eaa8eec6e2736a19c789c24a97f227cf1eb'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000005e55':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c80638406d1711461002d575b5f80fd5b61004061003b3660046101ad565b610059565b6040805192835260208301919091520160405180910390f35b5f805f5b83811015610189575f80876001600160a01b03166397904e428888868181106100885761008861022c565b905060200201602081019061009d9190610240565b6040516001600160a01b0390911660248201526044016040516020818303038152906040529060e01b6020820180516001600160e01b0383818316178352505050506040516100ec9190610260565b5f60405180830381855afa9150503d805f8114610124576040519150601f19603f3d011682016040523d82523d5f602084013e610129565b606091505b509150915081801561013c575080516020145b156101665780806020019051810190610155919061028c565b61015f90866102b7565b9450610174565b83610170816102d0565b9450505b50508080610181906102d0565b91505061005d565b50935093915050565b80356001600160a01b03811681146101a8575f80fd5b919050565b5f805f604084860312156101bf575f80fd5b6101c884610192565b9250602084013567ffffffffffffffff808211156101e4575f80fd5b818601915086601f8301126101f7575f80fd5b813581811115610205575f80fd5b8760208260051b8501011115610219575f80fd5b6020830194508093505050509250925092565b634e487b7160e01b5f52603260045260245ffd5b5f60208284031215610250575f80fd5b61025982610192565b9392505050565b5f82515f5b8181101561027f5760208186018101518583015201610265565b505f920191825250919050565b5f6020828403121561029c575f80fd5b5051919050565b634e487b7160e01b5f52601160045260245ffd5b808201808211156102ca576102ca6102a3565b92915050565b5f600182016102e1576102e16102a3565b506001019056fea2646970667358221220b57257cfb500123b5debad7a94785f8580a86a33b6b39df22057f96c4bbf0bc364736f6c63430008140033'
  says: 'an override view contract sums getCollateralValue over the 13 listed borrowers: $0.00, 0 calls failing'
  for:
  - notes
- id: escrow-impl-fixed
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 37
  has: address public immutable escrowImplementation;
  says: the escrow code every borrower's escrow clones is fixed when the market is deployed
  for:
  - justification
  - notes
- id: escrow-impl
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: escrowImplementation()(address)
  is: '0xc06053fcad0a0df7cc32289a135bbea9030c010f'
  says: the escrow implementation of this market
  for:
  - justification
  - notes
- id: escrow-no-upgrade
  selector: '0xc06053fcad0a0df7cc32289a135bbea9030c010f'
  fn: upgradeTo(address)
  absent: true
  says: the escrow implementation has no upgrade function
  for:
  - justification
- id: escrow-no-upgrade-call
  selector: '0xc06053fcad0a0df7cc32289a135bbea9030c010f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - justification
- id: timelock-admin
  call: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  fn: admin()(address)
  is: '0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6'
  says: the timelock acts for the GovernorMills contract
  for:
  - notes
- id: gov-vote-sig
  source: '0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6'
  file: contracts/token/GovernorMills.sol
  line: 385
  has: address signatory = ecrecover(digest, v, r, s);
  says: the governor counts votes signed with an ECDSA key
  for:
  - notes
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf accept only ecrecover == from (Market.sol:507,530,433,456), no 1626ba7e; test-key withdrawal passes at the block; escrow impl immutable, no upgrade"
  claims: "af6b4ba766c18a6e54bbe569a33284e03ea635fee1db306dee5b7b25a12cfb7d"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf check ecrecover == from only (no ERC-1271, no code check); market and escrow implementation not upgradeable; borrowing paused; escrow value $0 over the listed borrowers."
  claims: "22bb1d6ca44f6330f4c112ebc5dea1c4a7bbf6845398f4991f58cd55f6bc58d6"
related:
- market-fea3a862-signed-shortcut-lost
---

## What happens

This market keeps each borrower's collateral in its own escrow. withdrawOnBehalf and borrowOnBehalf act for the named user when ecrecover returns that user, with no code check, so whoever computes a borrower's key takes the collateral, even after migration. Borrowing is paused; withdrawals are not.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is paused in [this market](https://etherscan.io/address/0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1), but a withdrawal signed by a test key still goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 12,841 bytes
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Borrowing is paused".
- Live or closed: signed withdrawals are live (no pause guards them); signed borrows are closed while borrowPaused is set, which governance can clear through pauseBorrows(false).
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds 0 DOLA to lend and books 0 DOLA of debt; borrowers' sFRAX collateral (0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32) sits in their escrows, not at this address.

- Escrows: the 13 borrowers of this market's CreateEscrow events in an explorer's log index (a lead) hold less than $1 of their own collateral at the oracle's price (escrow-value); a borrower the list misses is not counted.
- The escrow implementation 0xc060…010f is immutable here and has no upgrade function, so nobody can change the check or move existing escrows.
- The governor behind the timelock counts ECDSA-signed votes, so the borrow pause rests on pre-quantum keys and is not counted on.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: re-rated MEDIUM to HIGH for #3240 (step 2): nobody can change the verification or route existing escrows, and borrowers' own collateral stays forgeable after they migrate. value.basis set to escrow.
