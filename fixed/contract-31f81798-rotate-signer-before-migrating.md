---
id: contract-31f81798-rotate-signer-before-migrating
format: 2
title: Dotarium members who move to real code can no longer sign for the collective
status: candidate
severity: INFORMATIONAL
justification: Works until a member moves to real code; the owner Safe can then list a new key for that member.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31f8179866f10b87f08a956c14c5a377c83efb1a'
  name: "UpstreamCollectiveToken"
  code: verified
  code_url: https://etherscan.io/address/0x04a8db7456603af18bcc19a4eaaf28839e8cef27#code
  proxy_of: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  copies: 27
  family: 524c172f14a70643c7c92ba0d0aaaf40
  upgradeable: 'yes'
  admin: '0xa5836689cb1d1fbfa027259bf19a58e01472b409'
value:
  usd: 1624
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner Safe add a new member key with addMember before a member moves its account to real code,
  then remove the old one.
evidence_level: bytecode
checks:
- id: ivs
  bytecode: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  has: 5b60008151604114610ea85760405162461bcd60e51b815260206004820152601860248201527f496e76616c6964207369676e6174757265206c656e67746800000000000000006044820152606401610b66565b6000610eb6848460006125e0565b6001600160a01b03811660009081526101fa602052604090205490915060ff16610f135760405162461bcd60e51b815260206004820152600e60248201526d24b73b30b634b21039b4b3b732b960911b6044820152606401610b66565b50630b135d3f60e11b939250505056
  says: isValidSignature recovers a 65-byte signature and reverts 'Invalid signer' unless the member flag (slot
    0x1fa) is set
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery helper calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: selivs
  selector: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  fn: isValidSignature(bytes32,bytes)
  says: the code exposes the ERC-1271 isValidSignature function
  for:
  - evidence-1
- id: add
  bytecode: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  has: 5b6097546000906001600160a01b03163314611e3a5760405162461bcd60e51b8152600401610b669061395b565b6101fe5460ff1615611e5e5760405162461bcd60e51b8152600401610b66906138e3565b6040516001600160a01b038316907fb251eb052afc73ffd02ffe85ad79990a8b3fed60d76dbc2fa2fdd7123dffd91490600090a2506001600160a01b031660009081526101fa60205260409020805460ff1916600190
  says: addMember needs the owner (slot 0x97) as caller and no pause, emits MemberAdded and sets the member flag
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  bytecode: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  has: 5b6097546000906001600160a01b03163314610dd35760405162461bcd60e51b8152600401610b669061395b565b6101fe5460ff1615610df75760405162461bcd60e51b8152600401610b66906138e3565b6040516001600160a01b038316907f6e76fb4c77256006d9c38ec7d82b45a8c8f3c27b1d6766fffc42dfb8de68449290600090a2506001600160a01b03811660009081526101fa60205260409020805460ff191690
  says: removeMember requires the owner as caller and no pause, emits MemberRemoved and clears the member flag
  for:
  - action
  - evidence-2
- id: owner
  storage: '0x31f8179866f10b87f08a956c14c5a377c83efb1a'
  slot: '0x97'
  is: '0x000000000000000000000000e4b02fc381afe94fef5897d1332d21a4549679fe'
  says: the owner the member functions check is 0xe4b0…79fe
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0xe4b02fc381afe94fef5897d1332d21a4549679fe'
  fn: getThreshold()(uint256)
  is: '1'
  says: the owner is a Safe with threshold 1
  for:
  - action
  - evidence-2
  - justification
- id: safeowners
  call: '0xe4b02fc381afe94fef5897d1332d21a4549679fe'
  fn: getOwners()(address[])
  is:
  - '0xa494876207ae80d8669dd347fe11fadae31c48e7'
  - '0x8b623b26b9fadf7ad6537e05555eb52d574b4c81'
  - '0x35424ae7a8051a6c74b71e4da6152d7826c7b538'
  - '0x82738ccbf6b0edec9099e17e097e45adc2a8a31f'
  says: the owner Safe has four owners
  for:
  - evidence-2
- id: unpaused
  call: '0x31f8179866f10b87f08a956c14c5a377c83efb1a'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused, so the member functions can run
  for:
  - action
  - evidence-2
- id: name
  call: '0x31f8179866f10b87f08a956c14c5a377c83efb1a'
  fn: name()(string)
  is: Dotarium
  says: the token is named Dotarium
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31f81798, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dotarium collective token behind a proxy (unverified implementation): isValidSignature accepts
    an ECDSA signer only if it is a listed member, with no code check or ERC-1271 ask; the owner, a 1-of-4 Safe,
    can add and remove members while unpaused: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW.
    The token''s own permit is a separate holder notice. Bytecode evidence, a candidate; the refuter agreed. Reader:
    no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature body at 0xe55 recovers via the ecrecover call at 0x268b and reverts 'Invalid signer' unless slot 0x1fa member flag; addMember/removeMember owner-only; owner Safe 1-of-4; name Dotarium"
  claims: "c1c49f67cf4bdd0a504d78c018130aaa4573720cc19b2c5f3448d7c7d6ac04cd"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature's ECDSA-member check, the owner-gated addMember/removeMember, the 1-of-4 Safe owner and the unpaused state are all checked at the block"
  claims: "2e70aa1ade37147e19a33a3ea03645caf688911c856cd06b7359e76e51a482be"
related: []
---

## What happens

The Dotarium collective token answers signature requests for itself by recovering an ECDSA signer and accepting it only if the owner listed that signer as a member. A member whose account moves to real code can no longer sign for it; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x04a8db7456603af18bcc19a4eaaf28839e8cef27#code) recovers a 65-byte ECDSA signature and reverts with "Invalid signer" unless the signer is a listed member.
- The [owner](https://etherscan.io/address/0xe4b02fc381afe94fef5897d1332d21a4549679fe) is a 1-of-4 Safe that adds and removes members; the contract is not paused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation was read from bytecode. isValidSignature(bytes32,bytes) (selector 0x1626ba7e, body at 0x0e55) requires a 65-byte signature, splits it and calls the ecrecover precompile with all remaining gas (0x25e0 to 0x26a1), then reads the members mapping (slot 0x1fa) for the recovered address and reverts with "Invalid signer" when it is false; otherwise it returns 0x1626ba7e. addMember (0x1e0d) and removeMember (0x0da6) require msg.sender to equal the owner in slot 0x97 ("Ownable: caller is not the owner") and the contract not to be paused (slot 0x1fe, "Pausable: paused"), emit MemberAdded or MemberRemoved and set or clear the member flag. At block 26,438,999 the owner is a Safe 1.3.0 with threshold 1 and four owners, and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a member with code: the isValidSignature body goes straight from the recovery to the members mapping and reverts otherwise.
- Ruled out: a fixed gas amount: the recovery call passes GAS, all remaining gas, so the higher price breaks nothing by itself.
- Ruled out: an unused implementation: this address is the proxy, initialized, with owner, name and supply set at the block.
- Ruled out: the second recovery in the code is the token's permit (selector 0xd505accf), which checks a holder's own signature; that is a separate notice for holders, not this card.
- Ruled out: the owner itself is not checked by isValidSignature: only the members mapping counts, so a Safe owner signs nothing here directly.

### Questions

- Which addresses are members at block 26,438,999? Only the MemberAdded (0xb251eb05…) and MemberRemoved (0x6e76fb4c…) logs of this address show it; if none is listed, isValidSignature accepts nothing today, though the owner can list one.
- Which contracts or services ask this collective for an ERC-1271 signature (marketplaces, other protocols), and so rely on its members' keys?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
