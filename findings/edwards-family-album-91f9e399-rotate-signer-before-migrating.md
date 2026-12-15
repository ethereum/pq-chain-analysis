---
id: edwards-family-album-91f9e399-rotate-signer-before-migrating
format: 2
title: Edwards Family Album's signed mints stop if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can first hand ownership to a key that
  signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91f9e399123905f293902d2cb44857fdc642e156'
  name: Edwards_Family_Album
  code: verified
  code_url: https://etherscan.io/address/0x91f9e399123905f293902d2cb44857fdc642e156#code
  copies: 1
  admin: '0xbebef50f6b36433f5c54de7294215aaf35f7b5e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership with setOwner to a key without real code, or keep an EIP-7702 delegation, before the owner
  takes real code.
evidence_level: executed
checks:
- id: open
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  data: '0x98a6e9930000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ff2196e71aff6a19306e677d9c3b065b19ffbf7aac29d0fc9d939e9c2f9c44354804214cc92829bb757774ea616dc48b4545c64fedf187601b271c3f1a2cd9881b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x91f9e399123905f293902d2cb44857fdc642e156':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: 'with a test key in the owner slot, a fresh request it signed mints at the block: no other guard stops it'
  for:
  - what
- id: open-bad
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  data: '0x98a6e9930000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ff2196e71aff6a19306e677d9c3b065b19ffbf7aac29d0fc9d939e9c2f9c44354804214cc92829bb757774ea616dc48b4545c64fedf187601b271c3f1a2cd9881b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: Invalid request
  says: the same request is refused with the real owner, since the test key is not the owner
  for:
  - what
- id: stub-1271
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  data: '0x98a6e9930000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ff2196e71aff6a19306e677d9c3b065b19ffbf7aac29d0fc9d939e9c2f9c44354804214cc92829bb757774ea616dc48b4545c64fedf187601b271c3f1a2cd9881b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
    '0x91f9e399123905f293902d2cb44857fdc642e156':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x00000000000000000000000000000000000000000000000000000000000000aa'
  reverts_with: Invalid request
  says: 'an owner with code that answers the ERC-1271 magic value is refused: it is never asked'
  for:
  - what
- id: sel-1271
  selector: '0x91f9e399123905f293902d2cb44857fdc642e156'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never calls the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-1271-legacy
  selector: '0x91f9e399123905f293902d2cb44857fdc642e156'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never calls the legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  fn: name()(string)
  is: Edwards Family Album
  says: the contract names itself Edwards Family Album
  for:
  - what
- id: owner
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  fn: owner()(address)
  is: '0xbebef50f6b36433f5c54de7294215aaf35f7b5e3'
  says: the owner at the block is 0xbebef50f
  for:
  - action
  - what
- id: owner-code
  code: '0xbebef50f6b36433f5c54de7294215aaf35f7b5e3'
  is: empty
  says: the owner's account has no code, so its ECDSA signature counts today
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xbebef50f6b36433f5c54de7294215aaf35f7b5e3'
  min: 4
  says: 'the owner has sent transactions: a live key'
  for:
  - what
- id: src-recover
  source: '0x91f9e399123905f293902d2cb44857fdc642e156'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC1155.sol'
  line: 52
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the request's signer is recovered from its EIP-712 hash with ECDSA
  for:
  - evidence-1
  - what
- id: src-ecrecover
  source: '0x91f9e399123905f293902d2cb44857fdc642e156'
  file: '@thirdweb-dev/contracts/openzeppelin-presets/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover
  for:
  - evidence-1
  - what
- id: src-verify
  source: '0x91f9e399123905f293902d2cb44857fdc642e156'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC1155.sol'
  line: 28
  has: success = !minted[_req.uid] && _canSignMintRequest(signer);
  says: a request passes only if its uid is unused and its signer may sign
  for:
  - what
- id: src-owner
  source: '0x91f9e399123905f293902d2cb44857fdc642e156'
  file: '@thirdweb-dev/contracts/base/ERC1155SignatureMint.sol'
  line: 99
  has: return _signer == owner();
  says: the signer that may sign mint requests is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: src-pay
  source: '0x91f9e399123905f293902d2cb44857fdc642e156'
  file: '@thirdweb-dev/contracts/base/ERC1155SignatureMint.sol'
  line: 125
  has: CurrencyTransferLib.transferCurrency(_currency, msg.sender, saleRecipient, totalPrice);
  says: the signed mint takes the request's price from the caller in the same call
  for:
  - notes
