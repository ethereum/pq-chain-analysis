---
id: wizard-a7d00437-fixed-signer
format: 2
title: Wizard presale mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers lose presale minting if the signer takes real code; they cannot make it vouch and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  name: Wizard
  code: verified
  code_url: https://etherscan.io/address/0xa7d0043760b936c2416e07203ace2546f1dbc9c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7cde930cbe4378b6da6fd1b535281bd5724d9eab'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Open the unsigned public sale, or deploy a new contract with a replaceable signer, before the presale signer's
  account takes real code.
evidence_level: source
checks:
- id: signer-var
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  line: 1415
  has: address public signer;
  says: signer is a public address state variable
  for:
  - evidence-1
  - what
- id: constructor
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1421
  - 1426
  has: signer = _initSigner;
  says: the constructor sets the signer from its argument
  for:
  - evidence-1
  - what
- id: presale-call
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  line: 1443
  has: ) external payable nonReentrant {
  says: mintPresale is external and payable, so the buyer sends the call
  for:
  - justification
  - what
  - whose
- id: presale-gate
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  line: 1445
  has: require(_checkSignature(_hash, _sig), "SIG_CHECK_FAILED");
  says: the presale reverts unless the signature check passes
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: presale-bind
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1446
  - 1449
  has: _hashTransaction(_msgSender(), _amount) == _hash
  says: the signed hash must match the caller and the amount
  for:
  - what
  - whose
- id: presale-hash
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  line: 1531
  has: return keccak256(abi.encodePacked(_sender, _amount));
  says: the hash binds the buyer's address and the amount
  for:
  - what
- id: presale-mint
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  line: 1469
  has: _safeMint(_msgSender(), tokenId);
  says: a passing presale mints the token to the caller
  for:
  - justification
  - what
  - whose
- id: recover
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1520
  - 1522
  has: ECDSA.toEthSignedMessageHash(_hash).tryRecover(
  says: the signature is recovered with ECDSA.tryRecover on the EIP-191 hash
  for:
  - evidence-1
  - what
- id: compare
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  line: 1523
  has: return _addr == signer;
  says: the check compares the recovered address with signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  line: 310
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: empty
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 310
  - 314
  has: if (signer == address(0))
  says: an empty recovery gives the zero address, which does not match signer
  for:
  - justification
  - what
- id: signer
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: signer()(address)
  is: '0x7c51636e5c95a99f310e6d8ed39c1c3e9f71be67'
  says: the stored signer is 0x7c5163…be67 at the block
  for:
  - evidence-3
- id: signer-code
  code: '0x7c51636e5c95a99f310e6d8ed39c1c3e9f71be67'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x7c51636e5c95a99f310e6d8ed39c1c3e9f71be67'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - evidence-3
- id: presale-on
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: preSaleOn()(bool)
  is: false
  says: the presale is off at the block
  for:
  - evidence-2
  - what
- id: pubsale-on
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: pubSaleOn()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: totalSupply()(uint256)
  is: 5000
  says: 5,000 tokens are minted at the block
  for:
  - evidence-2
- id: limit
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: NFT_LIMIT()(uint256)
  is: 10000
  says: the collection limit is 10,000 tokens
  for:
  - evidence-2
- id: gifts
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: NFT_GIFTS()(uint256)
  is: 100
  says: 100 tokens are reserved for gifts, leaving 9,900 for sales
  for:
  - evidence-2
- id: cap
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  line: 1460
  has: require(totalSupply + _amount <= NFT_LIMIT - NFT_GIFTS, "NFT_LIMIT_REACHED");
  says: sales stop at the collection limit minus the gift reserve, 9,900
  for:
  - evidence-2
- id: toggle
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1558
  - 1560
  has: function togglePreSale() public onlyOwner
  says: the owner switches the presale on and off
  for:
  - evidence-2
  - what
- id: toggle-pub
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1562
  - 1564
  has: function togglePubSale() public onlyOwner
  says: the owner switches the public sale on and off
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: owner()(address)
  is: '0x7cde930cbe4378b6da6fd1b535281bd5724d9eab'
  says: owner() is 0x7cde93…9eab at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x7cde930cbe4378b6da6fd1b535281bd5724d9eab'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x7cde930cbe4378b6da6fd1b535281bd5724d9eab'
  is: 99
  says: the owner account has sent 99 transactions
  for:
  - action
  - evidence-2
  - what
- id: owner-toggle
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: togglePreSale()()
  from: '0x7cde930cbe4378b6da6fd1b535281bd5724d9eab'
  is: 0x
  says: a simulated togglePreSale call from the owner succeeds at the block
  for:
  - evidence-2
  - what
- id: owner-pub-toggle
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: togglePubSale()()
  from: '0x7cde930cbe4378b6da6fd1b535281bd5724d9eab'
  is: 0x
  says: a simulated togglePubSale call from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: pub-mint
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1428
  - 1436
  has: require(pubSaleOn == true, "SALE_NOT_STARTED");
  says: the public mint checks the sale flag and takes no signature
  for:
  - action
  - what
- id: pub-mint-revert
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: mint(uint256,address[])()
  args:
  - 1
  - []
  from: '0x7cde930cbe4378b6da6fd1b535281bd5724d9eab'
  reverts_with: SALE_NOT_STARTED
  says: a public mint is refused at the block because the public sale is off
  for:
  - notes
- id: no-setter
  selector: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: setSigner(address)
  absent: true
  says: the deployed code has no setSigner function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed code has no ERC-1271 isValidSignature function
  for:
  - justification
- id: no-upgrade
  selector: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: upgradeTo(address)
  absent: true
  says: the deployed code has no upgradeTo function
  for:
  - action
  - evidence-1
  - what
- id: no-upgrade2
  selector: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the deployed code has no upgradeToAndCall function
  for:
  - evidence-1
  - what
- id: gift
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1482
  - 1488
  has: function gift(address[] memory _to) external onlyOwner nonReentrant
  says: gift is an owner function and only mints tokens
  for:
  - evidence-1
  - what
- id: owner-fns
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1534
  - 1568
  has: function withdraw() public payable onlyOwner
  says: the owner functions withdraw, toggle the sales and set the base URI
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers, and only
    the account's own code can vouch
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  is: '0'
  says: the contract holds 0 wei at the block
  for:
  - whose
- id: presale-junk
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: mintPresale(uint256,bytes32,bytes,address[])()
  args:
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  - []
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0xa7d0043760b936c2416e07203ace2546f1dbc9c0':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000007c51636e5c95a99f310e6d8ed39c1c3e9f71be670001'
  reverts_with: SIG_CHECK_FAILED
  says: with the presale flag on, a presale mint without the signer's signature reverts SIG_CHECK_FAILED
  for:
  - what
- id: presale-match
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: mintPresale(uint256,bytes32,bytes,address[])()
  args:
  - 1
  - '0x7920ab8b99525ebd7894205aa7d7d05e9ed3bd2567688b1777337521edd3c1bc'
  - '0x509d2abc4855653ab43544fd08cec543984a4fcb8c704936e7fbefc87396aa38396bdd3edcb51510464ad7798838c3a6cfd7e3c0f056aa9c6a20e50c6c94118d1c'
  - []
  from: '0x7cde930cbe4378b6da6fd1b535281bd5724d9eab'
  override:
    '0xa7d0043760b936c2416e07203ace2546f1dbc9c0':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0001'
  reverts_with: INCORRECT_VALUE
  says: with a signature matching an overridden signer, the presale passes the signature check and stops at the
    payment check
  for:
  - notes
- id: withdraw
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1534
  - 1556
  has: function withdraw() public payable onlyOwner
  says: withdraw is onlyOwner and pays out the contract's balance
  for:
  - whose
- id: withdraw-dao
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1539
  - 1543
  has: 'value: (_balance * 50) / 100'
  says: withdraw sends half the balance to the DAO address
  for:
  - whose
- id: withdraw-owner
  source: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  file: Wizard.sol
  lines:
  - 1552
  - 1555
  has: payable(_msgSender()).call{
  says: withdraw sends the remaining balance to the owner
  for:
  - whose
- id: nft-limit
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: NFT_LIMIT()(uint256)
  is: 10000
  says: the collection limit is 10,000 tokens
  for:
  - notes
- id: nft-gifts
  call: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: NFT_GIFTS()(uint256)
  is: 100
  says: 100 tokens are reserved for gifts, leaving 9,900 for sales
  for:
  - notes
- id: code
  code: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  is: contract
  bytes: 11842
  says: the address runs 11,842 bytes of contract code, not a proxy or delegation
  for:
  - notes
- id: sel-signer
  selector: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: signer()
  absent: false
  says: the signer() selector is present in the runtime code
  for:
  - notes
- id: sel-mintpresale
  selector: '0xa7d0043760b936c2416e07203ace2546f1dbc9c0'
  fn: mintPresale(uint256,bytes32,bytes,address[])
  absent: false
  says: the mintPresale selector is present in the runtime code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7d00437, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says users'' funds, but the contract holds $0 at the block and its only inflow
    is mint payments (sale proceeds) that withdraw() splits 50% to the DAO, 16.5% each to two team addresses and
    the rest to the owner; a failed mint reverts the buyer''s payment. Set whose to operator (or leave it empty
    at $0), not users. (the card was edited after this answer)'
- who: reader-198, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wizard (verified, not a proxy): mintPresale requires an ECDSA signature from the signer set only
    in the constructor (no setter or upgrade, no ERC-1271); the signed hash binds the caller and amount, and the
    mint goes to the caller. PQ-17 fixed-signer, INFORMATIONAL, liveness, unfixed: third-party, whose operator:
    the contract holds 0 ETH and its mint proceeds are withdrawn by the owner (50% to the DAO, 16.5% each to two
    team addresses, the rest to the owner), so no users'' funds are held; a failed mint reverts the buyer''s payment.
    Both sales are off at the block (5,000 of 9,900 tokens minted), but the live owner (nonce 99) can switch either
    sale on and the public sale takes no signature. Refuter objected only to whose (operator, not users): reader
    agreed and corrected it with the withdraw checks. Corrected draft accepted.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale mints need the fixed signer's ECDSA signature; if it takes real code buyers lose them and cannot make it vouch; sales are off but the live owner can reopen; checks pass."
  claims: "a3c7e6a20fd81d4b215c55bdc237d0fc5740b702afaf629a4f79d6e52ac58359"
related: []
---

## What happens

Presale mints need a signature from a signer fixed at deployment; no function replaces it. If that account takes real code, presale mints revert; buyers submit the signature and cannot make it vouch. Both sales are off at the block; the owner can reopen either; the public sale takes no signature.

## Evidence

- [Wizard.sol](https://etherscan.io/address/0xa7d0043760b936c2416e07203ace2546f1dbc9c0#code) sets the signer once in its constructor, requires each presale signature to recover it with ECDSA, and has no function to replace it.
- [At the block](https://etherscan.io/address/0xa7d0043760b936c2416e07203ace2546f1dbc9c0) both sales are off, 5,000 of 9,900 tokens are minted, and the owner can switch either sale on.
- [The signer account](https://etherscan.io/address/0x7C51636E5c95A99F310E6D8ed39c1C3e9F71be67) has no code and has sent no transaction at the block; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

Verified ERC-721 sale, not a proxy. mintPresale (Wizard.sol 1438-1456) is external payable and requires preSaleOn (1444), _checkSignature(_hash, _sig) (1445), _hashTransaction(_msgSender(), _amount) == _hash (1446-1449) and the per-address cap (1450-1453), then calls _mint (1454). _checkSignature (1515-1524) hashes _hash with toEthSignedMessageHash and calls ECDSA.tryRecover, which uses ecrecover (310) and returns address(0) on an empty recovery (311-313); it ignores the error and returns _addr == signer (1523). signer is declared at 1415 and assigned only in the constructor (1425); no other line of the verified source assigns it, the owner functions (gift, withdraw, toggles, setBaseURI, Ownable's) write other variables; no proxy and no upgrade. Under EIP-8151 ecrecover returns nothing for an account with real code, so mintPresale reverts SIG_CHECK_FAILED; an EIP-7702 delegation still recovers. The buyer sends the call (msg.sender is bound into _hash at 1447, 1531) and gets the token (_safeMint(_msgSender(), tokenId) at 1469), so buyers lose the presale mint and cannot make the signer vouch: unfixed third-party. At the block preSaleOn and pubSaleOn are false, totalSupply is 5000 of a 9900 sale cap (line 1460), the signer has no code and nonce 0, and the owner is a live EOA (no code, nonce 99) that can call togglePreSale or togglePubSale; the public mint (1428-1436) takes no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _checkSignature only calls ECDSA.tryRecover (1515-1524); no isValidSignature selector.
- Ruled out: a way to replace the signer: signer is assigned only in the constructor (1425); the owner functions (gift, withdraw, toggles, setBaseURI, Ownable's) write other variables; no setter, upgradeTo or upgradeToAndCall selector.
- Ruled out: a closed path: the presale is off, but togglePreSale is onlyOwner and a simulated call from the live owner (no code, nonce 99) succeeds; totalSupply is 5,000 of 9,900.
- Ruled out: a direct unsigned presale mint: mintPresale requires _checkSignature (1445) and binds msg.sender and _amount (1447, 1531); with the presale flag on, a junk signature reverts SIG_CHECK_FAILED and a matching signature reaches the payment check; the public mint (1428-1436) needs pubSaleOn only.
- Ruled out: the signer sending the buyer's check: _hash binds msg.sender (1447, 1531) and the token goes to msg.sender (1469); the buyer sends it and loses: third-party.
- Ruled out: a fixed gas amount or a cold-signer failure: ecrecover in ECDSA.tryRecover (310) forwards the remaining gas.
- Ruled out: a signature relied on earlier and checked later: _checkSignature runs in the same call (1445).
- Ruled out: copies and dependents: none in the dossier; no replay or traced recovery for this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
