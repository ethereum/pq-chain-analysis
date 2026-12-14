---
id: undertheportal-d7c09dad-rotate-signer-before-migrating
format: 2
title: Owner must replace UnderThePortal's mint signing keys before they take real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop only if a signing key's account moves to real code; the owner can replace either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  name: UnderThePortal
  code: verified
  code_url: https://etherscan.io/address/0xd7c09dad4a304fec72655584e26a10dc0e901924#code
  copies: 2
  family: 93bf3f9f7662802a72d58f50f08549bc
  upgradeable: 'no'
  admin: '0xe84121443db8f6c62ed3764d72d0a968f6e3abd4'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace pkey with setPKey and ckey with setCKey from the owner account before either signing key's account
  moves to real code.
evidence_level: source
checks:
- id: purchase
  source: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  file: contracts/UnderThePortal.sol
  line: 66
  has: require(validateSignature(digest, signature, pkey), "Invalid signature");
  says: purchase requires a signature that validates against pkey
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  file: contracts/UnderThePortal.sol
  line: 83
  has: require(validateSignature(digest, signature, ckey), "Invalid signature");
  says: claim requires a signature that validates against ckey
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  file: contracts/UnderThePortal.sol
  lines:
  - 143
  - 145
  has: return digest.recover(signature) == validKey;
  says: validateSignature compares the ECDSA-recovered address with the key
  for:
  - evidence-1
  - what
- id: setp
  source: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  file: contracts/UnderThePortal.sol
  lines:
  - 120
  - 121
  has: function setPKey(address prekey) external onlyOwner { pkey = prekey;
  says: setPKey, owner only, writes pkey
  for:
  - action
  - evidence-2
  - justification
- id: setc
  source: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  file: contracts/UnderThePortal.sol
  lines:
  - 125
  - 126
  has: function setCKey(address vkey) external onlyOwner { ckey = vkey;
  says: setCKey, owner only, writes ckey
  for:
  - action
  - evidence-2
  - justification
- id: pay
  source: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  file: contracts/UnderThePortal.sol
  lines:
  - 68
  - 72
  has: IERC20(apeCoinContract).transferFrom( _msgSender(), address(this), apePrice );
  says: purchase pulls the APE price from the buyer into the contract
  for:
  - whose
- id: withdraw
  source: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  file: contracts/UnderThePortal.sol
  lines:
  - 105
  - 108
  has: function withdraw(address coinContract) external onlyOwner {
  says: withdraw, owner only, sends a token balance of the contract to the caller
  for:
  - whose
- id: ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  is: '4000000000000000000'
  says: the contract holds 4 APE
  for:
  - whose
- id: owner
  call: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  fn: owner()(address)
  is: '0xe84121443db8f6c62ed3764d72d0a968f6e3abd4'
  says: owner() returns 0xe84121443db8f6c62ed3764d72d0a968f6e3abd4
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xe84121443db8f6c62ed3764d72d0a968f6e3abd4'
  is: empty
  says: the owner address has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xe84121443db8f6c62ed3764d72d0a968f6e3abd4'
  is: 7
  says: the owner address has sent 7 transactions
  for:
  - evidence-2
- id: rotp
  call: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  fn: setPKey(address)()
  args:
  - '0x0ac685b04946066b36e1c2041b86780718788674'
  from: '0xe84121443db8f6c62ed3764d72d0a968f6e3abd4'
  is: []
  says: a call to setPKey from the owner does not revert
  for:
  - action
  - evidence-2
  - justification
- id: rotc
  call: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  fn: setCKey(address)()
  args:
  - '0x817db703131cc61fe2062c054686d3093ef79909'
  from: '0xe84121443db8f6c62ed3764d72d0a968f6e3abd4'
  is: []
  says: a call to setCKey from the owner does not revert
  for:
  - action
  - evidence-2
  - justification
- id: pkey
  call: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  fn: pkey()(address)
  is: '0x0ac685b04946066b36e1c2041b86780718788674'
  says: pkey() returns 0x0ac685b04946066b36e1c2041b86780718788674
  for:
  - what
- id: ckey
  call: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  fn: ckey()(address)
  is: '0x817db703131cc61fe2062c054686d3093ef79909'
  says: ckey() returns 0x817db703131cc61fe2062c054686d3093ef79909
  for:
  - what
- id: paused
  call: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  fn: paused()(bool)
  is: false
  says: paused() returns false
  for:
  - what
- id: supply
  call: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  fn: totalSupply()(uint256)
  is: 2
  says: totalSupply() returns 2
  for:
  - what
- id: mint1
  logs: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 18237000
  to: 18238073
  count: 1
  says: one Transfer from the zero address in blocks 18,237,000 to 18,238,073
  for:
  - what
- id: mint2
  logs: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 18242000
  to: 18243813
  count: 1
  says: one Transfer from the zero address in blocks 18,242,000 to 18,243,813
  for:
  - what
- id: no1271
  selector: '0xd7c09dad4a304fec72655584e26a10dc0e901924'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is not in the runtime code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7c09dad, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): UnderThePortal purchase and claim each need one stored key; the owner
    can replace both today; whose operator. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "219e02b837c5d8a93fefdf05f59f21ee81d6c3d45afd050239e2d74d7a0c8606"
related: []
---

## What happens

Purchase and claim each mint only with an ECDSA signature from one stored key (pkey, ckey). If that key's account moves to real code, the path stops; an EIP-7702 delegation still works. The sale is unpaused but dormant: two tokens minted, the last at block 18,243,813.

## Evidence

- [purchase and claim](https://etherscan.io/address/0xd7c09dad4a304fec72655584e26a10dc0e901924#code) require the recovered signer to equal pkey or ckey.
- The [owner](https://etherscan.io/address/0xe84121443db8f6c62ed3764d72d0a968f6e3abd4), an account without code, can replace both keys today with setPKey and setCKey.

## Reviewer notes

### Mechanism

purchase (lines 63-77) and claim (lines 79-90) hash msg.sender, wrap it as an Ethereum signed message and call validateSignature (lines 143-145), which compares the address recovered by OpenZeppelin ECDSA with pkey (purchase) or ckey (claim). Each path needs one key. setPKey and setCKey (lines 120-128) are onlyOwner; the owner 0xe84121443db8f6c62ed3764d72d0a968f6e3abd4 is an account without code (nonce 7), and eth_call from it to both setters succeeds at the block. ownerMint (lines 57-61) lets the owner mint without a signature. Purchase payments in APE (0x4d224452801aced8b2f0aebe155379bb5d594381) go to the contract and only the owner can withdraw them (lines 105-110).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signing key with code: validateSignature is pure ECDSA and the selector 0x1626ba7e is absent from the code, so no contract can rely on an isValidSignature answer from here.
- Ruled out: an unset key: pkey is 0x0ac685b04946066b36e1c2041b86780718788674 and ckey is 0x817db703131cc61fe2062c054686d3093ef79909, both accounts without code and nonce 0; the dossier's two recoveries returned pkey.
- Ruled out: a closed path: paused() is false and both keys are set, so a signed purchase or claim can run today.
- Ruled out: a protocol-change break with nobody migrating: recovery goes through the Solidity ecrecover call with all gas forwarded; no replay is listed for this code.
- Ruled out: the other address running the same code is not judged here; the code read matches the dossier's code hash 0x487fd328dc048c32d48676db24e81605753fb407b32ff56238661a47efcb9c9e.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
