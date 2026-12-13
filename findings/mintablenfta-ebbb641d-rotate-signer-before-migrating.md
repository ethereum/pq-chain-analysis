---
id: mintablenfta-ebbb641d-rotate-signer-before-migrating
format: 2
title: Mint stops for buyers if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The mint stops for buyers if the signing key's account takes real code, and the owner can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  name: MintableNFTa
  code: verified
  code_url: https://etherscan.io/address/0xebbb641dfe14805939b6cc25d2a90c93bd6a2021#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce5430bc6b06f9b17412e635c4069724210ff292'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 64
impact: liveness
action: Keep the signing key's account free of real code, or replace the key with setVerifyAddress before it takes
  code.
evidence_level: source
checks:
- id: recover
  source: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  file: MintableNFTa.sol
  line: 705
  has: address signatory = ecrecover(digest, v, r, s);
  says: the mint signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: nullsig
  source: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  file: MintableNFTa.sol
  line: 707
  has: require(signatory != address(0), "INVALID_SIG");
  says: a recovery that returns nothing reverts the mint
  for:
  - what
- id: compare
  source: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  file: MintableNFTa.sol
  line: 1029
  has: if(getSignatory(hash,v,r,s) == verifyAddress){
  says: the recovered address is compared with the stored verifyAddress
  for:
  - evidence-1
  - justification
  - what
- id: storedkey
  source: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  file: MintableNFTa.sol
  line: 681
  has: address public verifyAddress;
  says: verifyAddress is a stored address
  for:
  - what
- id: mintreq
  source: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  file: MintableNFTa.sol
  lines:
  - 1062
  - 1068
  has: require(verifyMint(sender,stage,mintCount,maxCount,stageCount,mintPrice,expire,v,_r,_s),"invalid sig");
  says: mint refuses the call unless verifyMint returns true
  for:
  - what
- id: setter
  source: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  file: MintableNFTa.sol
  lines:
  - 1042
  - 1044
  has: function setVerifyAddress(address _addr) public onlyOwner{
  says: setVerifyAddress writes the key and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keyzero
  call: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  fn: verifyAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signing key is set at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  fn: owner()(address)
  is: '0xce5430bc6b06f9b17412e635c4069724210ff292'
  says: the owner that can set the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0xce5430bc6b06f9b17412e635c4069724210ff292'
  is: empty
  says: the owner has no code, so it can send the setter transaction
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xce5430bc6b06f9b17412e635c4069724210ff292'
  is: 46
  says: the owner has sent 46 transactions
  for:
  - evidence-2
- id: supply
  call: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  fn: totalSupply()(uint256)
  is: 3421
  says: 3,421 tokens are minted at the block
  for:
  - evidence-3
- id: cap
  call: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  fn: maxSupply()(uint256)
  is: 7777
  says: the supply cap is 7,777 tokens
  for:
  - evidence-3
- id: mintnokey
  call: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  from: '0x347fae2540a677be21bb677bfe09265d7c3b3713'
  fn: mint(address,uint256,uint256,uint256,uint256,uint256,uint256,uint8,uint256,uint256)()
  args:
  - '0x347fae2540a677be21bb677bfe09265d7c3b3713'
  - 0
  - 1
  - 1
  - 1000000
  - 0
  - 2000000000
  - 27
  - '0x83c204334ce2b2576518134b8079ae0985fb436164c5eadc4660326942a50ebe'
  - '0x3795ad6c23623b09bf228d334350456f4eec607166884c26aa24ede45f99395d'
  reverts_with: invalid sig
  says: a valid mint signature is refused while the key is unset
  for:
  - what
- id: mintkey
  call: '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021'
  from: '0x347fae2540a677be21bb677bfe09265d7c3b3713'
  fn: mint(address,uint256,uint256,uint256,uint256,uint256,uint256,uint8,uint256,uint256)()
  args:
  - '0x347fae2540a677be21bb677bfe09265d7c3b3713'
  - 0
  - 1
  - 1
  - 1000000
  - 0
  - 2000000000
  - 27
  - '0x83c204334ce2b2576518134b8079ae0985fb436164c5eadc4660326942a50ebe'
  - '0x3795ad6c23623b09bf228d334350456f4eec607166884c26aa24ede45f99395d'
  is: 0x
  override:
    '0xebbb641dfe14805939b6cc25d2a90c93bd6a2021':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000347fae2540a677be21bb677bfe09265d7c3b3713'
  says: with that signer in the verifyAddress slot the same call mints
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ebbb641d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintableNFTa 0xebbb641d, verified source read at the block: the mint is the only signed path
    (mint to verifyMint to getSignatory) and it takes an ECDSA signature from a stored key; verifyAddress() is the
    zero address at the block, so the path is dormant, not closed, and setVerifyAddress (onlyOwner, owner a codeless
    account with nonce 46) can set a new key. The cap has room (3,421 of 7,777 minted); with a signer placed in
    the slot by a state-override call the same mint executes, while a valid signature against the zero slot reverts
    invalid sig. PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW: a key whose account takes real
    code stops every mint until it is replaced, and nothing fails with nobody migrating. The refuter re-read the
    path, the slot and the setter and agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the mint needs the stored signing key's ECDSA signature, the key is unset so the path is dormant, and setVerifyAddress is owner-only with a live owner."
  claims: "428ca8e1fd4943c7bf81c559902a7d8223b18f7241cd4ce42ee32e3707084570"
related: []
---

## What happens

Buyers mint these tokens with a signature from the contract's stored signing key. That key is unset today, so the mint is dormant; the owner can set a new one with setVerifyAddress. If the new key's account takes real code, the mint stops until it is replaced; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0xebbb641dfe14805939b6cc25d2a90c93bd6a2021#code) recovers the mint signer with ecrecover and accepts it when the recovered address equals the stored key.
- No key is stored at the block: verifyAddress() returns the zero address, and the [owner](https://etherscan.io/address/0xce5430bc6b06f9b17412e635c4069724210ff292) can set it with setVerifyAddress.
- The [supply cap](https://etherscan.io/address/0xebbb641dfe14805939b6cc25d2a90c93bd6a2021#code) leaves room: 3,421 of 7,777 tokens are minted, so the mint can run again once a key is set.

## Reviewer notes

### Mechanism

mint (MintableNFTa.sol, lines 1062-1080) requires msg.sender == tx.origin, the per-user, supply and stage caps, block.timestamp <= expire, and verifyMint; verifyMint (lines 1020-1035) rebuilds the payment digest and returns true only when getSignatory(...) equals verifyAddress; getSignatory (lines 697-709) calls the ecrecover precompile and reverts INVALID_SIG when it returns nothing. verifyAddress is a storage address (line 681), set in the constructor (line 1004) and by setVerifyAddress (lines 1042-1044, onlyOwner). _maxSupply (line 986) is written only in the constructor, so the supply cap cannot be raised; totalSupply is 3,421 of 7,777 at the block. The owner has no code and nonce 46, so it can call setVerifyAddress. The mint is dormant on an unset key, not closed: with a signer in the verifyAddress slot the same calldata mints, and without it the call reverts invalid sig.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code calls the ecrecover precompile directly and has no isValidSignature branch, so a signer with real code is not asked another way.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards all gas; the study's scan records no gas constant for this code.
- Ruled out: The supply cap: 3,421 of 7,777 tokens are minted at the block, so the cap does not stop the mint.
- Ruled out: A pause or a sale window: the code has no pause and no global start or end; expire is an argument of each signed voucher.
- Ruled out: The unset key: the card states it; setVerifyAddress (onlyOwner) has no zero check and the owner is a live account, so the path is dormant, not closed.
- Ruled out: Another mint path: _mint is reached only through _safeMint inside mint; the contract has no owner mint and no public mint.
- Ruled out: A replay under EIP-8151 alone: the dossier lists no replay for this code, and no gas amount is fixed in the code, so no failure with nobody migrating is shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
