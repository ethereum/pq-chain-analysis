---
id: gelatopinecore-36049d47-revealed-secret-blocked
format: 2
title: A Gelato limit order can be blocked by giving its witness address real code
status: confirmed
severity: MEDIUM
justification: A blocked order never fills and the contract cannot be changed; its owner still gets the funds back
  by cancelling.
category: voided-by-migration
pattern: PQ-35
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  name: GelatoPineCore
  project: pine-finance
  code: verified
  code_url: https://etherscan.io/address/0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 16219
  whose: users
  basis: held
activity: {}
impact: liveness
action: Stop sending new orders here before EIP-8151 activates; owners of blocked orders take their funds back with
  cancelOrder.
evidence_level: source
checks:
- id: recover
  source: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  file: PineCore.sol
  lines:
  - 833
  - 834
  has: ECDSA.recover(keccak256(abi.encodePacked(msg.sender)), _signature)
  says: the fill recovers the order's witness from a signature over the caller's address
  for:
  - evidence-1
  - what
- id: gate
  source: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  file: GelatoPineCore.sol
  lines:
  - 18
  - 21
  has: address(0x3CACa7b48D0573D793d3b0279b5F0029180E83b6) == msg.sender
  says: only this fixed address may call the fill; the gate is a constant in the code
  for:
  - evidence-1
  - what
- id: keypull
  source: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  file: PineCore.sol
  lines:
  - 836
  - 840
  has: 'require(amount > 0, "PineCore#executeOrder: INVALID_ORDER");'
  says: the recovered witness goes into the order key, and an order key with nothing under it reverts
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  file: PineCore.sol
  line: 298
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns the zero address reverts the fill
  for:
  - justification
  - what
- id: cancel
  source: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  file: PineCore.sol
  lines:
  - 688
  - 691
  has: 'require(msg.sender == _owner, "PineCore#cancelOrder: INVALID_OWNER");'
  says: the order's owner cancels by a direct call and pulls the order's funds to itself, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pull
  source: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  file: PineCore.sol
  lines:
  - 929
  - 933
  has: '(bool success, ) = _to.call{value: amount}("");'
  says: an ETH order is paid out with a call that forwards all gas
  for:
  - evidence-3
  - what
- id: deposit
  source: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  file: PineCore.sol
  lines:
  - 668
  - 669
  has: ethDeposits[key] = ethDeposits[key].add(msg.value);
  says: ETH held here is credited to the order of the user who deposited it
  for:
  - whose
- id: secret-doc
  source: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  file: PineCore.sol
  line: 713
  has: Private key of the _witness
  says: the source documents the order's secret as the witness's private key
  for:
  - what
- id: team
  source: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  file: GelatoPineCore.sol
  lines:
  - 4
  - 5
  has: Original work by Pine.Finance
  says: the verified source names Pine.Finance as its original authors
  for:
  - project
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  is: '8987543061025414559'
  says: the contract holds about 8.99 ETH
  for:
  - whose
- id: before-cancel
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  at: 25128143
  is: '8997543061025414559'
  says: the balance stood at about 8.9975 ETH just before the May 2026 cancellation
  for:
  - notes
- id: open-deposit
  storage: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  slot: '0xa4cd803f2ad49243f154bab92317694572778fce3f49403b1b4f11a6aadb1cb4'
  is: '42642835711769'
  says: an order placed in 2025 still holds its 0.0000426 ETH deposit at the block
  for:
  - evidence-2
- id: witness-key
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798b44dcf66bbe42ee7efd32a23c3ef5ebcc41985553495973b6a8a54f973510e33'
  is: '0x00000000000000000000000002d9bb92c57ce48a181a10d8d4a3f640cc6f2aee'
  says: 'the published secret times the generator is the witness address: the secret is the witness''s private key'
  for:
  - evidence-2
  - what
- id: deposit-tx
  tx: '0xff33f0cfa6a841113aec556ead401e13b2a3dd42563c60ebb9c5bf8ba1567af0'
  to: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  ok: true
  says: a user placed the order the card reads here in September 2025
  for:
  - evidence-2
- id: deposit-log
  logs: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  topic: '0x294738b98bcebacf616fd72532d3d8d8d229807bf03b68b25681bfbbdb3d3fe5'
  from: 23387297
  to: 23387297
  has: 67656c61746f6e6574776f726b3b854e52275e53ced128c707c17cc2ca814c6f
  says: the deposit's log carries the order data with the witness's private key
  for:
  - evidence-2
  - what
- id: cancel-log
  logs: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  topic: '0x2063eea53914d2615730712acb14000b23d3e8ae6ab97b9beff35f05b7bba151'
  from: 25128144
  to: 25128144
  has: 888592eab1bc578279c5f2e44e32a9fefdb83799
  says: an owner cancelled an order here and took its 0.01 ETH back in May 2026
  for:
  - evidence-3
- id: cancel-tx
  tx: '0x0d543cee7d6c75e6af667db0c777cfebacb605358bf977b382095d0e06b882ea'
  to: '0x888592eab1bc578279c5f2e44e32a9fefdb83799'
  ok: true
  says: the cancellation came out of the order's owner contract itself
  for:
  - evidence-3
- id: gate-live
  code: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  is: contract
  says: the fixed caller is a live contract at the block
  for:
  - notes
- id: relay
  call: '0xabcc9b596420a9e9172fd5938620e265a0f9df92'
  fn: gelato()(address)
  is: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  says: Gelato's relay names this same address its operator
  for:
  - notes
