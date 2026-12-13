---
id: auroxbridge-0b0a3900-signed-shortcut-lost
format: 2
title: Aurox bridge relayed swaps stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path needs a signature; a user with real code can still call the swap directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b0a390074559cc35cb47502efa9f3cc3776a2ec'
  name: AuroxBridge
  code: verified
  code_url: https://etherscan.io/address/0x0b0a390074559cc35cb47502efa9f3cc3776a2ec#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda70a692c7e88901b8c03e00245d601a10dd2c73'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts take real code to call registerSwap or registerUsdcSwap directly instead of signing
  relayed calls.
evidence_level: source
checks:
- id: meta-entry
  source: '0x0b0a390074559cc35cb47502efa9f3cc3776a2ec'
  file: contracts/EIP712MetaTransaction.sol
  line: 44
  has: require(verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match");
  says: executeMetaTransaction runs a relayed call only when the user's signature verifies
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x0b0a390074559cc35cb47502efa9f3cc3776a2ec'
  file: contracts/EIP712MetaTransaction.sol
  line: 68
  has: address signer = ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: the signer of a relayed call is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match-user
  source: '0x0b0a390074559cc35cb47502efa9f3cc3776a2ec'
  file: contracts/EIP712MetaTransaction.sol
  line: 70
  has: return signer == user;
  says: the recovered address must be the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: direct-sender
  source: '0x0b0a390074559cc35cb47502efa9f3cc3776a2ec'
  file: contracts/EIP712MetaTransaction.sol
  lines:
  - 73
  - 85
  has: sender = msg.sender;
  says: for a direct call msgSender is the caller itself
  for:
  - action
  - justification
  - what
- id: register
  source: '0x0b0a390074559cc35cb47502efa9f3cc3776a2ec'
  file: contracts/AuroxBridge.sol
  lines:
  - 76
  - 95
  has: address sender = EIP712MetaTransaction.msgSender();
  says: registerSwap is external and pulls the tokens of msgSender, the direct caller or the signed user
  for:
  - action
  - justification
  - what
- id: relayed-tx
  tx: '0x74e1401f550051a1ac86cc0e55dfe3db0969fbb76184c7a123f838fb93956c69'
  to: '0x0b0a390074559cc35cb47502efa9f3cc3776a2ec'
  ok: true
  says: a relayer's executeMetaTransaction call for a user succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b0a3900, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. AuroxBridge 0x0b0a3900 accepts relayed swap requests only when ecrecover
    returns the named user, with no ERC-1271; registerSwap and registerUsdcSwap are external with no caller restriction,
    so a user whose account takes real code loses only the relayed path: PQ-19, INFORMATIONAL, liveness. It holds
    1.99 USDC; whose is left empty. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction accepts only an ecrecover match to the named user (EIP712MetaTransaction.sol:44,68-70); registerSwap/registerUsdcSwap are external and use msgSender, so direct calls remain"
  claims: "08a4fa7b357a66225ac0eaae8b373624f401d2683bc8c3ab1143e4ea82afe35f"
related: []
---

## What happens

The bridge takes a user's swap request either as a direct call or as a call a relayer submits with the user's ECDSA signature. A user whose account takes real code loses the relayed path; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0b0a390074559cc35cb47502efa9f3cc3776a2ec#code) recovers the signer with ecrecover and requires it to be the user named in the call.
- A relayer submitted a [signed swap request](https://etherscan.io/tx/0x74e1401f550051a1ac86cc0e55dfe3db0969fbb76184c7a123f838fb93956c69) for a user through this path.

## Reviewer notes

### Mechanism

executeMetaTransaction (EIP712MetaTransaction.sol, lines 35-52) builds an EIP-712 hash of the user's nonce, address and call data, and verify (lines 67-71) recovers it with ecrecover and requires the result to equal the named user. The contract then calls itself with the user's address appended, and msgSender (lines 73-85) reads that address back; for any other caller msgSender is msg.sender. registerSwap and registerUsdcSwap (AuroxBridge.sol, lines 76-152) pull the user's tokens from msgSender, so a user calls them directly with the same effect. The node's buyAssetOnBehalf and buyUsdcOnBehalf use the same msgSender check (line 31), so the node can also call directly. Owner functions use Ownable's msg.sender and take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify (lines 67-71) has none, so the relayed path is lost for them; the direct call stays.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: a signature another party holds and rechecks later: the signature is checked once, in the same transaction that executes the call.
- Ruled out: the node key: the node address holds an EIP-7702 delegation at the block, which EIP-8151 still recovers, and it can call buyAssetOnBehalf directly anyway.
- Ruled out: funds locked: users' tokens are pulled only within the call they make; the owner sweeps holdings with withdraw and batchWithdraw without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
