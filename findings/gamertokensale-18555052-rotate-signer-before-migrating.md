---
id: gamertokensale-18555052-rotate-signer-before-migrating
format: 2
title: GamerToken sale stops if its whitelist signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the whitelist key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  name: GamerTokenSale
  code: verified
  code_url: https://etherscan.io/address/0x18555052a491d3590bb77a06a6e95124d6ad8837#code
  copies: 5
  family: 0d292d361ac3d6802978be91050165aa
  upgradeable: 'no'
  admin: '0x8ee3624e366518aca5b86520e3cf38b8aa121f98'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist admin with changeAdmin before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  file: GamerTokenSale.sol
  line: 617
  has: return !invalidHash[_rawHash] && whitelistAdmin == hash.recover(_sig);
  says: the signature must recover, with ECDSA, to the stored whitelistAdmin
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  file: GamerTokenSale.sol
  line: 1242
  has: isWhitelisted(keccak256(
  says: contribute runs the whitelist signature check
  for:
  - what
- id: admin
  call: '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  fn: whitelistAdmin()(address)
  is: '0x38a61BDEbAa1f312d6a7765165EF2c05d4957152'
  says: the stored whitelist admin key
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  file: GamerTokenSale.sol
  lines:
  - 583
  - 590
  has: whitelistAdmin = _admin;
  says: changeAdmin, onlyOwner, replaces the whitelist admin with any nonzero address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  fn: owner()(address)
  is: '0x8eE3624E366518ACA5B86520E3CF38b8aa121F98'
  says: the owner that can call changeAdmin
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  nonce: '0x8ee3624e366518aca5b86520e3cf38b8aa121f98'
  is: 25
  says: the owner is an account that has sent 25 transactions
  for:
  - action
  - evidence-2
  - justification
- id: units
  call: '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  fn: totalContributedUnits()(uint256)
  is: '0'
  says: nothing has been contributed
  for:
  - what
- id: gtx
  call: '0xce4f1eb5aef60c595bbd36d66f92e3761d2870a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  is: '849000000000000000000000000'
  says: the sale holds 849,000,000 GTX
  for:
  - what
- id: endtime
  call: '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  fn: getStateStartTime(bytes32)(uint256)
  args:
  - '0x73616c65456e6465640000000000000000000000000000000000000000000000'
  is: '0'
  says: no end time is set for the sale
  for:
  - what
- id: open
  call: '0x18555052a491d3590bb77a06a6e95124d6ad8837'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x58bafdbc000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: The provided hash is not whitelisted
  says: a contribute call passes the state check and stops at the whitelist signature check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-18555052, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GamerTokenSale (GTX): contribute accepts a contribution only with an ECDSA signature from the
    stored whitelist admin key (no code, never sent a transaction, presumed live), with no ERC-1271 path and no
    unsigned route; a refuter''s simulation with a substituted key passed the signature check. Contributions stop
    only if that key''s account moves to real code: a migration notice, INFORMATIONAL, PQ-17 (was LOW). The owner
    (no code, 25 transactions) replaces the key with changeAdmin first. The sale is open but dormant at block 26,438,999:
    no contributions, 849,000,000 GTX held, which go back to the team''s wallet if the owner ends it with none;
    whose and project stay empty. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkWhitelisted (line 617) compares only the ecrecovered signer to whitelistAdmin; changeAdmin (583-590) lets the owner rotate it; contribute at the block reaches that check"
  claims: "8b1c8beef9a2a0721621f331e9c15f4376eaab48725112090c394077c59916a5"
related: []
---

## What happens

This GTX sale takes a contribution only with an ECDSA signature from its stored whitelist key. It never ended: nobody has contributed, it holds 849 million GTX, and contributing still reaches that check. If the key's account takes real code, contributions stop; an EIP-7702 delegation keeps working.

## Evidence

- [checkWhitelisted](https://etherscan.io/address/0x18555052a491d3590bb77a06a6e95124d6ad8837#code) compares the ECDSA-recovered signer with the stored whitelistAdmin.
- The [owner](https://etherscan.io/address/0x8ee3624e366518aca5b86520e3cf38b8aa121f98) can replace the whitelist admin with changeAdmin.

## Reviewer notes

### Mechanism

contribute (lines 1233-1250) runs checkAllowed, which moves the state machine forward and requires contribute to be allowed in the current state, then isWhitelisted, which calls checkWhitelisted (line 617): the packed hash of contributor, limit and expiration, as an eth_sign message, must not be invalidated and must recover to whitelistAdmin through ECRecovery.recover (ecrecover, line 520). The sender must be the contributor (line 1250). whitelistAdmin is set in the constructor to 0x38a6...7152 (line 1401) and replaced by changeAdmin (lines 583-590, onlyOwner, nonzero). At the block the stored state is freeze, the saleInProgress start time (2018-09-04) has passed and no end time is set, so a call to contribute moves the sale into progress and reaches the signature check: a call with an arbitrary signature reverts with 'The provided hash is not whitelisted'. Nothing has been contributed and the contract holds 849,000,000 GTX. The owner can end the sale with setEndTime or endSale; with no contributions, onSaleEnded sends the tokens back to the team's wallet (line 1365), so the tokens do not depend on the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a whitelist admin with code: checkWhitelisted (line 617) only compares the recovered address.
- Ruled out: a direct path without the signature: contribute is the only function that sells tokens and it always runs isWhitelisted (line 1242).
- Ruled out: a closed path: the saleEnded start time is 0 and a contribute call at the block reverts at the signature check, not at the state check.
- Ruled out: a fixed gas amount: ECRecovery calls Solidity's ecrecover built-in (line 520), with no gas amount in the source.
- Ruled out: the token is not one this contract can strand: with no contributions, ending the sale sends the GTX back to the team's wallet (line 1365).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
