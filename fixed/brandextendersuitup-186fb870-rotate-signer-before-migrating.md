---
id: brandextendersuitup-186fb870-rotate-signer-before-migrating
format: 2
title: NFT mints stop if the metadata signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  name: BrandExtenderSuitUp
  code: verified
  code_url: https://etherscan.io/address/0x186fb870f8f77a4390391614c6b61374ad69da77#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff3efd475907f5c6dc173fe42c2dd3a58ef740bf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the metadata signer with updateUriChanger before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  file: stl-contracts/security/VerifySignature.sol
  line: 34
  has: (address recovered,) = _ethSignedMessageHash.tryRecover(_signature);
  says: the signature is recovered with ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  file: contracts/BrandExtenderSuitUp.sol
  line: 129
  has: require(verifyEthHash(keccak256(toSign), data.signature) == uriChanger(), "Wrong metadata signer");
  says: the recovered address must equal the stored uriChanger
  for:
  - evidence-1
  - justification
  - what
- id: mintonly
  source: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  file: contracts/BrandExtenderSuitUp.sol
  lines:
  - 134
  - 138
  has: require(_validateMintRequest(data[i]), "Invalid mint request");
  says: mintDerived validates each signed request before minting
  for:
  - what
- id: signer
  storage: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  slot: 13
  is: '0x851438ecb37fae596dcd49bde643d170f3aa225b'
  says: the stored uriChanger, the signer of mint requests
  for:
  - notes
- id: signercode
  code: '0x851438ecb37fae596dcd49bde643d170f3aa225b'
  is: empty
  says: the signer is an account without code at the block
  for:
  - notes
