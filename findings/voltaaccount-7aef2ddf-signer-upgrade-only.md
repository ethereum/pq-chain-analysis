---
id: voltaaccount-7aef2ddf-signer-upgrade-only
format: 2
title: Wallet admin stops if the Volta key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the Volta key's account moves to real code; an upgrade can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  name: VoltaAccount
  code: bytecode
  code_url: https://etherscan.io/address/0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f#code
  proxy_of: '0xae778bdee927b0d987e6c4702f105921ecf25376'
  copies: 57
  family: edc75655dfaad6b48e24ed9edce78fc6
  upgradeable: 'yes'
value:
  usd: 230
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: no-vouch
action: Upgrade to code that can replace the Volta key before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xae778bdee927b0d987e6c4702f105921ecf25376'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  bytecode: '0xae778bdee927b0d987e6c4702f105921ecf25376'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation carries OpenZeppelin ECDSA''s revert text ''ECDSA: invalid signature'''
  for:
  - evidence-1
- id: voltafirst
  bytecode: '0xae778bdee927b0d987e6c4702f105921ecf25376'
  has: 5641453a20566f6c7461206d7573742062652074686520666972737420736967
  says: 'the signature check reverts ''VAE: Volta must be the first signer'''
  for:
  - evidence-1
  - justification
  - what
- id: keepvolta
  bytecode: '0xae778bdee927b0d987e6c4702f105921ecf25376'
  has: 5641453a206669727374206f776e6572206d75737420626520566f6c7461
  says: 'updateOwners reverts ''VAE: first owner must be Volta'' unless the first owner stays the current one'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: adminlist
  bytecode: '0xae778bdee927b0d987e6c4702f105921ecf25376'
  has: 630af7401b60e21b
  says: the signature check compares the call's selector with updateOwners (0x2bdd006c, pushed shifted) in its list
    of account functions
  for:
  - action
  - evidence-1
  - what
- id: updsel
  selector: '0xae778bdee927b0d987e6c4702f105921ecf25376'
  fn: updateOwners(address[],uint256)
  says: the implementation has updateOwners
  for:
  - evidence-3
  - what
- id: upgsel
  selector: '0xae778bdee927b0d987e6c4702f105921ecf25376'
  fn: upgradeTo(address)
  says: the implementation has upgradeTo
  for:
  - action
  - justification
- id: onlyep-upd
  call: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  fn: updateOwners(address[],uint256)()
  args:
  - - '0x8952558a69031cb0665227e434322ebe6de9f2e1'
    - '0x0000000000000000000000000000000000000002'
    - '0x0000000000000000000000000000000000000003'
  - 2
  reverts_with: 'account: not from EntryPoint'
  says: updateOwners runs only when the EntryPoint calls
  for:
  - evidence-3
  - what
