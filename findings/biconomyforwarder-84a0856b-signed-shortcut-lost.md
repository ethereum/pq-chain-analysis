---
id: biconomyforwarder-84a0856b-signed-shortcut-lost
format: 2
title: Biconomy forwarder users whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only a user who moves its account to real code loses the relayed way; a direct call to the target
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  name: BiconomyForwarder
  project: biconomy
  code: verified
  code_url: https://etherscan.io/address/0x84a0856b038eaad1cc7e297cf34a7e72685a8693#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbb3982c15d92a8733e82db8ebf881d979cfe9017'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell users to call target contracts directly, not through the forwarder, once their accounts take real code.
evidence_level: source
checks:
- id: rec712
  source: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  file: BiconomyForwarder.sol
  line: 241
  has: require(digest.recover(sig) == req.from, "signature mismatch");
  says: the EIP-712 path requires the recovered signer to equal the request's sender
  for:
  - evidence-1
  - justification
  - what
- id: recps
  source: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  file: BiconomyForwarder.sol
  line: 288
  has: require(digest.recover(sig) == req.from, "signature mismatch");
  says: the personal-sign path requires the recovered signer to equal the request's sender
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  file: openzeppelin-solidity/contracts/cryptography/ECDSA.sol
  line: 59
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: append
  source: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  file: BiconomyForwarder.sol
  lines:
  - 131
  - 133
  has: abi.encodePacked(req.data, req.from)
  says: the forwarder calls the target with the user's data and appends the user as sender
  for:
  - what
  - whose
- id: no1271
  selector: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the forwarder never asks a signer through ERC-1271
  for:
  - what
- id: no1271legacy
  selector: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: team
  source: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  file: BiconomyForwarder.sol
  line: 14
  has: A trusted forwarder for Biconomy relayed meta transactions
  says: the verified source names Biconomy
  for:
  - project
- id: trusted
  call: '0x58a2b3483d1eb8823b73f699cbd1807c468120a6'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  is: 'true'
  says: the NFT drop trusts this forwarder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: clone
  bytecode: '0x58a2b3483d1eb8823b73f699cbd1807c468120a6'
  has: 363d3d373d3d3d363d73e8dd2ff0212f86d3197b4afdc6dac6ac47eb10ac5af4
  says: the NFT drop is a minimal proxy of the DropERC721 code at 0xe8dd...10ac
  for:
  - evidence-2
- id: ctx
  source: '0xe8dd2ff0212f86d3197b4afdc6dac6ac47eb10ac'
  file: contracts/openzeppelin-presets/metatx/ERC2771ContextUpgradeable.sol
  lines:
  - 30
  - 39
  has: return super._msgSender();
  says: the drop takes the appended sender only from a trusted forwarder, else the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctxsender
  source: '0xe8dd2ff0212f86d3197b4afdc6dac6ac47eb10ac'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/ContextUpgradeable.sol
  line: 24
  has: return msg.sender;
  says: a direct call acts as its caller
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-84a0856b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Biconomy forwarder: both execute paths relay a call only when ecrecover equals req.from (lines 241,
    288), no ERC-1271; a user can call the target directly instead (backed for one target that trusts it, an NFT
    drop proxy 0x58a2 whose direct call acts as the caller). A user whose account takes real code loses only relayed
    calls: PQ-19, INFORMATIONAL. Project biconomy from a verified source comment (line 14). The latest relayed transaction
    reverted for an untraced reason and is not cited. Refuter agreed on every part. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both execute paths require ecrecover == req.from (BiconomyForwarder.sol:241, 288), no ERC-1271; a drop that trusts it takes the direct caller as sender (ContextUpgradeable:24)"
  claims: "d26eb088ec1d64a6a0cf49b0a9144eb57a8caca38f5e955a78c1a2bf10bfd5bc"
related: []
---

## What happens

Biconomy's forwarder relays a call to a target contract when the user named in the request signs with ECDSA; it never asks a signer through ERC-1271. A user whose account takes real code loses relayed calls; an EIP-7702 delegation keeps working. An NFT drop that trusts it still takes direct calls.

## Evidence

- [executeEIP712 and executePersonalSign](https://etherscan.io/address/0x84a0856b038eaad1cc7e297cf34a7e72685a8693#code) require the ECDSA-recovered signer to equal the request's sender.
- An [NFT drop](https://etherscan.io/address/0x58a2b3483d1eb8823b73f699cbd1807c468120a6#code) trusts this forwarder and, when called directly, takes its caller as the sender.

## Reviewer notes

### Mechanism

executeEIP712 (BiconomyForwarder.sol 123-142) and executePersonalSign (165-182) call _verifySigEIP712 (205-242) or _verifySigPersonalSign (265-289), which build the request digest and require digest.recover(sig) == req.from (lines 241, 288). recover is OpenZeppelin 3.x ECDSA: Solidity ecrecover with all gas, reverting on the zero address (ECDSA.sol 59-60). The forwarder then calls req.to with req.data and req.from appended (lines 131-133, 171-173). Under EIP-8151 a req.from with real code recovers nothing and the call reverts. The forwarder has no unsigned execute path; the direct path is on the target. The NFT drop 0x58a2...20a6 is an EIP-1167 clone of 0xe8dd...10ac, whose isTrustedForwarder(this) is true; its _msgSender takes the appended address only from a trusted forwarder, else msg.sender (ERC2771ContextUpgradeable.sol 30-39, ContextUpgradeable.sol 24). Its claim also requires _msgSender() == tx.origin for a direct call, which an account with real code meets by sending its own transaction (EIP-8141).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the forwarder's code.
- Ruled out: a break with nobody migrating: recovery is Solidity ecrecover with all gas forwarded (ECDSA.sol line 59), no fixed gas amount; the dossier lists no replays.
- Ruled out: a signature rechecked later: the signature is checked in the same call that uses it.
- Ruled out: a closed path: the forwarder is not pausable, its owner 0xbb39...9017 is set, and the dossier counts 12 transactions to it in the 90 days to the block; the latest, 0x71a3eff4...3a67 (block 26,184,436, a relayed multicall to the NFT drop signed and sent by the same account), failed, cause not traced.
- Ruled out: holdings: the forwarder holds no ETH or priced tokens by the tool's read and is not designed to hold funds; it only relays calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
