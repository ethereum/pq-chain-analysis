---
id: averageapepunks-8b9c3f7e-fixed-signer
format: 2
title: Voucher minting stops if the minter account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the voucher mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  name: averageApePunks
  code: verified
  code_url: https://etherscan.io/address/0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Keep the minter''s account free of real code while vouchers are open; no account can add another minter.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  lines:
  - 2070
  - 2073
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  line: 1891
  has: require(hasRole(MINTER_ROLE, signer), "Signature invalid or unauthorized");
  says: redeem requires the recovered signer to hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: role2
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  line: 1930
  has: require(hasRole(MINTER_ROLE, signer), "Signature invalid or unauthorized");
  says: redeemBatch requires the recovered signer to hold the minter role
  for:
  - evidence-1
- id: minter
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x5f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  is: true
  says: 0x5f1fcbb3…6eda holds the minter role at the block
  for:
  - what
- id: mcode
  code: '0x5f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  is: empty
  says: the minter account has no code at the block
  for:
  - what
- id: minted
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: voucherRedemptions()(uint256)
  is: 0
  says: no voucher redemptions are counted, so the lowest price tier applies
  for:
  - what
- id: free101
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: exists(uint256)(bool)
  args:
  - 101
  is: false
  says: token id 101 is not minted
  for:
  - notes
- id: free1000
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: exists(uint256)(bool)
  args:
  - 1000
  is: false
  says: token id 1000 is not minted
  for:
  - notes
- id: cap
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  lines:
  - 2003
  - 2007
  has: if(ids[i] > 1000){revert("1000 tokens max supply.");}
  says: token ids above 1000 cannot be minted
  for:
  - notes
- id: ctor
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  lines:
  - 1843
  - 1850
  has: _setupRole(MINTER_ROLE, payable(msg.sender)); batchMint(msg.sender,101,0);
  says: the constructor grants the minter role to its sender and no other role
  for:
  - evidence-2
- id: noadmin
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin is role 0x00
  for:
  - evidence-2
  - justification
  - what
- id: nominadm
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  is: false
  says: the minter account does not hold the admin role 0x00
  for:
  - notes
- id: grant
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: grantRole(bytes32,address)()
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x5f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: the minter's attempt to grant the minter role reverts
  for:
  - evidence-2
  - what
- id: grant2
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: grantRole(bytes32,address)()
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: is missing role
  says: a grant of the minter role from another account reverts too
  for:
  - notes
- id: withdraw
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  lines:
  - 2018
  - 2028
  has: receiver.transfer(amount);
  says: withdraw pays a minter's balance by a transfer to the caller
  for:
  - notes
- id: pending
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: availableToWithdraw()(uint256)
  from: '0x5f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  is: 0
  says: the minter has no balance to withdraw at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: no1271
  selector: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 call
  for:
  - notes
- id: allgas
  bytecode: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  has: 6020604051602081039080840390855afa
  says: the recovery's staticcall forwards all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: count1
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  line: 1918
  has: voucherRedemptions += 1;
  says: each redeem adds one to voucherRedemptions
  for:
  - what
- id: countb
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  line: 1987
  has: voucherRedemptions += _amount;
  says: each batch mint adds its amount to voucherRedemptions
  for:
  - what
- id: price
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  line: 1894
  has: require(msg.value >= voucher.minPrice, "Insufficient funds to redeem");
  says: redeem requires payment of at least the voucher's minimum price
  for:
  - notes
- id: fields
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  line: 2039
  has: keccak256("NFTVoucher(uint256 tokenId,uint256 minPrice,string uri)"),
  says: the signed voucher holds token id, minimum price and uri, with no expiry or nonce
  for:
  - notes
- id: minter-granted
  logs: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x0000000000000000000000005f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  - '0x0000000000000000000000005f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  from: 15402181
  to: 15402181
  count: 1
  says: at creation 0x5f1f…6eda was granted MINTER_ROLE, sent by itself
  for:
  - evidence-2
  - what
- id: no-admin-granted
  logs: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 15402181
  to: 15402181
  count: 0
  says: the creation granted role 0x00 to nobody
  for:
  - evidence-2
  - justification
  - what
- id: admin-of-admin
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: role 0x00 is administered by itself
  for:
  - justification
  - what
- id: grant-admin-reverts
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: grantRole(bytes32,address)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  from: '0x5f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  reverts_with: is missing role
  says: the minter cannot grant itself role 0x00
  for:
  - justification
  - what
- id: grant-src
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  lines:
  - 390
  - 391
  has: onlyRole(getRoleAdmin(role))
  says: grantRole requires the role's admin role
  for:
  - justification
  - what
