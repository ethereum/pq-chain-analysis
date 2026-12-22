---
id: tiedistributor-6f802f3f-rotate-signer-before-migrating
format: 2
title: Dormant TIE airdrop fails if a later signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A later signer key stops counting at real code; setSigner replaces it. ETH leaves only by a 2,300-gas
  transfer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  name: TieDistributor
  code: verified
  code_url: https://etherscan.io/address/0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3a701a0eb7e4c5e689a76f7596579a86942dd6a1'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Replace a signer with setSigner before its account takes real code; withdraw ETH unless the new code accepts
  a 2,300-gas transfer.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 1588
  - 1593
  has: bytes32 data = keccak256(abi.encodePacked(_msgSender()));
  says: isValidSignature hashes the caller's address and recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  line: 1592
  has: return signer == data.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 1542
  - 1547
  has: token.transfer(_msgSender(), GENERAL);
  says: a valid claim sends GENERAL tokens to the caller
  for:
  - evidence-1
  - what
- id: auth
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  line: 1542
  has: 'require(isValidSignature(signature), "Web3Task: only auth claims");'
  says: claim checks the signature before the balance check at line 1545
  for:
  - evidence-2
  - what
- id: ended
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  line: 1545
  has: 'require(token.balanceOf(address(this)) >= GENERAL, "Web3Task: airdrop has ended");'
  says: a claim needs a balance of at least GENERAL
  for:
  - evidence-2
  - what
- id: zero
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 673
  - 675
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - evidence-2
  - justification
  - what
