---
id: xgcgcontract-6a761751-signed-shortcut-lost
format: 2
title: XGCG holders lose relayed signed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for a holder whose account takes real code; direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a761751f44f32818a66089c4ba0b1ece2b95bff'
  name: XgcgContract
  code: verified
  code_url: https://etherscan.io/address/0x6a761751f44f32818a66089c4ba0b1ece2b95bff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x80048999ee97f2074fa95349384f732cd7c1db5c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that relayed signed calls stop once their account takes real code, and that direct calls still
  work.
evidence_level: source
checks:
- id: execmeta
  source: '0x6a761751f44f32818a66089c4ba0b1ece2b95bff'
  file: XgcgContract.sol
  line: 407
  has: function executeMetaTransaction(
  says: anyone can relay a call signed by a named user
  for:
  - evidence-1
  - what
- id: verify
  source: '0x6a761751f44f32818a66089c4ba0b1ece2b95bff'
  file: XgcgContract.sol
  lines:
  - 470
  - 478
  has: ecrecover(
  says: the named user must equal the address ECDSA recovers from the signature
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x6a761751f44f32818a66089c4ba0b1ece2b95bff'
  file: XgcgContract.sol
  lines:
  - 435
  - 436
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signed call data and the user appended
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x6a761751f44f32818a66089c4ba0b1ece2b95bff'
  file: XgcgContract.sol
  line: 127
  has: if (msg.sender == address(this))
  says: a self-call reads the appended user as the sender, else msg.sender
  for:
  - what
- id: override
  source: '0x6a761751f44f32818a66089c4ba0b1ece2b95bff'
  file: XgcgContract.sol
  line: 1822
  has: return ContextMixin.msgSender();
  says: the token's sender check uses the relayed user or the direct caller
  for:
  - what
- id: direct-transfer
  source: '0x6a761751f44f32818a66089c4ba0b1ece2b95bff'
  file: XgcgContract.sol
  line: 1326
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token holder or an approved caller directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-approve
  source: '0x6a761751f44f32818a66089c4ba0b1ece2b95bff'
  file: XgcgContract.sol
  line: 1306
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records the approval for the caller directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x6a761751f44f32818a66089c4ba0b1ece2b95bff'
  fn: totalSupply()(uint256)
  args: []
  is: 3000
  says: 3,000 tokens are minted at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a761751, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XgcgContract NFT: relayed meta-transactions need the user''s ECDSA signature; direct calls act
    for the caller; 3,000 tokens. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The
    refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay runs a call as the recovered user (execmeta, verify, relay); direct transfer stays open (direct-transfer); 3,000 minted (supply)"
  claims: "3c263b758d4c501df52a864062b67e217ddc9069d332021d3c0c3209d51e472c"
related: []
---

## What happens

This NFT collection lets holders transfer or approve tokens by an ECDSA-signed call that anyone relays, or by calling it directly. A holder whose account takes real code loses the signed path only; an EIP-7702 delegation keeps signing. 3,000 tokens are minted at the block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x6a761751f44f32818a66089c4ba0b1ece2b95bff#code) runs a call as the user whose ECDSA signature it recovers; the holder can also transfer directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 407-441) builds a MetaTransaction from the user's nonce, the named userAddress and the call data, and requires verify (lines 463-480): userAddress must be nonzero and equal to ecrecover of the EIP-712 hash under the domain set in the constructor. It then bumps the nonce and calls the contract itself with userAddress appended (lines 435-436). ContextMixin.msgSender (lines 126-141) reads that appended address when the caller is the contract itself, and ERC721Tradable overrides _msgSender with it (line 1822), so ERC721 transfers and approvals (lines 1303-1351) and owner functions act for the signer. The same functions read msg.sender on a direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, verify fails and the relayed call reverts; the direct call still works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code; the verified source has no isValidSignature call.
- Ruled out: a gas amount fixed in the code; the recovery is Solidity's ecrecover builtin, which forwards all gas, and the scanner found no constant gas.
- Ruled out: a signature another party relies on later; the signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
