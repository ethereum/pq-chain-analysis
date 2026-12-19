---
id: totality-a7c6715f-signed-shortcut-lost
format: 2
title: Totality holders whose accounts take real code lose the relayed call
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7c6715f79e7cbc781b15a2ec411f78a5a13789c'
  name: Totality
  code: verified
  code_url: https://etherscan.io/address/0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431#code
  proxy_of: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd781c410d62187b04cc226242307595ef7130c26'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that the relayed call stops once their account takes real code; direct transfers and approvals
  keep working.
evidence_level: source
checks:
- id: metatx-fn
  selector: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the relayed-call function executeMetaTransaction
  for:
  - what
- id: metatx-body
  source: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  file: contracts/OpenSea/NativeMetaTransaction.sol
  lines:
  - 33
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to verify and reverts otherwise
  for:
  - evidence-1
  - what
- id: recover
  source: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  file: contracts/OpenSea/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: signer ==
  says: the signer is recovered with ECDSA and must equal the user the call acts for
  for:
  - action
  - evidence-1
  - justification
  - what
- id: acts-as-user
  source: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  file: contracts/OpenSea/NativeMetaTransaction.sol
  lines:
  - 62
  - 69
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed call executes the function as the user it names
  for:
  - what
- id: caller
  source: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  file: contracts/OpenSea/ContextMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: on a direct call the acting address is the caller
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  lines:
  - 157
  - 164
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: a direct transferFrom acts for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _setApprovalForAll(_msgSender(), operator, approved)
  says: a direct setApprovalForAll approves for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 magic constant
  for:
  - evidence-1
  - what
- id: name
  call: '0xa7c6715f79e7cbc781b15a2ec411f78a5a13789c'
  fn: name()(string)
  is: Totality
  says: the token's name is Totality
  for:
  - what
- id: symbol
  call: '0xa7c6715f79e7cbc781b15a2ec411f78a5a13789c'
  fn: symbol()(string)
  is: TOTALITY
  says: the token's symbol is TOTALITY
  for:
  - notes
- id: holders
  call: '0xa7c6715f79e7cbc781b15a2ec411f78a5a13789c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xac146efb5bd3a03b2c9be0ce216886ff1be4e5d9'
  is: 12
  says: 'a holder holds 12 of its NFTs: the token is in use here'
  for:
  - what
  - whose
- id: minted
  logs: '0xa7c6715f79e7cbc781b15a2ec411f78a5a13789c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 13861597
  to: 14061597
  count: 403
  says: 403 of its tokens were minted in the 200,000 blocks from its deployment
  for:
  - whose
- id: recent
  logs: '0xa7c6715f79e7cbc781b15a2ec411f78a5a13789c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25791000
  to: 26438999
  min: 1
  says: its NFTs moved in the 90 days to the block
  for:
  - whose
- id: metatx-logs
  logs: '0xa7c6715f79e7cbc781b15a2ec411f78a5a13789c'
  topic: '0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b'
  from: 13861597
  to: 14061597
  count: 0
  says: no relayed call was executed in the token's first 200,000 blocks
  for:
  - notes
- id: domain
  call: '0xa7c6715f79e7cbc781b15a2ec411f78a5a13789c'
  fn: getDomainSeperator()(bytes32)
  is: '0x1ed3aeebeb3d09f39591d0eecce9331cd4c4146e9c54fe7dd8911a4d45434052'
  says: 'the signed-message domain is set: the proxy is initialized'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7c6715f79e7cbc781b15a2ec411f78a5a13789c'
  is: 0
  says: the token contract holds no ETH
  for:
  - notes
