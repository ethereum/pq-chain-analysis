---
id: contract-070bbd59-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  move the ETH first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x070bbd59f5f61a91186c55be2066f395c75f4e0d'
  code: bytecode
  code_url: https://etherscan.io/address/0x070bbd59f5f61a91186c55be2066f395c75f4e0d#code
  copies: 252
  family: '0x74e0476027fd74fcad56f9d9a8709e7ea952f41c2d392448b4fa664596087fb0'
value:
  usd: 91
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its ETH out, before it takes this logic as real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x070bbd59f5f61a91186c55be2066f395c75f4e0d'
  is: delegation
  target: '0x90eb758023ae47a5dd73b78307d515aebde14228'
  says: the account's code is an EIP-7702 delegation to the logic 0x90eb...4228
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x070bbd59f5f61a91186c55be2066f395c75f4e0d'
  is: 2
  says: the account's nonce is 2 (transactions sent and applied delegations both count)
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x070bbd59f5f61a91186c55be2066f395c75f4e0d'
  is: '50516681007343600'
  says: the account holds 0.0505 ETH
  for:
  - evidence-3
  - what
- id: vuo
  selector: '0x90eb758023ae47a5dd73b78307d515aebde14228'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the logic has the ERC-4337 v0.7 validateUserOp entry
  for:
  - evidence-1
  - what
- id: epgate
  bytecode: '0x90eb758023ae47a5dd73b78307d515aebde14228'
  has: 5f336f71727de22e5e9d8baf0edac6f37da0321461016c57
  says: validateUserOp continues only when the caller is the EntryPoint v0.7
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x90eb758023ae47a5dd73b78307d515aebde14228'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered with the ecrecover precompile (address 1), forwarding all gas
  for:
  - evidence-1
  - what
- id: selfcmp
  bytecode: '0x90eb758023ae47a5dd73b78307d515aebde14228'
  has: 6001600160a01b03811630146101df57600191505061024356
  says: validateUserOp compares the recovered address with the account itself (ADDRESS) and returns 1, a failed
    signature, otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x90eb758023ae47a5dd73b78307d515aebde14228'
  has: 336f71727de22e5e9d8baf0edac6f37da0321480159061026b575033301415
  says: execute-type functions run only when the caller is the EntryPoint or the account itself
  for:
  - action
  - evidence-2
  - what
- id: exec
  selector: '0x90eb758023ae47a5dd73b78307d515aebde14228'
  fn: execute(address,uint256,bytes)
  says: the logic has execute
  for:
  - evidence-2
  - what
- id: batch
  selector: '0x90eb758023ae47a5dd73b78307d515aebde14228'
  fn: executeBatch((address,uint256,bytes)[])
  says: the logic has executeBatch
  for:
  - evidence-2
- id: no1271
  selector: '0x90eb758023ae47a5dd73b78307d515aebde14228'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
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
- who: r-070bbd59, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: nonce 2 includes at least one EIP-7702 authorization (the account is delegated),
    so it has sent at most one transaction; say ''its nonce is 2'' or ''has sent at most one transaction'' (the
    card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to unverified ERC-4337 logic 0x90eb... (read from bytecode):
    it validates only signatures that recover to the account itself, and execute, batch and deploy run only for
    the EntryPoint or the account; no ERC-1271 reply, no stored key. As real code its key would recover nothing
    and its ETH would lock; as a delegation all keeps working. PQ-20, INFORMATIONAL (was LOW), funds-locked. Candidate
    on bytecode evidence. Refuter objection resolved by me: evidence-3 said the account ''has sent 2 transactions'',
    but under EIP-7702 an applied authorization also raises the nonce; reworded to ''has nonce 2'' and corrected
    the check''s text. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selfcmp compares the recovered signer with ADDRESS, gate limits execute to the EntryPoint or the account, no1271 is absent; deleg and bal back the 0.05 ETH"
  claims: "ca20076f2c6b3a7d7ec7c56d9039c310c37c5d430b748eef4d30ab2dd1272e52"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic's code accepts a user operation only when the recovered signer is the account itself. All 13 checks re-ran ok on the node at block 26,438,999."
  claims: "d42035154bb3b5d2155602f5f693fe89aadc8cf8c85233bdb2e0e9174c4ad287"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selfcmp compares the recovered signer with ADDRESS, gate limits execute and batch to the EntryPoint or the account, no1271 absent; deleg and bal back the 0.05 ETH"
  claims: "8b80026031876adb295ae4e3ead0208e30efdb9f96a97241f1d5d5a2d3322b37"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 25 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "5cd9b1723f6eec59ea6ebde1454fee8b2f9cb6364943b6b944d2c821c6ee6ac6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 252, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "3221e2bb6317be6f827a9c977f7dd72cb139cbfa9cb007ad2238ac58d5775eb9"
related: []
---

## What happens

This account runs ERC-4337 wallet logic through an EIP-7702 delegation, which keeps working. User operations count only if the signature recovers to the account; other calls come from the EntryPoint or the account. As real code its key stops recovering and EIP-3607 stops it sending: its ETH locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0x90eb758023ae47a5dd73b78307d515aebde14228#code) accepts a user operation only when the recovered signer is the account itself.
- Its [execute and batch calls](https://etherscan.io/address/0x90eb758023ae47a5dd73b78307d515aebde14228#code) run only for the EntryPoint or the account; it has no ERC-1271 reply.
- The [account](https://etherscan.io/address/0x070bbd59f5f61a91186c55be2066f395c75f4e0d) delegates to this logic, has nonce 2 and holds 0.05 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 2) whose code is the EIP-7702 indicator to unverified logic 0x90eb...4228 (3,459 bytes, read from its disassembly). validateUserOp (0x19822f7c) reverts unless the caller is the EntryPoint v0.7 0x0000000071727De22E5E9D8BAf0edAc6f37da032, hashes the user operation hash with the Ethereum signed-message prefix, recovers the signer with the ecrecover precompile forwarding all gas, and returns 0 only when the signer equals ADDRESS (the account itself), else 1 (signature failed). execute (0xb61d27f6), executeBatch (0x34fcd5be) and a CREATE2 deploy function (0x2c00bf25) revert unless the caller is the EntryPoint or the account itself (CALLER ADDRESS EQ). There is no ERC-1271 selector and no stored key: the only signer is the account's own key. As a delegation it keeps recovering under EIP-8151. If the account took this logic as real code, its own key would recover nothing, the EntryPoint would refuse its user operations, and EIP-3607 would stop it sending, so nothing could call execute and its 0.05 ETH would be stuck.

### Checks

- Header facts: this address alone, at block 26,438,999; 281 addresses run this code.
- Ruled out: another key or ERC-1271: the logic compares the recovered address only with ADDRESS, has no isValidSignature selector and reads no storage in its signature path (disassembly).
- Ruled out: the EntryPoint as a way out: it calls execute only after validateUserOp, which needs the account's own signature.
- Ruled out: breaks-by-itself: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount breaks under EIP-8151; the family has no replays.
- Ruled out: unused-implementation: this is a live account (nonce 2, 0.05 ETH), not the logic; the 281 accounts with this delegation are their own rows.
- Copies (#3670): 252 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-19: copies 281 -> 25, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 25 -> 252, every account on the delegate at the block (#4188).
