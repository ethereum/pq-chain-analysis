---
id: ohmetagodsnft-862165c3-fixed-signer
format: 2
title: Whitelist mint vouchers fail once the owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner account takes real code; users submit its signatures and cannot vouch, so the
  mint stops.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x862165c36029812311ada55d2dce17bd0791ad58'
  name: OhMetaGodsNFT
  code: verified
  code_url: https://etherscan.io/address/0x862165c36029812311ada55d2dce17bd0791ad58#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Move whitelist minting to a new contract with a replaceable signer before the owner account takes real code.
evidence_level: source
checks:
- id: owner-immutable
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  line: 2009
  has: address private immutable Owner;
  says: the owner key is an immutable set only in the constructor
  for:
  - action
  - evidence-1
  - what
- id: owner-set
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  line: 2020
  has: Owner = msg.sender;
  says: the constructor sets the owner key to the deployer
  for:
  - action
  - what
- id: owner-in-code
  bytecode: '0x862165c36029812311ada55d2dce17bd0791ad58'
  has: 7f00000000000000000000000038e0b9ba35a50808952d4aa31cb53a45186e5ef5
  says: the runtime code embeds the owner address as a constant
  for:
  - what
- id: owner-compare
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  lines:
  - 2092
  - 2093
  has: toEthSignedMessageHash().recover(signature); return recoveredAddress == Owner;
  says: the check recovers an ECDSA signature and compares it with the owner key
  for:
  - evidence-1
  - justification
  - what
- id: recover-ecrecover
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  line: 546
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers through the ecrecover precompile with no gas cap
  for:
  - evidence-1
  - justification
  - what
- id: whitelist-entry
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  line: 2040
  has: function whiteListMint(uint256 batch, bytes memory signature) public payable whiteSale(msg.sender,batch,signature)
  says: whitelist mint is public and checks a signature over the caller's address
  for:
  - evidence-2
  - justification
  - what
- id: white-check
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  lines:
  - 2123
  - 2127
  has: if (!isValidSignature(receiver, signature)) revert InvalidSignature();
  says: the whitelist check reverts unless the signature recovers the owner
  for:
  - evidence-2
  - what
- id: sale-gate
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  lines:
  - 2129
  - 2135
  has: if(IsPublic != _IsPublic) revert SaleStatusError();
  says: whitelist mint requires the sale to be in whitelist mode
  for:
  - what
- id: whitesale-modifier
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  lines:
  - 2146
  - 2148
  has: checkSale(batch,1,false); checkWhiteSale(receiver,signature);
  says: the whitelist modifier checks whitelist mode and the owner's signature
  for:
  - evidence-2
  - what
- id: setbatch-source
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  lines:
  - 2074
  - 2081
  has: function setBatch(uint256 batch,uint256 price,uint256 max,bool isPublic,bool isPreSale) public onlyOwner
  says: the owner can set the sale mode with setBatch
  for:
  - what
- id: onlyowner-check
  source: '0x862165c36029812311ada55d2dce17bd0791ad58'
  file: OhMetaGodsNFT.sol
  lines:
  - 2141
  - 2144
  has: if (msg.sender != Owner) revert Unauthorized();
  says: owner-only functions compare the caller with the owner key
  for:
  - notes
- id: state-issale
  call: '0x862165c36029812311ada55d2dce17bd0791ad58'
  fn: IsSale()(bool)
  is: true
  says: the sale is on at this block
  for:
  - what
- id: state-ispublic
  call: '0x862165c36029812311ada55d2dce17bd0791ad58'
  fn: IsPublic()(bool)
  is: true
  says: the sale is in public mode at this block
  for:
  - what
- id: state-batch
  call: '0x862165c36029812311ada55d2dce17bd0791ad58'
  fn: Batch()(uint256)
  is: 4
  says: the current batch number is 4
  for:
  - notes
- id: state-total
  call: '0x862165c36029812311ada55d2dce17bd0791ad58'
  fn: totalSupply()(uint256)
  is: 353
  says: the collection has 353 tokens at this block
  for:
  - evidence-3
- id: whitelist-off
  call: '0x862165c36029812311ada55d2dce17bd0791ad58'
  fn: whiteListMint(uint256,bytes)()
  args:
  - 4
  - '0x00'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x1bc7ff79'
  says: whitelist mint reverts in public sale mode at this block
  for:
  - evidence-3
  - what
- id: setbatch-owner
  call: '0x862165c36029812311ada55d2dce17bd0791ad58'
  fn: setBatch(uint256,uint256,uint256,bool,bool)()
  args:
  - 4
  - 300000000000000000
  - 1353
  - false
  - true
  from: '0x38e0b9ba35a50808952d4aa31cb53a45186e5ef5'
  is: 0x
  says: the owner address can set the sale to whitelist mode
  for:
  - what
