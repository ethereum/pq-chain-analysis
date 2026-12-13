---
id: focil-01b27e1b-signed-shortcut-lost
format: 2
title: FOCIL holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  name: FOCIL
  code: verified
  code_url: https://etherscan.io/address/0x01b27e1bd503909e4195b12e856f2621ee02d392#code
  copies: 34
  family: 70919137093f3ac08d621db81a9d32b6
  upgradeable: 'no'
  admin: '0xde3599a2ec440b296373a983c85c365da55d9dfa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  still work.
evidence_level: source
checks:
- id: code-a
  code: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  is: contract
  bytes: 44
  says: the address runs 44 bytes of code, not empty
  for:
  - notes
- id: delegate
  bytecode: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  has: 73db7b520bb5c3a2c5d4871198081911359f93be875af4
  says: its code pushes the implementation 0xdb7b520b and delegatecalls it, so that code runs here and its target
    cannot change
  for:
  - upgradeable
- id: impl-slot
  storage: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation slot is set here
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  fn: upgradeTo(address)
  absent: true
  says: the code that runs has no upgradeTo
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code that runs has no upgradeToAndCall
  for:
  - upgradeable
- id: name
  call: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  fn: name()(string)
  is: FOCIL
  says: the token's name is FOCIL
  for:
  - name
  - what
- id: symbol
  call: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  fn: symbol()(string)
  is: FOCIL
  says: the token's symbol is FOCIL
  for:
  - what
- id: supply
  call: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address, so it is in use here
  for:
  - what
- id: permit-fn
  selector: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has permit
  for:
  - what
- id: permit-body
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner))
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x1a15a3cc'
  says: permit is reachable through this address and rejects an expired deadline
  for:
  - evidence-1
- id: bysig-fn
  selector: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has delegateBySig
  for:
  - what
- id: bysig-body
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 145
  has: function delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 184
  has: signer := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: delegateBySig recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-2
  - what
- id: bysig-acts
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 198
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: bysig-live
  call: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x3480e9e1'
  says: delegateBySig is reachable through this address and rejects an expired signature
  for:
  - evidence-2
- id: approve-fn
  selector: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  fn: approve(address,uint256)
  says: the code that runs has a direct approve
  for:
  - action
  - evidence-3
  - what
- id: approve-body
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
  - what
- id: approve-live
  call: '0x01b27e1bd503909e4195b12e856f2621ee02d392'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 0
  is: true
  says: a direct approve call on this address succeeds without any signature
  for:
  - evidence-3
  - justification
  - what
- id: delegate-fn
  selector: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  fn: delegate(address)
  says: the code that runs has a direct delegate
  for:
  - action
  - justification
  - what
- id: delegate-body
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 140
  has: function delegate(address delegatee)
  says: delegate is a direct call of the holder
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: guard-permit
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: guard-vote
  source: '0xdb7b520bb5c3a2c5d4871198081911359f93be87'
  file: lib/solady/src/tokens/ERC20Votes.sol
  lines:
  - 145
  - 199
  has: function delegateBySig
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: launch
  tx: '0x0a3596893ba67901b7994d9434c5790021823e6ec87a6c926c82601705d755f2'
  to: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  ok: true
  says: the transaction that minted and moved this token's supply at block 25,914,251 succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01b27e1b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A 44-byte constant-delegate clone of the verified DopplerERC20V1 at 0xdb7b520b…, in use as the FOCIL
    token (name FOCIL, supply 1e27, minted in tx 0x0a3596… at block 25,914,251), holding 0 ETH and /bin/bash. Its
    Solady permit and delegateBySig recover with ecrecover and never ask the account, and approve and delegate stay
    open to direct calls, so a holder whose account takes real code loses both signed ways and keeps the direct
    ones. PQ-19, INFORMATIONAL, liveness. Both signed calls execute at the block from a valid EOA signature, direct
    approve and delegate succeed, no ERC-1271 selector (nor the shifted 0b135d3f form) is in the code, and all gas
    is forwarded so no fixed gas amount applies. The clone is unverified, so the tool reads code bytecode and the
    source is the implementation''s; proxy_of cannot be stated because submit needs a call or storage read for it
    and a clone has neither. The 33 siblings stay out of this card. The refuter agreed and noted the delegate body
    at line 141.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit and delegateBySig use ecrecover only (no ERC-1271 selector, including the shifted form), both execute at the block from an EOA signature, and direct approve and delegate succeed; the clone's own name and supply are read here."
  claims: "4d6feb40fcaaf0972f6a06e372ade9753f98123df370a61e4840b86554d98bed"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone's permit and delegateBySig recover with the precompile in verified solady source, the direct approve and delegate succeed, and no ERC-1271 selector exists"
  claims: "1d2aa9cd5effcb6f7bd4c4543186b7e6a1493b35a1294aea860ae11fdf3a7693"
related: []
---

## What happens

The FOCIL token lets a holder approve a spender with a signed permit or delegate its votes with a signed message, and also call approve or delegate directly. A holder whose account takes real code loses the two signed paths and keeps the direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdb7b520bb5c3a2c5d4871198081911359f93be87#code) calls the ecrecover precompile and reverts unless the result is the holder named in the call; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xdb7b520bb5c3a2c5d4871198081911359f93be87#code) recovers the signer and delegates that signer's votes; the code never asks the signer's account.
- [approve](https://etherscan.io/address/0xdb7b520bb5c3a2c5d4871198081911359f93be87#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solady/src/tokens/ERC20.sol, line 389) builds its digest and calls the ecrecover precompile with all gas on line 448; line 454 reverts unless the returned address is the holder named in the call, then the allowance is set. delegateBySig (lib/solady/src/tokens/ERC20Votes.sol, line 145) recovers the signer on line 184, requires that signer's nonce to match (line 190) and delegates that signer's votes on line 198. approve (ERC20.sol, line 186) sets the caller's own allowance; delegate (ERC20Votes.sol, line 140) delegates the caller's own votes. The address itself runs 44 bytes of code that push the implementation 0xdb7b520b and delegatecall it, so the state is read through it and the source read is the implementation's. Nothing asks the holder's account: neither isValidSignature selector is present. Under EIP-8151 a recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 34 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and neither permit nor delegateBySig has such a branch.
- Ruled out: another signed function left out of this card: only permit and delegateBySig call the ecrecover precompile in the whole verified source.
- Ruled out: a fixed gas amount in the code: both recoveries forward all gas, so nothing here fails for everyone at activation.
- Ruled out: an unused or retired copy: this address is an initialized FOCIL token with a total supply of 1,000,000,000,000,000,000,000,000,000 base units, minted and moved in transaction 0x0a3596893ba67901b7994d9434c5790021823e6ec87a6c926c82601705d755f2 at block 25,914,251, and its name, symbol and owner answer through the proxy.
- Ruled out: the 33 other addresses that run this code: this card is this address's own state (its name, symbol, supply and owner); each copy's state is its own.
- Ruled out: a reader opening the address's own code page: it shows 44 unverified bytes, so every code link in the evidence is the implementation 0xdb7b520b that this address delegatecalls and whose verified source was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
