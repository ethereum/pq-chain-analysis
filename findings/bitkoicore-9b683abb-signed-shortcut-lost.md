---
id: bitkoicore-9b683abb-signed-shortcut-lost
format: 2
title: BitKoiCore users lose relayed calls if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls stop when a user's account takes real code; the user can still call the contract directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  name: BitKoiCore
  code: verified
  code_url: https://etherscan.io/address/0x9b683abb1b31971279669be23e0a301eb88d62e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x47510c0cda98a9110f3f860e6650ae992b705441'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts take real code to call approve and transferFrom directly instead of using a relayer.
evidence_level: source
checks:
- id: erc721
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  line: 1154
  has: contract ERC721 is Context, ERC165, IERC721, IERC721Metadata
  says: the contract's token logic is ERC-721
  for:
  - what
- id: relay-entry
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  lines:
  - 386
  - 416
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires a valid signature from userAddress before running the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  lines:
  - 413
  - 416
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the function signature and the user address appended
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  lines:
  - 442
  - 457
  has: signer == ecrecover(
  says: verify compares the signer with ecrecover of the EIP-712 hash; there is no ERC-1271 call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 function
  for:
  - notes
- id: msgsender-override
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  lines:
  - 1772
  - 1779
  has: return ContextMixin.msgSender();
  says: _msgSender returns ContextMixin.msgSender()
  for:
  - evidence-1
  - evidence-3
  - what
- id: sender-relayed
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  lines:
  - 108
  - 118
  has: mload(add(array, index))
  says: on a self-call, msgSender reads the last 20 bytes of calldata as the sender
  for:
  - evidence-1
  - what
- id: sender-direct
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  lines:
  - 117
  - 121
  has: sender = payable(msg.sender);
  says: otherwise msgSender returns msg.sender
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-approve
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  lines:
  - 1247
  - 1257
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve authorises _msgSender and records the approval
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-approval-all
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  lines:
  - 1271
  - 1276
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records approval for _msgSender
  for:
  - evidence-3
- id: direct-transfer
  source: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  file: BitKoiCore.sol
  lines:
  - 1288
  - 1297
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom authorises _msgSender and transfers the token
  for:
  - action
  - evidence-3
  - justification
  - what
- id: selector-relay
  selector: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: executeMetaTransaction is in the deployed runtime code
  for:
  - what
- id: relay-live
  call: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x1deb3d725fFc0d8CaE660a88Be50BC0f7BB9f558'
  - '0x18160ddd'
  - '0x610373940394c2394a55dec054f55052338f24b90d021238127d13f9acbee300'
  - '0x113217353590983c67a56f8d95e93f00bd18cd6848ceadf2f55da50964b98d66'
  - 27
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000012'
  says: a code-less account's EIP-712 signature is accepted and its relayed totalSupply call returns 18
  for:
  - evidence-2
  - what
- id: supply
  call: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  fn: totalSupply()(uint256)
  is: 18
  says: 18 tokens exist
  for:
  - evidence-2
  - what
- id: unpaused
  call: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: held
  call: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  is: 1
  says: the contract itself owns one token, so 17 of the 18 are held by other accounts
  for:
  - evidence-2
  - what
- id: owner1
  call: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xc7b84553408a42d839154303943D0DADA166329a'
  says: another account owns token 1
  for:
  - what
- id: holder
  call: '0x9b683abb1b31971279669be23e0a301eb88d62e7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x47510c0cda98a9110f3f860e6650ae992b705441'
  is: 10
  says: another account holds ten tokens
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
- who: r-9b683abb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitKoiCore is an unpaused ERC-721 collection of 18 tokens at the block (17 held by other accounts,
    one by the contract itself). A relayer runs a user''s transfer or approval signed with ECDSA through executeMetaTransaction,
    which recovers the signer with ecrecover and requires it to equal the user, with no ERC-1271 path; a user whose
    account takes real code loses the relayed call, while direct approve, setApprovalForAll and transferFrom act
    for msg.sender (and _msgSender on a direct call is msg.sender). Migration notice, PQ-19, INFORMATIONAL (the
    study''s LOW is replaced). The fix is a notice: call the token directly once the account takes real code. Corrections
    to the author''s draft: none; the refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction verifies ecrecover == user (lines 442-457), no ERC-1271 selector is in the code, direct approve/transferFrom act for msg.sender, and the collection has 18 tokens with 17 held by other accounts."
  claims: "d140dc51931c0d8b3c835f7a62eb81b2a869675c1779295ccbd4d37924557fea"
related: []
---

## What happens

BitKoiCore is an unpaused ERC-721 collection of 18 tokens, 17 held by other accounts. A relayer can run a user's transfer or approval signed with ECDSA, checked with ecrecover. If the user's account takes real code, relayed calls revert; direct calls still work; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x9b683abb1b31971279669be23e0a301eb88d62e7#code) checks a relayed call's ECDSA signature with ecrecover and runs it as the named user.
- At the [contract](https://etherscan.io/address/0x9b683abb1b31971279669be23e0a301eb88d62e7#code), a signed relayed call to totalSupply succeeds; 18 tokens exist and the contract itself holds 1.
- The transfer and approval functions in the [source](https://etherscan.io/address/0x9b683abb1b31971279669be23e0a301eb88d62e7#code) take the caller directly when not relayed, so direct calls stay open.

## Reviewer notes

### Mechanism

NativeMetaTransaction.executeMetaTransaction (BitKoiCore.sol lines 386-420) builds a MetaTransaction from nonces[userAddress], requires verify() (lines 442-457), which returns userAddress == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS), increments the nonce and calls address(this) with functionSignature ++ userAddress. ERC721Tradable._msgSender (lines 1772-1779) returns ContextMixin.msgSender (lines 103-121): when msg.sender == address(this) it reads the last 20 bytes of calldata, otherwise msg.sender. ERC721 approve (1247-1257), setApprovalForAll (1271-1276), transferFrom (1288-1297) and safeTransferFrom (1302-1321) authorise _msgSender(), so a relayed call acts as userAddress while a direct call acts as msg.sender. Under EIP-8151 ecrecover returns nothing once userAddress has real code, so verify() returns false and executeMetaTransaction reverts 'Signer and signature do not match'; an EIP-7702 delegation still recovers. Direct calls need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: verify() only compares ecrecover with the signer (lines 442-457); the isValidSignature selector is absent from the runtime code (check no-1271).
- Ruled out: Not a fixed-gas failure: the Solidity ecrecover built-in is called directly (line 452) and forwards all remaining gas.
- Ruled out: Not a later re-check: the signature is verified in the same call that executes the action (lines 399-416), not after another party relied on it.
- Ruled out: Not an unused implementation or retired copy: the address runs its own state, paused() is false, totalSupply() is 18 and balanceOf(this) is 1, so 17 tokens are held by other accounts; it is not a proxy and has no upgrade function.
- Ruled out: No replay cited: the dossier has no scan families or replays; evidence is the verified source and calls at block 26,438,999.
- Ruled out: One address only: the dossier lists no copies of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