- id: throw
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 547
  - 548
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 1565
  - 1568
  has: function setSigner(address val) public onlyOwner() {
  says: the owner replaces the signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sweep
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 1574
  - 1576
  has: token.transfer(_msgSender(), token.balanceOf(address(this)));
  says: the owner withdraws the whole token balance
  for:
  - whose
- id: anytoken
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 1595
  - 1598
  has: theToken.transfer(msg.sender, theToken.balanceOf(address(this)));
  says: the owner withdraws any ERC-20 balance
  for:
  - whose
- id: signer
  call: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  fn: signer()(address)
  is: '0xaf01804def25a42a51e76994d42489083b1d40f8'
  says: the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: token
  call: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  fn: token()(address)
  is: '0xaf01804def25a42a51e76994d42489083b1d40f8'
  says: the paid token is the same address as the signer
  for:
  - evidence-2
- id: tokensym
  call: '0xaf01804def25a42a51e76994d42489083b1d40f8'
  fn: symbol()(string)
  is: TIE
  says: the token is TIE
  for:
  - notes
- id: signercode
  code: '0xaf01804def25a42a51e76994d42489083b1d40f8'
  is: contract
  bytes: 5250
  says: the signer address holds 5,250 bytes of real code
  for:
  - evidence-2
  - justification
  - what
- id: tokbal
  call: '0xaf01804def25a42a51e76994d42489083b1d40f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  is: '500000000000000000000000000'
  says: the contract holds 500 million TIE
  for:
  - evidence-2
  - what
  - whose
- id: general
  call: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  fn: GENERAL()(uint256)
  is: '1000000000000000000000000000'
  says: one claim pays 1 billion TIE
  for:
  - evidence-1
  - evidence-2
  - what
- id: enabled
  call: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  fn: isClaimingEnabled()(bool)
  is: 'true'
  says: claiming is enabled
  for:
  - notes
- id: count
  call: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  fn: claimedCount()(uint256)
  is: '0'
  says: claimedCount is zero
  for:
  - notes
- id: owner
  call: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  fn: owner()(address)
  is: '0x3a701a0eb7e4c5e689a76f7596579a86942dd6a1'
  says: the owner
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: ownercode
  code: '0x3a701a0eb7e4c5e689a76f7596579a86942dd6a1'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownernonce
  nonce: '0x3a701a0eb7e4c5e689a76f7596579a86942dd6a1'
  is: 45
  says: the owner has sent 45 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: route
  storage: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: route (slot 8 after owner+flag, token, signer, GENERAL and four mappings) is zero
  for:
  - notes
- id: genslot
  storage: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000033b2e3c9fd0803ce8000000'
  says: slot 3 holds GENERAL (1e27), confirming the storage layout
  for:
  - notes
- id: setgen
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 1583
  - 1585
  has: GENERAL = _newgen;
  says: the owner sets the payout GENERAL
  for:
  - evidence-3
  - what
- id: payable
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 1534
  - 1535
  has: function claim(uint256 nonce, bytes calldata signature, address referrer) payable public {
  says: claim accepts ETH and keeps it
  for:
  - justification
  - whose
- id: bal
  source: '0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102'
  file: TieDistributor.sol
  lines:
  - 1600
  - 1603
  has: to.transfer(address(this).balance);
  says: the owner withdraws ETH with a transfer, which forwards 2,300 gas
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: ownertie
  call: '0xaf01804def25a42a51e76994d42489083b1d40f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a701a0eb7e4c5e689a76f7596579a86942dd6a1'
  is: '94500000000000000000000000000'
  says: the owner holds 94.5 billion TIE
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6f802f3f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TieDistributor 0x6f802f3f: claim() recovers an ECDSA signature over the caller''s address with
    OZ 4.8 recover and compares it with the stored signer, then pays GENERAL (1e27 TIE). At block 26438999 the signer
    is the TIE token contract 0xaf01...40f8 (5,250 bytes of code). The distributor holds 5e26 TIE, half of one claim,
    so claims revert with ''airdrop has ended''. claimedCount is 0. Owner 0x3a70...d6a1 is an EOA holding 9.45e28
    TIE. It can reopen claims with setSigner plus setgeneral or a refill; setSigner alone does not reopen them.
    Dormant. claim is payable and the owner withdraws ETH only via transferBal, a 2,300-gas transfer. No receive
    or fallback; holds 0 ETH. Route is slot 8 = 0. INFORMATIONAL PQ-17 notice, impact funds-locked unless the owner''s
    new code accepts a 2,300-gas transfer. whose: operator. A refuter objected; the author corrected the card, and
    the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks and TieDistributor.sol confirm dormant ECDSA-only claims, owner-controlled reopening and signer rotation, and the 2,300-gas ETH exit; no duplicate is filed."
  claims: "69dab7b5801741df8f225fa87f87913ce86cb0d5c2a7d0f5ed8c51e8362f98a3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer is a storage value the live owner replaces by a direct onlyOwner setSigner that recovers no key (check setter; owner, ownercode, ownernonce), so rotating the key is the fix; the owner also withdraws TIE directly (sweep, anytoken), and its ETH exit transferBal is the owner's own withdrawal, which under the owner's #3455 ruling runs the owner's code first and is not a lock. Read by #3445."
related: []
---

## What happens

This TIE airdrop pays 1 billion TIE to a caller whose address a stored signer signs with ECDSA. It is dormant: it holds 500 million TIE, half a claim, so claims fail until the owner sets a new signer and refills it or cuts the payout. A later signer stops counting once its account takes real code.

## Evidence

- [claim](https://etherscan.io/address/0x6f802f3fefb0d4436baaf0f0cf9ddcd09ee9b102#code) recovers the signer of the caller's address with ECDSA, requires the stored signer and sends 1 billion TIE.
- The stored [signer](https://etherscan.io/address/0xaf01804def25a42a51e76994d42489083b1d40f8) is the TIE token, with real code, so claims fail the signature check first; at 500 million TIE, half a claim, a valid one would hit "airdrop has ended".
- The [owner](https://etherscan.io/address/0x3a701a0eb7e4c5e689a76f7596579a86942dd6a1), without code and holding 94.5 billion TIE, can call setSigner and setgeneral; its ETH exit, transferBal, is a 2,300-gas transfer.

## Reviewer notes

### Mechanism

claim(nonce, signature, referrer) is payable and records msg.value; it requires an unused nonce, a caller that has not claimed, isClaimingEnabled (true at the block) and msg.value at least route (slot 8, zero). isValidSignature hashes the caller's address with the signed-message prefix, recovers it with OpenZeppelin 4.8 ECDSA.recover and compares it with the stored signer. claim then requires the contract's TIE balance to be at least GENERAL (1e27) and sends GENERAL to the caller, plus 1e24 to a referrer. tryRecover returns InvalidSignature on a zero recovery and recover reverts, so a signer whose account has real code makes every claim revert. At the block the stored signer is 0xaf01...40f8, the same address as token(): the TIE token contract, with 5,250 bytes of runtime. The signature check (line 1542) runs before the balance check (line 1545), so claims revert there first; even a valid signature would then hit "airdrop has ended": the distributor holds 5e26 TIE, half of GENERAL. claimedCount is 0. The owner 0x3a70...d6a1, an account without code that holds 9.45e28 TIE, can reopen it: setSigner for a new key, and setgeneral to lower GENERAL or a TIE transfer to refill it; setSigner alone does not. The owner withdraws TIE with recover, any ERC-20 with transferTokens, and ETH only with transferBal, a Solidity transfer with a 2,300-gas stipend; the contract has no receive or fallback and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature recovers with ECDSA.recover only; the bundled SignatureChecker library is never called by claim.
- Ruled out: the path closed for good: the owner, an account without code, can set a new signer with setSigner and lower GENERAL with setgeneral or refill the TIE balance, so the contract is dormant, not closed.
- Ruled out: the same act by the signer key directly: claim needs the signer's signature over the caller's address; the owner can send TIE out with recover or transferTokens, a different act that is not a claim.
- Ruled out: a gas budget fixed in code: ecrecover is a Solidity call with all remaining gas.
- Ruled out: a proxy or an implementation: the address holds its own runtime with its own owner, token and signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
