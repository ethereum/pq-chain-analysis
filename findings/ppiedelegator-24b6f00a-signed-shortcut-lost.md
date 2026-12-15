---
id: ppiedelegator-24b6f00a-signed-shortcut-lost
format: 2
title: pPIE holders lose signed vote delegation once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops for a holder whose account takes real code; a direct call still
  delegates.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  name: PPIEDelegator
  project: defipie
  code: verified
  code_url: https://etherscan.io/address/0x489dc359f9f1799fbf388abf91cfe7cb37736d6a#code
  proxy_of: '0x489dc359f9f1799fbf388abf91cfe7cb37736d6a'
  copies: 2
  family: 4d43837b0be8269b6ac6d83cdce280d2
  upgradeable: 'yes'
  admin: '0x64e2ea753fe3676ca0fc33f11ec5eec8bca6ac8d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders whose accounts take real code to set their delegate with a direct call; their signed delegations
  stop working.
evidence_level: source
checks:
- id: code
  code: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  is: contract
  bytes: 1050
  says: this address has 1,050 bytes of its own code
  for:
  - proxy_of
- id: impl-slot
  storage: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  slot: '0'
  is: '0x000000000000000000000000489dc359f9f1799fbf388abf91cfe7cb37736d6a'
  says: storage slot 0 holds the implementation the fallback delegates to
  for:
  - proxy_of
- id: impl-getter
  call: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  fn: implementation()(address)
  is: '0x489dc359f9f1799fbf388abf91cfe7cb37736d6a'
  says: the contract's own getter returns that implementation
  for:
  - proxy_of
- id: fallback
  source: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  file: contracts/PPIEDelegator.sol
  line: 79
  has: implementation.delegatecall(msg.data);
  says: the fallback runs the implementation's code on this address's storage
  for:
  - proxy_of
- id: sig-recover
  source: '0x489dc359f9f1799fbf388abf91cfe7cb37736d6a'
  file: contracts/PPIE.sol
  line: 297
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed delegation recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-uses
  source: '0x489dc359f9f1799fbf388abf91cfe7cb37736d6a'
  file: contracts/PPIE.sol
  lines:
  - 293
  - 302
  has: _delegate(signatory, delegatee);
  says: the recovered address's own delegation is what changes
  for:
  - evidence-1
  - what
- id: direct
  source: '0x489dc359f9f1799fbf388abf91cfe7cb37736d6a'
  file: contracts/PPIE.sol
  lines:
  - 280
  - 282
  has: _delegate(msg.sender, delegatee);
  says: a direct call sets the caller's delegation with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  fn: symbol()(string)
  is: pPIE
  says: the token at this address calls itself pPIE
  for:
  - what
- id: sig-live
  call: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b86d7e8977fd55e1f4696e60a3697601f8bab0eca9fbbdd0029f45fc44fcc078a7fe68094ceb6bae913cfa8fe5a8edb27dda716b47a86d20385d3b7d87bf2b469'
  is: 0x
  says: a signature from an address with no code is accepted at the block
  for:
  - what
- id: sig-checked
  call: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'PPie::delegateBySig: invalid signature'
  says: a signature that recovers nothing is rejected by the contract's own check
  for:
  - what
- id: direct-code-caller
  call: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x36de5bbc618a04c9b471208ef52ee2b1f536e92d'
  is: 0x
  says: a caller that has code can still set its own delegation
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the specification keeps a 7702 delegation working and returns nothing for real code
  for:
  - what
- id: set-impl
  source: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  file: contracts/PPIEDelegator.sol
  lines:
  - 106
  - 117
  has: if (msg.sender != RegistryInterface(registry).admin())
  says: only the registry's admin can replace the implementation
  for:
  - admin
  - upgradeable
- id: registry
  storage: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  slot: '1'
  is: '0x0000000000000000000000011135270bbb0627e769a7a2e24f2b2c7f14b3d83a'
  says: slot 1 holds the registry, packed with the reentrancy flag above it
  for:
  - admin
  - upgradeable
- id: admin
  call: '0x1135270bbb0627e769a7a2e24f2b2c7f14b3d83a'
  fn: admin()(address)
  is: '0x64e2ea753fe3676ca0fc33f11ec5eec8bca6ac8d'
  says: the registry names the timelock that may replace the implementation
  for:
  - admin
  - upgradeable
- id: team
  source: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  file: contracts/PPIEDelegator.sol
  line: 10
  has: '@author DeFiPie'
  says: the verified source names the team DeFiPie
  for:
  - project
- id: reg-impl
  call: '0x1135270bbb0627e769a7a2e24f2b2c7f14b3d83a'
  fn: pTokenImplementation()(address)
  is: '0x897540454fe376a747e009189d2912f1ce110949'
  says: the registry now names another implementation, which this proxy does not use
  for:
  - notes
- id: delay
  call: '0x64e2ea753fe3676ca0fc33f11ec5eec8bca6ac8d'
  fn: delay()(uint256)
  is: '172800'
  says: the registry's admin is a timelock with a two-day delay
  for:
  - notes
- id: cash
  call: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  fn: getCash()(uint256)
  is: '2949782987720338499535'
  says: the market holds the underlying token as cash at the block
  for:
  - evidence-3
