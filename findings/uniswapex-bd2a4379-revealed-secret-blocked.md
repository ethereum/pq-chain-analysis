---
id: uniswapex-bd2a4379-revealed-secret-blocked
format: 2
title: Anyone can block UniswapEX orders by giving the published witness real code
status: candidate
severity: MEDIUM
justification: Anyone who reads an order can stop it executing; cancel still returns the deposit, and the code cannot
  change.
category: voided-by-migration
pattern: PQ-35
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  name: UniswapEX
  code: verified
  code_url: https://etherscan.io/address/0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c#code
  copies: 2
  family: "0xe74a3102569a48bef91c1e38ac99cc35a099e605f05278c25c600e37c2bb588a"
  upgradeable: 'no'
value:
  usd: 3445
  basis: held
activity: {}
impact: liveness
action: Order owners should cancel orders that stop executing, and users should stop placing orders here; a new
  order's secret is published too.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  line: 593
  has: address witness = SigUtils.ecrecover2(
  says: executeOrder recovers the witness from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: signed-msg
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  line: 594
  has: keccak256(abi.encodePacked(msg.sender)),
  says: the signed message is the hash of the caller's address
  for:
  - evidence-1
  - what
- id: key
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  lines:
  - 598
  - 605
  has: witness
  says: the recovered witness is part of the key that identifies the order
  for:
  - evidence-1
  - what
- id: exists
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  line: 609
  has: require(amount > 0, "The order does not exists");
  says: with a wrong or missing witness no deposit is found under the key and the execution reverts
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  line: 539
  has: ethDeposits[key] = ethDeposits[key].add(msg.value);
  says: ETH sent with an order is credited to that order's key
  for:
  - notes
- id: emitted
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  line: 540
  has: emit DepositETH(key, msg.sender, msg.value, _data);
  says: the whole order data is published in the deposit event
  for:
  - action
  - justification
  - what
- id: secret-in-data
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  lines:
  - 704
  - 713
  has: bytes32 secret,
  says: the order data carries a secret beside the witness
  for:
  - what
- id: relayer-knows
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  lines:
  - 591
  - 592
  has: the secret
  says: the code expects the executing relayer to know the secret to sign its own address
  for:
  - notes
- id: deposit-tx
  tx: '0xa74dada09b3d7c5abb1316c9dc31f997bffaf2c95513b6ae190752789a5b34eb'
  to: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  ok: true
  says: a real deposit to this contract succeeded
  for:
  - evidence-2
- id: deposit-log
  logs: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  topic: '0x294738b98bcebacf616fd72532d3d8d8d229807bf03b68b25681bfbbdb3d3fe5'
  from: 8580066
  to: 8580066
  has: ca778e9f3579fa13232b9a479cf67b214d2930d75416c0476ebc69de2111acf4000000000000000000000000fb37d513c2139969841f24da4adeda93556dc1cd
  says: that deposit's event publishes the secret 0xca778e9f...acf4 next to the witness 0xfb37d513
  for:
  - evidence-2
  - what
- id: secret-is-key
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179895a812a9101d1a4dcbd2997a43bb0c847316e78afd7a07fe7bda70f2e28c072e'
  is: '0x000000000000000000000000fb37d513c2139969841f24da4adeda93556dc1cd'
  says: 'ecrecover as curve arithmetic (hash 0, r = G''s x, s = secret times x) returns 0xfb37d513: the secret is
    the witness''s private key'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  line: 551
  has: require(msg.sender == _owner, "Only the owner of the order can cancel it");
  says: cancelOrder needs only the order's owner as caller, no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cancel-pay
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  line: 565
  has: msg.sender.transfer(amount);
  says: cancelOrder returns an ETH order's deposit to the owner
  for:
  - evidence-3
- id: cancel-token
  source: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  file: UniswapEX.sol
  line: 567
  has: amount = key.executeVault(_fromToken, msg.sender);
  says: cancelOrder returns a token order's tokens from its vault to the owner
  for:
  - evidence-3
- id: no-owner
  selector: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
- id: no-1271
  bytecode: '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  is: '755000000000000002'
  says: the address holds 0.755 ETH
  for:
  - notes
- id: uni-held
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c'
  is: '400000100000000000000'
  says: the address itself holds 400 UNI
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd2a4379, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: 400.0001 UNI (about $2,082 of $3,445) sits at the contract itself, outside every order
    vault, and no function moves it; only the 0.755 ETH (about $1,362) can be users'' deposits, so the value should
    not be called users'' funds as a whole; action: the team cannot cancel orders (cancelOrder requires msg.sender
    == the order''s owner, and the contract has no owner); the action should tell order owners to cancel open orders
    and users to place no new ones (the card was edited after this answer)'
- who: reader-178, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: UniswapEX: executeOrder requires a signature from the order''s witness, whose private key is the
    order''s secret, published in DepositETH and returned by decodeOrder; anyone can give the witness real code
    and block that order (check secret-is-key on deposit 0xa74dada0). Moved to revealed-secret-blocked (PQ-35),
    MEDIUM, impact liveness: no owner and no upgrade, while the owner''s cancelOrder returns the deposit. Redone
    by a fresh author on the reader''s feedback (the first refuter showed the published secret). Corrections by
    the reader on the second refuter''s objections: whose is cleared to a question (only the 0.755 ETH can be users''
    deposits; the 400 UNI sits at the contract, where no function moves it), and the action now tells order owners
    to cancel and users to stop placing orders, since only owners can cancel.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOrder keys the order on the witness recovered from a signature over msg.sender (lines 593-609); the first deposit's log publishes the witness's private key (secret-is-key); cancelOrder (551-567) refunds"
  claims: "ed76b23ab5efbec056216e021704cdde4f429e3fd92f9834ad2c23f04b8eb6a3"
related: []
---

## What happens

This contract holds swap orders; a relayer executes one only with a signature by the order's witness key over the relayer's address. That key is the order's secret, published at deposit, so anyone can give the witness real code and stop the order; the owner can still cancel.

## Evidence

- [executeOrder](https://etherscan.io/address/0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c#code) recovers the witness from a signature over the caller's address and finds the order with it.
- [A deposit](https://etherscan.io/tx/0xa74dada09b3d7c5abb1316c9dc31f997bffaf2c95513b6ae190752789a5b34eb) publishes a secret that is the private key of the witness 0xfb37d513 it names.
- [cancelOrder](https://etherscan.io/address/0xbd2a43799b83d9d0ff56b85d4c140bce3d1d1c6c#code) returns the deposit when the order's owner calls it, with no signature.

## Reviewer notes

### Mechanism

executeOrder (lines 582-649) recovers an address with SigUtils.ecrecover2 from a signature over keccak256(msg.sender) (lines 593-596) and puts it as the witness into the order key (lines 598-605); _pullOrder finds no deposit under a wrong key and the call reverts (line 609). The comment at lines 591-592 says the relayer must know the secret: the order data carries a secret beside the witness (decodeOrder, lines 704-713; encodeTokenOrder and encodeEthOrder, lines 658 and 690), depositEth emits the whole data (line 540), and in the first deposit (tx 0xa74dada0, block 8,580,066) the secret 0xca778e9f...acf4 is the private key of the witness 0xfb37d513 it names (ecrecover used as curve arithmetic returns that address). So every reader of a deposit holds the witness key. Under EIP-8151 any of them can give the witness address real code (an ECDSA-disabled delegation or code); ecrecover then returns nothing, the key does not match, and the order can never execute. The order's owner cannot make that code vouch, and neither can the relayer. cancelOrder (lines 543-580) needs only msg.sender == owner (line 551) and returns ETH by transfer to the caller (line 565) or tokens from the vault (line 567), so nothing is locked. The contract has no owner, admin or upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a witness with code: ecrecover2 (lines 173-197) and executeOrder (lines 582-649) have none, and the code lacks the ERC-1271 selector.
- Ruled out: a key one holder migrates on purpose (a notice): the witness key is published in the order data, so a third party can block the order; a plain EIP-7702 delegation at the witness still recovers.
- Ruled out: a fixed gas amount: the recovery uses Solidity's built-in ecrecover (line 191), which the compiler does not cap at a constant.
- Ruled out: locked funds: cancelOrder needs no signature (line 551), so an owner is never locked out by a witness taking code.
- Ruled out: an upgrade or admin that could change the check: no owner() and no upgradeTo selector in the code, and the scaffold found no proxy slots.
- Ruled out: the first three ETH deposits (blocks 8,579,313 to 8,589,312) are no longer open: ethDeposits of their keys is 0 at the block.

### Questions

- Which orders are open at the block: the 0.755 ETH and 400 UNI at the address may be open orders or stray transfers; telling them apart needs the DepositETH, OrderExecuted and OrderCancelled logs and the token vaults over the contract's life, which the gateway's 2,000-block log limit did not allow.
- Whose is the value held? Only the 0.755 ETH can be users' order deposits; the 400 UNI sits at the contract's own address, where token orders do not keep funds and no function moves it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
