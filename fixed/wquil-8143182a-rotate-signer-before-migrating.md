---
id: wquil-8143182a-rotate-signer-before-migrating
format: 2
title: wQUIL mint signer, its owner, must be rotated before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can first hand ownership to a key that
  can sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8143182a775c54578c8b7b3ef77982498866945d'
  name: wQUIL
  code: verified
  code_url: https://etherscan.io/address/0x8143182a775c54578c8b7b3ef77982498866945d#code
  copies: 1
  admin: '0xe35f2aae042640d56c50b3c1b90baf7d59c7cacc'
value:
  usd: 5388
  basis: held
activity: {}
impact: liveness
action: Hand ownership with setOwner to an account without real code, or mint only by mintTo, before moving the
  owner's account to real code.
evidence_level: source
checks:
- id: name
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: symbol()(string)
  is: wQUIL
  says: the token's symbol is wQUIL
  for:
  - what
- id: owner
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: owner()(address)
  is: '0xe35f2aae042640d56c50b3c1b90baf7d59c7cacc'
  says: the owner, who alone signs mint requests
  for:
  - what
- id: owner-code
  code: '0xe35f2aae042640d56c50b3c1b90baf7d59c7cacc'
  is: empty
  says: the owner has no code, so it can sign today
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xe35f2aae042640d56c50b3c1b90baf7d59c7cacc'
  is: 3
  says: 'the owner has nonce 3: a live key'
  for:
  - notes
- id: src-msig
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  line: 57
  has: signer = _processRequest(_req, _signature);
  says: mintWithSignature verifies the request before minting
  for:
  - evidence-1
  - what
- id: src-verify
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC20.sol'
  lines:
  - 27
  - 28
  has: "signer = _recoverAddress(_req, _signature);\n        success = !minted[_req.uid] && _canSignMintRequest(signer);"
  says: verify recovers the request's signer and asks whether it may sign
  for:
  - evidence-1
  - what
- id: src-recover
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC20.sol'
  line: 52
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: oz-zero
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: "address signer = ecrecover(hash, v, r, s);\n        if (signer == address(0)) {\n            return (address(0),\
    \ RecoverError.InvalidSignature);"
  says: an empty ecrecover answer is treated as an invalid signature
  for:
  - what
- id: src-cansign
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  lines:
  - 75
  - 76
  has: "function _canSignMintRequest(address _signer) internal view virtual override returns (bool) {\n        return\
    \ _signer == owner();"
  says: a mint request's recovered signer must be the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: src-pay
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  line: 98
  has: CurrencyTransferLib.transferCurrency(_currency, msg.sender, saleRecipient, _price);
  says: a request's price is paid by the caller to the sale recipient
  for:
  - notes