- id: setbatch-other
  call: '0x862165c36029812311ada55d2dce17bd0791ad58'
  fn: setBatch(uint256,uint256,uint256,bool,bool)()
  args:
  - 4
  - 300000000000000000
  - 1353
  - false
  - true
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x82b42900'
  says: another address cannot call setBatch
  for:
  - notes
- id: owner-code
  code: '0x38e0b9ba35a50808952d4aa31cb53a45186e5ef5'
  is: empty
  says: the owner address holds no code at this block
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x38e0b9ba35a50808952d4aa31cb53a45186e5ef5'
  is: 36
  says: the owner address has sent 36 transactions
  for:
  - evidence-3
  - what
- id: no-proxy
  storage: '0x862165c36029812311ada55d2dce17bd0791ad58'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so there is no upgrade proxy
  for:
  - action
- id: no-upgrade
  selector: '0x862165c36029812311ada55d2dce17bd0791ad58'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-erc1271
  selector: '0x862165c36029812311ada55d2dce17bd0791ad58'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract exposes no ERC-1271 signature check
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-862165c3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OhMetaGodsNFT is a PQ-17 migration notice (INFORMATIONAL, liveness): whiteListMint compares an ECDSA
    signature with the immutable Owner key; the whitelist sale is off at the block and the live owner can reopen
    it. Users send and cannot make the owner''s account vouch, so unfixed third-party; no setter, no ERC-1271. Refuter
    agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint compares an ECDSA signature with the fixed Owner key; the sale is off at the block and the owner can reopen; users cannot make the key vouch, so unfixed third-party; checks pass."
  claims: "4eaf26d1cb5be21d9e9afa5deaf4b07d301010e01781dd4c446910984ed85bd5"
related: []
---

## What happens

Whitelist minting compares an ECDSA signature with a fixed owner address. Users send it and cannot make the owner's account vouch. If the owner's account takes real code, the check fails and whitelist minting stops; EIP-7702 delegations still work. The whitelist sale is off; the owner can reopen it.

## Evidence

- The whitelist check recovers an ECDSA signature and compares it with the fixed owner ([source](https://etherscan.io/address/0x862165c36029812311ada55d2dce17bd0791ad58#code)).
- Whitelist mint passes the caller as the signed address, so users submit the owner's signature ([source](https://etherscan.io/address/0x862165c36029812311ada55d2dce17bd0791ad58#code)).
- At this block the whitelist sale is off, the owner address has no code and has sent 36 transactions, and 353 tokens exist ([explorer](https://etherscan.io/address/0x862165c36029812311ada55d2dce17bd0791ad58)).

## Reviewer notes

### Mechanism

whiteListMint(batch, signature) is public and passes msg.sender to the whiteSale modifier (line 2040). The modifier runs checkSale(batch, 1, false) (lines 2146-2148), which requires IsSale, Batch == batch and IsPublic == false (lines 2129-2135), then checkWhiteSale calls isValidSignature(msg.sender, signature) (lines 2123-2127). isValidSignature hashes abi.encodePacked(addr, Batch) with the EIP-191 prefix, recovers through OpenZeppelin ECDSA's ecrecover call (line 546, no gas cap), and returns recoveredAddress == Owner (lines 2091-2093). Owner is an immutable set to msg.sender in the constructor (lines 2009, 2020) and the runtime code embeds 0x38e0b9ba35a50808952d4aa31cb53a45186e5ef5; no function writes it and there is no proxy or upgrade function. At block 26,438,999 IsSale and IsPublic are true, so whiteListMint reverts SaleStatusError; the owner's setBatch (lines 2074-2081, onlyOwner lines 2141-2144) can set IsPublic false and reopen it. Under EIP-8151 the recovery returns nothing once the owner account has real code, so recover reverts and whitelist minting stops; users send the call and never run the owner's code, so the vouch cannot be written.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 branch: the private isValidSignature only recovers an ECDSA signature and compares it with Owner (lines 2091-2093); the ERC-1271 selector is absent from the code.
- Ruled out: No fixed gas: recover calls ecrecover directly (line 546) with no gas cap; the gas increase alone does not break it, and the dossier holds no replay of this address.
- Ruled out: Not PQ-15: the owner's signature is checked in the same call that mints; no earlier party relied on it.
- Ruled out: No direct path for a whitelist buyer: whiteListMintOffChain is owner-only and checks the same signature (lines 2032-2038); publicMint is a separate public sale (lines 2057-2064).
- Ruled out: Not closed for good: the whitelist sale is off at the block (IsPublic true) but the owner address 0x38e0b9ba35a50808952d4aa31cb53a45186e5ef5 is an EOA with nonce 36 and setBatch reopens the whitelist sale.
- Ruled out: No upgrade: the EIP-1967 implementation slot is zero and upgradeTo is absent; Owner is immutable, so the key cannot be replaced.
- Ruled out: The owner-only whiteListMintOffChain could be served by a vouch from the owner's own account, but the public whiteListMint is where users submit the signature, so the card is unfixed third-party.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
