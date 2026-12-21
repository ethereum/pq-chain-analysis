---
id: privatixservicecontract-0619ed11-signature-rechecked
format: 2
title: Channel agents lose earned balances if the client's account takes real code
status: confirmed
severity: CRITICAL
justification: 'No update path: a client that takes real code closes on a low balance, and the proof its agent holds
  fails.'
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  name: PrivatixServiceContract
  code: verified
  code_url: https://etherscan.io/address/0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Warn agents to close open channels with each client's latest balance proof before clients take real code;
  deploy a new contract.
evidence_level: source
checks:
- id: ecverify
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: ECVerify.sol
  lines:
  - 30
  - 33
  has: signature_address = ecrecover(hash, v, r, s); // ecrecover returns zero on error require(signature_address
    != address(0x0));
  says: ECVerify recovers a signer with ecrecover only and reverts when it returns no address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: extract
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  line: 499
  has: address signer = ECVerify.ecverify(message_hash, _msg_sig);
  says: extractSignature returns the address ecverify recovers from the signed message
  for:
  - evidence-1
  - what
- id: coop
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  lines:
  - 272
  - 279
  has: address sender = extractSignature(_agent_address, _open_block_number, _offering_hash, _balance, _balance_msg_sig,
    true); // Derive Agent address from closing signature address receiver = extractSignature(sender, _open_block_number,
    _offering_hash, _balance, _closing_sig, false); require(receiver == _agent_address); // tests S6, I1a-I1f //
    Both signatures have been verified and the channel can be settled. settleChannel(sender, receiver, _open_block_number,
    _offering_hash, _balance);
  says: cooperativeClose recovers the client from the balance proof, checks the agent's closing signature and settles
  for:
  - action
  - evidence-1
  - justification
  - what
- id: uncoop
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  lines:
  - 297
  - 306
  has: bytes32 key = getKey(msg.sender, _agent_address, _open_block_number, _offering_hash); require(channels[key].open_block_number
    > 0); // test S9 require(closing_requests[key].settle_block_number == 0); // test S10 require(_balance <= channels[key].deposit);
    // test S11 // Mark channel as closed closing_requests[key].settle_block_number = uint32(block.number) + challenge_period;
    require(closing_requests[key].settle_block_number > block.number); closing_requests[key].closing_balance = _balance;
  says: uncooperativeClose, called by the client, opens a close at a balance up to the deposit and waits challenge_period
  for:
  - action
  - evidence-2
  - what
- id: settle
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  lines:
  - 318
  - 329
  has: require(closing_requests[key].settle_block_number > 0); // test S7 // Make sure the challenge_period has
    ended require(block.number > closing_requests[key].settle_block_number); // test S8 uint64 balance = closing_requests[key].closing_balance;
    settleChannel(msg.sender, _agent_address, _open_block_number, _offering_hash, closing_requests[key].closing_balance
    );
  says: settle waits for the challenge period to end and settles the channel on the balance the client chose
  for:
  - evidence-2
  - justification
  - what
- id: settle-pays
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  lines:
  - 644
  - 655
  has: uint64 fee = 0; if(network_fee > 0) { fee = (_balance/100000)*network_fee; // it's safe because network_fee
    can't be more than 10000 internal_balances[network_fee_address] = internal_balances[network_fee_address].add(fee);
    _balance -= fee; } internal_balances[_agent_address] = internal_balances[_agent_address].add(_balance); // Send
    deposit - balance back to Client internal_balances[_client_address] = internal_balances[_client_address].add(channel.deposit
    - _balance - fee); // I4 test
  says: settleChannel credits the agent the signed balance less the network fee and the client the rest
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: balances
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  lines:
  - 188
  - 189
  has: internal_balances[msg.sender] = internal_balances[msg.sender].sub(_value); // test S21 require(token.transfer(msg.sender,
    _value));
  says: a user withdraws its own internal balance from the contract
  for:
  - whose
- id: challenge-period
  call: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  fn: challenge_period()(uint32)
  is: '5000'
  says: the challenge period is 5,000 blocks
  for:
  - evidence-2
  - what
- id: token
  call: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  fn: token()(address)
  is: '0x3adfc4999f77d04c8341bac5f3a76f58dff5b37a'
  says: the contract's token is the PRIX token at 0x3ADfc4999F77D04c8341BAC5F3A76f58DfF5B37A
  for:
  - evidence-3
- id: held
  call: '0x3adfc4999f77d04c8341bac5f3a76f58dff5b37a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  is: '397703572367'
  says: the contract holds 3,977.04 PRIX
  for:
  - evidence-3
  - whose
- id: no-owner
  selector: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  fn: owner()
  absent: true
  says: the contract has no owner function
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgrade function
  for:
  - action
  - evidence-3
  - justification
- id: set-fee
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  lines:
  - 208
  - 211
  has: require(msg.sender == network_fee_address); require(_network_fee <= 10000); // test S23 network_fee = _network_fee;
  says: setNetworkFee requires the fee address and only changes the fee
  for:
  - justification
- id: set-fee-addr
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  lines:
  - 201
  - 203
  has: function setNetworkFeeAddress(address _network_fee_address) external { // test S24 require(msg.sender ==
    network_fee_address); network_fee_address = _network_fee_address;
  says: setNetworkFeeAddress requires the fee address and only changes that address
  for:
  - justification
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own account make its signature count, and a warm signer only
    lowers the price
  for:
  - what
