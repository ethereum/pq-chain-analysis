---
id: namelesssales-4f189ce0-fixed-signer
format: 2
title: Buyers cannot buy once the fixed ticket signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the ticket signer's account takes real code; buyers submit the ticket and cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  name: NamelessSales
  code: verified
  code_url: https://etherscan.io/address/0x4f189ce0283208146e141b79e96c23bfcbf04d35#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the ticket signer's account free of real code while the sale runs, or deploy a new sale with a new
  signer before moving it.
evidence_level: source
checks:
- id: recover
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: contracts/custom/NamelessSales.sol
  lines:
  - 69
  - 70
  has: address signer = ECDSA.recover(digest, signature); if (signer != ticketSigner) { revert InvalidTicket(
  says: purchase recovers the ticket signer with ECDSA and reverts unless it equals ticketSigner
  for:
  - evidence-1
  - justification
  - what
- id: digest-buyer
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: contracts/custom/NamelessSales.sol
  lines:
  - 62
  - 68
  has: keccak256("SalesTicket(address wallet,string ticket,uint price,uint quantity)"), msg.sender,
  says: the signed ticket names the caller as the buyer
  for:
  - justification
  - what
- id: mint-to-caller
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: contracts/custom/NamelessSales.sol
  line: 75
  has: token.mint(msg.sender, tokenId);
  says: each minted token goes to the caller who buys
  for:
  - what
- id: counts
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: contracts/custom/NamelessSales.sol
  line: 76
  has: totalMinted++;
  says: purchase counts each minted token in totalMinted
  for:
  - evidence-3
  - what
- id: write
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: contracts/custom/NamelessSales.sol
  line: 39
  has: ticketSigner = _ticketSigner;
  says: the ticket signer is written in initialize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initializer
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: contracts/custom/NamelessSales.sol
  line: 33
  has: public initializer {
  says: initialize has the one-time initializer modifier
  for:
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: contracts/custom/NamelessSales.sol
  line: 49
  has: initialize(_name, size, firstId, _maxQuantity, _ticketSigner, msg.sender, _benefactor);
  says: the constructor runs initialize at deployment
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered through the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: empty
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a recovery that returns no address is an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the purchase
  for:
  - justification
  - what
- id: recover-throws
  source: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 102
  - 105
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error);
  says: ECDSA.recover reverts when the recovery reports an error
  for:
  - justification
  - what
- id: initonce
  call: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  fn: initialize(string,uint256,uint256,uint256,address,address,address)()
  args:
  - x
  - 1
  - 1
  - 1
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again, so the ticket signer cannot be replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-setter
  selector: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  fn: setTicketSigner(address)
  absent: true
  says: the code has no setTicketSigner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  call: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  fn: saleActive()(bool)
  is: true
  says: the sale is open at the block
  for:
  - action
  - evidence-3
  - what
- id: minted
  call: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  fn: totalMinted()(uint256)
  is: 3
  says: three tokens have been minted through the sale
  for:
  - evidence-3
  - what
- id: size
  call: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  fn: collectionSize()(uint256)
  is: 400
  says: the collection has 400 tokens
  for:
  - evidence-3
  - what
- id: signer
  call: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  fn: ticketSigner()(address)
  is: '0x02941ca660485ba7dc196b510d9a6192c2648709'
  says: the stored ticket signer is 0x02941ca6…8709
  for:
  - evidence-3
- id: signer-code
  code: '0x02941ca660485ba7dc196b510d9a6192c2648709'
  is: empty
  says: the ticket signer's account has no code at the block
  for:
  - action
  - evidence-3
- id: signer-nonce
  nonce: '0x02941ca660485ba7dc196b510d9a6192c2648709'
  is: 0
  says: the ticket signer has never sent a transaction
  for:
  - notes
- id: purchase-live
  call: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  fn: purchase(uint256,uint256,address,string,bytes)()
  args:
  - 1
  - 0
  - '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  - ''
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x6e18191c'
  says: a purchase with a junk signature reaches the ticket check at the block
  for:
  - notes
- id: no-1271
  selector: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no-1271-legacy
  selector: '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f189ce0283208146e141b79e96c23bfcbf04d35'
  is: 0
  says: the address holds 0 ETH at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns no address for a signer with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f189ce0, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NamelessSales 0x4f189ce0: purchase recovers the EIP-712 sales ticket signer with ECDSA and requires
    it to equal ticketSigner, then mints the tokens; ticketSigner is written only by initialize(), which already
    ran at deployment (a second initialize reverts), and the contract is not a proxy and has no setter. The sale
    is open with 3 of 400 sold; the ticket signer has no code at the block. INFORMATIONAL PQ-17 migration notice,
    unfixed third-party: buyers submit the operator''s ticket and cannot make the signer vouch if its account takes
    real code; an EIP-7702 delegation keeps working. The team keeps the signer account free of real code while the
    sale runs or deploys a new sale with a new signer. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase recovers the EIP-712 ticket with ECDSA and requires it to equal ticketSigner, written only by the initializer that already ran; the sale is live and buyers submit the ticket, so a signer with real code cannot vouch (third-party)."
  claims: "d41fe747ec7b05b22a495820a070f3a32d918c0c02808aeff015eabd67a41d08"
related: []
---

## What happens

This sale mints NFTs to buyers who send a ticket signed by one key, the ticket signer. The key is fixed at deployment and cannot be replaced. It is open, with 3 of 400 sold. If the signer's account takes real code, purchases fail; buyers cannot make it vouch. An EIP-7702 delegation still works.

## Evidence

- [purchase](https://etherscan.io/address/0x4f189ce0283208146e141b79e96c23bfcbf04d35#code) recovers the ticket's signer with ECDSA and reverts unless it equals the stored ticket signer.
- [initialize](https://etherscan.io/address/0x4f189ce0283208146e141b79e96c23bfcbf04d35#code) is the only writer of the ticket signer, and it already ran at deployment.
- [The sale](https://etherscan.io/address/0x4f189ce0283208146e141b79e96c23bfcbf04d35) is open, with 3 of 400 tokens sold, and the ticket signer's account has no code.

## Reviewer notes

### Mechanism

purchase (NamelessSales.sol, lines 56-79) checks that the sale is active, that totalMinted plus quantity fits collectionSize, that price times quantity equals msg.value and that quantity is within maxQuantity; it builds an EIP-712 digest of msg.sender, ticket, price and quantity (lines 62-68), recovers it with ECDSA.recover (line 69) and reverts with InvalidTicket unless the result equals ticketSigner (line 70); it then mints quantity tokens to msg.sender through the token contract the caller names (lines 72-78). ticketSigner is written only at line 39, inside initialize (line 33), which carries the initializer modifier and is called by the constructor (line 49); a second call reverts with 'Initializable: contract is already initialized'. The other functions (setPubsaleActive, withdraw, setBenefactor, and the inherited AccessControl role functions) do not write ticketSigner. At the block the sale is active, 3 of 400 tokens are minted, and the signer address has no code and nonce 0: it signs off-chain only. The code calls ecrecover directly (ECDSA.sol line 169); a zero result is InvalidSignature (lines 170-172) and ECDSA.recover reverts (lines 26-27, 102-105). Under the amended EIP-8151 only the signer's own code can vouch; the buyer sends the transaction and purchase never runs the signer's code, so the buyer cannot make it vouch. The price change is not the issue: the recovery has no fixed gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the key: ticketSigner is written only in initialize (line 39), initialize already ran and reverts on a second call, and no setTicketSigner selector is present.
- Ruled out: an upgrade: the EIP-1967 implementation slot is empty, so the address is not a proxy.
- Ruled out: an ERC-1271 or other signature path for a signer with real code: purchase calls ECDSA.recover directly and neither isValidSignature selector is present.
- Ruled out: the key already a contract: the ticket signer has no code and nonce 0 at the block.
- Ruled out: a closed path: saleActive is true, totalMinted is 3 of collectionSize 400, and a purchase with a junk signature reaches InvalidTicket at the block.
- Ruled out: a fixed gas amount: the source calls the ecrecover precompile directly (ECDSA.sol line 169).
- Ruled out: funds held: the address holds 0 ETH at the block; unpriced tokens it may hold were not listed (no token-transfer index used).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