- id: onlyep-upg
  call: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  fn: upgradeTo(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'account: not from EntryPoint'
  says: upgradeTo runs only when the EntryPoint calls
  for:
  - evidence-3
  - what
- id: ep
  call: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet's EntryPoint is the ERC-4337 EntryPoint 0.6
  for:
  - evidence-3
- id: name
  call: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  fn: name()(string)
  is: VoltaAccount
  says: the wallet names itself VoltaAccount
  for:
  - name
  - what
  - whose
- id: owners-len
  storage: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  slot: 1
  is: 3
  says: the owner list has three entries
  for:
  - evidence-2
- id: owner0
  storage: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6'
  is: '0x8952558a69031cb0665227e434322ebe6de9f2e1'
  says: the first owner, the Volta key, is 0x8952...f2e1
  for:
  - action
  - evidence-2
  - what
- id: owner1
  storage: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7'
  is: '0xe51773a32f99e046491c469005042f1ae09e41e0'
  says: the second owner is 0xe517...41e0
  for:
  - evidence-2
  - what
  - whose
- id: owner2
  storage: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8'
  is: '0x21c64441279c8a47a4f9199a03d8f5c628b5810d'
  says: the third owner is 0x21c6...810d
  for:
  - evidence-2
  - what
  - whose
- id: threshold
  storage: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  slot: 2
  is: 2
  says: the threshold of owner signatures is 2
  for:
  - evidence-2
  - what
- id: inited
  storage: '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  slot: 0
  is: 1
  says: the wallet is initialized, so initialize cannot run again
  for:
  - notes
- id: volta-code
  code: '0x8952558a69031cb0665227e434322ebe6de9f2e1'
  is: empty
  says: the Volta key's account has no code
  for:
  - notes
- id: volta-nonce
  nonce: '0x8952558a69031cb0665227e434322ebe6de9f2e1'
  is: 0
  says: the Volta key has never sent a transaction
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f'
  is: '127475563480671235'
  says: the wallet holds 0.127 ETH
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7aef2ddf, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A 2-of-2 VoltaAccount (ERC-4337, unverified implementation 0xae778bde) whose owners sign by ECDSA;
    upgrades and owner changes also need the Volta key 0x8952…f2e1 to sign first, and updateOwners refuses to change
    that key, so only an upgrade it signs can replace it. Re-rated from LOW to INFORMATIONAL PQ-17 on the same root
    issue: if the Volta key''s account takes real code, upgrades and owner changes stop; ordinary execute still
    passes with the two owners. Fix: upgrade to code that can replace the Volta key before it migrates. This row
    carries the card of the 57 VoltaAccount proxies under the lead''s family rule on #660. The refuter agreed; open:
    whether a session key already registered could approve an upgrade (a test upgrade through the session-key route
    was refused).'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateOwners keeps the Volta key (keepvolta), and upgradeTo/updateOwners are EntryPoint-only; a validateUserOp eth_call with overridden owners passed only Volta+A+B, failing A+B and Volta+A."
  claims: "9194dde2c1af91f3f180c746ea3e1149666b226f50faf155dedf1f85dffc73cf"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "ce10446071a4f59189902423231812bd5382aa1b61a97790032a01fed9bfe840"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. A user of the wallet sends the call and is not the holder of the Volta key, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "80f620aa5feec57598167a1288722bee43116cb629b420478bd05934af9e4413"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read at the block: the signer can't be replaced by a direct call, so no-vouch stays under the ruling on #5704"
  claims: "be96c316cf7766e1a199957f0d415f39b1b82a7a26384571445cec1e40267a9d"
related: []
---

## What happens

This VoltaAccount is a smart wallet whose upgrades and owner changes need ECDSA signatures from the Volta key and two owners. If that key's account moves to real code, they stop: the recovery runs before any code of the key. updateOwners keeps the Volta key, and an upgrade needs its signature.

## Evidence

- The [code](https://etherscan.io/address/0xae778bdee927b0d987e6c4702f105921ecf25376#code) recovers owner signatures with ECDSA; upgrades and owner changes need the Volta key to sign first.
- [This wallet](https://etherscan.io/address/0x7aef2ddf0f5432de93103cd1e96e7fb2246deb7f) keeps the Volta key as first owner, two more owners and a threshold of 2.
- [updateOwners](https://etherscan.io/address/0xae778bdee927b0d987e6c4702f105921ecf25376#code) refuses to change the first owner; it and upgradeTo run only through the EntryPoint.

## Reviewer notes

### Mechanism

The proxy runs the unverified VoltaAccount implementation, an ERC-4337 account of EntryPoint 0.6. validateUserOp takes the EIP-191 hash of the user operation hash. A signature longer than 65 bytes is split into 65-byte parts, each recovered with OpenZeppelin ECDSA.recover (ecrecover, all gas). A part from owners[0], the Volta key, must come first; parts from the other stored owners count, without duplicates, against the threshold in slot 2. For nine account functions (upgradeTo, upgradeToAndCall, updateOwners and six others) the Volta key's part is also required. updateOwners rewrites owners and threshold but reverts unless the first owner stays the current Volta key; initialize is closed (slot 0 is 1). Read from bytecode, and by an eth_call of validateUserOp from the EntryPoint at the block with the three owner slots overridden by test keys: Volta+A+B returned 0 on upgradeTo and updateOwners, A+B and Volta+A returned 1, A+B returned 0 on execute, A+Volta reverted 'VAE: Volta must be the first signer'. A single 65-byte signature with the threshold above 1 goes to the session-key module 0xae84...76f8 by delegatecall. Upgrades and owner changes need the Volta key's signature on an operation that belongs to the wallet's owners. Volta signs it and does not send it, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999; 57 addresses run this code.
- Ruled out: ERC-1271 for owners with code: the only STATICCALLs go to proxiableUUID, the EntryPoint (balanceOf, getNonce), the account itself and the precompile.
- Ruled out: a key already off: the Volta key 0x8952...f2e1 has no code and nonce 0, so it is presumed live.
- Ruled out: the two other owners can be replaced by updateOwners; with a threshold of 2 both must sign, so either moving to real code unprepared also stops the multi-signature path.
- Ruled out: copies: 56 other proxies run this implementation with their own owners; this card states this address only. Nothing called it in the 90 days; it holds 0.127 ETH.
- Stays `no-vouch`: a user of the wallet does not hold the Volta key, and only an upgrade that key signs can replace it (`upgsel`, `onlyep-upg`, `keepvolta`).

### Questions

- Can the session-key validator module 0xae84274440f13535bb58602b9b40d0a8647676f8 (unverified, reached by delegatecall for a single 65-byte signature) approve upgradeTo or updateOwners, which would give a path around the Volta key? Its code was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5010: re-judged by the owner's sender ruling of 2026-12-23: a user of the wallet sends the call and is not the holder of the Volta key, so it stays no-vouch.
- 2026-12-27: read again under the ruling on #5704: stays.
