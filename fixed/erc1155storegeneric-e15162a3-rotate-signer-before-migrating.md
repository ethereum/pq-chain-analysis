---
id: erc1155storegeneric-e15162a3-rotate-signer-before-migrating
format: 2
title: Token store's presale signer must not move to real code once one is set
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no sale is in presale. A signer whose account takes real code is refused; the owner can
  replace it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  name: ERC1155StoreGeneric
  code: verified
  code_url: https://etherscan.io/address/0xdf52e9c5078412eb7c447c22017fb16dd3927274#code
  proxy_of: '0xdf52e9c5078412eb7c447c22017fb16dd3927274'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa21933cade73a3cc3a698c4a571deae424c716f3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any presale signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdf52e9c5078412eb7c447c22017fb16dd3927274'
  file: contracts/gravity_grade/ERC1155StoreGeneric.sol
  line: 497
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: buyTokensWithSignature recovers the buy signature with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xdf52e9c5078412eb7c447c22017fb16dd3927274'
  file: contracts/gravity_grade/ERC1155StoreGeneric.sol
  line: 498
  has: require(signer == s_signer, "INVALID__SIGNATURE");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: presalemod
  source: '0xdf52e9c5078412eb7c447c22017fb16dd3927274'
  file: contracts/gravity_grade/ERC1155StoreGeneric.sol
  lines:
  - 480
  - 480
  has: onlyPresale(saleId)
  says: buyTokensWithSignature runs only for a sale in presale
  for:
  - what
- id: presalereq
  source: '0xdf52e9c5078412eb7c447c22017fb16dd3927274'
  file: contracts/gravity_grade/ERC1155StoreGeneric.sol
  line: 134
  has: require(preSale[_id], "Sale not currently in presale status");
  says: onlyPresale requires the sale's presale flag
  for:
  - justification
  - what
