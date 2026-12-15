---
id: ip4token-95253860-rotate-signer-before-migrating
format: 2
title: IP4Token reward claims stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand ownership to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x952538606e59568aa1369edcf606c27303afa793'
  name: IP4Token
  code: verified
  code_url: https://etherscan.io/address/0x952538606e59568aa1369edcf606c27303afa793#code
  copies: 1
  upgradeable: 'no'
  admin: '0xebe068dee7cc5431e3e85f9320ec5fdccd16c74f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key without real code before the owner's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x952538606e59568aa1369edcf606c27303afa793'
  file: IP4Token.sol
  line: 2462
  has: require(ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(messageHash), signature_) == owner(), "Incorrect
    oracle signature");
  says: claimReward recovers the signature with ECDSA and requires it to equal owner()
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: once
  source: '0x952538606e59568aa1369edcf606c27303afa793'
  file: IP4Token.sol
  line: 2456
  has: require(claimedTimestamps[msg.sender] == 0, "You can claim award only once.");
  says: each address can claim once
  for:
  - what
- id: botguard
  source: '0x952538606e59568aa1369edcf606c27303afa793'
  file: IP4Token.sol
  line: 2457
  has: require(isBot(msg.sender) == false, "Bot can not claim reward");
  says: a caller marked a bot cannot claim
  for:
  - what
- id: addbots
  source: '0x952538606e59568aa1369edcf606c27303afa793'
  file: IP4Token.sol
  line: 2504
  has: function addBots(address[] memory bots_) public onlyOwner {
  says: the owner marks addresses as bots
  for:
  - notes
- id: mint
  source: '0x952538606e59568aa1369edcf606c27303afa793'
  file: IP4Token.sol
  line: 2471
  has: _mint(msg.sender, amount_ * 10 ** decimals());
  says: a valid claim mints the signed amount in whole tokens to the caller
  for:
  - what
- id: simok
  call: '0x952538606e59568aa1369edcf606c27303afa793'
  fn: claimReward(uint256,uint256,bytes)(uint256)
  args:
  - 1000
  - 1
  - '0xffed1cb4bc53e4d5d708ea9a1d53edd9ef06e311ef56379014cc5491f520da6413c6841f88587a3a0b1f6fb2db3a482af12f6fe9125a39876c45e480fbac85971c'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x952538606e59568aa1369edcf606c27303afa793':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 1794969479
  says: with the owner slot set to a test key, that key's signature lets a caller claim
  for:
  - what
- id: simbad
  call: '0x952538606e59568aa1369edcf606c27303afa793'
  fn: claimReward(uint256,uint256,bytes)(uint256)
  args:
  - 1000
  - 1
  - '0xffed1cb4bc53e4d5d708ea9a1d53edd9ef06e311ef56379014cc5491f520da6413c6841f88587a3a0b1f6fb2db3a482af12f6fe9125a39876c45e480fbac85971c'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: Incorrect oracle signature
  says: a claim reaches the signature check and fails when the owner did not sign
  for:
  - what
- id: claimed
  call: '0x952538606e59568aa1369edcf606c27303afa793'
  fn: claimedCount()(uint256)
  is: 0
  says: no reward has been claimed
  for:
  - what
- id: owner
  call: '0x952538606e59568aa1369edcf606c27303afa793'
  fn: owner()(address)
  is: '0xebe068dee7cc5431e3e85f9320ec5fdccd16c74f'
  says: the owner whose signature claimReward requires
  for:
  - action
  - what
- id: ownercode
  code: '0xebe068dee7cc5431e3e85f9320ec5fdccd16c74f'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: ownernonce
  nonce: '0xebe068dee7cc5431e3e85f9320ec5fdccd16c74f'
  is: 2
  says: the owner account has sent 2 transactions
  for:
  - what
- id: no1271
  selector: '0x952538606e59568aa1369edcf606c27303afa793'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: rotatesrc
  source: '0x952538606e59568aa1369edcf606c27303afa793'
  file: IP4Token.sol
  line: 2214
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can transfer ownership to another address
  for:
  - action
  - evidence-2
  - justification
- id: rotateowner
  call: '0x952538606e59568aa1369edcf606c27303afa793'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xebe068dee7cc5431e3e85f9320ec5fdccd16c74f'
  override:
    '0xebe068dee7cc5431e3e85f9320ec5fdccd16c74f':
      code: '0x00'
  is: ''
  says: the owner's address can still transfer ownership when it has code
  for:
  - action
  - evidence-2
  - justification
- id: rotateother
  call: '0x952538606e59568aa1369edcf606c27303afa793'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: another account cannot transfer ownership
  for:
  - evidence-2
- id: nomint
  selector: '0x952538606e59568aa1369edcf606c27303afa793'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint(address,uint256) function
  for:
  - notes
- id: mintcall
  call: '0x952538606e59568aa1369edcf606c27303afa793'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xebe068dee7cc5431e3e85f9320ec5fdccd16c74f'
  reverts: true
  says: a mint call from the owner reverts
  for:
  - notes
- id: withdraw
  source: '0x952538606e59568aa1369edcf606c27303afa793'
  file: IP4Token.sol
  line: 2489
  has: payable(owner()).transfer(address(this).balance);
  says: withdrawEther sends the ETH to the owner with a 2,300-gas transfer
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x952538606e59568aa1369edcf606c27303afa793'
  is: 0
  says: the token contract holds no ETH
  for:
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
- who: r-95253860, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: live, claimReward needs owner()''s ECDSA signature and the owner has no direct mint
    (PQ-17, not PQ-19); transferOwnership can replace the key even after migrating. INFORMATIONAL, liveness.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimReward requires ECDSA.recover == owner() (IP4Token.sol:2462); simok mints under a test owner, claimedCount 0, rotateowner shows the owner can still rotate after taking code"
  claims: "cbb2ee939d46af9fed264924afe1337b87e9b1fe3d9a61111477125c40c9f94e"
related: []
---

## What happens

IP4Token mints a one-time reward to a caller not marked a bot that shows the owner's ECDSA signature of its address, amount and time. If the owner's account takes real code, these claims fail; an EIP-7702 delegation keeps working. The path is live: no reward has been claimed yet.

## Evidence

- [claimReward](https://etherscan.io/address/0x952538606e59568aa1369edcf606c27303afa793#code) recovers the signature with ECDSA and requires it to equal owner().
- [transferOwnership](https://etherscan.io/address/0x952538606e59568aa1369edcf606c27303afa793#code) lets the owner hand its role, and with it the claim signing, to another key.

## Reviewer notes

### Mechanism

claimReward requires that the caller has not claimed (line 2456) and is not marked a bot (line 2457), hashes the caller, amount and timestamp, recovers the EIP-191 signature with ECDSA, requires it to equal owner() (line 2462), then mints the amount in whole tokens to the caller (line 2471). owner() is an account with no code that has sent 2 transactions. With the owner slot overridden to a test key, that key's signature mints and the call returns the block time; against the real owner a foreign signature reverts with Incorrect oracle signature. claimedCount is 0. The owner can mark claimants as bots with addBots (line 2504). transferOwnership (line 2214) moves the role: a call from the owner's address still succeeds when that address is given code, and from another account it reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with real code: the runtime code has no isValidSignature(bytes32,bytes) selector and line 2462 compares only the recovered address.
- Ruled out: An owner mint beside the signed claim: the code has no mint(address,uint256) selector and a call to it from the owner reverts.
- Ruled out: ETH locked by a 2,300-gas transfer: withdrawEther sends to owner() with transfer (line 2489), but the address holds 0 ETH and the owner can still transfer ownership by a direct call after taking code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