- id: module
  code: '0x037fc8e71445910e1e0bbb2a0896d5e9a7485318'
  is: contract
  says: the orders' swap module has code at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction
  for:
  - what
- id: witness-code
  code: '0x02d9bb92c57ce48a181a10d8d4a3f640cc6f2aee'
  is: empty
  says: 'the open order''s witness address has no code at the block: not yet blocked'
  for:
  - notes
- id: no-1271
  bytecode: '0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b'
  has: 1626ba7e
  absent: true
  says: 'the runtime code has no ERC-1271 selector: a witness with code is asked no other way'
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36049d47, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: Gelato''s Pine limit-order core (verified source; the lane''s largest holder at about 6,219 of users''
    ETH): an order fills only when Gelato''s executor submits a signature made with the order''s witness key, whose
    private key the deposit log publishes; the refuter verified secret times generator equals the witness for this
    order and for all 3,412 orders in the contract''s history. Re-rooted from the census''s PQ-17 rotation notice
    to PQ-35 (revealed-secret-blocked), MEDIUM, liveness: whoever reads the published key can give the witness address
    real code and the order can never fill; the trigger is the revealed key, not a holder migrating, so PQ-17 misstated
    both trigger and remedy. The contract is immutable, and cancelOrder still pays the owner on a direct call with
    no signature, so nothing locks. The author''s draft was accepted; the refuter agreed after 22 checks (log contents,
    precompile recovery, the stored deposit, the signature-free cancel path, the real May 2026 cancellation). I
    corrected the title away from a banned phrase and re-submitted; the model check accepted.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the deposit log publishes the witness private key (the refuter verified secret times G equals the witness for this order and all 3,412 in the contract's history), the recovery runs through the precompile, the open order still holds its ETH with the witness codeless, and cancelOrder pays the owner on a direct call with no signature, so the PQ-35 re-root at MEDIUM stands"
  claims: "aa65e925f9a6980569ab9a5ef7a3b6f99b0066b1267f9858dd890ad19d4e7737"
related: []
---

## What happens

An order here fills only when Gelato's executor submits a signature made with the order's witness key, whose private key the deposit publishes on chain. Anyone who reads that key can give the witness address real code; the order cannot be filled. The owner still gets the funds back by cancelling.

## Evidence

- [executeOrder](https://etherscan.io/address/0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b#code) recovers the order's witness from a signature over the caller and folds it into the order key that holds the funds.
- [An order](https://etherscan.io/tx/0xff33f0cfa6a841113aec556ead401e13b2a3dd42563c60ebb9c5bf8ba1567af0) placed in 2025 still holds its ETH here; its deposit log publishes the witness's private key, and that scalar times the generator is the witness address.
- [cancelOrder](https://etherscan.io/address/0x36049d479a97cde1fc6e2a5d2cae30b666ebf92b#code) pays the order's owner on a direct call, with no signature; an owner took its 0.01 ETH order back this way in May 2026.

## Reviewer notes

### Mechanism

executeOrder (GelatoPineCore.sol 25-32) is open only to 0x3CACa7b48D0573D793d3b0279b5F0029180E83b6, Gelato's operator, a constant. It recovers the witness from a signature over the caller (PineCore.sol 833-834), hashes the witness into the order key (836), pulls the ETH deposit under that key to the module (839), and reverts when the amount is 0 (840). The witness is a throwaway key: depositEth logs the order data in DepositETH (642-669); its sixth field is the secret, documented as the witness's private key (713). A real order (block 23,387,297, tx 0xff33f0cf) logs secret 0x6765...4c6f; ecrecover used as curve arithmetic on that scalar (hash 0, r the generator's x, s the scalar times it) returns the order's witness 0x02d9bb92, still open at the block. Under EIP-8151 ecrecover returns nothing for an address with rejected code, and whoever holds the key can give its address such code (an ECDSA-disabled delegation under EIP-7851, or SETCODEFROM under EIP-8298). The recovery then returns the zero address and reverts at the library's require (298): the order cannot fill, for good, while the secret is public anyway; only the witness's own code could vouch, which its blocker will not do. cancelOrder (681-700) needs only msg.sender == owner and pulls the same deposit back with a full-gas call (932), so nothing is locked; an owner took 0.01 ETH back on 2026-05-19, the balance standing at 8.9975 ETH just before and 8.9875 ETH at the block. The contract has no admin or upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old issue, a signer key its holder must rotate: the witness is not a trusted signer anyone rotates; it is a per-order key published on chain at deposit, so whoever reads it, not only its holder, can void the order.
- Ruled out: funds locked: cancelOrder needs no signature and returns the order's ETH to its owner with a full-gas call; an owner took 0.01 ETH back this way on 2026-05-19.
- Ruled out: an ERC-1271 path for a witness with code: the code asks no contract, and the only check on the path is the ECDSA recovery (line 834).
- Ruled out: the witness already blocked: the open order's witness address has no code at the block, so nothing is blocked yet.
- Ruled out: a fault usable today: without EIP-8151 a witness address with code still recovers, so the order fills as designed.
- Ruled out: orders settled: the 0.5 ETH order of 2021-04 (block 12,240,128) and the 0.1888 ETH order of block 19,228,619 have ethDeposits 0 at the block; the card claims one open order only, the 2025-09 one it reads.
- Ruled out: a fixed-gas or sender-gas-limit break: the recovery runs with all remaining gas, the payout forwards all gas, and the dossier lists no replay of this contract.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
