---
id: relayhub-d216153c-signed-shortcut-lost
format: 2
title: GSN relay hub stops relaying users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A user whose account takes real code can no longer be relayed; deposits and stakes need no user signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  name: RelayHub
  code: verified
  code_url: https://etherscan.io/address/0xd216153c06e857cd7f72665e0af1d7d82172f494#code
  copies: 3
  family: b356a0502cd82b95df81dd3568b41aa1
  upgradeable: 'no'
value:
  usd: 18361
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Tell users of apps relaying through this hub that an account with real code cannot be relayed; an EIP-7702
  delegation works.
evidence_level: source
checks:
- id: canrelay
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  line: 1520
  has: hashedMessage.toEthSignedMessageHash().recover(signature) != from
  says: canRelay accepts the relayed call only if the ECDSA-recovered signer is the user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrongsig
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1520
  - 1522
  has: PreconditionCheck.WrongSignature
  says: any other recovered address returns WrongSignature, with no other way to pass
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  line: 1289
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile, with no fixed gas amount
  for:
  - evidence-1
  - what
- id: nonce
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  line: 1618
  has: nonces[from]++;
  says: the user's nonce advances only after the check passed
  for:
  - evidence-2
  - what
- id: forward
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  line: 1701
  has: recipient.call.gas(gasLimit)(encodedFunctionWithFrom)
  says: the hub calls the app with the user's address appended
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1482
  - 1487
  has: dest.transfer(amount);
  says: withdraw pays the caller's own deposit, with no signature
  for:
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  is: 10169385814178602675
  says: the hub holds 10.17 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GSN v1 RelayHub (verified): canRelay/relayCall recover the user''s signature with ECDSA only, so
    an account with real code cannot be relayed. The card stays a candidate with an open question (whether any relay
    is registered at the block needs the hub''s event logs, which the gateway does not serve). Refuter: unsure,
    only on dormancy (recoveries by this address end at block 24,504,093; 14 transactions in 90 days per the tool,
    mostly withdraw/unstake in the latest traced three): the header carries the tool''s activity figure and the
    card makes no claim that relaying is live. INFORMATIONAL PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: canRelay (RelayHub.sol:1520) passes only on ecrecover match, no ERC-1271; all checks ok; the PQ-15 card at this address is a different issue."
  claims: "655b906815b77bb41654ca8b7b19446f08f46aa57b12a6a4eafa4c4d85e0d87f"
related: []
---

## What happens

GSN v1 RelayHub lets a registered relay send a user's call to an app after checking the user's ECDSA signature. An account that takes real code fails that check and is not relayed; an EIP-7702 delegation keeps working.

## Evidence

- [canRelay](https://etherscan.io/address/0xd216153c06e857cd7f72665e0af1d7d82172f494#code) accepts a relayed call only if ECDSA recovery of the signature gives the user's address.
- [relayCall](https://etherscan.io/address/0xd216153c06e857cd7f72665e0af1d7d82172f494#code) forwards the call to the app only after that check passes.

## Reviewer notes

### Mechanism

relayCall (lines 1566-1650) calls canRelay (line 1606). canRelay (1501-1545) hashes the relayed call, recovers the signer from the 65-byte signature with ECDSA.recover (line 1251-1290, ecrecover at 1289) and returns the status WrongSignature (line 1521) unless the recovered address is `from`; relayCall then emits CanRelayFailed and returns, so nothing is relayed. There is no ERC-1271 branch. Only after the check passes does it advance nonces[from] (1618) and call the app with `from` appended (recipientCallsAtomic, line 1701). Deposits (depositFor, 1461) and relay stakes (stake, 1376) are withdrawn by msg.sender (withdraw 1482, unstake 1433) with no user signature. The hub has no owner, pause or upgrade function. At block 26,438,999 it holds 10.17 ETH. Two of the three latest calls the study traced are withdraw calls (blocks 26,046,995 and 26,141,611); relayCall needs a relay in the Registered state, which only the logs show.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: erc1271: canRelay (1501-1545) only recovers with ECDSA and has no isValidSignature call.
- Ruled out: gas: ecrecover is called through Solidity (line 1289), with no fixed gas amount; the scan finds no constant gas (ec_gas_const null), so nothing fails with nobody migrating.
- Ruled out: rechecked-later: the signature is checked in the same call that relays it, and the signer's nonce is advanced then; no other party holds it for a later check.
- Ruled out: unused-implementation / proxies: not a proxy (proxy_of empty); it holds the state itself. Two more addresses run the same code and are not part of this card.
- Ruled out: direct-path: the hub forwards the call to the app (line 1701); whether the app accepts the same act by a direct call depends on each app, which this card does not read.
- Ruled out: penalizeRepeatedNonce and penalizeIllegalTransaction also recover, but the signer there is a relay, which registerRelay (line 1408) requires to be tx.origin, so it is an account that sends transactions.

### Questions

- Is any relay registered at block 26,438,999? relayCall needs a relay in the Registered state; the RelayAdded and RelayRemoved events of this hub show it, and storage cannot be listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