- id: network-fee
  call: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  fn: network_fee()(uint32)
  is: '10000'
  says: the network fee is 10,000 of 100,000, so settle takes a fee from the balance
  for:
  - evidence-2
- id: open-offering
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  lines:
  - 385
  - 392
  has: function registerServiceOffering ( bytes32 _offering_hash, uint64 _min_deposit, uint16 _max_supply, uint8
    _source_type, string calldata _source) external {
  says: registerServiceOffering is external and lets an agent register an offering
  for:
  - notes
- id: open-channel
  source: '0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d'
  file: PrivatixServiceContract.sol
  lines:
  - 219
  - 227
  has: function createChannel(address _agent_address, bytes32 _offering_hash, uint64 _deposit) external {
  says: createChannel is external and opens a channel from the sender's internal balance
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0619ed11, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: kept: PrivatixServiceContract (verified source, no proxy or upgrade): cooperativeClose re-checks
    the client''s off-chain balance proof that the agent holds and has served against, recovering the client with
    ecrecover, then settles; uncooperativeClose lets the client set a lower closing balance and settle after a 5,000-block
    window. A client whose account takes real code makes the agent''s proof fail under EIP-8151, so the client settles
    low and the agent loses its earned payment; no update path (no DELEGATECALL, no owner or upgrade; the two setters
    change only the fee and its address). CRITICAL PQ-15, funds-loss, users'' funds (the contract holds 3,977.04
    PRIX of the channel token). Fix: agents close open channels with each client''s latest signed proof before clients
    take real code, or deploy a new contract. Refuter agreed; confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cooperativeClose re-checks the client's off-chain balance proof via ecrecover (ECVerify.sol:30-33) while uncooperativeClose/settle let the client settle lower after 5,000 blocks; no owner, upgrade or ERC-1271 path, and the client gains from the failure, so PQ-15 unfixed holds."
  claims: "c3621d187504b298fba1fbb3dd5af79370416a580a2461f7346c1b93f795662b"
related: []
---

## What happens

A client signs a balance proof its agent serves against; a cooperative close recovers the client from it. The client can instead open an uncooperative close at a lower balance and settle after 5,000 blocks. If the client's account takes real code, the proof fails and the agent loses the payment.

## Evidence

- [cooperativeClose](https://etherscan.io/address/0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d#code) recovers the client's balance proof with ecrecover, checks the agent's closing signature and settles.
- [uncooperativeClose](https://etherscan.io/address/0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d#code) lets the client set the closing balance; settle pays the agent that balance less the fee.
- [The contract](https://etherscan.io/address/0x0619ed1187ecad8d089269ce6c21ef12c8c0b72d) holds 3,977.04 PRIX, the token its channels use, and has no owner or upgrade.

## Reviewer notes

### Mechanism

PrivatixServiceContract is a token channel contract. cooperativeClose (lines 262-281) recovers the client from the client's off-chain balance proof through extractSignature (lines 473-501) and ECVerify.ecverify (ECVerify.sol lines 5-36), which ends in ecrecover (line 30) and requires a non-zero result (line 33); it recovers the agent from its closing signature, requires receiver == _agent_address (line 276) and calls settleChannel (lines 623-656), which requires the channel keyed by the recovered client to exist (line 634) and credits the agent the signed balance less the network fee and returns the rest of the deposit to the client. The client can instead call uncooperativeClose (lines 290-309) with any _balance up to the deposit, then settle (lines 318-334) after challenge_period blocks (5,000), and settleChannel credits the agent that lower balance. The agent's only answer is cooperativeClose, which needs the client's balance proof to recover. Under EIP-8151 ecrecover returns nothing when the client's account has real code, ECVerify reverts, and the client settles on the lower balance. An EIP-7702 delegation still recovers. The amended EIP-8151 lets only the signer's own account make its signature count, by vouching for it in that transaction; here the client is the signer and gains when the check fails. No update path: no owner or upgrade selector; the two setters (lines 201-212) require the fee address and change only the fee and its address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: the runtime code has no DELEGATECALL and no owner or upgrade selector; setNetworkFee and setNetworkFeeAddress (lines 201-212) require the fee address and change only the fee and its address.
- Ruled out: The client taking back the deposit without migrating: uncooperativeClose opens a 5,000-block window in which cooperativeClose settles at the client's signed balance while that signature still recovers.
- Ruled out: A signature checked in the same call that uses it: the client signs the balance proof off chain, the agent serves against it, and cooperativeClose checks it later when the agent submits it.
- Ruled out: An EIP-7702 delegation: it still recovers under EIP-8151, so only real code at the client stops the proof.
- Ruled out: A fixed gas amount: ECVerify calls ecrecover directly (ECVerify.sol line 30) and forwards all gas; no constant gas is given.
- Ruled out: ERC-1271: extractSignature calls ECVerify.ecverify only (line 499) and the source has no isValidSignature call.
- Ruled out: Dormancy or a closed path: the contract holds 3,977.04 PRIX at the block, and registerServiceOffering and createChannel are external functions (lines 385-412, 219-227), so offerings and channels can be opened.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