- id: impl-plain
  call: '0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431'
  fn: getDomainSeperator()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the implementation behind the proxy was never initialized alone
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a7c6715f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Totality: live proxy of the verified Totality implementation 0x59c2d40a (removed earlier as an unused
    implementation), initialized with its own domain, admin 0xd781c410d62187b04cc226242307595ef7130c26, 403 NFTs
    minted and transfers in the 90 days, so whose is users. Its executeMetaTransaction (NativeMetaTransaction.sol
    33-72, verify 89-105) recovers the user with plain ecrecover and reverts ''Signer and signature do not match''
    otherwise, with no ERC-1271 selector in the code; transferFrom and setApprovalForAll (ERC721Upgradeable.sol
    143-164) are the direct ungated paths. A holder whose account takes real code loses only the relayed call, which
    shows no execution in the token''s first 200,000 blocks. A migration notice: PQ-19, INFORMATIONAL (the study''s
    LOW re-rated), liveness. Fix: tell holders that the relayed call stops once their account takes real code and
    direct transfers and approvals keep working. Refuter agreed on every part; no corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: executeMetaTransaction recovers the user with plain ecrecover and reverts on mismatch, no ERC-1271 selector or second signed path exists, the direct transferFrom and setApprovalForAll take no signature, and the token is in use (12 NFTs with a holder, 403 minted, transfers in the 90 days)."
  claims: "f80d0c7a4b35a50dd75d54883562f2c7f1c4112449bfccf86d13e12070a1c7eb"
related: []
---

## What happens

The Totality NFT lets a holder move or approve its tokens through a signed relayed call or by calling the token directly. A holder whose account takes real code loses the relayed call; its direct calls keep working, and an EIP-7702 delegation keeps the relayed call working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431#code) recovers the signer with ECDSA and requires it to equal the user the call acts for; nothing asks that account.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (contracts/OpenSea/NativeMetaTransaction.sol, lines 33-72) builds MetaTransaction(nonce, from, functionSignature) from the user's stored nonce, hashes it under this contract's EIP-712 domain, set once at initialization, and requires verify (lines 89-105) to pass: the user must be non-zero and equal ecrecover(toTypedMessageHash(hash), v, r, s) (lines 96-104). It then bumps the nonce and calls address(this) with functionSignature and userAddress appended (lines 62-69); on that re-entry ContextMixin.msgSender (contracts/OpenSea/ContextMixin.sol, lines 11-23) reads the appended address, so the executed function acts for the user. The direct functions take no signature: transferFrom (ERC721Upgradeable.sol, lines 157-164) and setApprovalForAll (lines 143-145) read _msgSender(), which on a direct call is msg.sender (ERC721Tradable.sol, lines 52-59). Under EIP-8151 the precompile returns no address when the recovered account has real code, so the comparison fails and the call reverts with 'Signer and signature do not match'; an EIP-7702 delegation still recovers, so those accounts keep the relayed call. Nothing locks: the tokens move and approve by direct call either way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: none of the three isValidSignature constants (1626ba7e, 20c13b0b, the shifted 0b135d3f) is in the code, and the source's only ecrecover is in verify().
- Ruled out: another signed function left out of this card: the source holds a single ecrecover call, inside verify(), and no other function recovers a signature.
- Ruled out: a fixed gas budget on the recovery: the source calls Solidity's ecrecover, which forwards all gas to the precompile; no low fixed-gas recovery call is in the code.
- Ruled out: the guards on the signed path: a public payable function, no owner or pause guard; its only checks are the zero-signer require and the signature match itself.
- Ruled out: an unused address: the token's name, symbol, a holder's 12-token balance, the set signed-message domain and 90-day transfers were read at this proxy; the implementation behind it was never initialized alone (its own domain is still empty).
- Ruled out: a relayed path in use that this notice would interrupt: no relayed call was executed in the token's first 200,000 blocks (the log probe), and the explorer's indexed log list for the address shows none since; the notice does not rest on the path having been used.
- Ruled out: the code behind the proxy: every source, bytecode and selector check reads its implementation 0x59c2d40a9b08fa99eb52b9e9b6d0f2deed6ce431; every state read goes through the proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
