---
id: contract-5f5fc05f-entry-by-own-signature-only
format: 2
title: Accounts that take real code cannot register a referrer
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a referee that moves its account to real code; it then cannot register a referrer.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  code: bytecode
  code_url: https://etherscan.io/address/0x5f5fc05f7b296f5340463cd5d309675c19e805e1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 361
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell referees to register a referrer before their account takes real code, or use a wallet that vouches
  for the signature.
evidence_level: bytecode
checks:
- id: refer-selector
  selector: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  fn: refer(uint256,address[],bytes32,bytes)
  says: the deployed code exposes refer(uint256,address[],bytes32,bytes), selector 0xb167aca2
  for:
  - action
  - what
- id: recover
  bytecode: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  has: 915160019260a0808401939192601f1981019281900390910190855afa15
  says: the refer code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  has: 5b6001600160a01b031687876000818110612e7357fe5b905060200201356001600160a01b03166001600160a01b031614612ede57
  says: the recovered address is compared with the first address of the array and must match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert-string
  bytecode: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  has: 43616e64792e72656665723a20696e76616c6964207369676e6174757265
  says: 'a mismatched signer reverts with the text Candy.refer: invalid signature'
  for:
  - evidence-1
- id: referrer-write
  bytecode: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  has: 602001600020600001600c6101000a8154816001600160a01b0302191690836001600160a01b031602179055
  says: the second address is written into the high 160 bits of the first account's record
  for:
  - evidence-2
  - what
- id: stopped
  storage: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  slot: '0x18fdf25bacf50ce83acf7c65d841009d149a8a4962e5b2be9418dfca46b7bd23'
  is: 0
  says: the stop flag for the refer selector is clear at the block
  for:
  - evidence-3
  - what
- id: paused-config
  call: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  fn: config()(uint8,uint8,uint8,uint8,uint8,uint16,uint24,uint40,uint48,bool)
  is:
  - 1
  - 250
  - 200
  - 200
  - 20
  - 24000
  - 10000
  - 1576333254
  - 30000
  - true
  says: the config getter returns ten fields with the last (pause) flag set to 1
  for:
  - evidence-3
  - what
- id: valid-referral
  call: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  data: '0xb167aca200000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000041607ca270cb5ef3016479f5a03bedd319ea029fbcbf94886b1dcd677fcdf7524e2075af8ed5186fdb9925959b260f52a390769a6ea2a4299059b178ebf21cf9181b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000cc'
  is: 0x
  says: a valid signed referral call from another account succeeds at the block
  for:
  - evidence-3
  - justification
  - what
- id: invalid-referral
  call: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  data: '0xb167aca200000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000cc'
  reverts_with: 'Candy.refer: invalid signature'
  says: a referral whose signature does not recover the first address is refused
  for:
  - evidence-1
  - justification
  - what
- id: stored-referrer
  call: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  fn: assets(address)(uint48,uint48,address)
  args:
  - '0x802030bf6a1994bd029e608db36d1c65a87f8fdd'
  is:
  - 0
  - 0
  - '0x98f5d4cddc60f3e069ff0dbddc66c17c64034a9c'
  says: this account's record carries 0x98f5... as its referrer at the block
  for:
  - evidence-2
  - what
- id: stored-referrer-2
  call: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  fn: assets(address)(uint48,uint48,address)
  args:
  - '0xf8777c88617640cc072a9409bf4b5932bb21c2b2'
  is:
  - 0
  - 0
  - '0x98f5d4cddc60f3e069ff0dbddc66c17c64034a9c'
  says: a second account carries the same referrer at the block
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-proxy
  storage: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  is: 200000000000000000
  says: the contract holds 0.2 ETH at the block
  for:
  - whose
- id: admin-nonce
  nonce: '0xabe246c561cacabef9b3e8b7a4bb1aa9633e478f'
  is: 59
  says: the admin account has sent 59 transactions
  for:
  - notes
- id: admin-code
  code: '0xabe246c561cacabef9b3e8b7a4bb1aa9633e478f'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: admin-setpaused
  call: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xabe246c561cacabef9b3e8b7a4bb1aa9633e478f'
  is: 0x
  says: the admin account can call setPaused at the block
  for:
  - notes
- id: endgame
  call: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  data: '0x6cbc2ded'
  from: '0xabe246c561cacabef9b3e8b7a4bb1aa9633e478f'
  is: 0x
  says: the admin account can call endGame, sending the balance to the store
  for:
  - whose
