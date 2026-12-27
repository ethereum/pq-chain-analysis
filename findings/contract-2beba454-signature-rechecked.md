---
id: contract-2beba454-signature-rechecked
format: 2
title: "Slashes of WSRO bonds fail once the bonded account takes real code"
status: confirmed
severity: MEDIUM
justification: "A bonded account with real code escapes its slash; no update path, but only its own bond is at stake."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-26
block: 26716000
contract:
  address: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2beba454d810eac41c6778e351f81d37a07ae03b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 
  last:
impact: liveness
action: "Deploy a version that accepts only statements sent as transactions, so a slash needs no signature check."
evidence_level: executed
checks:
- id: slash-fn
  bytecode: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  has: "63c79acf1b"
  says: "the code has function 0xc79acf1b, the slash the fork run called"
  for: [what, evidence-1, notes]
- id: recovery
  bytecode: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  has: "6020604051602081039080840390855afa"
  says: "the code runs Solidity's built-in ecrecover, which forwards all gas"
  for: [notes]
- id: run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/075a2376ccdfd648cd2e2476b4f6eba141733da1/anchor-slash/README.md
  says: "two conflicting signed statements took the whole bond; with an empty recovery the slash reverted and the bond was withdrawn"
  for: [what, evidence-1, evidence-3, justification, action, notes, whose]
- id: token
  call: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  fn: "bondToken()(address)"
  is: "0x8bda622a10fbb1e4a15b37507f65fc5b5755ceb8"
  says: "bonds are held in the token 0x8bda622a"
  for: [what, evidence-2]
- id: symbol
  call: "0x8bda622a10fbb1e4a15b37507f65fc5b5755ceb8"
  fn: "symbol()(string)"
  is: "WSRO"
  says: "that token's symbol is WSRO"
  for: [what, evidence-2]
- id: held
  call: "0x8bda622a10fbb1e4a15b37507f65fc5b5755ceb8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2beba454d810eac41c6778e351f81d37a07ae03b"]
  is: 40000000000000000000000
  says: "the contract holds 40,000 WSRO"
  for: [evidence-2, notes]
- id: bond-1
  call: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  fn: "bondOf(address)(uint256)"
  args: ["0x8d1f2713eb83e4d55fbeda47b26fd08ec9170e14"]
  is: 20000000000000000000000
  says: "0x8d1f2713 has a bond of 20,000 WSRO"
  for: [what, evidence-2, whose]
- id: bond-2
  call: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  fn: "bondOf(address)(uint256)"
  args: ["0xf51ac8fd4112bf1d45fd5c38d5abfe0c61ec3f5a"]
  is: 20000000000000000000000
  says: "0xf51ac8fd, the deployer, has a bond of 20,000 WSRO"
  for: [what, evidence-2, whose]
- id: key
  code: "0x8d1f2713eb83e4d55fbeda47b26fd08ec9170e14"
  is: empty
  says: "the active bonded account has no code: an ECDSA key signs for it"
  for: [what, notes]
- id: delay
  call: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  fn: "WITHDRAW_DELAY()(uint256)"
  is: 128
  says: "a bond can be withdrawn 128 blocks after its account's last anchor"
  for: [evidence-3, notes]
- id: anchor-tx
  tx: "0x5fba527fd862ed127207588ec7815cdc968420a84ead030f4fe2aff8d8b19a6d"
  to: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  ok: true
  says: "an anchor sent by 0x8d1f2713 in block 26,515,178"
  for: [notes]
- id: no-1271
  bytecode: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  has: "1626ba7e"
  absent: true
  says: "no ERC-1271 check in the code"
  for: [justification, notes]
- id: no-proxy
  storage: "0x2beba454d810eac41c6778e351f81d37a07ae03b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the EIP-1967 implementation slot is empty"
  for: [justification]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless its own code vouched in the same transaction"
  for: [what, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Slash re-recovers two signed statements by raw ecrecover (bytecode checks), no ERC-1271, no setter or upgrade; only the bonder's own 20,000 WSRO is at stake and nothing locks, so MEDIUM follows."
  claims: "0e9b569dcff7141525d48c12804cd5dd081cece661f0ac4d9ac46a60512a0da0"
related: []
---

## What happens

Accounts bond WSRO here to anchor another chain's state. If one signs two different statements for the same height, anyone can submit both signatures and take its bond. Once that account takes real code, the signatures recover nothing: the slash fails and the account can withdraw its bond.

## Evidence

- [On a fork](https://github.com/ethereum/pq-chain-analysis/blob/075a2376ccdfd648cd2e2476b4f6eba141733da1/anchor-slash/README.md), two conflicting statements signed by a bonded key gave a reporter its whole bond of 20,000 WSRO.
- [The contract](https://etherscan.io/address/0x2beba454d810eac41c6778e351f81d37a07ae03b) holds 40,000 WSRO: two bonds of 20,000, one of them its deployer's.
- [The same fork run](https://github.com/ethereum/pq-chain-analysis/blob/075a2376ccdfd648cd2e2476b4f6eba141733da1/anchor-slash/README.md) with an empty recovery: the slash reverts, and 129 blocks after its last anchor the account withdraws everything.

## Reviewer notes

### Mechanism

Function 0xc79acf1b takes a height, two roots with their work values and two signatures. It recovers both signatures over the hash that function 0x35950098 returns, and needs the same bonded account behind both. It then sets that account as slashed and pays its bond to the caller. The same statement twice, or a second signature for another height, is refused. With real code on the account, ecrecover returns nothing for it unless its own code vouches in that transaction, and it gains by not vouching: the slash reverts with 0x50ad628b.

anchor needs a bond of 20,000 WSRO and is a transaction of the account itself, so it involves no signature check. withdraw pays the caller's bond from 128 blocks after its last anchor. Inside that window the slash is what holds the account to its statements, and real code voids it. After it, the account can take the bond back without migrating.

The code has no owner, setter or upgrade: only a new contract changes the check.

### Checks

- No verified source: the slash was run on a fork, not read. The run used a test key with a bond of its own; no real account signed conflicting statements in it.
- Live: 0x8d1f2713 has sent most anchors, the last before the block in block 26,515,178.
- Severity MEDIUM, as on relayerregistry-04e7ac5b-signature-rechecked: the reporter misses a reward it holds nowhere, the bond is the signer's own money, and nothing is locked.
- Ruled out: an ERC-1271 path: the selector is not in the code.
- WSRO is not a priced token, so the value is $0.
- eth_getCode at block 26,716,000: 3,925 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,716,000: no answer
- Sourcify and Etherscan for 0x2beba454d810eac41c6778e351f81d37a07ae03b: not verified
- value at block 26,716,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26716000.
- 2026-12-26: judgment written; found by the #5641 scan of code called since block 26,707,601.
