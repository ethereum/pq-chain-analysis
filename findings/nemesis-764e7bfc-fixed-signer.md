---
id: nemesis-764e7bfc-fixed-signer
format: 2
title: Minting and renewal stop for users if the fixed price signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the price signer's account takes real code; mint and renew then revert and the key
  cannot be replaced.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  name: Nemesis
  code: verified
  code_url: https://etherscan.io/address/0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the price signer's account an EOA or an EIP-7702 delegation, or redeploy with a replaceable signer.
evidence_level: source
checks:
- id: signer-decl
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  line: 28
  has: address API_SIGNER = 0x6495299C449c66B6c4A6f72c8B2fB511772f392b;
  says: the price signer is written in the code at declaration
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  slot: '0x11'
  is: '0x0000000000000000000000006495299c449c66b6c4a6f72c8b2fb511772f392b'
  says: the stored signer at the block is the address in the declaration
  for:
  - what
- id: recover
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  lines:
  - 174
  - 179
  has: address signer = messagehash.toEthSignedMessageHash().recover(
  says: the price signature is recovered with ECDSA over keccak256(abi.encodePacked(msg.sender, price, nonce))
  for:
  - evidence-1
  - what
- id: binds-sender
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  line: 175
  has: abi.encodePacked(msg.sender, price, nonce)
  says: the signed message names the caller, so the buyer or token holder sends the call
  for:
  - evidence-1
  - what
- id: compare
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  line: 181
  has: return API_SIGNER == signer;
  says: the recovered address must equal API_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered through the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 171
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when ecrecover returns nothing
  for:
  - justification
  - what
- id: mint-sig
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  lines:
  - 59
  - 62
  has: isValidPriceSignature(price, nonce, signature)
  says: mint requires the price signature check
  for:
  - what
- id: renew-sig
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  lines:
  - 89
  - 92
  has: isValidPriceSignature(price, nonce, signature)
  says: renew requires the price signature check
  for:
  - what
- id: mint-external
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  line: 51
  has: ) external payable {
  says: mint is external and payable, so the buyer sends it
  for:
  - what
- id: renew-public
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  line: 80
  has: ) public payable {
  says: renew is public and payable, so the token holder sends it
  for:
  - what
- id: no-setter-api
  selector: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: setApiSigner(address)
  absent: true
  says: the runtime code has no setApiSigner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-setter-signer
  selector: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner function
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: paused
  call: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: isPaused()(bool)
  is: true
  says: mint is paused at the block
  for:
  - evidence-2
  - what
- id: stock
  call: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: STOCK_AVAILABLE()(uint256)
  is: 0
  says: no stock is available for mint at the block
  for:
  - evidence-2
  - what
- id: total
  call: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: totalSupply()(uint256)
  is: 105
  says: 105 tokens are minted at the block
  for:
  - notes
- id: max
  call: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: MAX_SUPPLY()(uint256)
  is: 444
  says: the supply cap is 444, above the 105 minted
  for:
  - notes
- id: owner
  call: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0x11c03fa9D9894b7dFF2A5b6D8a764549DfCE0ac4'
  says: the single owner at the block
  for:
  - what
- id: owner-code
  code: '0x11c03fa9d9894b7dff2a5b6d8a764549dfce0ac4'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x11c03fa9d9894b7dff2a5b6d8a764549dfce0ac4'
  min: 1
  says: the owner has sent transactions, so its key is live
  for:
  - what
- id: signer-code
  code: '0x6495299c449c66b6c4a6f72c8b2fb511772f392b'
  is: empty
  says: the price signer's account has no code at the block, so its signatures recover today
  for:
  - notes
- id: signer-nonce
  nonce: '0x6495299c449c66b6c4a6f72c8b2fb511772f392b'
  is: 0
  says: the signer has sent no transaction; it signs off chain
  for:
  - notes
- id: reopen-pause
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  lines:
  - 153
  - 155
  has: function setPausedState(bool val) public onlyOwner
  says: the owner can unpause mint
  for:
  - what
- id: reopen-stock
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  lines:
  - 141
  - 143
  has: function setStockAvailable(uint256 _stock) public onlyOwner
  says: the owner can set the stock available to mint
  for:
  - what
- id: grace
  storage: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  slot: '0xb'
  is: '0xe8d4a50fff'
  says: the grace period is 999,999,999,999 seconds
  for:
  - what
- id: expiry
  call: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: getExpiryForToken(uint256)(uint256)
  args:
  - 0
  is: 1659002374
  says: token 0 expired in 2022
  for:
  - what
- id: renew-open
  call: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: renew(uint256,uint256,bytes,uint256)
  args:
  - 0
  - 0
  - 0x
  - 0
  from: '0x11c03fa9D9894b7dFF2A5b6D8a764549DfCE0ac4'
  reverts_with: 'ECDSA: invalid signature length'
  says: token 0's holder reaches the signature check in renew; ownership, expiry and nonce pass
  for:
  - evidence-2
  - what
- id: mint-paused-call
  call: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  fn: mint(uint256,uint256,bytes)
  args:
  - 0
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Sale paused
  says: mint reverts with Sale paused at the block
  for:
  - notes
- id: withdraw
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  lines:
  - 161
  - 163
  has: require(payable(treasury).send(address(this).balance));
  says: the owner's withdrawAll sends the whole balance to the fixed treasury with send
  for:
  - notes
- id: treasury-decl
  source: '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  file: contracts/Nemesis.sol
  line: 27
  has: address treasury = 0x3E76049E89E9Cf737A0CA99692AC651FA4ef3F15;
  says: the treasury address is fixed in the code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouched in that transaction
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-764e7bfc, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nemesis''s mint and renew need a price signature recovered with ECDSA over keccak256(abi.encodePacked(msg.sender,
    price, nonce)) compared with API_SIGNER, set in the code with no setter, proxy or upgrade; mint is paused with
    zero stock (the live owner can reopen it) and renew is open to holders. PQ-17 INFORMATIONAL liveness notice,
    unfixed third-party: users send the call and cannot make the signer vouch; the signer loses nothing. Refuter
    agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: mint and renew recover the price signature with ECDSA over keccak256(abi.encodePacked(msg.sender, price, nonce)) and compare it with API_SIGNER fixed in the code, with no setter, proxy or upgrade; mint is paused with zero stock and the owner can reopen it, renew is open; users send and cannot make the signer vouch; unfixed third-party."
  claims: "357615647ed7e1610a3ea1a6b847ce0cfc0f79f6a29cb48260c18ffe390c360f"
related: []
---

## What happens

Mint and renew need a price signature recovering to one key set in the code. Mint is paused with no stock; the live owner can reopen it, and renewal is open to holders. If that key's account takes real code, both revert: users, who send the call, lose the mint or renewal and cannot make it vouch.

## Evidence

- [Nemesis.sol](https://etherscan.io/address/0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a#code) recovers the price signature with ECDSA over keccak256(abi.encodePacked(msg.sender, price, nonce)) and compares it with API_SIGNER.
- [The deployed code](https://etherscan.io/address/0x764e7bfccf4c51827fcaaf3ce4d54c8beb73a63a#code) has no signer setter or upgrade; mint is paused with no stock, and renewal is open at the block.

## Reviewer notes

### Mechanism

mint (Nemesis.sol 47-72) and renew (75-103) both require isValidPriceSignature (169-182), which hashes keccak256(abi.encodePacked(msg.sender, price, nonce)), wraps it with toEthSignedMessageHash, calls OpenZeppelin 4.5 ECDSA.recover (177-179) and returns API_SIGNER == signer (181). ECDSA.tryRecover calls ecrecover (ECDSA.sol 169) and returns InvalidSignature on a zero answer (170-171), which recover reverts on (27). API_SIGNER is a storage variable initialised at declaration (28) to 0x6495299C449c66B6c4A6f72c8B2fB511772f392b; no function writes it, the runtime code has no setter or upgrade selector, and the EIP-1967 slot is empty. At the block the signer has no code and nonce 0; mint is paused with STOCK_AVAILABLE 0, the owner 0x11c03fa9D9894b7dFF2A5b6D8a764549DfCE0ac4 is a code-free account with nonce 275 that can set stock and unpause, and renewal is open (token 0 expiry 1659002374 plus grace 999,999,999,999 seconds). Under EIP-8151, once the signer's account takes real code, ecrecover returns nothing, recover reverts, and both functions fail for everyone. The buyer or token holder is msg.sender, the contract only calls the precompile, and the signer does not lose, so the user cannot arrange a vouch (third-party).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: the source calls ECDSA.recover only (lines 177-179) and the runtime code holds no 1626ba7e selector.
- Ruled out: A setter or upgrade for API_SIGNER: the source mentions it only at lines 28 and 181, setApiSigner and setSigner selectors are absent, upgradeTo is absent, and the EIP-1967 implementation slot is empty.
- Ruled out: The signer already holding code: it has no code and nonce 0 at the block, so its signatures recover today.
- Ruled out: The signed path closed for good: renewal is open at the block (renew from token 0's holder reaches the signature check), and the live owner can set stock and unpause mint (lines 141-143 and 153-155).
- Ruled out: Renew's expiry guard passes for every token: the grace period 999,999,999,999 seconds exceeds the block timestamp.
- Ruled out: Funds locked or lost: the contract holds no ETH at the block; a failed mint or renew reverts the sender's payment, and token expiry only gates renew.
- Ruled out: A signature another party already acted on (a rated issue): each signature is a price quote bound to the caller and checked in the same call that uses it.
- Ruled out: Other ETH exit: withdrawAll (lines 161-163) sends the whole balance to the fixed treasury 0x3E76049E89E9Cf737A0CA99692AC651FA4ef3F15 with send (2,300 gas); the treasury has no code at the block.
- Ruled out: Fixed gas to the precompile: the source calls Solidity's ecrecover builtin (ECDSA.sol line 169), which forwards the remaining gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