- id: rotate
  source: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  file: stl-contracts/access/UriChangerBase.sol
  lines:
  - 29
  - 41
  has: function updateUriChanger(address newAddress) public virtual {
  says: updateUriChanger stores a new signer address
  for:
  - action
  - evidence-2
  - justification
- id: authrot
  source: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  file: contracts/BrandExtenderSuitUp.sol
  line: 75
  has: function _authorizeUpdateUriChanger(address newAddress) internal override onlyOwner {}
  says: only the owner may replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  fn: owner()(address)
  is: '0xff3efd475907f5c6dc173fe42c2dd3a58ef740bf'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xff3efd475907f5c6dc173fe42c2dd3a58ef740bf'
  is: 73
  says: the owner is a live key that has sent 73 transactions
  for:
  - notes
- id: parents
  call: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  fn: getParents()(address[])
  is:
  - '0x1a92f7381b9f03921564a437210bb9396471050c'
  says: Cool Cats is the one allowed parent collection
  for:
  - notes
- id: holders
  source: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  file: stl-contracts/tokens/extensions/SharedHolders.sol
  line: 17
  has: function setSharedTokenHolders(address[] calldata newAddresses) external {
  says: the owner can replace the list of shared holders
  for:
  - what
- id: holder1
  storage: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac802'
  is: '0xbc8dafeaca658ae0857c80d8aa6de4d487577c63'
  says: first of the two shared holders
  for:
  - notes
- id: holder2
  storage: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac803'
  is: '0x7e1edaea075075356ca8b6efed7fc89a308a36a8'
  says: second of the two shared holders
  for:
  - notes
- id: nholders
  storage: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  slot: 15
  is: 2
  says: the shared holder list has two entries
  for:
  - notes
- id: bal1
  call: '0x1a92f7381b9f03921564a437210bb9396471050c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbc8dafeaca658ae0857c80d8aa6de4d487577c63'
  is: 0
  says: the first shared holder owns no Cool Cats
  for:
  - what
- id: bal2
  call: '0x1a92f7381b9f03921564a437210bb9396471050c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e1edaea075075356ca8b6efed7fc89a308a36a8'
  is: 0
  says: the second shared holder owns no Cool Cats
  for:
  - what
- id: attempt
  call: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  fn: mintDerived((address,uint256,uint256,bytes,string)[])()
  args:
  - - - '0x1a92f7381b9f03921564a437210bb9396471050c'
      - 1
      - 1000000
      - '0xd56ad8dd9246e72d5d9893faea73f99dc8b6f78b8e126ee9fe941f214c132ffd1f6f9fb903f1918ed50a5e284b6e89c4032fb6794506b3a0db2c2fd631478f881c'
      - x
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x186fb870f8f77a4390391614c6b61374ad69da77':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: Shared Holder not owner
  says: with a test signer installed and its valid signature, a mint still reverts because no shared holder owns
    the parent
  for:
  - what
- id: badsig
  call: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  fn: mintDerived((address,uint256,uint256,bytes,string)[])()
  args:
  - - - '0x1a92f7381b9f03921564a437210bb9396471050c'
      - 1
      - 1000000
      - '0xd56ad8dd9246e72d5d9893faea73f99dc8b6f78b8e126ee9fe941f214c132ffd1f6f9fb903f1918ed50a5e284b6e89c4032fb6794506b3a0db2c2fd631478f881c'
      - x
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: Wrong metadata signer
  says: without the override the same request fails the signer check
  for:
  - notes
- id: start
  call: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  fn: getMintStartTime()(uint256)
  is: 0
  says: no mint start time is set
  for:
  - notes
- id: end
  call: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  fn: getMintEndTime()(uint256)
  is: 0
  says: no mint end time is set, so the window is open
  for:
  - notes
- id: authhold
  source: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  file: contracts/BrandExtenderSuitUp.sol
  line: 71
  has: function _authorizeSetSharedHolder(address[] calldata newAddresses) internal override onlyOwner {}
  says: only the owner may replace the shared holders
  for:
  - what
- id: mintcall
  source: '0x186fb870f8f77a4390391614c6b61374ad69da77'
  file: contracts/BrandExtenderSuitUp.sol
  line: 169
  has: _safeMint(to, ticketId);
  says: the one mint call, in _mintDerivedMulti, which only mintDerived calls
  for:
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
- who: r-186fb870, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Brand Extender SuitUp derived NFT: mints need an ECDSA signature of the stored uriChanger (no code,
    140 transactions), no ERC-1271; the live owner can replace it with updateUriChanger. Minting is dormant at the
    block (no shared holder owns a parent NFT) and the owner can reopen it. Migration notice, PQ-17, INFORMATIONAL;
    the author corrected the old note''s signer (uriChanger, not the owner). Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintDerived requires tryRecover == uriChanger (BrandExtenderSuitUp.sol:129, VerifySignature.sol:34), owner-only updateUriChanger (:75); dormancy shown by the attempt call reverting"
  claims: "e024ef06a7466f4a9a81253674563dcbdc3cc2452fe5a64cf282c8e7f2e2ddce"
related: []
---

## What happens

Derived NFTs are minted only with an ECDSA signature from one stored signer address. If that account takes real code, no mint passes; an EIP-7702 delegation keeps working. Minting is dormant: neither listed holder owns any of the allowed parent NFTs, and the owner can change that list.

## Evidence

- [mintDerived](https://etherscan.io/address/0x186fb870f8f77a4390391614c6b61374ad69da77#code) requires the recovered address to equal the stored signer.
- The [owner](https://etherscan.io/address/0xff3efd475907f5c6dc173fe42c2dd3a58ef740bf) can replace the signer with updateUriChanger.

## Reviewer notes

### Mechanism

mintDerived (BrandExtenderSuitUp.sol 134-148) calls _validateMintRequest for each request: the parent must be allowed (line 117), then verifyEthHash recovers the eth-signed hash of (this, sender, parent, tokenId, chainid, ticketId, tokenURI) with tryRecover (VerifySignature.sol 34) and requires it to equal uriChanger() (line 129), stored in slot 13 (0x8514...225b, an EOA with nonce 140). _mintDerivedMulti then checks the mint window (start and end both 0, so open) and that a listed shared holder owns the parent token (SharedHolders.sol 29) before _safeMint (line 169), the only mint call. updateUriChanger (UriChangerBase.sol 29-41) is onlyOwner (line 75); owner is the EOA 0xff3e...40bf (nonce 73). At the block the one allowed parent is Cool Cats and neither shared holder owns any, so mintDerived reverts; the owner can reopen it with setSharedTokenHolders, the signer with addParent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: VerifySignature only uses tryRecover (line 34), and the source has no isValidSignature.
- Ruled out: The old note said the signer is the owner: the code compares with uriChanger (slot 13, 0x8514...225b), a different EOA from the owner.
- Ruled out: A direct mint without a signature: _safeMint at line 169 is reached only from mintDerived; the signer still calls its onlyUriChanger setters directly after migrating.
- Ruled out: Path closed for good: no, a live owner can set new shared holders and the signer can add parents, so the card states dormancy.
- Ruled out: Shared holder 0xbc8d...7c63 holds an EIP-7702 delegation; it is not a signer and its code does not affect the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
