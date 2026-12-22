---
id: highriselandfund-02101db9-fixed-signer
format: 2
title: Highrise land sale refuses buyers if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is fixed and buyers cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  name: HighriseLandFund
  code: verified
  code_url: https://etherscan.io/address/0x02101db9bd0756124e3348a68eca5b29e0d9302b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, deploy a new sale contract with another key and grant it the
  land minter role.
evidence_level: source
checks:
- id: verify
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: HighriseLandFund.sol
  line: 52
  has: require(_verify(keccak256(data), signature, owner), "Payload verification failed");
  says: a purchase needs a voucher signed by the owner key
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: HighriseLandFund.sol
  line: 97
  has: return data.recover(signature) == account;
  says: the recovered address must equal the owner key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the voucher is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: empty
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: ECDSA.sol
  lines:
  - 170
  - 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, so recover reverts
  for:
  - what
- id: immutable
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: HighriseLandFund.sol
  line: 22
  has: address public immutable owner;
  says: the owner key is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: HighriseLandFund.sol
  line: 34
  has: owner = msg.sender;
  says: the constructor sets the owner key
  for:
  - action
  - justification
  - what
- id: buyer
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: HighriseLandFund.sol
  line: 57
  has: require(msg.sender == approvedOwner, "Sender not approved to buy token");
  says: the buyer named in the voucher must send the purchase
  for:
  - evidence-1
  - justification
  - what
- id: cost
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: HighriseLandFund.sol
  line: 59
  has: require(msg.value == cost, "Amount sent does not match land price");
  says: the buyer pays the price in the voucher
  for:
  - what
  - whose
- id: mint
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: HighriseLandFund.sol
  line: 61
  has: IHighriseLand(landContract).mint(msg.sender, tokenId);
  says: a purchase mints the land token to the buyer
  for:
  - what