- id: src-setowner
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/extension/Ownable.sol'
  lines:
  - 41
  - 45
  has: function setOwner(address _newOwner) external override {
  says: setOwner installs a new owner when the caller may set it
  for:
  - action
  - justification
  - what
- id: src-cansetowner
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 103
  - 104
  has: "function _canSetOwner() internal view virtual override returns (bool) {\n        return msg.sender == owner();"
  says: the owner as caller may set a new owner
  for:
  - action
  - justification
- id: setowner-owner
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  data: '0x13af40350000000000000000000000000000000000000000000000000000000000001234'
  from: '0xe35f2aae042640d56c50b3c1b90baf7d59c7cacc'
  is: 0x
  at: 26538999
  says: the owner can still hand over ownership with setOwner today
  for:
  - action
  - justification
- id: src-mintto
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 49
  - 53
  has: "function mintTo(address _to, uint256 _amount) public virtual {\n        require(_canMint(), \"Not authorized\
    \ to mint.\");"
  says: mintTo mints for an allowed caller and takes no payment
  for:
  - action
- id: src-canmint
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 93
  - 94
  has: "function _canMint() internal view virtual returns (bool) {\n        return msg.sender == owner();"
  says: only the owner as caller may use mintTo
  for:
  - action
- id: mintto-owner
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  data: '0x449a52f800000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe35f2aae042640d56c50b3c1b90baf7d59c7cacc'
  is: 0x
  says: the owner can mint directly with mintTo at the block
  for:
  - action
- id: no-1271
  bytecode: '0x8143182a775c54578c8b7b3ef77982498866945d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8143182a775c54578c8b7b3ef77982498866945d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: last-sm-log
  logs: '0x8143182a775c54578c8b7b3ef77982498866945d'
  topic: '0xc4d88b1adde72eb5acf63f3e219ef5b223262233acf507c3b171277c91973c67'
  from: 21810000
  to: 21811999
  count: 1
  says: one signed mint in blocks 21,810,000-21,811,999, the last found
  for:
  - evidence-2
  - what
- id: last-sm-tx
  tx: '0x4c85b05eb2b7d9a679ff7b917fd529aed0f539c63335c4c19966a9c0f8983424'
  to: '0x8143182a775c54578c8b7b3ef77982498866945d'
  ok: true
  says: the last signed mint found, at block 21,810,819 on 2025-02-09
  for:
  - evidence-2
  - what
- id: supply
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: totalSupply()(uint256)
  is: '90228540037313198'
  says: 902,285,400.37313198 wQUIL are minted at the block
  for:
  - notes
- id: supply-now
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: totalSupply()(uint256)
  is: '90228540037313198'
  at: 26538999
  says: the supply is unchanged at block 26,538,999
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8143182a775c54578c8b7b3ef77982498866945d'
  is: 5393440000
  says: the token's own address holds 5,393.44 USDT
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8143182a-rot, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''wQUIL mints to whoever submits a request its owner signed'' is false: the code mints
    to the receiver named in the request (_req.to, ERC20SignatureMint lines 59 and 65), whoever submits it. Write:
    ''wQUIL mints to the receiver named in a request its owner signed, whoever submits it, checked by ECDSA alone;
    the last such mint found was on 2025-02-09.'' (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (wQUIL, the in-use copy of QAT''s code). mintWithSignature mints to the
    receiver named in a request owner() 0xe35f...cacc signed (ECDSA only), whoever submits it; 104,122 signed mints
    (bridge claims), last found 2025-02-09; the code can charge a price mintTo cannot, so PQ-17 not the automation
    ruling. INFORMATIONAL PQ-17, liveness. Refuter objected only to ''mints to whoever submits''; the reader applied
    the fix and resubmitted ACCEPTED.'
related: []
---

## What happens

wQUIL mints to the receiver named in a request its owner signed, whoever submits it, checked by ECDSA alone; the last found was on 2025-02-09. If the owner's account takes real code, its requests stop counting, unused ones included, until a new owner signs them; an EIP-7702 delegation still works.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x8143182a775c54578c8b7b3ef77982498866945d#code) recovers the request's signer with ECDSA and accepts it only if it is the owner; the code has no ERC-1271 selector.
- [The last signed mint found](https://etherscan.io/tx/0x4c85b05eb2b7d9a679ff7b917fd529aed0f539c63335c4c19966a9c0f8983424) was submitted by its receiver on 2025-02-09.

## Reviewer notes

### Mechanism

wQUIL (Wrapped QUIL, verified) is a thirdweb ERC20SignatureMint token. mintWithSignature (ERC20SignatureMint lines 50-68) lets any caller submit a mint request: verify (SignatureMintERC20 lines 27-28) recovers its EIP-712 hash with OpenZeppelin ECDSA (line 52), which reverts when ecrecover gives the zero address, and accepts it only if the signer is owner() (ERC20SignatureMint lines 75-76) and the uid is unused; the call then collects the request's price from the caller to the sale recipient (lines 62, 85-99) and mints the quantity to req.to. The owner 0xe35f2aae042640d56c50b3c1b90baf7d59c7cacc has no code and nonce 3; setOwner (Ownable lines 41-45, allowed to the owner by ERC20Base lines 103-104) replaces it, and the owner can also mint directly with mintTo (ERC20Base lines 49-53, 93-94), which takes no payment. Since the owner is the signer, an owner that moves to real code can still call setOwner; requests it signed before stop recovering and need re-signing by the new owner (or a direct mintTo). A scan of all this token's logs in 2,000-block windows from its creation at block 19,858,699 to block 26,538,999 (not re-runnable as one check) found 104,122 TokensMintedWithSignature events, all signed by this owner, all with price 0, from 2024-05-13 to block 21,810,819 (2025-02-09), and no TokensMinted (mintTo) event; the supply is unchanged at block 26,538,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the operator-automation ruling: every signed mint found was free, which the owner's mintTo could match, but the code also lets a request charge the caller a price (ERC20SignatureMint line 98), a buyer's act mintTo cannot do; as for bridge claims, the owner re-signs pending requests after rotating, so it is a notice, not a rated finding.
- Ruled out: a path closed for good: the owner, an account without code, can still sign requests and call setOwner at block 26,538,999; the signed path is dormant, not closed.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor 0x20c13b0b; its only delegatecall is Multicall's call into this contract itself.
- Ruled out: the permit, checked against each holder rather than the owner, is the separate signed-shortcut-lost row on this address.
- Ruled out: the 5,393.44 USDT held at the token's own address: neither the signed mint nor mintTo moves it; the only currency transfer in the code takes the price from the caller (ERC20SignatureMint line 98).
- Ruled out: a conflict with filed cards: contract-b395c7f6-rotate-signer-before-migrating (Quil Qat, same code) judges the owner-signed mint the same way.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
