---
id: roomzcollectoredition-62906f76-rotate-signer-before-migrating
format: 2
title: Roomz Collectors Edition mint signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the signer's account takes real code; a manager can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62906f76a36ac0121440530187fea428a30b220e'
  name: RoomzCollectorEdition
  code: verified
  code_url: https://etherscan.io/address/0x62906f76a36ac0121440530187fea428a30b220e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2a1836814d5fafaf5b1ab2073b22f154c9ca5a53'
value:
  usd: 15
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the mint signer with setSigner before the signer key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x62906f76a36ac0121440530187fea428a30b220e'
  file: R2S-Collection.sol
  line: 76
  has: return signer == data.toEthSignedMessageHash().recover(signature);
  says: the ECDSA-recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x62906f76a36ac0121440530187fea428a30b220e'
  file: R2S-Collection.sol
  lines:
  - 45
  - 56
  has: require(_isValidSignature(signature, id), "Signature Invalid");
  says: mint requires the signer's signature
  for:
  - justification
  - what
- id: signerslot
  storage: '0x62906f76a36ac0121440530187fea428a30b220e'
  slot: '0xa'
  is: '0x000000000000000000000000a4753b764885142d21856f8b3b30326eb83a599e'
  says: the stored signer is 0xa4753b76...
  for:
  - what
- id: signercode
  code: '0xa4753b764885142d21856f8b3b30326eb83a599e'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: setter
  source: '0x62906f76a36ac0121440530187fea428a30b220e'
  file: R2S-Collection.sol
  lines:
  - 120
  - 122
  has: function setSigner(address _signer) external onlyManagers
  says: a manager can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: managers
  source: '0x62906f76a36ac0121440530187fea428a30b220e'
  file: R2S-Collection.sol
  lines:
  - 102
  - 104
  has: function manageManagers(address _address, bool status) external onlyOwner
  says: the owner can name managers
  for:
  - action
- id: owner
  call: '0x62906f76a36ac0121440530187fea428a30b220e'
  fn: owner()(address)
  is: '0x2a1836814d5fafaf5b1ab2073b22f154c9ca5a53'
  says: the owner is 0x2a183681...
  for:
  - action
- id: ownercode
  nonce: '0x2a1836814d5fafaf5b1ab2073b22f154c9ca5a53'
  min: 23
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: owneremptycode
  code: '0x2a1836814d5fafaf5b1ab2073b22f154c9ca5a53'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: sale
  call: '0x62906f76a36ac0121440530187fea428a30b220e'
  fn: tokenData(uint256)(bool,uint256,uint256)
  args:
  - 1
  is:
  - false
  - 35000000000000000
  - 1
  says: the sale of token 1 is closed at the block
  for:
  - what
- id: toggle
  source: '0x62906f76a36ac0121440530187fea428a30b220e'
  file: R2S-Collection.sol
  line: 97
  has: function toggleSale(uint256 id) external onlyManagers
  says: managers can reopen a sale
  for:
  - what
- id: minttx
  tx: '0x03ea50ecf95b3071f19546146463807de4eb8248e11f5c2e33629b6e8172e851'
  to: '0x62906f76a36ac0121440530187fea428a30b220e'
  ok: true
  says: a signed mint of token 1 succeeded in 2023
  for:
  - what
- id: withdraw
  source: '0x62906f76a36ac0121440530187fea428a30b220e'
  file: R2S-Collection.sol
  lines:
  - 108
  - 116
  has: function withdraw() external onlyOwner
  says: the ETH held is sale proceeds the owner withdraws, with a share to the developers
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-62906f76, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RoomzCollectorEdition mints only with an ECDSA signature from one stored signer key (an account
    with no code at the block); no ERC-1271 path and a plain ecrecover. Managers replace the key with setSigner,
    and the live owner names managers. The token 1 sale is closed at the block and managers can reopen it, so the
    card states the path is dormant. Re-rated LOW to INFORMATIONAL (PQ-17): nothing breaks unless the signer''s
    account takes real code. Fix: replace the signer with setSigner first. Author and refuter agree; no correction
    by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires _isValidSignature against the stored signer (R2S-Collection.sol:51,76), setSigner is onlyManagers, and the card states that the sale is closed but managers can reopen it"
  claims: "97d2ffdbf3f4172391c9649e38628d6ff2ffa96f1576a9ff0099bc8c0b7fc91d"
related: []
---

## What happens

Public mints of this NFT collection need a signature from one stored signer key, checked with ECDSA. If that key's account takes real code, signed mints are refused; an EIP-7702 delegation keeps working. The sale of token 1, used by past signed mints, is closed; managers can reopen it.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x62906f76a36ac0121440530187fea428a30b220e#code) compares the ECDSA-recovered address with the stored signer; setSigner replaces it.

## Reviewer notes

### Mechanism

mint (R2S-Collection.sol lines 45-56) requires the sale flag of the token id, then _isValidSignature (lines 71-77), which recovers keccak256(msg.sender, id) as an eth-signed message with OpenZeppelin ECDSA.recover and compares it with the private stored signer (slot 10, 0xa4753b76..., an account with no code and nonce 0 at the block). Under EIP-8151 a signer account with real code recovers nothing, ECDSA.recover reverts, and mint fails. setSigner (lines 120-122) lets any manager replace the signer; manageManagers (lines 102-104) lets the owner, a live EOA (0x2a183681..., nonce 23), add managers, including itself. At the block tokenData(1) has status false (sale closed), price 0.035 ETH and limit 1; toggleSale and adjustData (managers) can reopen it. A 2023 mint transaction (0x03ea50ec...) called mint for token 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isValidSignature has none (line 76).
- Ruled out: a direct path for buyers: mintBatch (lines 63-68) is managers only, so a buyer cannot mint without the signature.
- Ruled out: a path closed for good: the sale of token 1 is closed, but managers can reopen it and the owner, a live EOA, can name managers.
- Ruled out: a rated issue: OpenZeppelin ECDSA calls the precompile with all gas, no fixed gas amount; no replay is listed for this code.
- Ruled out: the holdings: withdraw (lines 108-116) sends the ETH to the developers and the owner; the WETH it holds (0.0025) has no function to move it, which is unrelated to the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