- id: setter
  source: '0xdf52e9c5078412eb7c447c22017fb16dd3927274'
  file: contracts/gravity_grade/ERC1155StoreGeneric.sol
  lines:
  - 413
  - 416
  has: function setSigner(address _signer) external onlyOwner { require(_signer != address(0), "ADDRESS_ZERO");
    s_signer = _signer;
  says: the owner, alone, sets the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: toggle
  source: '0xdf52e9c5078412eb7c447c22017fb16dd3927274'
  file: contracts/gravity_grade/ERC1155StoreGeneric.sol
  lines:
  - 409
  - 411
  has: function toggleState(uint256 _saleId) external onlyGov { preSale[_saleId] = !preSale[_saleId];
  says: the owner or moderator switches a sale's presale flag
  for:
  - what
- id: gov
  source: '0xdf52e9c5078412eb7c447c22017fb16dd3927274'
  file: contracts/gravity_grade/ERC1155StoreGeneric.sol
  line: 114
  has: if (msg.sender != owner() && msg.sender != s_moderator) revert SG__NotGov(msg.sender);
  says: onlyGov admits the owner and the moderator
  for:
  - what
- id: ecr
  source: '0xdf52e9c5078412eb7c447c22017fb16dd3927274'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is Solidity's ecrecover, which forwards all gas
  for:
  - what
- id: salecount
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: s_saleId()(uint256)
  is: '7'
  says: seven sales were created
  for:
  - evidence-2
  - what
- id: presale1
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: preSale(uint256)(bool)
  args:
  - 1
  is: false
  says: sale 1 is not in presale
  for:
  - evidence-2
  - justification
  - what
- id: presale2
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: preSale(uint256)(bool)
  args:
  - 2
  is: false
  says: sale 2 is not in presale
  for:
  - evidence-2
  - justification
  - what
- id: presale3
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: preSale(uint256)(bool)
  args:
  - 3
  is: false
  says: sale 3 is not in presale
  for:
  - evidence-2
  - justification
  - what
- id: presale4
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: preSale(uint256)(bool)
  args:
  - 4
  is: false
  says: sale 4 is not in presale
  for:
  - evidence-2
  - justification
  - what
- id: presale5
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: preSale(uint256)(bool)
  args:
  - 5
  is: false
  says: sale 5 is not in presale
  for:
  - evidence-2
  - justification
  - what
- id: presale6
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: preSale(uint256)(bool)
  args:
  - 6
  is: false
  says: sale 6 is not in presale
  for:
  - evidence-2
  - justification
  - what
- id: presale7
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: preSale(uint256)(bool)
  args:
  - 7
  is: false
  says: sale 7 is not in presale
  for:
  - evidence-2
  - justification
  - what
- id: attempt
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: buyTokensWithSignature(address,address,uint256,uint256,uint256,address,bool,bool,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 1
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  - false
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: Sale not currently in presale status
  says: a signed buy reverts at the presale guard
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: owner()(address)
  is: '0xbc821c1b211fc71a2c9951e385dbbef15d6f105f'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xbc821c1b211fc71a2c9951e385dbbef15d6f105f'
  min: 10
  says: the owner account has sent transactions
  for:
  - action
  - justification
  - what
- id: moderator
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: s_moderator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no moderator is set
  for:
  - what
- id: paperkm
  call: '0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463'
  fn: paperKeyManager()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no Paper key manager is set
  for:
  - notes
- id: ownercode
  code: '0xbc821c1b211fc71a2c9951e385dbbef15d6f105f'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e15162a3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: ERC1155StoreGeneric proxy presale buys check a stored signer; no sale is in presale
    (dormant) and the live owner can setSigner and toggleState. Refuter agreed; the card was then trimmed to rest
    dormancy on the presale guard. LOW -> INFORMATIONAL.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer check, the fix path, the dormancy stated and the rating rest on passing checks of the code and the node at the block."
  claims: "ff1abdeb06d46c66f485312b097fe43787630126b96d1b2c7d2949110e7eb5a4"
related: []
---

## What happens

This token store sells presale units only to buyers who bring an ECDSA signature from a signer the owner sets. No sale is in presale and a signed buy reverts, so this path is dormant; the owner can reopen it. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working.

## Evidence

- [buyTokensWithSignature](https://etherscan.io/address/0xdf52e9c5078412eb7c447c22017fb16dd3927274#code) requires the ECDSA-recovered address to equal the stored signer; setSigner, owner only, replaces it.
- At the block [this store](https://etherscan.io/address/0xe15162a3ce2dc296e5e1f9bca9368edc1f8db463) has none of its seven sales in presale, and a signed buy reverts at the presale guard.

## Reviewer notes

### Mechanism

The proxy runs ERC1155StoreGeneric through its EIP-1967 slot. buyTokensWithSignature (lines 468-501) has onlyPresale(saleId) (lines 133-136), builds an EIP-712 hash of the sale id, the caller and the caller's nonce, recovers it with ECDSAUpgradeable.recover (line 497, Solidity ecrecover at line 173) and requires the result to equal the private s_signer (line 498) before _buyTokens. setSigner (lines 413-416, onlyOwner) sets s_signer; toggleState (lines 409-411, onlyGov: owner or moderator) flips a sale's presale flag. At block 26,438,999 there are seven sales, none in presale, the moderator is unset and the owner 0xbc82..105f is an account with no code that has sent transactions, so it can replace the signer and open a presale. Under EIP-8151 a signer whose account has real code recovers to nothing, so its signatures are refused until the owner sets another.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: line 498 compares the ECDSA recovery only.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls Solidity ecrecover (line 173), which forwards all gas.
- Ruled out: a closed path: no sale is in presale and a signed buy reverts at the presale guard, but the live owner can call setSigner and toggleState, so the path can reopen.
- Ruled out: a direct path during presale: buyTokens, buyTokensWithERC1155 and onPaper carry onlyPublicSale, so in presale the signature is the only way to buy; outside presale those functions sell without a signature.
- Ruled out: the onlyPaper modifier and paperKeyManager: no function uses onlyPaper, and paperKeyManager is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
