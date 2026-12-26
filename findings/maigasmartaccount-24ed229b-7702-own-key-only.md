---
id: maigasmartaccount-24ed229b-7702-own-key-only
format: 2
title: Account's funds lock if it takes its Maiga account logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24ed229be880c824a6f0865a621530ece0b796d5'
  name: MaigaSmartAccount
  code: verified
  code_url: https://etherscan.io/address/0x114d1acf57133235acfb46d4d802c3edbedc36d0#code
  copies: 18
  family: '0xca3a4e2f70c0fd2df5f1d771a07e9d82a6ec81f7e4f902322a43dcacb9706776'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Tell holders to keep the EIP-7702 delegation, or move to logic with another key, before taking this logic
  as real code.
evidence_level: source
checks:
- id: deleg
  code: '0x24ed229be880c824a6f0865a621530ece0b796d5'
  is: delegation
  target: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  bytes: 23
  says: the account's code is a 23-byte EIP-7702 delegation to the verified Maiga logic
  for:
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x24ed229be880c824a6f0865a621530ece0b796d5'
  is: 1
  says: 'the account has nonce 1: an EOA whose key signed a delegation'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24ed229be880c824a6f0865a621530ece0b796d5'
  is: '594947704096810'
  says: the account holds 0.000595 ETH
  for:
  - evidence-2
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24ed229be880c824a6f0865a621530ece0b796d5'
  is: '0'
  says: the account holds no USDT
  for:
  - notes
- id: name
  source: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  file: project/contracts/MaigaSmartAccount.sol
  line: 9
  has: contract MaigaSmartAccount is ERC721Holder, ERC1155Holder {
  says: the verified logic is MaigaSmartAccount
  for:
  - name
- id: ownkey
  source: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  file: project/contracts/MaigaSmartAccount.sol
  lines:
  - 82
  - 86
  has: if (ethSignedHash.recover(signature) != address(this)) {
  says: a call runs only when the recovered address is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  file: project/contracts/MaigaSmartAccount.sol
  lines:
  - 18
  - 39
  has: _validateSignature(hash, signature);
  says: execute, open to any caller, checks the signature before making the call
  for:
  - what
- id: batch
  source: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  file: project/contracts/MaigaSmartAccount.sol
  lines:
  - 56
  - 70
  has: _validateSignature(hash, signature);
  says: executeBatch, open to any caller, checks the signature before making the calls
  for:
  - what
- id: no1271
  selector: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: btx
  tx: '0xf5f98fe9d9833cc3d847ff6ddaa18a23ae4562fde090029d46b0b4c77b550880'
  to: '0x24ed229be880c824a6f0865a621530ece0b796d5'
  ok: true
  says: a signed executeBatch to the account succeeded
  for:
  - evidence-2
- id: replay-eip
  replay: '0xa08b034356af93ba250773311fbffa0eca013787f0a2ade9912d7b4300ccd7ad'
  run: eip8151
  ok: true
  says: a batch on another account delegated to this logic still succeeds under the change
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24ed229b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (funds-locked): MaigaSmartAccount 7702 logic accepts only the account''s
    own signature, no ERC-1271; taking it as real code locks the account; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Account's funds lock if it takes its Maiga account logic as real code: all 10 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers t"
  claims: "688455340e6743cf24643ee8047f6361692882eadd511a804935d7b2bff1aca5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 18, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "1d2b4c505a13dcfd0db89f333cf2adaf3f21464b1a80b51d6f85dbb6d5833426"
related: []
---

## What happens

This account runs Maiga's smart account logic by EIP-7702 delegation: anyone may submit a call or a batch, which runs only on the account's own signature. The delegation keeps working; as real code, its key's signatures stop counting and it could not send transactions, so its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x114d1acf57133235acfb46d4d802c3edbedc36d0#code) recovers each signature with ECDSA and accepts it only when the recovered address is the account itself.
- The [account](https://etherscan.io/address/0x24ed229be880c824a6f0865a621530ece0b796d5) holds 0.00059 ETH and [ran a signed batch](https://etherscan.io/tx/0xf5f98fe9d9833cc3d847ff6ddaa18a23ae4562fde090029d46b0b4c77b550880).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the 23-byte EIP-7702 delegation indicator to MaigaSmartAccount 0x114d1acf57133235acfb46d4d802c3edbedc36d0 (verified, not a proxy, no admin). execute (lines 18-40) and executeBatch (lines 56-80) take any caller, hash chainid, address(this), the stored nonce and the call(s), and pass the hash to _validateSignature (lines 82-87), which recovers the EIP-191 hash with OpenZeppelin ECDSA.recover and reverts Unauthorized unless the result is address(this) (line 84). The only storage is the nonce: no stored key, no ERC-1271. The rest of the code is the ERC-721/ERC-1155 receiver hooks, supportsInterface and receive, none of which move funds. As a delegation the account keeps signing under EIP-8151; if this logic were its real code, ecrecover would return nothing for its key and ECDSA.recover would revert, and EIP-3607 stops an account with code from sending, so its ETH (and any token it holds) would have no exit.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 accounts delegate to this code at block 26,590,000.
- Ruled out: erc1271 or a stored key: the logic keeps only a nonce, the runtime code has no isValidSignature selector (0x1626ba7e or 0x20c13b0b), and the recovery is compared with address(this) alone (line 84).
- Ruled out: direct-path: execute and executeBatch are the only functions that make calls, and both need the account's own signature; the receiver hooks, supportsInterface and receive move nothing.
- Ruled out: breaks-by-itself: ECDSA.recover forwards all gas to the precompile, and the family's replay of a real executeBatch on another account delegated to this logic (0xa08b034356af93ba250773311fbffa0eca013787f0a2ade9912d7b4300ccd7ad, account 0x0d1dab3ac7ba222beeabedcc113dbf8b210ffbe6) succeeds under EIP-8151 with the delegation in place.
- Ruled out: unused: a live account delegated to this logic that holds 0.000595 ETH and ran a signed executeBatch at block 25,847,976 (a type-4 transaction that installed the delegation); USDC and USDT balances read zero.
- Ruled out: old card: filed LOW; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked. 16 other addresses run this code; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 17 -> 18, every account on the delegate at block 26,590,000 (#3670).
