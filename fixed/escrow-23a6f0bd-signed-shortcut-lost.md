---
id: escrow-23a6f0bd-signed-shortcut-lost
format: 2
title: Escrow parties lose signed pay and dispute calls once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed shortcut is lost; each party can still mark payment or open a dispute by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23a6f0bdbd6b5e6dbe5768f3aa68ddc3acf610d8'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0xcc0ab31133b71852278fe08d3c8f2a25633b6b92#code
  proxy_of: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  copies: 2
  family: 4ef80a54b49c8f934cc40997c5f63774
  upgradeable: 'yes'
  admin: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have buyers and sellers call pay or openCase directly, not by signed message, once their accounts take real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  line: 192
  has: return ecrecover(_signHash, v, r, s);
  says: the signer is recovered with ecrecover and nothing else
  for:
  - evidence-1
  - evidence-2
  - what
- id: paysig
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  lines:
  - 2027
  - 2029
  has: address sender = _recoverAddress(_getSignHash(paySignHash(_escrowId)), _signature);
  says: the signed pay recovers the signer and acts for it through _pay
  for:
  - action
  - evidence-1
  - justification
  - what
- id: payrec
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  line: 1976
  has: require(trx.buyer == _sender, "Only the buyer can invoke this function");
  says: _pay acts only for the escrow's buyer
  for:
  - evidence-1
  - justification
  - what
- id: paydirect
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  lines:
  - 1988
  - 1990
  has: _pay(msg.sender, _escrowId);
  says: pay(uint256) does the same act for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ocsig
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  line: 2252
  has: address senderAddress = _recoverAddress(_getSignHash(openCaseSignHash(_escrowId, _motive)), _signature);
  says: the signed openCase recovers the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ocrec
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  lines:
  - 2254
  - 2256
  has: require(trx.buyer == senderAddress || trx.seller == senderAddress, "Only participants can invoke this function");
  says: the signer must be the escrow's buyer or seller, and then the case opens
  for:
  - evidence-2
  - what
