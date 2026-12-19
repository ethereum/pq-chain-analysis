---
id: canineportraittokenscontract-ff6f2104-signed-shortcut-lost
format: 2
title: Canine Portrait Tokens holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed call, and only by moving the account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  name: CaninePortraitTokensContract
  code: verified
  code_url: https://etherscan.io/address/0xff6f2104538e4042eec430fe5e65a3da66663af5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x06523b02e8834041d725bd91d7e10e65f2145c87'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: exec-fn
  selector: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the executeMetaTransaction function
  for:
  - what
- id: relay-verify
  source: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  file: CaninePortraitTokensContract.sol
  lines:
  - 420
  - 423
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires verify to accept the user's signature
  for:
  - action
  - evidence-1
  - what
- id: exec-relay
  source: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  file: CaninePortraitTokensContract.sol
  lines:
  - 434
  - 438
  has: abi.encodePacked(functionSignature, userAddress)
  says: after verifying it calls itself with the function signature and the user's address appended
  for:
  - evidence-2
- id: relay-value
  source: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  file: CaninePortraitTokensContract.sol
  lines:
  - 435
  - 438
  has: address(this).call(
  says: the self-call forwards no value to the relayed function
  for:
  - notes
- id: ecrecover
  source: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  file: CaninePortraitTokensContract.sol
  lines:
  - 470
  - 478
  has: signer == ecrecover(
  says: verify compares the recovered ECDSA signer with the user address named in the call
  for:
  - evidence-1
  - justification
  - what
- id: domain
  call: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  fn: getDomainSeperator()(bytes32)
  is: '0xd87d99a577a6d838a377b58047ce6669665feaca2e4c54ec6957dd3c39dc3123'
  says: the EIP-712 domain separator is set for this contract, the name and this address
  for:
  - notes
- id: msgsender
  source: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  file: CaninePortraitTokensContract.sol
  lines:
  - 126
  - 141
  has: sender = payable(msg.sender);
  says: msgSender returns the caller on a direct call and reads an appended address only on a self-call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender-ovr
  source: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  file: CaninePortraitTokensContract.sol
  lines:
  - 1850
  - 1852
  has: return ContextMixin.msgSender();
  says: the token's _msgSender resolves the caller through msgSender
  for:
  - evidence-2
- id: approve-fn
  selector: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - what
- id: approve-body
  source: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  file: CaninePortraitTokensContract.sol
  lines:
  - 1279
  - 1292
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the caller act as owner or approved operator without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom-body
  source: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  file: CaninePortraitTokensContract.sol
  lines:
  - 1320
  - 1331
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom also acts for the direct caller
  for:
  - notes
- id: no-1271
  bytecode: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  fn: totalSupply()(uint256)
  is: 1
  says: 'totalSupply() is 1: one token of the collection is minted here'
  for:
  - what
- id: cap
  call: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  fn: SUPPLYCAP()(uint256)
  is: 75
  says: the collection's supply cap is 75
  for:
  - what
- id: mint-open
  call: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  fn: mintingOpen()(bool)
  is: true
  says: minting is open at the block
  for:
  - what
- id: price
  call: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  fn: PRICE()(uint256)
  is: 77000000000000000
  says: the mint fee is 0.077 ETH
  for:
  - notes
- id: mint-value
  source: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  file: CaninePortraitTokensContract.sol
  line: 1672
  has: require(msg.value == PRICE
  says: the paid mint requires exactly the call's value to equal the fee
  for:
  - notes
- id: name
  call: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  fn: name()(string)
  is: Canine Portrait Tokens
  says: the collection's name is Canine Portrait Tokens
  for:
  - what
- id: symbol
  call: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  fn: symbol()(string)
  is: DOGPAINT
  says: the token symbol is DOGPAINT
  for:
  - what
- id: code-size
  code: '0xff6f2104538e4042eec430fe5e65a3da66663af5'
  is: contract
  bytes: 11598
  says: the address holds 11,598 bytes of contract code and no delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xff6f2104, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Rampp ERC-721 relay (NativeMetaTransaction): it recovers the user''s signature with ecreover
    and compares it to the user named in the call, with no ERC-1271 path, so a holder whose account takes real code
    loses the gasless relayed call while direct approve, transferFrom and minting keep working; an EIP-7702 delegation
    still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice. The collection
    is nearly idle at the block: 1 of 75 tokens minted, minting open, 0 transactions in 90 days - the card states
    this state and claims no relay use; the relay''s self-call forwards no value and the mint fee is 0.077 ETH,
    so paid minting never worked through the relay, leaving approvals, transfers and the owner''s fee-free admin
    mint relayable. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction's verify compares ecrecover to the named user only (source 470-478), no ERC-1271 or other signed path, and direct approve/transferFrom/setApprovalForAll act for the caller."
  claims: "4a3204c2cd2f0ecffe286aa77e4cf9b6846a61adc8c0bc4adce324f6fb411152"
related: []
---

## What happens

Canine Portrait Tokens is an NFT collection: 1 of up to 75 tokens minted, and minting is open. A holder or the owner can act through a signed relayed call, or call the token functions directly. A holder whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xff6f2104538e4042eec430fe5e65a3da66663af5#code) recovers the signer with ecrecover and requires it to equal the user; it never asks the account.
- [approve](https://etherscan.io/address/0xff6f2104538e4042eec430fe5e65a3da66663af5#code) acts for the direct caller; the contract reads an appended user address only when it calls itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 407-441) builds a MetaTransaction from nonces[userAddress], userAddress and functionSignature and requires verify(userAddress, metaTx, sigR, sigS, sigV) (lines 420-423). verify (lines 463-479) requires userAddress to be non-zero and compares it with ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS). On a match it increments the nonce and calls address(this) with functionSignature followed by userAddress (lines 434-438). msgSender (lines 126-141), reached through the token _msgSender override (lines 1850-1852), returns msg.sender for any caller other than the contract itself and reads the appended address only on that self-call, so direct calls to approve, transferFrom, setApprovalForAll and the mint functions act for the caller. The contract never calls the signer account and has no ERC-1271 path; under EIP-8151 ecrecover returns no address for an account with real code, so verify fails and the relayed call reverts with Signer and signature do not match, while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for users with code: the only signature check is verify (lines 463-479), which compares the ecrecover result directly; neither isValidSignature selector is in the bytecode.
- Ruled out: another signed function: the verified source has ecrecover only in the relay's verify (line 473); there is no permit or delegateBySig.
- Ruled out: a closed path: mintingOpen() is true and the supply cap is not reached (1 of 75 minted), so minting and the relay are open at the block.
- Ruled out: a mint through the relay: the self-call forwards no value (lines 435-438) and the paid mint requires exactly the 0.077 ETH fee (line 1672, PRICE() = 77000000000000000), so paid minting works only by a direct call; the card does not claim the relay mints.
- Ruled out: an unused implementation or retired copy: the address is not a proxy and holds the collection's own state (one token minted); the dossier lists no copies.
- Ruled out: a fixed gas amount or a sender gas limit: the relay gives the recovery all the call's gas and no gas amount is fixed in the code, so nothing fails here with nobody migrating.
- Ruled out: a replay or a transaction: the dossier lists none, and the finding rests on the verified source and state reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
