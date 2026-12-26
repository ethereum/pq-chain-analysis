---
id: beeptoken-992e3ce2-signed-shortcut-lost
format: 2
title: BPN holders whose accounts take real code lose signed transfers and approvals
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a holder with real code; the delegate sends and is paid the signed fee, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  name: BeepToken
  code: verified
  code_url: https://etherscan.io/address/0x992e3ce20febb7fade6fbe32ae1d4b146f471c47#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f2c95fbd04bb158c9e4102394b0f2420bfcd219'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use direct transfer and approve, not signed calls, before their accounts move to real code.
evidence_level: source
checks:
- id: recover
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 794
  - 822
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover alone
  for:
  - evidence-1
  - justification
  - what
- id: holder
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 583
  - 592
  has: balances[from] = balances[from].sub(_value).sub(_fee);
  says: the recovered address must be nonzero; it is the holder whose tokens pay the value, and the fee to the sender
  for:
  - evidence-1
  - what
  - whose
- id: approve-holder
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 622
  - 631
  has: allowed[from][_spender] =_value;
  says: approvePreSigned takes the recovered address as the holder, sets its allowance and pays the sender's fee
    from its balance
  for:
  - evidence-1
  - what
- id: nonzero
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  line: 584
  has: require(from != address(0));
  says: transferPreSigned reverts when no address is recovered
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 850
  - 853
  has: require(hasRole(msg.sender, ROLE_ADMIN) || hasRole(msg.sender, ROLE_DELEGATE));
  says: the caller must hold the admin or the delegate role
  for:
  - evidence-2
  - what
- id: gate-transfer
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 945
  - 949
  has: onlyAdminOrDelegates public returns (bool)
  says: transferPreSigned, the one users reach, carries the admin-or-delegate check
  for:
  - evidence-2
  - what
- id: gate-approve
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 951
  - 955
  has: onlyAdminOrDelegates public returns (bool)
  says: approvePreSigned carries the admin-or-delegate check
  for:
  - evidence-2
  - what
- id: gate-more
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 957
  - 967
  has: onlyAdminOrDelegates public returns (bool)
  says: increaseApprovalPreSigned and decreaseApprovalPreSigned carry the same check
  for:
  - notes
- id: transfer
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 927
  - 930
  has: return super.transfer(_to, _value);
  says: transfer needs no signature; it refuses a blacklisted caller
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-caller
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 342
  - 350
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer moves the caller's own tokens
  for:
  - action
  - evidence-3
  - what
- id: approve
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 426
  - 430
  has: allowed[msg.sender][_spender] = _value;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: add-delegate
  source: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  file: BeepToken.sol
  lines:
  - 877
  - 879
  has: function addDelegate(address _addr) onlyAdmin public
  says: an admin can add a delegate by a direct call
  for:
  - notes
- id: admin
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: hasRole(address,string)(bool)
  args:
  - '0x5b726c3970381f99a39c5124222840e0a792eb06'
  - admin
  is: 'true'
  says: this account holds the admin role at the block
  for:
  - what
- id: admin-plain
  code: '0x5b726c3970381f99a39c5124222840e0a792eb06'
  is: empty
  says: that admin is an account without code, which can send calls
  for:
  - what
- id: holder-no-admin
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: hasRole(address,string)(bool)
  args:
  - '0xd279f949742b023206e67f45892ab2c7d9742fa4'
  - admin
  is: 'false'
  says: a token holder that is not an admin
  for:
  - what
- id: holder-no-delegate
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: hasRole(address,string)(bool)
  args:
  - '0xd279f949742b023206e67f45892ab2c7d9742fa4'
  - delegate
  is: 'false'
  says: the same holder is not a delegate
  for:
  - what
- id: holder-balance
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd279f949742b023206e67f45892ab2c7d9742fa4'
  is: '155'
  says: that holder has 155 BPN at the block
  for:
  - whose
- id: live-transfer
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0x271510423959d96e20c16020ebf2ea25c090849641e0d74b8c08bb1e9b229c1112d57f2ca4aba8907c2c170de98d87a71bfe6383e525408717038c1fc37c33611b'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 0
  - 0
  - 1
  from: '0x5b726c3970381f99a39c5124222840e0a792eb06'
  is: 'true'
  says: a zero-value transfer signed by a test key passes when the admin sends it
  for:
  - what
- id: live-approve
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: approvePreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0x307848226c5726b894b296e5b6f07e36e36dac5ba16ec8acebbfcaf3b7a35a9e784521fdda98c34202360e2e3a7f2625a6dda173af8c60dfe3573d0601b9bd651c'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 0
  - 0
  - 1
  from: '0x5b726c3970381f99a39c5124222840e0a792eb06'
  is: 'true'
  says: a zero-value approval signed by a test key passes when the admin sends it
  for:
  - what
- id: signer-refused
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0x271510423959d96e20c16020ebf2ea25c090849641e0d74b8c08bb1e9b229c1112d57f2ca4aba8907c2c170de98d87a71bfe6383e525408717038c1fc37c33611b'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 0
  - 0
  - 1
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts: true
  says: the same signed transfer reverts when its own signer sends it
  for:
  - evidence-2
  - what
