---
id: media-abefbc9f-signed-shortcut-lost
format: 2
title: Zora Media creators and token owners with real code lose signed mint and permit
status: confirmed
severity: INFORMATIONAL
justification: An owner or creator loses only the signed way, and only by moving its account to real code; mint
  and approve still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  name: Media
  project: zora
  code: verified
  code_url: https://etherscan.io/address/0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 113
  basis: held
activity: {}
impact: liveness
action: 'Tell creators and owners: once their account takes real code, use mint (code must accept ERC-721) and approve,
  not mintWithSig or permit'
evidence_level: source
checks:
- id: name
  call: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  fn: name()(string)
  is: Zora
  says: the token's name on chain is Zora
  for:
  - what
- id: supply
  call: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  fn: totalSupply()(uint256)
  is: '31541'
  says: Zora Media has 31,541 tokens at the block
  for:
  - what
- id: market
  call: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  fn: marketContract()(address)
  is: '0xe5bfab544eca83849c53464f85b7164375bdaac1'
  says: Media's market is 0xe5bfab54...aac1 at the block
  for:
  - notes
- id: m-market
  call: '0xe5bfab544eca83849c53464f85b7164375bdaac1'
  fn: mediaContract()(address)
  is: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  says: the market serves this Media
  for:
  - notes
- id: transfers
  logs: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 2
  says: Zora Media tokens moved twice in the 2,000 blocks before the block
  for:
  - evidence-3
- id: holder
  call: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  fn: ownerOf(uint256)(address)
  args:
  - '1422'
  is: '0x250dc85178fb6859e9ee02c925d46aab946a55e7'
  says: token 1,422, moved in that range, has its owner at the block
  for:
  - evidence-3
- id: sig-recover
  source: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  file: contracts/Media.sol
  line: 249
  has: address recoveredAddress = ecrecover(digest, sig.v, sig.r, sig.s);
  says: mintWithSig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-match
  source: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  file: contracts/Media.sol
  line: 252
  has: recoveredAddress != address(0) && creator == recoveredAddress,
  says: the recovered address must be the creator named in the call
  for:
  - evidence-1
  - justification
  - what
- id: sig-acts
  source: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  file: contracts/Media.sol
  line: 256
  has: _mintForCreator(recoveredAddress, data, bidShares);
  says: a valid signature mints for the recovered creator
  for:
  - what
- id: mint-direct
  source: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  file: contracts/Media.sol
  line: 212
  has: _mintForCreator(msg.sender, data, bidShares);
  says: mint runs the same minting for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-open
  call: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  data: '0x2cca3237000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000004e1003b28d9280000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001610000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016200000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a direct mint from a plain address succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: permit-recover
  source: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  file: contracts/Media.sol
  line: 436
  has: address recoveredAddress = ecrecover(digest, sig.v, sig.r, sig.s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  file: contracts/Media.sol
  line: 440
  has: ownerOf(tokenId) == recoveredAddress,
  says: the recovered address must be the token's owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-acts
  source: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  file: contracts/Media.sol
  line: 444
  has: _approve(spender, tokenId);
  says: a valid permit approves the spender for that token
  for:
  - what
- id: approve-direct
  source: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  file: contracts/ERC721.sol
  lines:
  - 226
  - 229
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve lets the owner or its operator approve directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  is: '112458000'
  says: Media's own address holds 112.458 USDT
  for:
  - notes
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  is: '100000000000000'
  says: Media's own address holds 0.0001 WETH
  for:
  - notes
- id: no-erc20-out
  bytecode: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  has: a9059cbb
  absent: true
  says: Media's code holds no ERC-20 transfer selector
  for:
  - notes
- id: team
  source: '0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7'
  file: Media.sol
  line: 156
  has: ERC721("Zora", "ZORA")
  says: 'the verified source names the team: ERC721("Zora", "ZORA")'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-abefbc9f, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: signed mint is the creator''s, not an owner''s, and Media has no owner. Fix: ''Zora Media
    creators and token owners with real code lose signed mint and permit'' (79 chars).; action: ''direct mint ...
    keep working'' is not literal for an account with real code. mint ends in _safeMint (Media.sol 484), which calls
    onERC721Received on code accounts (ERC721.sol 549-555): the same mint calldata that succeeds from 0xdead reverts
    ''ERC721: transfer to non ERC721Receiver implementer'' from a contract with (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Copy row added in this review (Zora Media; family row ZoraProxy removed): mintWithSig (creator''s
    own mint) and permit recover ECDSA only, beside direct mint and approve; in use (32,128 minted, last mints 2026-11).
    INFORMATIONAL PQ-19, liveness, whose unset (USDT stuck at Media). Refuter''s title, action (mint needs an ERC-721
    receiver for code) and justification fixes applied by the reader; resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team zora rests on `team`: contracts/Media.sol lines 156-156: constructor(address marketContractAddr) public ERC721(\"Zora\", \"ZORA\") {"
  claims: "783c554037ee06ecefde0697787471cec52a175380e8aae687cc7ef4d536bbe2"
related: []
---

## What happens

Zora Media, an NFT contract with 31,541 tokens, lets a creator mint and an owner approve a spender by ECDSA signature (mintWithSig, permit) or by direct mint and approve calls. A creator or owner whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [mintWithSig and permit](https://etherscan.io/address/0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7#code) recover the signer with ECDSA and require it to be the creator or the token's owner; the code never asks that account.
- [mint and approve](https://etherscan.io/address/0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7#code) act for the caller with no signature; a direct mint from a plain address succeeds at the block.
- [The token](https://etherscan.io/token/0xabefbc9fd2f806065b4f3c237d4b59d9a97bcac7) is in use: 2 transfers in the 2,000 blocks before the block.

## Reviewer notes

### Mechanism

mintWithSig (Media.sol 218-257) builds the EIP-712 digest with the creator's nonce, recovers the signer with ecrecover (249), requires a non-zero result equal to the creator named in the call (251-254) and mints for that creator through _mintForCreator (256). mint (207-213) runs the same _mintForCreator for the caller. permit (407-445) recovers the signer (436), requires it to be the token's owner (438-442) and approves the spender (444); ERC721 approve (ERC721.sol 222-232) lets the owner or an approved operator approve directly. Under EIP-8151 the recovery returns nothing for an account with real code, so both signed functions revert for it; an EIP-7702 delegation still recovers. Nothing in the code calls the signer's account: neither isValidSignature selector is in the runtime code. Market 0xe5bfab54...aac1 is the market set at the block and serves this Media.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for signers with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and mintWithSig and permit have no such branch.
- Ruled out: another signed function: Media's source calls ecrecover only in mintWithSig (line 249) and permit (line 436).
- Ruled out: a fixed gas amount on the recovery: both are Solidity's plain ecrecover, which sets no fixed gas amount.
- Ruled out: a closed mint path: a direct mint from 0x...dead succeeds at the block, so mint is open and mintWithSig reaches the same code.
- Ruled out: something that breaks with nobody migrating: this row was added in review with no use leads, and no real mintWithSig or permit transaction to this address is known, so no sender-gas-limits row can be shown.
- Ruled out: the held value as the exposure: the tool's $113 is 112.458 USDT and 0.0001 WETH at the token's own address; Media has no function that moves an ERC-20 (no transfer selector in its code), so they are stuck and EIP-8151 does not change that; whose they were is not shown, so whose is left unset.
- Ruled out: the family's old row ZoraProxy 0x1d252a43...7350: it runs this code in its own storage with no market set and was removed in review; this address is the family's copy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
