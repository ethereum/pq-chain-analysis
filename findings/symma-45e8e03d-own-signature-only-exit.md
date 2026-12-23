---
id: symma-45e8e03d-own-signature-only-exit
format: 2
title: Symma sole depositor is its operator and can vouch for its withdrawal
status: confirmed
severity: INFORMATIONAL
justification: The only depositor is also the sole operator, so its own account code can vouch in its withdraw call.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  name: Symma
  code: verified
  code_url: https://etherscan.io/address/0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
value:
  usd: 12
  whose: operator
  basis: held
activity: {}
impact: liveness
action: No change is needed for the owner-operator; any other depositor should withdraw or transfer its balance
  before moving to real code.
evidence_level: source
checks:
- id: deposit
  source: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  file: Symma.sol
  lines:
  - 122
  - 127
  has: symmaToken[_address] = symmaToken[_address].add(_userValue);
  says: deposit credits the named depositor's token balance with the ETH sent
  for:
  - notes
- id: withdraw
  source: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  file: Symma.sol
  lines:
  - 149
  - 153
  has: require(verifyAssignature(_address, _hash, _v, _r, _s), "Invalid signature");
  says: withdraw checks the named depositor's signature before paying
  for:
  - evidence-1
  - what
- id: only-operator
  source: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  file: Symma.sol
  line: 86
  has: require(management.getGenealogy(address(this), msg.sender) == 2, "Sender must be a child");
  says: the caller of withdraw must hold permission 2 over this contract in Management
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  file: Symma.sol
  lines:
  - 254
  - 257
  has: return (ecrecover(_hash, _v, _r, _s) == _address);
  says: the signature check is a plain ecrecover compare with the named address, no ERC-1271
  for:
  - evidence-1
  - what