- id: src-setowner
  source: '0x91f9e399123905f293902d2cb44857fdc642e156'
  file: '@thirdweb-dev/contracts/extension/Ownable.sol'
  line: 40
  has: _setupOwner(_newOwner);
  says: setOwner installs a new owner when the caller may set it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-cansetowner
  source: '0x91f9e399123905f293902d2cb44857fdc642e156'
  file: '@thirdweb-dev/contracts/base/ERC1155Base.sol'
  line: 246
  has: return msg.sender == owner();
  says: the owner as caller may set a new owner
  for:
  - action
  - evidence-2
- id: setowner-owner
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  data: '0x13af40350000000000000000000000000000000000000000000000000000000000001234'
  from: '0xbebef50f6b36433f5c54de7294215aaf35f7b5e3'
  is: 0x
  says: the owner can hand over ownership with setOwner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setowner-other
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  data: '0x13af40350000000000000000000000000000000000000000000000000000000000001234'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: Not authorized
  says: setOwner from another account reverts Not authorized
  for:
  - action
- id: mintto-owner
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  data: '0xb03f452800000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbebef50f6b36433f5c54de7294215aaf35f7b5e3'
  is: 0x
  says: the owner can mint directly with mintTo at the block, with no signature
  for:
  - what
- id: src-canmint
  source: '0x91f9e399123905f293902d2cb44857fdc642e156'
  file: '@thirdweb-dev/contracts/base/ERC1155Base.sol'
  line: 241
  has: return msg.sender == owner();
  says: mintTo is allowed for the owner as caller and takes no payment
  for:
  - what
- id: supply
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  fn: totalSupply(uint256)(uint256)
  args:
  - '0'
  is: '1'
  says: one copy of token 0 exists at the block
  for:
  - notes
- id: next-id
  call: '0x91f9e399123905f293902d2cb44857fdc642e156'
  fn: nextTokenIdToMint()(uint256)
  is: '1'
  says: token 0 is the only token id created so far
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91f9e399123905f293902d2cb44857fdc642e156'
  is: '0'
  says: the contract holds no ETH at the block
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
- who: r-91f9e399, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: PQ-17, not PQ-19, since the owner''s mintTo takes no payment and the signed mint
    does (as ruled on the Quil Qat card); live, ECDSA-only, the owner can rotate with setOwner. INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-only ECDSA signed mint (ERC1155SignatureMint:99, ECDSA:169) is live per the open/open-bad/stub-1271 calls, and setOwner from the owner succeeds at the block"
  claims: "d952d04d9a66fc2a983fc27de55e2de4e2f954e9c822f5b35ed14a585ba65f09"
related: []
---

## What happens

Edwards Family Album mints to any caller with an owner-signed request, checked with ECDSA; this path is live at the block. If the owner's account takes real code, its requests stop counting; EIP-7702 delegations still work. The owner can also mint unpaid with mintTo and pass ownership with setOwner.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x91f9e399123905f293902d2cb44857fdc642e156#code) recovers the request's signer with ecrecover and accepts it only if it is the owner; no ERC-1271 call.
- [setOwner](https://etherscan.io/address/0x91f9e399123905f293902d2cb44857fdc642e156#code) lets the owner, an account with no code at the block, hand ownership to another key.

## Reviewer notes

### Mechanism

mintWithSignature (ERC1155SignatureMint lines 49-88) lets any caller submit a mint request. verify (SignatureMintERC1155 line 28) recovers its EIP-712 hash with ECDSA (line 52, ecrecover at ECDSA line 169) and accepts it only if the uid is unused and the signer is owner() (line 99). The call takes the request's price from the caller (line 125) and mints to req.to. Each request carries its own time window and uid. With a test key written into the owner slot, a fresh request it signed mints at the block; with the real owner it reverts Invalid request. An owner with code that answers the ERC-1271 magic value is refused, and neither isValidSignature selector is in the code. The owner 0xbebef50f6b36433f5c54de7294215aaf35f7b5e3 has no code and nonce 4 or more. setOwner (Ownable line 40, allowed for the owner by ERC1155Base line 246) succeeds from the owner and reverts Not authorized from another account. mintTo (ERC1155Base line 241) lets the owner mint without a signature or payment. One copy of token 0 exists and nextTokenIdToMint is 1. The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the same act: mintTo mints for the owner as caller but cannot take a buyer's payment in the same call (line 125), so the paid signed mint is a separate act and this is not a signed shortcut.
- Ruled out: an ERC-1271 path: a stub owner with code that returns the magic value is refused (Invalid request); neither selector is in the code.
- Ruled out: a closed path: a fresh request signed by a key in the owner slot mints at the block, so no flag, window or cap blocks it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
