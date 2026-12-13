---
id: amoraagentaccount-00e61ad3-signed-shortcut-lost
format: 2
title: Amora agent account owner loses signed operations after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the NFT holder still acts by calling the account directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00e61ad39b4e32d4137b8ec001ac801f810228f6'
  name: AmoraAgentAccount
  project: amora
  code: verified
  code_url: https://etherscan.io/address/0x00e61ad39b4e32d4137b8ec001ac801f810228f6#code
  copies: 27
  family: 9f5124b107c7b478eee9dca29aeb8715
  admin: '0xcb788115b3b38188ca82330e99c2b60a8c27c090'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call execute directly, or keep an EIP-7702 delegation, if the NFT holder's account moves to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x00e61ad39b4e32d4137b8ec001ac801f810228f6'
  has: 73636ea8325f9b5d6270db8febbd51598ed93a41fc5af4
  says: the address delegate-calls the verified AmoraAgentAccount code
  for:
  - evidence-1
  - name
  - what
- id: name-line
  source: '0x636ea8325f9b5d6270db8febbd51598ed93a41fc'
  file: AmoraAgentAccount_remix.sol
  line: 16
  has: contract AmoraAgentAccount is BaseAccount
  says: the verified code is AmoraAgentAccount
  for:
  - name
  - project
- id: owner-fn
  source: '0x636ea8325f9b5d6270db8febbd51598ed93a41fc'
  file: AmoraAgentAccount_remix.sol
  lines:
  - 74
  - 78
  has: return IERC721(tokenContract).ownerOf(tokenId);
  says: the owner is whoever holds the account's NFT
  for:
  - what
  - whose
- id: validate
  source: '0x636ea8325f9b5d6270db8febbd51598ed93a41fc'
  file: AmoraAgentAccount_remix.sol
  lines:
  - 124
  - 127
  has: if (signer == owner()) return SIG_VALIDATION_SUCCESS;
  says: a user operation's ECDSA signature is accepted when it recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: isvalid
  source: '0x636ea8325f9b5d6270db8febbd51598ed93a41fc'
  file: AmoraAgentAccount_remix.sol
  lines:
  - 158
  - 161
  has: if (signer == owner()) return IERC1271.isValidSignature.selector;
  says: ERC-1271 answers yes only for an ECDSA signature that recovers to the owner
  for:
  - evidence-1
  - what
- id: execute
  source: '0x636ea8325f9b5d6270db8febbd51598ed93a41fc'
  file: AmoraAgentAccount_remix.sol
  line: 110
  has: if (msg.sender != address(entryPoint()) && msg.sender != owner()) revert NotAuthorized();
  says: execute accepts a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x00e61ad39b4e32d4137b8ec001ac801f810228f6'
  fn: owner()(address)
  is: '0xcb788115b3b38188ca82330e99c2b60a8c27c090'
  says: the account's owner at the block
  for:
  - evidence-3
  - whose
- id: ownerof
  call: '0x75b1094abe06cefbda3f4d173020980c9fcbff83'
  fn: ownerOf(uint256)(address)
  args:
  - 1471
  is: '0xcb788115b3b38188ca82330e99c2b60a8c27c090'
  says: the owner holds token 1471 of the NFT contract
  for:
  - evidence-3
  - whose
- id: nft-name
  call: '0x75b1094abe06cefbda3f4d173020980c9fcbff83'
  fn: name()(string)
  is: Amora Genesis
  says: the NFT contract is Amora Genesis
  for:
  - evidence-3
  - project
- id: owner-code
  code: '0xcb788115b3b38188ca82330e99c2b60a8c27c090'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00e61ad3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AmoraAgentAccount: obeys the holder of Amora Genesis token 1471, whose ECDSA signatures for user
    operations and ERC-1271 stop counting if its account takes real code; the holder can still call execute directly.
    Moved to signed-shortcut-lost, PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature and isValidSignature (lines 124-127, 158-161) recover with ECDSA against owner()=ownerOf(1471); execute (line 110) admits the owner directly; the holder is a 7702 delegation"
  claims: "632e137882ef20ebcad99c2063584a0b4a9f5ba2d9aa0fdfd29bdb63ebd9eae8"
- who: "skylenet:T-01a2693f-d7ab-73a1-9355-a58440c91fb1, GPT"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified account source recovers the NFT holder; checked ownership and delegation match, while execute permits the holder to call directly."
  claims: "04ca1f536d84d1e240eca5ea0493d469c5acba393122ce2c3f4e2860c496ed95"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim's check passes at the block: clone code, owner() = NFT holder, ECDSA-only validation, and the direct execute path the holder keeps"
  claims: "04ca1f536d84d1e240eca5ea0493d469c5acba393122ce2c3f4e2860c496ed95"
related: []
---

## What happens

This agent account obeys whoever holds its NFT, who can call it directly or sign operations with ECDSA. If that holder's account takes real code, its signatures stop counting here; direct calls still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [The account's code](https://etherscan.io/address/0x636ea8325f9b5d6270db8febbd51598ed93a41fc#code) recovers signed operations and ERC-1271 signatures with ECDSA and compares them with the NFT holder.
- [execute](https://etherscan.io/address/0x636ea8325f9b5d6270db8febbd51598ed93a41fc#code) also accepts a direct call from the NFT holder, with no signature.
- [The holder](https://etherscan.io/address/0xcb788115b3b38188ca82330e99c2b60a8c27c090) owns Amora Genesis token 1471, this account's NFT, and has an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The address is a 173-byte token-bound account clone that delegate-calls 0x636ea832 (verified AmoraAgentAccount) and carries chain id 1, token contract 0x75b1094a (Amora Genesis) and token id 1471 in its code. owner() (lines 74-78) returns ownerOf(1471). _validateSignature (lines 124-127) recovers the user operation's signature with ECDSA and accepts it when it equals owner(); otherwise it tries a session key granted by the owner (lines 129-147), limited to two target functions. isValidSignature (lines 158-161) recovers with ECDSA and accepts only owner(), with no ERC-1271 call to an owner that has code. execute (line 110) accepts msg.sender == entryPoint or owner(), so the holder can always call it directly; grantSessionKey, revokeSessionKey and setTargets are onlyOwner direct calls too. Under EIP-8151 a holder whose account takes real code no longer recovers, so its user operations and off-chain ERC-1271 signatures for this account fail, while direct calls keep working.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: the row's old root issue (a stored key to rotate): the owner is not a stored key but the NFT holder, and the same acts stay open to it by direct calls (execute, line 110), so the signed path is a shortcut.
- Ruled out: session keys: a session key whose account takes real code would stop validating, and the owner can grant another with grantSessionKey (lines 90-99); whether any session key was ever granted here needs the account's SessionKeyGranted logs, which were not read. EntryPoint getNonce(account, 0) is 0 at the block, so no user operation with nonce key 0 has run.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature and _validateSignature have none (lines 124-127, 158-161).
- Ruled out: a fault without anyone migrating: no fixed gas amount; recovery goes through OpenZeppelin ECDSA with all gas. The account holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