- id: supply
  call: '0x24b6f00a2b5652cb81ea5b9fb5358cd759107145'
  fn: totalSupply()(uint256)
  is: '228376192482619082910572133'
  says: pPIE tokens are outstanding at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24b6f00a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card''s sig-live check states is: 0x, but its own calldata reverts ''PPie::delegateBySig:
    invalid nonce'' at block 26,438,999 (nonce 0x80, expiry 0), so the card cannot pass a re-run of its checks;
    it should carry a signature valid at the block (nonce = nonces[signer], expiry >= block.timestamp), as my sig-ok
    check does, or drop that check.'
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The pPIE market proxy at 0x24b6f00a runs the PPIEDelegate code at 0x489dc359 on its own storage:
    its implementation slot 0 and implementation() both name that address, and the verified fallback delegatecalls
    it. In that code delegateBySig rebuilds the EIP-712 digest from the stored name, chain id and address(this),
    recovers with ecrecover (PPIE.sol line 297) and records the recovered signatory''s own delegation, while delegate
    does the same for msg.sender with no signature (lines 280-282) and no check on the caller''s code. A holder
    whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working. The market holds
    2,949.78 of its underlying as cash and has pPIE outstanding, so it is in use; the registry''s admin is the timelock
    0x64e2ea75, which can replace the implementation. Migration notice, INFORMATIONAL. The refuter''s one objection
    does not hold: its sig-author calldata shifts one 32-byte word of the card''s sig-live data, and that copy reverts
    invalid nonce, while the card''s exact calldata returns 0x at block 26,438,999 when re-run here; the card was
    not changed.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. The proxy's storage slot 0 and its implementation() getter both name 0x489dc359, and its verified fallback delegatecalls that code on this address's storage (PPIEDelegator.sol line 79). In that code, delegateBySig rebuilds the EIP-712 digest from the stored name, chain id and address(this), recovers with ecrecover (PPIE.sol line 297) and records the recovered signatory's delegation, while delegate does the same for msg.sender with no signature (lines 280-282) and no check on the caller's code; a real signature presented at the block is accepted, a signature that recovers nothing reverts, and delegate from a caller that has code succeeds. The market is in use: getCash() returns the underlying and totalSupply() is non-zero. The header facts (proxy_of, upgradeable yes through the registry's admin, admin the timelock, project from the source's @author line) are backed. A holder whose account takes real code loses only the signed path, so the migration notice at INFORMATIONAL is right."
  claims: "8425d54c5c464b3d8f56f275f557ff17f4fd47dfb60c2f1a0990f5c761657610"
related: []
---

## What happens

pPIE holders set where their votes go with an off-chain ECDSA signature. Calling delegate from the account does the same, without a signature. An account that takes real code loses the signed path only; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x489dc359f9f1799fbf388abf91cfe7cb37736d6a#code) recovers the signer with ecrecover and sets that address's own delegate.
- [delegate](https://etherscan.io/address/0x489dc359f9f1799fbf388abf91cfe7cb37736d6a#code) sets the caller's delegate with no signature, and a caller that has code is accepted.
- The market is in use: at the block it holds the underlying token as cash and has pPIE outstanding ([the market](https://etherscan.io/address/0x24b6f00a2b5652cb81ea5b9fb5358cd759107145#code)).

## Reviewer notes

### Mechanism

Storage slot 0 of this address holds 0x489dc359f9f1799fbf388abf91cfe7cb37736d6a, and the proxy's fallback delegatecalls it with the caller's data, so the pPIE market's code runs on this address's storage; the registry now names another pToken implementation, which this proxy's fallback does not use. PPIE.sol delegateBySig (lines 293-302) builds the EIP-712 digest from the stored name, chainId and this address, recovers the signatory with ecrecover, requires a non-zero signatory, the next nonce and a live expiry, then calls _delegate(signatory, delegatee). delegate (lines 280-282) calls _delegate(msg.sender, delegatee) with no signature and no check on the caller's code. _delegate (lines 355-363) stores delegates[delegator] and moves accountTokens[delegator] as votes. No other line of the verified source calls ecrecover and there is no ERC-1271 path. setImplementation accepts only RegistryInterface(registry).admin(); the registry's admin at the block is the timelock 0x64e2ea753fe3676ca0fc33f11ec5eec8bca6ac8d. A test signature sent to this address is accepted at the block, which shows the proxy reaches the implementation with its own stored name in the domain, and delegate called from an address with code succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the verified source has one ecrecover and no isValidSignature, so a signer with code is never asked another way.
- Ruled out: which code runs: this is not an implementation used alone; it has 1,050 bytes of proxy code, its fallback delegates to the address in storage slot 0, and its own state is initialized (symbol, totalSupply and getCash all answer at the block).
- Ruled out: path closed: it is not; a signature from an address with no code and nonce 0 is accepted at the block, and a signature that recovers nothing is rejected by the contract's own error, so the signed path is open to holders.
- Ruled out: fixed gas: none; ecrecover is called from Solidity source, which forwards all gas, the scan records no gas constant for this code, and the family has no replay, so nothing here fails with nobody migrating.
- Ruled out: direct path: it is not restricted; delegate called from an address with code succeeds, so the caller need not be an EOA.
- Ruled out: neither path has a pause or other guard in the source.
- Ruled out: use: at the block the market holds the underlying token as cash and has pPIE outstanding, so the address is in use and this card is about it alone.
- Ruled out: the family: 2 addresses run this code; the other address's state was not read here and its facts are its own row's.
- Ruled out: transactions: no delegateBySig transaction is cited; the dossier's trace window records no recovery for this address and the family has no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
