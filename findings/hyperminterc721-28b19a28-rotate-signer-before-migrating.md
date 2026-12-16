---
id: hyperminterc721-28b19a28-rotate-signer-before-migrating
format: 2
title: Presale stops accepting signatures if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the presale signer moves its account to real code, and the owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  name: HyperMintERC721
  code: verified
  code_url: https://etherscan.io/address/0x28b19a2885b68613d89c4e38eaf5cf3849978d70#code
  copies: 2
  family: de9823a0a947e156b164cd5d829db8ad
  upgradeable: 'no'
  admin: '0xc6b0562605d35ee710138402b878ffe6f2e23807'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the presale signer with setCustomerAddresses before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  line: 180
  has: return presaleAddress == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),
    _v, _r, _s);
  says: isMessageSignedByPresaleAddress recovers with ECDSA and compares with the stored presale signer
  for:
  - evidence-1
  - justification
  - what
- id: message
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  line: 179
  has: bytes32 hash = keccak256(abi.encodePacked(address(this), _address));
  says: the signed message binds this contract and the buyer address
  for:
  - notes
- id: buy-presale
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  line: 173
  has: require(isMessageSignedByPresaleAddress(msg.sender, _v, _r, _s), "Not authorised");
  says: buyPresale rejects a purchase unless the signature matches the stored signer
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: presale-slot
  storage: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  slot: '0x15'
  is: '0x0000000000000000000000008ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9'
  says: the stored presale signer is 0x8ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x8ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9'
  is: empty
  says: the presale signer account has no code at the block
  for:
  - evidence-3
  - what
- id: allowbuy
  call: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  fn: allowBuy()(bool)
  is: 'false'
  says: buying is switched off at the block
  for:
  - what
- id: supply
  call: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  fn: supply()(uint256)
  is: 3
  says: 3 tokens are minted at the block
  for:
  - what
- id: total-supply
  call: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  fn: totalSupply()(uint256)
  is: 3
  says: the supply cap is 3, so the sale is full
  for:
  - what
- id: guard-buy
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  line: 171
  has: require(allowBuy, "Buy disabled");
  says: buyPresale requires buying to be switched on
  for:
  - what
- id: guard-supply
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  line: 136
  has: require(supply + amount <= totalSupply, "Not enough supply");
  says: a purchase above the remaining supply reverts
  for:
  - what
- id: presale-date
  call: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  fn: presaleDate()(uint256)
  is: 0
  says: the presale start date is unset
  for:
  - what
- id: sale-close
  call: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  fn: saleCloseDate()(uint256)
  is: 0
  says: no sale close date is set
  for:
  - what
- id: owner
  call: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  fn: owner()(address)
  is: '0xc6b0562605d35ee710138402b878ffe6f2e23807'
  says: the owner who can call the setters
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xc6b0562605d35ee710138402b878ffe6f2e23807'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xc6b0562605d35ee710138402b878ffe6f2e23807'
  min: 579
  says: the owner has sent at least 579 transactions, so its key is live
  for:
  - action
  - evidence-3
  - justification
  - what
- id: set-allowbuy
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  lines:
  - 113
  - 115
  has: function setAllowBuy(bool _allowBuy) public onlyOwner
  says: the owner can switch buying back on
  for:
  - what
- id: set-data
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  lines:
  - 100
  - 106
  has: function setTokenData(uint256 _price, uint256 _supply, uint256 _maxPerAddress) public onlyOwner
  says: only the owner can set a new price and supply cap
  for:
  - what
- id: supply-floor
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  line: 101
  has: require(supply <= _supply, "Supply too low");
  says: setTokenData requires the new cap to be at least the current supply
  for:
  - what
- id: raise-supply
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  lines:
  - 100
  - 106
  has: totalSupply = _supply;
  says: setTokenData writes the supply cap
  for:
  - what
