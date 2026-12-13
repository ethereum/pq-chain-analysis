---
id: erc721coreinitializable-0985d604-rotate-signer-before-migrating
format: 2
title: Mint signers must rotate their key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code stops recovering, and the owner can grant the minter role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  name: ERC721CoreInitializable
  code: verified
  code_url: https://etherscan.io/address/0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b#code
  proxy_of: '0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b'
  copies: 59
  family: 21dc10a7c8398e79997c21309df9c87d
  admin: '0x6f14929de98bd8c044f7287d9ba33aac710c40c6'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a replacement key and revoke it from the old key before the old key's account takes
  real code.
evidence_level: executed
checks:
- id: proxy-code
  code: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  is: contract
  bytes: 44
  says: the address runs 44 bytes of code, a proxy that delegatecalls a fixed implementation
  for:
  - notes
- id: impl-code
  bytecode: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  has: 73c75f0ea874c8f7a9493ca9d5a7d354359bf0e79b
  says: the proxy's code holds the implementation address as a constant and forwards every call to it
  for:
  - proxy_of
- id: impl-domain
  call: '0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - ERC721Core
  - '1'
  - 1
  - '0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the implementation is a live contract at that address, answering with the EIP-712 domain this code uses
  for:
  - proxy_of
- id: recover
  source: '0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b'
  file: src/core/token/ERC721Base.sol
  lines:
  - 213
  - 217
  has: ).recover(signature);
  says: mintWithSignature recovers the signer from the EIP-712 mint request with ECDSA
  for:
  - evidence-1
  - what
- id: handoff
  source: '0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b'
  file: src/core/token/ERC721Base.sol
  line: 224
  has: _beforeMintWithSignature(to, tokenId, amount, data, signer);
  says: the recovered signer is passed to the mint-with-signature callback
  for:
  - evidence-1
  - what
- id: ecdsa-revert
  source: '0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 72
  - 73
  has: if iszero(returndatasize())
  says: when the precompile returns nothing the recovery reverts with InvalidSignature instead of returning an address
  for:
  - what
