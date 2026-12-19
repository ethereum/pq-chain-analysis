---
id: duckduckgoose-c15a882e-signed-shortcut-lost
format: 2
title: Duck Duck Goose relayed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: The relay checks the signature with ecrecover only; an account with real code stops verifying. Direct
  calls remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  name: DuckDuckGoose
  code: verified
  code_url: https://etherscan.io/address/0xc15a882ee6ab53c00af7d73d21438a5f880e0107#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6c30712d7dfce3f8a5c269347c3d3be492463110'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the collection's functions directly from the account; the signed relay stops verifying once an account
  takes real code.
evidence_level: source
checks:
- id: relay-open
  source: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  file: DuckDuckGoose.sol
  lines:
  - 114
  - 120
  has: ) public payable returns (bytes memory) {
  says: executeMetaTransaction is public with no gating modifier
  for:
  - what
- id: relay-verify
  source: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  file: DuckDuckGoose.sol
  lines:
  - 177
  - 185
  has: signer ==
  says: verify() requires the user to be non-zero and equal to the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  file: DuckDuckGoose.sol
  lines:
  - 142
  - 144
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call goes to the contract itself with the user's address appended
  for:
  - what
- id: relay-sender
  source: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  file: DuckDuckGoose.sol
  line: 1770
  has: return ContextMixin.msgSender();
  says: _msgSender() reads the appended user address, so the relayed call acts for that user
  for:
  - what
- id: relay-valid-sig
  call: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  data: '0x0c53c51c000000000000000000000000f74f774d246fc59018bc8ff2a7d1fbb6cd0bd73700000000000000000000000000000000000000000000000000000000000000a0b6b50930476087672164313042700a305bb554e369debfea6cb055997c0607c63bb14bb7c6d8fc54b324ef731566bb1338dcc0b82755e4d2257b613c16dd5d53000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a relayed setApprovalForAll signed by a test key passes the signature check and runs
  for:
  - evidence-1
  - what
- id: relay-bad-sig
  call: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  data: '0x0c53c51c000000000000000000000000f74f774d246fc59018bc8ff2a7d1fbb6cd0bd73700000000000000000000000000000000000000000000000000000000000000a0b6b50930476087672164313042700a305bb554e369debfea6cb055997c0607c73bb14bb7c6d8fc54b324ef731566bb1338dcc0b82755e4d2257b613c16dd5d53000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: the same relayed call with one byte of the signature changed is refused
  for:
  - evidence-1
  - what
- id: direct-approve-call
  call: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf74f774d246fc59018bc8ff2a7d1fbb6cd0bd737'
  is: 0x
  says: the same setApprovalForAll sent directly by the account passes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  file: DuckDuckGoose.sol
  line: 1186
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the calling account, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  file: DuckDuckGoose.sol
  line: 1206
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom guards on ownership or approval of the caller, with no signature
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 entry, so a signer with code is not asked another way
  for:
  - justification
  - what
- id: sale-on
  call: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  fn: hasSaleStarted()(bool)
  is: true
  says: the sale flag is on at the block
  for:
  - what
- id: supply-zero
  call: '0xc15a882ee6ab53c00af7d73d21438a5f880e0107'
  fn: totalSupply()(uint256)
  is: 0
  says: no token is minted at the block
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
- who: r-c15a882e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "d109be5159c9f432ff28e10022281a158f30a191331ae6cebc87b3c6e95f647b"
related: []
---

## What happens

This NFT collection's sale is on, but no token is minted. A user may sign a call for a relayer: the contract recovers the signature and runs the call for the named user. A user whose account takes real code stops verifying (an EIP-7702 delegation still recovers); direct calls remain.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc15a882ee6ab53c00af7d73d21438a5f880e0107#code) recovers the signature with ecrecover and requires it to equal the user named in the call.
- [Transfers and approvals](https://etherscan.io/address/0xc15a882ee6ab53c00af7d73d21438a5f880e0107#code) act for the caller with no signature, so a direct call does the same.

## Reviewer notes

### Mechanism

executeMetaTransaction(userAddress, functionSignature, r, s, v) (lines 114-148) is public and payable with no modifier. It builds the EIP-712 hash over the user's nonce, requires verify() (lines 170-187): userAddress non-zero and equal to ecrecover's answer. It then calls the contract itself with userAddress appended (line 142), forwarding no ETH. _msgSender() is overridden (line 1770) to read that appended address when the caller is the contract, so relayed approve, setApprovalForAll, transferFrom and owner-only calls act for the signer. mintNewDDG mints to msg.sender (line 1720) and needs ETH, so a relayed mint gets nothing useful. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify() fails; an EIP-7702 delegation still recovers. Executed at the block with a test key: a valid signed setApprovalForAll passes; a corrupted signature reverts 'Signer and signature do not match'; the same setApprovalForAll sent directly passes. State at block: hasSaleStarted true, totalSupply 0, owner 0x6c30712d7dfce3f8a5c269347c3d3be492463110 is an account with no code and nonce 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the isValidSignature selector is absent from the runtime code, and verify() compares ecrecover's answer only.
- Ruled out: A protocol-change break with nobody migrating: the recovery is a plain ecrecover with all gas forwarded, no fixed gas amount; the dossier lists no replay for this address.
- Ruled out: Proxy or implementation-only use: the tool reads the address as not a proxy, not upgradeable, and it is its own deployed collection with live state (sale flag on).
- Ruled out: A signature another party holds and acts on later: the relay runs the call at once and burns the nonce, so nothing is re-checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
