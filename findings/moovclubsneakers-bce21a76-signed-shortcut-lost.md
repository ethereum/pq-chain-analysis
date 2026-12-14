---
id: moovclubsneakers-bce21a76-signed-shortcut-lost
format: 2
title: MOOVCLUBSneakers holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed signature path, and only by moving its account to real code; direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  name: MOOVCLUBSneakers
  code: verified
  code_url: https://etherscan.io/address/0xbce21a762def23ba095fbea7caf0e7d8a446694a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9821f6f7a268acee08e61e8c49200357cfcdccf8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that relayed signatures stop once their account takes real code; a direct approve or transfer
  still works.
evidence_level: source
checks:
- id: recover
  source: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  file: MOOVCLUBSneakers.sol
  lines:
  - 1638
  - 1645
  has: signer ==
  says: verify compares the ecrecover result with the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  file: MOOVCLUBSneakers.sol
  lines:
  - 1587
  - 1590
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to match the user named in the call
  for:
  - evidence-1
  - what
- id: append
  source: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  file: MOOVCLUBSneakers.sol
  lines:
  - 1602
  - 1604
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay calls the contract itself with the user's address appended
  for:
  - evidence-2
  - what
- id: caller
  source: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  file: MOOVCLUBSneakers.sol
  lines:
  - 1433
  - 1441
  has: mload(add(array, index)),
  says: a call from the contract itself takes the sender from the end of the data
  for:
  - evidence-2
  - what
- id: caller-direct
  source: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  file: MOOVCLUBSneakers.sol
  line: 1444
  has: sender = payable(msg.sender);
  says: any other call takes the sender from the transaction
  for:
  - evidence-2
  - justification
  - what
- id: sender-override
  source: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  file: MOOVCLUBSneakers.sol
  lines:
  - 2093
  - 2095
  has: return ContextMixin.msgSender();
  says: the collection's caller checks read that sender
  for:
  - evidence-2
  - what
- id: approve-caller
  source: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  file: MOOVCLUBSneakers.sol
  line: 939
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve lets the token's owner or an approved operator through
  for:
  - action
  - evidence-2
  - what
- id: transfer-caller
  source: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  file: MOOVCLUBSneakers.sol
  line: 998
  has: _isApprovedOrOwner(_msgSender(), tokenId),
  says: transferFrom lets the token's owner or an approved operator through
  for:
  - action
  - evidence-2
  - what
- id: burn-caller
  source: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  file: MOOVCLUBSneakers.sol
  line: 1342
  has: _isApprovedOrOwner(_msgSender(), tokenId),
  says: burn lets the token's owner or an approved operator through
  for:
  - what
- id: holder
  call: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xddaa480e03779aab8b86b347d98cfc15daac83ea'
  says: a current holder of token zero
  for:
  - evidence-2
- id: direct-transfer
  call: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0xddaa480e03779aab8b86b347d98cfc15daac83ea'
  - '0x0000000000000000000000000000000000000003'
  - 0
  from: '0xddaa480e03779aab8b86b347d98cfc15daac83ea'
  is: 0x
  says: the holder of token zero moves it by a direct call, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: relay-live
  call: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xa22cb465000000000000000000000000bce21a762def23ba095fbea7caf0e7d8a446694a0000000000000000000000000000000000000000000000000000000000000001'
  - '0xa3d92e359330029ede743f017249e637e604c27bfb8da6d277fd0e6c65bf8797'
  - '0x69d8f73e397fef6e4306b1a1d89f8ed0cfe9e8a24d67b4157e6705c270d92030'
  - 27
  is: 0x
  says: a relayed approval signed by a fresh key runs at this block
  for:
  - what
- id: no-1271
  bytecode: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-3
  - what
- id: no-1271-shifted
  bytecode: '0xbce21a762def23ba095fbea7caf0e7d8a446694a'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted compiled form
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bce21a76, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): MOOVCLUBSneakers holders whose accounts
    take real code lose relayed transfers. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction recovers and matches userAddress (lines 1587-1590, 1638-1645), relay-live and direct-transfer calls pass at the block, no ERC-1271 in code"
  claims: "1367e485efb2d0eee6399af4eba2a81113011119bea7177598949a3492447ab1"
related: []
---

## What happens

This ERC-721 collection relays a holder's approvals, transfers and burns when the holder signs with ECDSA. A holder whose account takes real code loses that relay; direct calls still work, and so does an EIP-7702 delegation. The relay runs at this block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xbce21a762def23ba095fbea7caf0e7d8a446694a#code) recovers the signer with ecrecover and requires the user named in the call.
- [transferFrom and approve](https://etherscan.io/address/0xbce21a762def23ba095fbea7caf0e7d8a446694a#code) accept the holder's own direct call; the relay only appends the signer as sender.
- The [runtime code](https://etherscan.io/address/0xbce21a762def23ba095fbea7caf0e7d8a446694a#code) has no ERC-1271 check, so a signer with real code is never asked.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1574-1608) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires verify (1587-1590), bumps the user's nonce and self-calls with userAddress appended (1602-1604). verify (1630-1646) rejects the zero signer and compares ecrecover's result with userAddress. ContextMixin.msgSender (1432-1447) reads the appended address on a self-call, else msg.sender; _msgSender is overridden to it (2093-2095), so approve, setApprovalForAll, transferFrom, safeTransferFrom, burn and onlyOwner functions act for the signer. Each of them also runs on a direct call from the holder or the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer: the recovered address is compared with the userAddress argument (lines 1638-1645); nothing to rotate.
- Ruled out: an ERC-1271 path: no isValidSignature in the source and neither selector form in the runtime code.
- Ruled out: relayed mints: the mint functions use msg.sender and require msg.value (2016-2017, 2036); a relayed self-call carries no value, so mints are not on the signed path.
- Ruled out: a pause or switch on the relay: executeMetaTransaction has none; only a per-user nonce (1582, 1593).
- Ruled out: an outside initializer: the domain separator is set once in the constructor (1965); no external initializer exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