- id: ocdirect
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  lines:
  - 2211
  - 2218
  has: require(trx.buyer == msg.sender || trx.seller == msg.sender, "Only participants can invoke this function");
  says: openCase(uint256,uint8) lets the buyer or seller open the case by its own call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: paused
  call: '0x23a6f0bdbd6b5e6dbe5768f3aa68ddc3acf610d8'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  lines:
  - 529
  - 541
  has: function unpause() external onlyOwner whenPaused {
  says: only the owner pauses and unpauses
  for:
  - what
- id: onlyowner
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  line: 86
  has: require(isOwner(), "Only the contract's owner can invoke this function");
  says: owner-only functions require the stored owner as caller
  for:
  - admin
  - upgradeable
  - what
- id: owner
  call: '0x23a6f0bdbd6b5e6dbe5768f3aa68ddc3acf610d8'
  fn: owner()(address)
  is: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
  says: the owner is 0x35f7...8a95
  for:
  - admin
  - upgradeable
  - what
- id: threshold
  call: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for:
  - what
- id: owners
  call: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
  fn: getOwners()(address[])
  is:
  - '0x7b73046e14cc085885455ad0ab7684abef7bfe0d'
  - '0x8558bfe81d00333379af1cd4c07f3dc50081fec4'
  - '0x2f7c59f0001ec828ed2632a55d42fce17869557f'
  says: the Safe has three owners
  for:
  - what
- id: updatecode
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  lines:
  - 1740
  - 1742
  has: function updateCode(address newCode) public onlyOwner {
  says: the owner can replace the code
  for:
  - admin
  - upgradeable
- id: codeslot
  source: '0xcc0ab31133b71852278fe08d3c8f2a25633b6b92'
  file: Escrow.sol
  lines:
  - 153
  - 162
  has: sstore(0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7, newAddress)
  says: updateCode writes the code address the proxy delegates to
  for:
  - upgradeable
- id: trx1
  call: '0x23a6f0bdbd6b5e6dbe5768f3aa68ddc3acf610d8'
  fn: transactions(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,address,address,address,uint8)
  args:
  - '1'
  is:
  - '0'
  - '0x0000000000000000000000000000000000000000'
  - '10000000000000000'
  - '1577316290'
  - '0'
  - '0'
  - '129'
  - '0x2f7c59f0001ec828ed2632a55d42fce17869557f'
  - '0x1cc12c696c36b8c678c0cdd6997fe59546cd40d7'
  - '0x7b73046e14cc085885455ad0ab7684abef7bfe0d'
  - '2'
  says: escrow 1 holds 0.01 ETH for its parties and is PAID
  for:
  - what
  - whose
- id: trx5
  call: '0x23a6f0bdbd6b5e6dbe5768f3aa68ddc3acf610d8'
  fn: transactions(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,address,address,address,uint8)
  args:
  - '5'
  is:
  - '1'
  - '0x744d70fdbe2ba4cf95131626614a1763df805b9e'
  - '707075230000000000000'
  - '1578925640'
  - '0'
  - '0'
  - '600'
  - '0x65f5fd7b355176f048c046491affa84e09ed3eb7'
  - '0x6eab8f9b2724b04aed6e7e68f4c1b6158e47e12d'
  - '0x7b73046e14cc085885455ad0ab7684abef7bfe0d'
  - '2'
  says: escrow 5 holds 707.08 SNT for its parties and is PAID
  for:
  - what
  - whose
- id: case1
  call: '0x23a6f0bdbd6b5e6dbe5768f3aa68ddc3acf610d8'
  fn: arbitrationCases(uint256)(bool,address,address,uint256,uint8,uint8)
  args:
  - '1'
  is:
  - false
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - '0'
  - '0'
  says: escrow 1 has no case, so a party can still open one
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x23a6f0bdbd6b5e6dbe5768f3aa68ddc3acf610d8'
  is: '10100000000000000'
  says: the escrow holds 0.0101 ETH
  for:
  - what
  - whose
- id: snt
  call: '0x744d70fdbe2ba4cf95131626614a1763df805b9e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23a6f0bdbd6b5e6dbe5768f3aa68ddc3acf610d8'
  is: '714145982300000000000'
  says: the escrow holds 714.15 SNT
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-23a6f0bd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Escrow: no stored signer; the only signatures are a buyer''s for pay and a party''s for openCase,
    each with a direct call doing the same act. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL; paused, only
    the owner Safe can unpause. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed pay and openCase recover the buyer or party; pay(uint256) and openCase are direct twins; paused, owner Safe can unpause"
  claims: "e9b0360b0c7ab8cbfb3a55ac51e52c21e7f5416a7b33c7e45b5b6092a5e82a20"
related: []
---

## What happens

Buyers mark escrows paid, and parties open disputes, by a direct call or by an ECDSA signature anyone relays. A party whose account takes real code keeps only the direct call; an EIP-7702 delegation still signs. Its owner, a 2-of-3 Safe, has paused it; two paid escrows still hold its funds.

## Evidence

- [pay](https://etherscan.io/address/0xcc0ab31133b71852278fe08d3c8f2a25633b6b92#code) with a signature recovers the buyer by ECDSA; pay without one takes the buyer's own call.
- [openCase](https://etherscan.io/address/0xcc0ab31133b71852278fe08d3c8f2a25633b6b92#code) with a signature recovers a buyer or seller by ECDSA; openCase without one takes the party's own call.

## Reviewer notes

### Mechanism

The proxy delegates every call to the code address in slot keccak256(PROXIABLE), the verified Escrow 0xcc0a...6b92. _recoverAddress (lines 183-193) calls ecrecover on the eth-signed hash. pay(uint256,bytes) (2027-2030) recovers the signer of paySignHash and passes it to _pay, which requires it to be the escrow's buyer and the escrow FUNDED and unexpired (1971-1981); pay(uint256) (1988-1990) does the same with msg.sender. openCase(uint256,uint8,bytes) (2246-2257) recovers the signer of openCaseSignHash and requires a buyer or seller, then opens the case with msg.sender as opener; openCase(uint256,uint8) (2211-2219) takes the buyer or seller as caller. Neither path is gated by the pause. At the block the contract is paused (pause and unpause are onlyOwner, 529-541), so no new escrow can be created or funded (1789, 1921); the owner is a Safe proxy with threshold 2 of 3 owners. Of ten escrows none is FUNDED, so the signed pay cannot succeed today; escrows 1 (0.01 ETH) and 5 (707.08 SNT) are PAID with no case, so the signed openCase can still succeed for them. The balances, 0.0101 ETH and 714.15 SNT, equal those escrows plus the 1% fee. updateCode (1740-1742, onlyOwner) rewrites the code slot (153-162), so the owner Safe can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old reading of a stored signer key replaced by setFeeDestinationAddress or setRelayer: those set the fee recipient and the relayer contract, which are never compared with a recovered address; the only recoveries in this code are the buyer or seller in pay and openCase.
- Ruled out: an ERC-1271 path for a party with code: pay and openCase compare only the recovered address (2028, 2252-2254).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin with all gas forwarded (line 192).
- Ruled out: the relayer functions (pay_relayed, openCase_relayed, cancel_relayed, createEscrow_relayed) only check msg.sender == relayer; any signature check there is in the relayer contract 0x4bbc...1a4d, not here.
- Ruled out: createAndFund and createEscrow pass a buyer signature to the MetadataStore 0x333f...6622, which recovers it there; both need the contract unpaused (1789, 1921).
- Ruled out: an implementation never used alone: this proxy is initialized, has an owner, ten escrows and holds the funds of two; the implementation 0xcc0a...6b92 is the other address with this code.
- Ruled out: a signed openCase records the relayer (msg.sender), not the signer, as the case's opener, so only the relayer can cancel that case; this does not change who can open one directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