- id: pays
  source: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  file: Symma.sol
  line: 164
  has: _address.transfer(_userValue);
  says: withdraw pays the named depositor in ETH with a 2,300-gas transfer
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  file: Symma.sol
  lines:
  - 191
  - 202
  has: function transfer(address _to, uint256 _symmaValue) public returns(bool success){
  says: transfer is public and moves the caller's own token balance to any address
  for:
  - action
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  is: '6724998000000001'
  says: the contract holds 0.006724998 ETH at the block
  for:
  - evidence-1
  - evidence-2
  - what
  - whose
- id: owner-operator
  call: '0x934322dd4007a97ef3a087cece957b9c1f7264e8'
  fn: getGenealogy(address,address)(uint256)
  args:
  - '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  - '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  is: '2'
  says: the owner holds permission 2 over this contract at the block
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner
  storage: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  slot: '0x1'
  is: '0x000000000000000000000000af3b01c073ae0e3cbc40d8f984b067deb0047a87'
  says: storage slot 1 holds the owner 0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87
  for:
  - admin
- id: reconfig
  source: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  file: Symma.sol
  lines:
  - 324
  - 327
  has: function changeManagement(address _address) public onlyOwner returns(bool success){
  says: the owner alone can replace the Management contract
  for:
  - admin
- id: transfer-call
  call: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x5d40f6c740e1eebe1814772b81af66d6acb8c2a6'
  - 100
  from: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  is: true
  says: the owner, a holder, moves 100 symma of its balance to another address with no signature
  for:
  - action
  - what
- id: fresh-withdraw
  call: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  fn: withdraw(address,address,uint256,uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5d40f6c740e1eebe1814772b81af66d6acb8c2a6'
  - '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  - 100
  - 0
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 28
  - '0xae41768681cd315f2ff5b6a974f51bc0ddd40d5a7a14d3e86cb18431dd15f0bd'
  - '0x34f6121c347206516ad09e4860707a661db6d976c495d18d69346ae49e4c9779'
  from: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  override:
    '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366':
      stateDiff:
        '0x440f07913f76dcb655fc8922c18bf61f0f9ba0783da379fae4c89f8a8fd11987': '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
  is: true
  says: with a balance at a fresh address, the operator's withdraw with its own signature pays it
  for:
  - what
- id: owner-raw
  storage: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  slot: '0xd29c083f63a4a87c80de108ad22ed0e0a103ff41fee6d8ef7bdfdc7c012c6a9e'
  is: '0x0000000000000000000000000000000000000000000000000017e4599ce7bc01'
  says: symmaToken[owner] is 6724998000000001 wei, equal to the whole ETH balance
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  fn: totalSupply()(uint256)
  args: []
  is: '649'
  says: total supply is 649 symma, less than the owner's 672 symma balance
  for:
  - notes
- id: balance-owner
  call: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  is: '672'
  says: the owner's credited balance is 672 symma
  for:
  - notes
- id: owner-director
  call: '0x934322dd4007a97ef3a087cece957b9c1f7264e8'
  fn: seeDirector(address)(bool)
  args:
  - '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  is: true
  says: the owner is a director of Management
  for:
  - justification
  - what
  - whose
- id: total-directors
  call: '0x934322dd4007a97ef3a087cece957b9c1f7264e8'
  fn: getTotalDirectors()(uint256)
  args: []
  is: '1'
  says: Management has one director, the owner
  for:
  - justification
  - what
  - whose
- id: father-owner
  call: '0x934322dd4007a97ef3a087cece957b9c1f7264e8'
  fn: getGenealogyComplete(address)(address,address)
  args:
  - '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  is:
  - '0x934322dd4007a97ef3a087cece957b9c1f7264e8'
  - '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  says: Symma's father in Management is the owner 0xaf3b...
  for:
  - what
- id: owner-code
  code: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  is: empty
  says: the owner is an EOA with no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  is: '41'
  says: the owner's account has sent 41 transactions, so its key is live
  for:
  - notes
- id: deposit1-tx
  tx: '0x5801fbb090249231a75d4d14a44c263a960b35f8512202338be81d1bedca9251'
  to: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  ok: true
  says: the owner sent the first deposit transaction naming itself as depositor
  for:
  - evidence-2
  - justification
  - whose
- id: deposit2-tx
  tx: '0x0fb8eb3e80f97fae03851b1bb2813e35bc5c7db59d89b2196196c99b100dcacb'
  to: '0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366'
  ok: true
  says: the owner sent the second deposit transaction naming itself as depositor
  for:
  - evidence-2
  - justification
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for real code unless its own code vouches, and still recovers an EIP-7702
    delegation
  for:
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45e8e03d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the whole 0.006724998 ETH is credited to the owner/operator 0xaf3b... (symmaToken[owner]
    = 6724998000000001 = ETH balance; totalSupply 649 symma; both deposits by the owner to itself); whose should
    be operator, not users, and what-1 should not say ''user deposits''.; unfixed: no-vouch is wrong; the only operator
    is the owner 0xaf3b..., who is also the only depositor and holder, so its own account code can vouch in its
    own withdraw call and the amended text covers the contract; drop unfixed  (the card was edited after this answer)'
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Symma 0x45e8e03d (verified, not a proxy): withdraw is onlyOperator and requires ecrecover ==
    the named depositor before paying them in ETH. The refuter showed the only depositor and signer is the owner
    0xaf3b01c0..., who is also the sole operator (permission 2) and sole director: symmaToken[owner] equals the
    whole ETH balance (6,724,998,000,000,001 wei) and both deposits were sent by the owner naming itself. Corrected
    per the refuter: whose changed from users to operator; unfixed no-vouch dropped because the owner-operator can
    send withdraw itself and its own account code can vouch, so the amended EIP-8151 covers the contract (no unfixed);
    title, What happens, justification, action, mechanism and ruled-out rewritten, and checks added for the owner''s
    balance, the deposits, the sole directorship and the EIP. Kept PQ-16 INFORMATIONAL, impact liveness: the owner
    can withdraw and transfer is public. Refuter objections resolved; no second refuter.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner is sole operator and holds the whole ETH credit; it can send withdraw itself and its account code can vouch, so the amended text covers it and no unfixed applies."
  claims: "b5dfb0847823ee6751f89cf9f30a63d8b013c0ee8f07d53e53159f3974cacfd4"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner is sole operator and holds the whole ETH credit; it can send withdraw itself and its account code can vouch, so the amended text covers it and no unfixed applies."
  claims: "b5dfb0847823ee6751f89cf9f30a63d8b013c0ee8f07d53e53159f3974cacfd4"
related: []
---

## What happens

Symma holds 0.006724998 ETH, all credited to the owner. The owner is sole operator and director; withdraw needs the depositor's ecrecover signature and an operator. The owner can send withdraw itself and its code can vouch; another depositor with real code could move its balance to a fresh address.

## Evidence

- [withdraw](https://etherscan.io/address/0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366#code) requires the named depositor's ecrecover signature and pays them; the owner holds permission 2 and is the only holder.
- The [contract](https://etherscan.io/address/0x45e8e03dfe38ac4f73a6d0bc2a97b52f4636d366) holds 0.006724998 ETH, all credited to the owner in symmaToken; both deposits were sent by the owner.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for real code unless its account code vouches; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

withdraw (Symma.sol lines 149-169) is onlyOperator: the modifier (lines 85-88) requires management.getGenealogy(address(this), msg.sender) == 2. It requires verifyAssignature(_address, _hash, _v, _r, _s) (lines 254-257: ecrecover(_hash, _v, _r, _s) == _address) and symmaToken[_address] >= toEther(_symmaValue), subtracts the value from symmaToken[_address] and pays _userValue to _address with a 2,300-gas transfer (line 164). There is no ERC-1271 call. At the block the owner 0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87 is the sole director and holds permission 2 over this contract; its symmaToken balance is 6,724,998,000,000,001 wei, equal to the contract's whole ETH balance, and both deposit transactions were sent by the owner naming itself. The owner is therefore both the sole depositor/signer and the operator: it can send withdraw itself, its account code runs first and can vouch, so the amended EIP-8151 covers this contract (no unfixed). transfer (lines 191-202) is public and moves msg.sender's balance to any address without a signature; a fresh address with a balance and a valid signature withdraws (simulated with a state override), so impact is liveness.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a depositor with real code: verifyAssignature is a plain ecrecover comparison (lines 254-257), and the final ERC-1271 selector is absent from the source.
- Ruled out: A direct withdrawal by a non-operator depositor: the only function that sends ETH is withdraw (line 164), gated by onlyOperator; a call from a non-operator reverts 'Sender must be a child'.
- Ruled out: The only depositor and operator being different parties: the owner's symmaToken balance equals the whole ETH balance, both deposits were sent by the owner naming itself, and the owner is the sole director and holds permission 2.
- Ruled out: The amended text not covering the contract: the sole depositor and signer is also the sole operator, so it can send withdraw itself and its own account code can vouch; no unfixed.
- Ruled out: A second exit that makes nothing lock: transfer is public and moves the holder's balance with no signature, and a fresh address can sign withdraw, so the impact is liveness, not funds-locked.
- Ruled out: The path closed: Management.legislationValid is true, the owner is an operator (getGenealogy returns 2), and the contract holds 0.006724998 ETH.
- Ruled out: A fixed gas amount: verifyAssignature calls the ecrecover builtin, not a low-level call with a fixed gas cap, so this is not a fixed-gas finding.
- Ruled out: The 2,300-gas transfer to the depositor: a second lock for a migrated account with receive code; not rated here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
