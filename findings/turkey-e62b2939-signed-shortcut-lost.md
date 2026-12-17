---
id: turkey-e62b2939-signed-shortcut-lost
format: 2
title: Turkey's relayed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the relayed call, and only by moving the account to real code; direct calls stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  name: Turkey
  code: verified
  code_url: https://etherscan.io/address/0xe62b2939f937080bfedd7cd14dfcf2279fd0af52#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf76af1b6ed823484de0ef43c8aa28f9b35620b50'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the contract's functions directly once your account holds real code; the relayed call stops verifying
  your signature.
evidence_level: source
checks:
- id: relay-selector
  selector: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code holds the relayed-call entry
  for:
  - what
- id: entry-verify
  source: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 41
  - 44
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: every relayed call first requires the signature check for the user the call names
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 92
  - 99
  has: signer == ecrecover(
  says: the check recovers the signer with ECDSA and requires it to equal the user the call names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-exec
  source: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 55
  - 59
  has: abi.encodePacked(functionSignature, userAddress)
  says: on a match the relay calls itself with the named function and the user's address appended, forwarding no
    value
  for:
  - what
- id: mint-direct
  source: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  file: contracts/Turkey.sol
  lines:
  - 26
  - 32
  has: _safeMintTo(_msgSender(), amount);
  says: mint validates the sale and payment for the calling account and mints to it, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wl-direct
  source: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  file: contracts/Turkey.sol
  lines:
  - 34
  - 39
  has: _safeMintTo(_msgSender(), amount);
  says: the whitelist mint also acts on the calling account
  for:
  - notes
- id: mint-payment
  source: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  file: contracts/Turkey.sol
  lines:
  - 90
  - 99
  has: incorrect value sent
  says: the mint path requires payment of at least the amount times the price in every branch
  for:
  - notes
- id: price
  call: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  fn: mintPriceInWei()(uint256)
  is: 20000000000000000
  says: the mint price is 0.02 ETH at the block
  for:
  - notes
- id: sale-off
  call: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  fn: isSaleActive()(bool)
  is: false
  says: the sale flag is off at the block
  for:
  - evidence-2
  - what
- id: supply-zero
  call: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens of the collection exist at the block
  for:
  - what
- id: msgsender-context
  source: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  file: '@openzeppelin/contracts/utils/Context.sol'
  lines:
  - 17
  - 19
  has: return msg.sender;
  says: the token's functions read the transaction's caller, which the relay's inner call sets to the contract itself
  for:
  - what
- id: transfer-fn
  source: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 150
  - 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: caller is not token owner nor approved");'
  says: the token's transfers check the caller against the token's owner and approvals
  for:
  - justification
  - what
- id: owner-fn
  source: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 50
  - 52
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions require the stored owner as the caller
  for:
  - notes
- id: owner-call
  call: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  fn: owner()(address)
  is: '0xf76AF1B6ED823484de0Ef43C8aa28F9b35620b50'
  says: the stored owner is 0xf76af1b6ed823484de0ef43c8aa28f9b35620b50 at the block
  for:
  - notes
- id: owner-eoa
  code: '0xf76af1b6ed823484de0ef43c8aa28f9b35620b50'
  is: empty
  says: the stored owner is an externally owned account at the block, not the contract
  for:
  - notes
- id: no-1271
  bytecode: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: code-size
  code: '0xe62b2939f937080bfedd7cd14dfcf2279fd0af52'
  is: contract
  bytes: 12170
  says: the address holds the 12,170-byte verified contract at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe62b2939, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Turkey token: its relayed-call shortcut executeMetaTransaction recovers each signature with
    ECDSA and requires it to equal the user the call names, so a user whose account takes real code loses the relayed
    path, while direct calls stay open; an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated
    LOW to INFORMATIONAL as a migration notice. The card states what the code does honestly: the relay''s functions
    read plain msg.sender (the relay-aware ContextMixin.msgSender is dead code), so a relayed call that verifies
    runs as the contract itself, and the inner call forwards no value against the 0.02 ETH mint price - the gasless
    path does not work today. Dormant, not closed: isSaleActive false, totalSupply 0, nothing held, and the owner,
    an EOA, can restart the sale. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-read ok: the relay requires the recovered signer to equal the named user (NativeMetaTransaction.sol:92-99), direct mint stays open, no ERC-1271 path, no duplicate filed."
  claims: "c01a4d2b94155f7b666172b07d45d5e714ea95707f6572a866f4de9c7403339b"
related: []
---

## What happens

A user can act through a relayed call whose ECDSA signature must recover their address, or directly. At the block the sale is off, no tokens exist, and a verified relay acts as the contract itself. A user whose account takes real code loses the relayed call; an EIP-7702 delegation still works.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xe62b2939f937080bfedd7cd14dfcf2279fd0af52#code) recovers the signer with ECDSA and requires it to equal the user the call names.
- [mint](https://etherscan.io/address/0xe62b2939f937080bfedd7cd14dfcf2279fd0af52#code) takes the caller directly: it validates the sale and payment and mints to the calling account, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 24-62) builds the EIP-712 message for the user and function named, requires verify to pass (lines 41-44), and verify (lines 89-100) requires the recovered address to equal that user; the one ecrecover in the verified source is at line 94. On a match it bumps the user's nonce (line 47) and calls itself with the named function and the user's address appended (lines 55-59). Turkey's functions read Context._msgSender(), which returns msg.sender (Context.sol, lines 17-19), and no function reads ContextMixin.msgSender(), so a relayed call that verifies runs as the contract itself, not as the user. The inner call forwards no value (lines 56-58), and the mint path requires msg.value of at least the amount times the price (Turkey.sol, lines 90-99), 0.02 ETH at the block, so a relayed mint reverts; transfers and approvals check the caller against the token's owner and approvals (ERC721.sol, lines 117, 156), which the contract itself is not, and owner-only functions require the stored owner (Ownable.sol, lines 50-52), an externally owned account at the block. isSaleActive() is false and totalSupply() is 0 at the block, and the study's row counted no transaction calling the contract in the 90 days before it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector (0x1626ba7e or 0x20c13b0b) is in the runtime code, and the verified source's one ecrecover sits in the relay's verify.
- Ruled out: a second signature path that survives the defect: the check runs before the inner call (lines 41-44), so the relay's own defects do not remove the recovery; mint and whitelistMint would also act on the calling account through a relay (lines 26-39).
- Ruled out: the path closed for good: mint and whitelistMint are public, and the sale flag and stage are owner-set (setPublicSale, setMintStage), so the owner can restart the sale; the owner is an externally owned account at the block.
- Ruled out: a rated issue beside the notice: the relay gives the precompile all forwarded gas with no fixed amount, and the study's tables hold no replay for this address, so nothing here fails under the change with nobody migrating.
- Ruled out: an unused implementation or a copy: the address holds the 12,170-byte verified contract, the tool read no proxy slots, and the study's tables list no copies.
- Ruled out: money held: the tool reads 0.00 ETH and no priced tokens at the block, totalSupply() is 0, and the notice concerns the signing path, not money held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