- id: setter
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  line: 108
  has: function setCustomerAddresses(address _customerAddress, address _presaleAddress) public onlyOwner
  says: only the owner can call setCustomerAddresses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  line: 110
  has: presaleAddress = _presaleAddress;
  says: setCustomerAddresses overwrites the stored presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: customer-owner
  source: '0x28b19a2885b68613d89c4e38eaf5cf3849978d70'
  file: src/contracts/HyperMintERC721.sol
  lines:
  - 183
  - 186
  has: _transferOwnership(customerAddress);
  says: the customer address can make itself the owner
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
- who: r-28b19a28, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HyperMintERC721 trusts a stored presale signer for its presale buys, and its owner can replace
    that key with setCustomerAddresses. The study filed the row LOW; a notice that breaks only when that key holder
    moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part. The buying
    path is dormant at the block (buying off, supply reached) but the owner is a live account with a setter that
    reopens the sale, so the card states the dormancy rather than calling it closed. The recovered key is the presale
    address rather than the owner key the old note named. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: buyPresale recovers the signature with ECDSA and compares it with the stored presale signer, the owner replaces it, and buying is off at the block."
  claims: "758017279555339d18889a033cdb7f1660828f3df537e91d6aabd21623e1554d"
related: []
---

## What happens

Presale buys need an ECDSA signature from the stored presale signer. Buying is off and the supply is fully minted at this block, but the owner can reopen the sale. If the signer's account takes real code its signatures stop counting until the owner replaces it; an EIP-7702 delegation still works.

## Evidence

- [Source](https://etherscan.io/address/0x28b19a2885b68613d89c4e38eaf5cf3849978d70#code) recovers the signer with ECDSA and compares it with the stored presale address; no ERC-1271 call exists.
- [Source](https://etherscan.io/address/0x28b19a2885b68613d89c4e38eaf5cf3849978d70#code) shows setCustomerAddresses, callable only by the owner, which overwrites the stored presale signer.
- The stored presale signer [0x8ea9…b6a9](https://etherscan.io/address/0x8ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9) has no code at block 26,438,999, and the owner is a live account.

## Reviewer notes

### Mechanism

buyPresale (HyperMintERC721.sol lines 170-176) requires allowBuy, block.timestamp >= presaleDate, then isMessageSignedByPresaleAddress (lines 178-181): it hashes address(this) and msg.sender, recovers with ecrecover over the personal-sign digest and compares the result with the stored presaleAddress (slot 21 = 0x8ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9, also customerAddress in slot 20). Neither ERC-1271 selector is in the runtime code. setCustomerAddresses (lines 108-111, onlyOwner) overwrites presaleAddress; the signer address is also customerAddress, which can call transferContractOwnership (lines 183-186) to become owner. At the block allowBuy is false, supply and totalSupply are 3, and presaleDate and saleCloseDate are 0; the owner 0xc6b0562605d35ee710138402b878ffe6f2e23807 is an EOA with nonce 579, and setAllowBuy (lines 113-115) plus setTokenData (lines 100-106) can reopen the sale. Under EIP-8151 ecrecover returns nothing for an account with real code, so once 0x8ea95bdc... takes real code its signatures stop matching and buyPresale reverts 'Not authorised' until the owner replaces the signer; an EIP-7702 delegation still recovers. The owner key is checked only as msg.sender in onlyOwner, never recovered, so the old rule-based note about the owner does not describe the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code, and isMessageSignedByPresaleAddress only calls ecrecover.
- Ruled out: a fixed gas amount: ecrecover is called with all gas forwarded, and the dossier lists no replays or recoveries for this address.
- Ruled out: a closed path: the sale is dormant at the block (allowBuy false, supply 3 = totalSupply 3, presaleDate and saleCloseDate 0), but the owner is a live EOA (nonce 579) and setAllowBuy and setTokenData can reopen it.
- Ruled out: the old note's mechanism (the owner key): onlyOwner checks msg.sender == owner(), never recovers it; the recovered key is presaleAddress, which is what EIP-8151 affects.
- Ruled out: a later on-chain re-check: the signature is checked in the same buyPresale call that uses it, so this is not PQ-15.
- Ruled out: a direct path for the signer itself: the signer has no function it can call to authorise a buyer; the owner can mint via mintBatch and buyers can call buy when the owner opens the public sale, but neither is the signer acting directly, so this stays a stored-key notice.
- Ruled out: the one other address the row records running this code: not read here; each copy is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