- id: setup-src
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  line: 1846
  has: _setupRole(MINTER_ROLE, payable(msg.sender));
  says: the constructor's only role grant is MINTER_ROLE to its sender
  for:
  - evidence-2
  - justification
  - what
- id: withdraw-role
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  line: 2019
  has: require(hasRole(MINTER_ROLE, msg.sender), "Only authorized minters can withdraw");
  says: only a minter can withdraw
  for:
  - action
- id: withdraw-transfer
  source: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  file: averageApePunks.sol
  line: 2027
  has: receiver.transfer(amount);
  says: withdraw pays by a 2,300-gas transfer
  for:
  - action
- id: withdraw-other-reverts
  call: '0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11'
  fn: withdraw()()
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Only authorized minters can withdraw
  says: a non-minter cannot withdraw
  for:
  - action
- id: nonce
  nonce: '0x5f1fcbb3df102e8bfd295d605414f627f1dc6eda'
  is: 22
  says: the minter key has sent 22 transactions
  for:
  - notes
- id: "who-sends"
  source: "0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11"
  file: "averageApePunks.sol"
  line: 1886
  has: "function redeem(address redeemer, NFTVoucher calldata voucher) public payable returns (uint256) {"
  says: "redeem is public: the buyer sends it with the voucher"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8b9c3f7e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: withdraw (line 2027, receiver.transfer) is the minter''s only ETH exit and a 2,300-gas
    transfer, so impact must be funds-locked, not liveness; justification and what-3: they show only that the minter
    lacks role 0x00; the card should say no account holds it or can get it (the deployer is the minter, no grant
    of 0x00 at creation, no grant path in the source) and carry those checks (the card was edited after this answer)'
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer, PQ-17 INFORMATIONAL: the minter role cannot be granted to a new key, since
    no account holds or can get its admin role. Refuter''s objections applied: funds-locked (the minter''s only
    ETH exit is a 2,300-gas transfer), and the admin-role claim is backed by creation-block logs and a reverting
    grant.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem/redeemBatch require hasRole(MINTER_ROLE, ECDSA signer) (lines 1891, 1930); path live (voucherRedemptions 0, ids free, minter codeless); grantRole attempts revert and nobody holds 0x00"
  claims: "9869887f73f626d2b4d36b092284b68855165de0102653c4cad192888bf75039"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the ETH at stake is the minter's own: only the minter sends withdraw and it pays the caller (withdraw-role, withdraw-transfer), which does not lock under the owner's #3455 ruling; buyers who submit vouchers lose nothing if one fails (price)."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the voucher mint; no account can grant the minter role; the minter withdraws itself, so liveness; they cannot make the key vouch"
  claims: "7b69f93c24e7599dcd45219e48c3a824cfa951d47562d51c33e8e6ba89e29c4d"
related: []
---

## What happens

Redeem mints only on a voucher whose ECDSA signer holds the minter role, as one account does; no account can get the role that adds minters. If the minter's account takes real code, buyers lose the mint and cannot make it vouch. The path is live: no voucher is redeemed yet.

## Evidence

- [redeem and redeemBatch](https://etherscan.io/address/0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11#code) recover the voucher's signer with ECDSA and require it to hold the minter role.
- [The constructor](https://etherscan.io/address/0x8b9c3f7e9cd022d90ce80070355ce17c460e3c11#code) grants only the minter role; adding a minter needs the admin role, which the minter lacks.

## Reviewer notes

### Mechanism

redeem and redeemBatch (lines 1886-1969) hash the voucher with EIP-712, recover its signer with OpenZeppelin ECDSA.recover (lines 2070-2078) and require hasRole(MINTER_ROLE, signer). The signed voucher holds token id, minimum price and uri, with no expiry or nonce, so a voucher signed earlier mints while its token id is free. Other guards on the path: msg.value at least the voucher's minimum price; a token id that exists or is above 1000 reverts. voucherRedemptions, which both redeem paths increase, is 0 at the block. The constructor grants MINTER_ROLE to its sender; the admin of MINTER_ROLE is role 0x00, which the minter does not hold, and role 0x00 is its own admin, the creation block emitted no grant of it, and grantRole from the minter (of either role) or another account reverts. withdraw pays a minter's balance by a 2,300-gas transfer to msg.sender: the minter sends it itself, so its account is warm and nothing locks by itself; the minter's balance and the contract's ETH are 0 at the block. Amended text: buyers send the key's signature and lose the voucher mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a minter with code: isValidSignature is absent and the recovery is ECDSA.recover only.
- Ruled out: a gas amount fixed in the code: the recovery's staticcall forwards all remaining gas.
- Ruled out: a closed path: voucherRedemptions is 0, token ids 101 and 1000 are free, and the minter account holds no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/ under the owner's 2,300-gas ruling (#3455): the holder sends its own exit.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