- id: enable-src
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: HighriseLandFund.sol
  lines:
  - 65
  - 73
  has: function enable() public onlyOwner {
  says: only the owner can switch the sale on, by a direct call
  for:
  - evidence-2
  - what
- id: withdraw-src
  source: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  file: HighriseLandFund.sol
  lines:
  - 88
  - 90
  has: Address.sendValue(payable(msg.sender), address(this).balance);
  says: the owner takes the sale proceeds out by a direct call, with no signature
  for:
  - whose
- id: owner
  call: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  fn: owner()(address)
  is: '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
  says: the fixed key at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
  is: empty
  says: the key's account has no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
  is: 14
  says: the key's account has sent 14 transactions
  for:
  - notes
- id: state
  call: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  fn: fundState()(uint8)
  is: 1
  says: the sale state is DISABLED at the block
  for:
  - what
- id: fund-off
  call: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  fn: fund(bytes,bytes)()
  args:
  - 0x
  - 0x
  reverts_with: Contract not enabled for funding
  says: a purchase reverts because the sale is switched off
  for:
  - what
- id: enable-owner
  call: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  data: '0xa3907d71'
  from: '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
  is: 0x
  says: enable succeeds when the key's account calls it
  for:
  - evidence-2
  - what
- id: land
  call: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  fn: landContract()(address)
  is: '0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11'
  says: the land contract this sale mints on
  for:
  - evidence-3
  - what
- id: land-name
  call: '0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11'
  fn: name()(string)
  is: Highrise LAND
  says: the land token is named Highrise LAND
  for:
  - what
- id: minter
  call: '0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  is: true
  says: this sale contract still holds the land contract's minter role
  for:
  - action
  - evidence-3
  - what
- id: mint-ok
  call: '0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11'
  fn: mint(address,uint256)()
  args:
  - '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
  - 99999999
  from: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  is: 0x
  says: a mint of an unused land id sent from this contract succeeds at the block
  for:
  - evidence-3
  - what
- id: land-admin
  call: '0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4d38ac1457457ba434d763de0eff8c600fe3b054'
  is: true
  says: the land contract's owner account holds the role that grants the minter role
  for:
  - action
- id: role-admin
  call: '0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role grants the minter role
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: no-upgrade
  selector: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function in the runtime code
  for:
  - action
  - justification
- id: no-transfer
  selector: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function in the runtime code
  for:
  - action
  - justification
- id: no-1271
  bytecode: '0x02101db9bd0756124e3348a68eca5b29e0d9302b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless its own code vouched in that transaction; a
    7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02101db9, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: HighriseLandFund sells land on vouchers of its immutable owner key; the named buyer sends the
    purchase and no function replaces the key, so unfixed third-party (the owner''s ruling of 2026-12-19). PQ-17
    INFORMATIONAL, liveness. Dormant: the sale is off and the owner can switch it on. The refuter agrees; no corrections.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: HighriseLandFund sells land on vouchers of its immutable owner key; the named buyer sends the purchase and no function replaces the key, so unfix"
  claims: "27f35d2dc9d3503df4e20eef5aa9508b36d5424915da080a2a7c82a6da1057a0"
related: []
---

## What happens

This contract sells Highrise land to buyers who bring a voucher signed by one key fixed at deployment. The sale is off now; the key's account can reopen it. If it takes real code, vouchers fail: buyers send the call and cannot make the key vouch. An EIP-7702 delegation still works.

## Evidence

- [The verified source](https://etherscan.io/address/0x02101db9bd0756124e3348a68eca5b29e0d9302b#code) recovers each voucher with ECDSA, compares it with the immutable owner, and requires the named buyer to send the purchase.
- [The signer's account](https://etherscan.io/address/0x7dff0afffcd164f9e2f95973301002d76279d3f7) is the contract's owner; it has no code and can switch the sale on.
- [The land contract](https://etherscan.io/address/0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11) still gives this sale its minter role, so a reopened sale can mint.

## Reviewer notes

### Mechanism

fund (HighriseLandFund.sol 47-63) runs only while fundState is ENABLED. It requires _verify(keccak256(data), signature, owner) (52); _verify (92-98) compares ECDSA.recover with the owner. recover calls ecrecover (ECDSA.sol 169) and an empty answer becomes InvalidSignature (170-172), which reverts. The voucher names token id, expiry, price and buyer; the buyer must be msg.sender (57) and pay the price (59), then the land contract mints to the buyer (61). owner is immutable, set to the deployer (22, 34); there is no setter, proxy or upgrade. Under EIP-8151 an owner account with real code recovers to nothing, so every purchase reverts. Amended text: the buyer sends the call and the owner's code does not run in it, so it cannot vouch, and warming only changes the price (third-party). State: dormant. fundState is 1 (DISABLED), and the owner can call enable (70-73) directly. The land contract still gives this address its minter role and a mint of an unused id simulated from here succeeds. No funds lock: a failed purchase returns the buyer's ETH with the revert, and the owner withdraws proceeds by a direct call (88-90) while the sale is off.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verify only calls ECDSA.recover, and the ERC-1271 selector is absent from the runtime code.
- Ruled out: a replaceable key: owner is immutable; the only state-changing functions are fund, enable, disable and withdraw, and none writes it.
- Ruled out: a path closed for good: the sale is off, but enable called from the owner succeeds, this contract keeps the land minter role, and a mint of an unused land id from here succeeds.
- Ruled out: a purchase without a voucher here: fund is the only function that mints. The land contract's other minters can mint land by their own calls, which a buyer cannot make.
- Ruled out: a voucher someone acted on earlier (a rated finding): the voucher is checked in the same call that takes the payment and mints.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all remaining gas.
- Ruled out: funds locked: withdraw needs no signature, and the contract holds no ETH at the block. Unpriced tokens were not listed, so the card does not say it holds nothing.
- Ruled out: the withdrawal contract that trusts the same key (0x9d24480b601124a23c472d0bac69486a74cb616c) is another address with its own finding.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