- id: signer-refused-approve
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: approvePreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0x307848226c5726b894b296e5b6f07e36e36dac5ba16ec8acebbfcaf3b7a35a9e784521fdda98c34202360e2e3a7f2625a6dda173af8c60dfe3573d0601b9bd651c'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 0
  - 0
  - 1
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts: true
  says: the same signed approval reverts when its own signer sends it
  for:
  - evidence-2
  - what
- id: empty
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - 0x
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 0
  - 0
  - 1
  from: '0x5b726c3970381f99a39c5124222840e0a792eb06'
  reverts: true
  says: a signature that recovers no address reverts, also from the admin
  for:
  - evidence-1
  - what
- id: direct
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 1
  from: '0xd279f949742b023206e67f45892ab2c7d9742fa4'
  is: 'true'
  says: the holder's direct transfer of 1 BPN passes at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-approve
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 1
  from: '0xd279f949742b023206e67f45892ab2c7d9742fa4'
  is: 'true'
  says: the holder's direct approval passes at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: totalSupply()(uint256)
  args: []
  is: '17500000000'
  says: 17,500,000,000 BPN exist
  for:
  - notes
- id: no-1271
  selector: '0x992e3ce20febb7fade6fbe32ae1d4b146f471c47'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code does not hold the ERC-1271 selector
  for:
  - notes
- id: "pays"
  source: "0x992e3ce20febb7fade6fbe32ae1d4b146f471c47"
  file: "BeepToken.sol"
  line: 592
  has: "balances[msg.sender] = balances[msg.sender].add(_fee);"
  says: "the signed fee goes to the sender"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-992e3ce2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BeepToken: holders sign transfers and approvals, only an admin or a delegate sends them, and the
    direct calls do the same: PQ-19, INFORMATIONAL, liveness, no-vouch for holders without a role. The path is open.
    The refuter agreed; nothing changed.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. BeepToken: holders sign transfers and approvals, only an admin or a delegate sends them, and the direct calls do the same: PQ-19, INFORMATIONAL, livene"
  claims: "0db4d1a9e5123b25851ce11cd186d21240a3f89a1284d87c66b8311e143d5450"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the delegate sends the call and is paid the signed fee, so it calls the holder's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The delegate sends the call and is paid the signed fee, so by the sender ruling it can call the holder's wallet first: covered."
  claims: "63366c747f02e08d77aa305dc31ea66971e78b67dcc65334029b4bc3401ccc4b"
related: []
---

## What happens

Beepnow admins or delegates can submit transfers and approvals that holders sign, and the code pays the sender the fee the holder signs. The sender loses that fee if the signature fails, so it can call the holder's wallet first, which vouches. Holders can also act directly.

## Evidence

- [transferPreSigned and approvePreSigned](https://etherscan.io/address/0x992e3ce20febb7fade6fbe32ae1d4b146f471c47#code) take the recovered address as the holder and refuse an empty recovery.
- [Both functions](https://etherscan.io/address/0x992e3ce20febb7fade6fbe32ae1d4b146f471c47#code) accept calls from admins and delegates only; a signed call sent by a signer without either role reverts.
- [transfer and approve](https://etherscan.io/address/0x992e3ce20febb7fade6fbe32ae1d4b146f471c47#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

This card is about transferPreSigned, approvePreSigned, increaseApprovalPreSigned and decreaseApprovalPreSigned. The versions users reach (945-967) require the sender to be an admin or a delegate (850-853), then run the ERC865 versions (569-724): these recover the signer with ecrecover (794-822), refuse the zero address, take the recovered address as the holder, require its next nonce, and pay a fee in BPN from the holder to the sender. With real code at the signer the recovery is empty and the call reverts; an EIP-7702 delegation still recovers. The signer loses the relayed call. The delegate sends the call and is paid the signed fee, so it loses by a failure and can call the holder's wallet first, whose code vouches. No signed call was ever sent here (XATU), so no fee was ever waived. The direct transfer (927-930, 342-350), approve (426-430), increaseApproval (452-456) and decreaseApproval (468-477) use the caller and need no signature; the caller then pays gas in ETH instead of a fee in BPN.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed or dormant path: a zero-value transfer and approval signed by a test key pass when a current admin, an account without code, sends them. Use of these four functions by holders was not established.
- Ruled out: the signer sending the call itself: the same two calls revert from the signer. An admin can make an account a delegate by a direct call (877-879), but a holder cannot do that alone.
- Ruled out: an ERC-1271 path: recover only calls ecrecover, and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a lock: a holder's direct transfer and approve pass at the block. The direct transfer refuses a blacklisted caller, whatever its account's code.
- Ruled out: a signature rechecked later: each of the four is checked in the call that uses it.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the gas left.
- Ruled out: no tokens in use: 17,500,000,000 BPN exist and a sampled holder that is neither admin nor delegate has 155.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