- id: withdraw-credit
  call: '0x5f5fc05f7b296f5340463cd5d309675c19e805e1'
  fn: withdrawEther(address,uint48)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 10000
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x5f5fc05f7b296f5340463cd5d309675c19e805e1':
      stateDiff:
        '0x7b5ddcd4f1027867de10a76da09c129b8a564f26db48ec7b0b99c733856fce3d': '0x0000000000000000000000000000000000000000000000002710000000000000'
  is: 0x
  says: an account with a credited ETH balance can withdraw it to a chosen address
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets an account's own code vouch for one signature in the same transaction
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f5fc05f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Candy refer (unverified bytecode, selector 0xb167aca2): records the referrer for a referee from the
    referee own ECDSA signature; no direct call. The referee is the signer and loses the referral, so the amended
    vouch covers it (no unfixed; goes to fixed/ by the sweep). PQ-21 INFORMATIONAL, liveness, whose mixed (0.2 ETH).
    Author and refuter agreed; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran on the node: the refer function recovers the referee signature, no ERC-1271 path exists, the game is paused but refer ignores the pause, and the referee is the signer who loses the referral."
  claims: "7ec9febd796cddaa3f26a8981c202f4fe3f47ba5f17d86e3ce87c2fc0ac8ee88"
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node: the refer function recovers the referee signature with ecrecover and compares it with the first address of the array, no ERC-1271 path exists, the stop flag for refer is clear and a valid signed referral call succeeds, and the referee is the signer who loses the referral. The wording fix only rewords the Ruled out line; no claim changed."
  claims: "62d5d076fa923aacde34229d375def654ea61eae39f2ee57fdcf76d6b2d40588"
related: []
---

## What happens

The contract records a referrer for an account from that account's own ECDSA signature, sent to refer(). Once the account has real code, ecrecover returns nothing and the referral is refused; an EIP-7702 delegation still works. The game is paused; refer ignores it and a valid signed call succeeds.

## Evidence

- The code recovers the signer and requires it to equal the first address in the array; a mismatch reverts "Candy.refer: invalid signature" ([code](https://etherscan.io/address/0x5f5fc05f7b296f5340463cd5d309675c19e805e1#code)).
- The code stores the second address as the first account's referrer; two accounts already carry one at the block ([contract](https://etherscan.io/address/0x5f5fc05f7b296f5340463cd5d309675c19e805e1)).
- The game's pause flag is set, but the refer stop flag is clear and a valid signed referral call succeeds ([contract](https://etherscan.io/address/0x5f5fc05f7b296f5340463cd5d309675c19e805e1)).

## Reviewer notes

### Mechanism

Selector 0xb167aca2 is refer(uint256,address[],bytes32,bytes). It reads a1[0] and a1[1]; both must be nonzero and different, and a1[0] must have no referrer yet. It hashes hash1 = keccak256(abi.encodePacked(uint256 a0, address(this), address[] a1)) then hash2 = keccak256(abi.encodePacked(bytes32 a2, hash1)), calls ecrecover with all gas (STATICCALL GAS), requires a 65-byte signature (v 27 or 28) and recovered == a1[0], and reverts 'Candy.refer: invalid signature' on mismatch. On success it stores a1[1] in bits 96..255 of storage[keccak256(a1[0].8)] (the account's referrer field; the uint48 balances in bits 0..95 are preserved) and emits Referred(a1[1], a1[0], msg.sender). No msg.sender check exists. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so a referee with real code fails the equality. The stop flag for 0xb167aca2 is clear, refer does not read the pause flag, and a valid signed call from another account succeeds at the block. Play (0x5cd7692e) reads the referrer field: the player's credit doubles and the referrer earns a commission.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code; refer calls ecrecover directly (recover, no-1271, no-1271-legacy).
- Ruled out: Fixed gas: the ecrecover STATICCALL forwards GAS; no replay is listed (recover).
- Ruled out: Stored or fixed signer: the recovered address is compared with a1[0], a user named in the call, not with storage or a constant (compare).
- Ruled out: A direct call: the only write of the record's high 160 bits is in refer (referrer-write); play, deposit and withdraw change only the two uint48 balances.
- Ruled out: A closed or dormant path: stop flag 0xb167aca2 is 0; refer ignores the pause flag; a valid signed call from another account succeeds (stopped, paused-config, valid-referral).
- Ruled out: An unused address: two accounts carry referrer 0x98f5d4cddc60f3e069ff0dbddc66c17c64034a9c at the block; the contract holds 0.2 ETH (stored-referrer, stored-referrer-2, eth-balance).
- Ruled out: An admin fix: EOA 0xabe246c561cacabef9b3e8b7a4bb1aa9633e478f (nonce 59, no code) can call setPaused and endGame to send the balance to the store, but the check cannot be changed; no proxy or upgrade (admin-nonce, admin-code, admin-setpaused, endgame, no-proxy, no-upgrade).
- Ruled out: Other patterns: the signature is checked in the same call that uses it (not PQ-15); refer moves no funds or rights (not PQ-16); there is no direct call (not PQ-19).
- Ruled out: Amended text: the referee is the signer and loses the referral; the referee can submit the call itself, so its wallet can vouch first in the same transaction; no unfixed (amended, valid-referral).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