- id: bad-sig
  call: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  fn: mintWithSignature(address,uint256,string,bytes,bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - ''
  - 0x
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: '0x8baa579f'
  says: a signature that recovers nothing makes the mint revert, as a signature from an account with real code would
  for:
  - what
- id: sig-role
  call: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  fn: mintWithSignature(address,uint256,string,bytes,bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - ''
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - '0x7325350d30b672647274080d0686858fbb2896c8bb85e073e11c7d778761b32d5890526d181d957a10ecffa819586a022e119fdfb23601f778d2819811786adf1b'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: '0x14bc6d32'
  says: a valid signature from an address without the minter role is refused with ClaimableSignatureMintUnauthorized
  for:
  - evidence-2
  - justification
  - what
- id: role-gate
  call: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  fn: mintWithSignature(address,uint256,string,bytes,bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - ''
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - '0x7325350d30b672647274080d0686858fbb2896c8bb85e073e11c7d778761b32d5890526d181d957a10ecffa819586a022e119fdfb23601f778d2819811786adf1b'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x0985d60418207d6802ab920cc9cebdbbfc746576':
      stateDiff:
        '0xd337aa472b57141ebf7a2c0153ebfee24bbd379db1b5593c887548363f94dacf': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xa04a11a5'
  says: with the role set in an override the same call passes the role check and reverts later on the window
  for:
  - evidence-2
- id: minter-role
  source: '0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b'
  file: src/Role.sol
  line: 10
  has: _MINTER_ROLE = 1 << 0;
  says: the minter role is bit 0 of the stored role set
  for:
  - action
  - what
- id: role-setter
  source: '0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b'
  file: lib/solady/src/auth/OwnableRoles.sol
  lines:
  - 202
  - 210
  has: function revokeRoles(address user, uint256 roles) public payable virtual onlyOwner
  says: grantRoles and revokeRoles replace a key's roles, and only the owner can call them
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  fn: owner()(address)
  is: '0x6f14929de98bd8c044f7287d9ba33aac710c40c6'
  says: the owner that can grant and revoke the minter role
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: owner-code
  code: '0x6f14929de98bd8c044f7287d9ba33aac710c40c6'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: owner-live
  nonce: '0x6f14929de98bd8c044f7287d9ba33aac710c40c6'
  is: 543
  says: the owner's account has sent transactions, so it can still call the role functions
  for:
  - action
  - justification
  - what
- id: owner-roles
  call: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  fn: rolesOf(address)(uint256)
  args:
  - '0x6f14929de98bd8c044f7287d9ba33aac710c40c6'
  is: 0
  says: the owner holds no role at the block, the minter role included
  for:
  - what
- id: minted
  call: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  fn: totalMinted()(uint256)
  is: 0
  says: no token has ever been minted
  for:
  - what
- id: claim
  call: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  fn: getClaimCondition()((uint256,bytes32,uint256,address,uint256,uint48,uint48,string))
  is:
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0
  - ''
  says: 'the public claim condition is unset: no supply, no price and no window'
  for:
  - what
- id: name
  source: '0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b'
  file: src/core/token/ERC721CoreInitializable.sol
  line: 7
  has: contract ERC721CoreInitializable is ERC721Base, Initializable {
  says: the verified source names the contract this address runs
  for:
  - name
- id: sale
  call: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  fn: getSaleConfig()(address)
  is: '0x6f14929de98bd8c044f7287d9ba33aac710c40c6'
  says: mint proceeds go to the owner, so the money that flows here is the operator's
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: module-selector
  selector: '0xe96742b5cf7302b8a1bd348248515c403696bb14'
  fn: beforeMintWithSignatureERC721(address,uint256,uint256,bytes,address)
  says: the module implements the mint-with-signature callback this contract calls
  for:
  - notes
- id: module-error
  bytecode: '0xe96742b5cf7302b8a1bd348248515c403696bb14'
  has: 14bc6d32
  says: the module's code carries the error it reverts with
  for:
  - notes
- id: module-src
  ref: https://github.com/thirdweb-dev/modular-contracts/blob/be6f40aa51b892eeeb4b870246927fd80c6863ce/src/module/token/minting/ClaimableERC721.sol
  says: the mint module's source at the commit whose file hash matches the metadata hash its code carries
  for:
  - evidence-2
  - what
- id: modules
  call: '0x0985d60418207d6802ab920cc9cebdbbfc746576'
  fn: getInstalledModules()((address,(bool,bytes4[],bytes4[],bytes4[],(bytes4,uint256)[]))[])
  is:
  - - '0xe96742b5cf7302b8a1bd348248515c403696bb14'
    - - true
      - - '0x80ac58cd'
      - []
      - - '0x765e8093'
        - '0x0daf9328'
      - - - '0xcea943ee'
          - 0
        - - '0xd29a3628'
          - 2
        - - '0x30a63e11'
          - 0
        - - '0xac0c12f4'
          - 1
  - - '0xc4f660758f0fb8b0f80a8019015fa33c27cd5084'
    - - false
      - - '0x80ac58cd'
      - - '0x49064906'
      - - '0xcfc0cb96'
        - '0x2d09334d'
      - - - '0xbfa2f36e'
          - 1
        - - '0x33cfcb9f'
          - 2
        - - '0xe6c23512'
          - 0
        - - '0xe034558b'
          - 0
        - - '0x3b1475a7'
          - 0
        - - '0x44ec3c07'
          - 0
  - - '0xe258f07518aed001f5a6ca386e4c65f216845e20'
    - - true
      - - '0x80ac58cd'
      - - '0x2a55205a'
        - '0xad0d7f6c'
        - '0xa07d229a'
      - - '0x1b9e8fe4'
      - - - '0x2a55205a'
          - 0
        - - '0xb24f2d39'
          - 0
        - - '0x4cc157df'
          - 0
        - - '0x098144d4'
          - 0
        - - '0x0d705df6'
          - 0
        - - '0x91d14854'
          - 0
        - - '0x93d79445'
          - 2
        - - '0xab8e8c44'
          - 2
        - - '0xa9fc664e'
          - 2
  says: the installed modules, with the mint module registered for the mint-with-signature callback and the public
    claim condition
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0985d604, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC721CoreInitializable clone 0x0985d604: a PQ-17 migration notice, kept as a candidate. The 44-byte
    proxy delegatecalls 0xc75f0ea8; mintWithSignature recovers the signer (ERC721Base.sol 217/224) and the ClaimableERC721
    module 0xe96742b5 requires the signer to hold the stored minter role, while grantRoles and revokeRoles are onlyOwner
    and the owner 0x6f14929d… is a live EOA (nonce 543) that can move the role to a new key. No ERC-1271 in either
    contract. The collection is dormant: totalMinted 0, the claim condition unset, the owner holds no role, 0 ETH,
    sale recipient is the owner. Which accounts hold the minter role cannot be read within the gateway''s log window,
    so the card names no specific signer and keeps that question open; evidence level is executed because the module
    is unverified and the role check was shown by calls, one with the role slot overridden. INFORMATIONAL, PQ-17.
    The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the 44-byte proxy delegatecalls 0xc75f0ea8, mintWithSignature recovers the signer and the module requires the stored minter role (shown by a call with the role slot overridden passing and a roleless signer refused), grantRoles and revokeRoles are onlyOwner with a live owner, there is no ERC-1271 path, and the collection is dormant with totalMinted 0 and the owner holding no role. A signer whose account takes real code loses the path until the role is moved, which is the PQ-17 notice; the card keeps the identity of the role holders open as a question, which is allowed for a candidate."
  claims: "2d814bda5c1b023148721ba7809b2e144d4a70d5dcfb5403f31ae60f237541af"
related: []
---

## What happens

This NFT contract mints on a signature and accepts it only from an address holding the stored minter role. A signer whose account takes real code stops recovering, so its mints revert; the owner can move the role to a new key. No token has been minted, the sale is unset and the owner holds no role.

## Evidence

- The [verified source](https://etherscan.io/address/0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b#code) recovers the signer at line 217 and hands it to the mint callback at line 224.
- The [mint module](https://github.com/thirdweb-dev/modular-contracts/blob/be6f40aa51b892eeeb4b870246927fd80c6863ce/src/module/token/minting/ClaimableERC721.sol) refuses signers without the role.
- The [role functions](https://etherscan.io/address/0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b#code) that grant and revoke it are onlyOwner.

## Reviewer notes

### Mechanism

The proxy at this address runs the verified ERC721CoreInitializable code at 0xc75f0ea874c8f7a9493ca9d5a7d354359bf0e79b. mintWithSignature (ERC721Base.sol 206-226) recovers the signer from the EIP-712 mint request with Solady ECDSA and passes it to the mint-with-signature callback, which the installed ClaimableERC721 module (0xe96742b5cf7302b8a1bd348248515c403696bb14) answers by delegatecall: it reverts with ClaimableSignatureMintUnauthorized unless OwnableRoles(address(this)).hasAllRoles(signer, 1). That role bitmap is written by grantRoles and revokeRoles, both onlyOwner; the owner is 0x6f14929de98bd8c044f7287d9ba33aac710c40c6, an account with no code whose nonce is 543, so it can replace the key. Solady's recover reverts with InvalidSignature when the precompile returns nothing, which is what EIP-8151 makes it do for a recovered account with real code. Nothing has been minted and the public claim condition is zero, so the signed path is dormant, not closed: the owner can grant the role and set the claim condition.

### Checks

- Header facts: this address alone, at block 26,438,999; 59 addresses run this code.
- Ruled out: the recovered address is not compared with the caller or a constant: a valid signature from an account without the role is refused with ClaimableSignatureMintUnauthorized, and with the role slot set for that account in an override the same call passes the role check and fails later on the request window (ClaimableRequestOutOfTimeWindow).
- Ruled out: no gas amount fixed in the code on the recovery: the staticcall to the precompile is given gas(), so the study's higher recovery cost does not strand it.
- Ruled out: no ERC-1271 path: the recovered address is only compared with the role, never asked for a signature, so a contract signer cannot work here at all.
- Ruled out: this address is not an implementation used only by proxies: it is an initialized clone with its own name, owner, three modules and sale recipient, so the card is about it alone; the 58 copies that run its code are their own rows.
- Ruled out: the signed path is not closed for good: the owner can grant the minter role (grantRoles) and set the claim condition (setClaimCondition), so the card states the dormancy rather than a closure.
- Ruled out: no signature-rechecked issue: the mint signature is checked in the same call that uses it, so nothing another party relied on is re-checked later.
- Ruled out: no replay to cite: the study's record holds none for this code, so the card rests on the verified source and on calls.
- Ruled out: what it holds: 0 ETH at the block, no token was ever minted, and the tool reads no priced tokens.

### Questions

- Which accounts hold the minter role at block 26,438,999? Only the role-grant events show it; the owner holds none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
