---
id: contract-784e6df1-rotate-signer-before-migrating
format: 2
title: "Users' withdrawals stay locked if the gateway's only validator takes real code"
status: confirmed
severity: CRITICAL
justification: "Users' deposits would be locked for good: a withdrawal and a new validator both need the one validator's signature."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  label: 'deployed by Axie Infinity: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x784e6df1490ee2b49a293405e443e2f72279cb25#code
  copies: 2
  family: a4a9dc41c9cf7d672f6e5118326e0bb3
  upgradeable: 'no'
  admin: '0x01bf1d7c5e192313c26414e134584275f46271cf'
value:
  usd: 3004
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Sign a replacement key into the validator set with addValidator before the current key's account takes real code."
evidence_level: executed
checks:
- id: deploy
  tx: '0x0428c804703bf2a9f0483ac195b2419d90dc146a37610e66c230e61c0ed5d338'
  ok: true
  says: 'the deployment transaction; its input ends with the constructor''s arguments: one validator address and
    a quorum of 1'
  for:
  - evidence-2
  - what
- id: valset
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  fn: validators(address)(bool)
  args:
  - '0x968d0cd7343f711216817e617d3f92a23dc91c07'
  is: true
  says: the key that recovered in its real withdrawals is in the stored validator set at the block
  for:
  - evidence-2
  - justification
  - what
- id: quorum
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  fn: quorum()(uint256)
  is: 1
  says: one signature meets the quorum
  for:
  - action
  - what
- id: rot
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  fn: nonce()(uint256)
  is: 0
  says: 'the rotation counter is 0: no addValidator, removeValidator or modifyQuorum call has ever succeeded'
  for:
  - action
  - justification
  - what
- id: notpaused
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused at the block
  for:
  - notes
- id: admin
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  fn: admin()(address)
  is: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  says: the admin account that can sweep the balance to itself
  for:
  - notes
- id: adminlive
  nonce: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  min: 1
  says: 'the admin account is live: it has sent 2,857 transactions'
  for:
  - notes
- id: sweepeth
  selector: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  fn: withdrawEther()
  says: the admin can move the whole ETH balance to itself
  for:
  - notes
- id: sweeptoken
  selector: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  fn: withdrawToken(address)
  says: the admin can sweep any token's whole balance to itself
  for:
  - notes
- id: simrevert
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  data: '0x833a4888000000000000000000000000000000000000000000000000000000000000dead1f6e8fcbd54f931150bb67590c9d82aa80b86dc5fc18f9bcd358a6f05b65e3a900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004201166b8fd3dc062954c108ef92aabb5fe88fbdcad4e041adb64cbb8a65e459d6b308d610c73e08a1055468fc80e664a48347208ccb600894c43f8cb8c158965a5a1c0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'a well-formed withdrawal signed by a fresh key is refused: the recovered address is not a validator'
  for:
  - evidence-1
  - what
- id: simok
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  data: '0x833a4888000000000000000000000000000000000000000000000000000000000000dead1f6e8fcbd54f931150bb67590c9d82aa80b86dc5fc18f9bcd358a6f05b65e3a900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004201166b8fd3dc062954c108ef92aabb5fe88fbdcad4e041adb64cbb8a65e459d6b308d610c73e08a1055468fc80e664a48347208ccb600894c43f8cb8c158965a5a1c0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x784e6df1490ee2b49a293405e443e2f72279cb25':
      stateDiff:
        '0x1bbf9c9ac68f859133c1d843c23e23a5c45e73aadbcca4c5a2a8d5a30332704d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'the same call pays out once that key is written into the validator set: the message must recover to a stored
    validator'
  for:
  - evidence-1
  - what
- id: zeronotval
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  fn: validators(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the address the change returns for a real-code account is not a validator, so its signatures fail the check
  for:
  - justification
  - what
- id: valcode
  code: '0x968d0cd7343f711216817e617d3f92a23dc91c07'
  is: empty
  says: the validator is a plain account today
  for:
  - notes
- id: valnonce
  nonce: '0x968d0cd7343f711216817e617d3f92a23dc91c07'
  is: 0
  says: the validator key has never sent a transaction
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  is: 1664500000000000000
  says: the gateway holds 1.6645 ETH at the block
  for:
  - notes
- id: firsttx
  tx: '0x07c015c518031a2c75e52b80b91a1fbdd829db4d1f63420a2c6efa615ea402d7'
  to: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  ok: true
  says: a real withdrawal of 16 July 2019 succeeded on the validator's signature
  for:
  - evidence-2
- id: idused
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  fn: withdrawals(uint256)(bool)
  args:
  - '0xb8c44f069018ff454bc95d9d879a246213b3f3bbb72df8f6f7356ba19f710539'
  is: true
  says: the id of that withdrawal is marked used
  for:
  - evidence-2
- id: wmsg
  bytecode: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  has: '0x7769746864726177457468'
  says: the code builds a withdrawal message named 'withdrawEth'
  for:
  - notes
- id: erc20msg
  bytecode: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  has: '0x77697468647261774552433230'
  says: the ERC-20 withdrawal signs a message named 'withdrawERC20'
  for:
  - notes
- id: erc721msg
  bytecode: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  has: '0x7769746864726177455243373231'
  says: the ERC-721 withdrawal signs a message named 'withdrawERC721'
  for:
  - notes
- id: addvmsg
  bytecode: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  has: '0x61646456616c696461746f72'
  says: adding a validator signs a message named 'addValidator'
  for:
  - action
  - what
- id: remvmsg
  bytecode: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  has: '0x72656d6f766556616c696461746f72'
  says: removing a validator signs a message named 'removeValidator'
  for:
  - what
- id: modqmsg
  bytecode: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  has: '0x6d6f6469667951756f72756d'
  says: changing the quorum signs a message named 'modifyQuorum'
  for:
  - notes
- id: logslast
  logs: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  topic: '0x649b6442d6f01ce59072b00b237d7ba3246b2df9a4072cdd5dbef9aff0ba25e6'
  from: 12398363
  to: 12398363
  count: 1
  says: the study's last recorded signed withdrawal (9 May 2021) is in the logs
  for:
  - what
- id: logsquiet
  logs: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  topic: '0x649b6442d6f01ce59072b00b237d7ba3246b2df9a4072cdd5dbef9aff0ba25e6'
  from: 25845000
  count: 0
  says: no withdrawal was signed in the 90 days to the block
  for:
  - what
- id: copybal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6a85dbe8fa5e55abfb0f3e0db7745deebaf89d36'
  is: 0
  says: the other address running this code holds no ETH
  for:
  - notes
- id: sweepok
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  data: '0x7362377b'
  from: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  is: 0x
  says: 'withdrawEther() succeeds from the admin in simulation: the whole ETH balance leaves with no signature'
  for:
  - justification
  - notes
  - what
- id: sweeptok
  call: '0x784e6df1490ee2b49a293405e443e2f72279cb25'
  data: '0x89476069000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  from: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  is: 0x
  says: 'withdrawToken(WETH) succeeds from the admin in simulation: the token balance leaves with no signature too'
  for:
  - justification
  - notes
  - what
- id: "who-sends"
  tx: "0xc6bc8d15f8eb73c186510f52f09d07bb2e339d7289add703c3c19ebd0ea6f8f6"
  to: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  ok: true
  says: "an account other than the validator sent a signed withdrawal, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-784e6df1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: funds-locked is wrong - the live admin (0x01bf1d7c5e192313c26414e134584275f46271cf, the
    Axie Infinity deployer, 2,857 transactions) can sweep the whole ETH balance and any token balance to itself
    with no signature (withdrawEther/withdrawToken; I simulated both succeeding from the admin at the block and
    the sweep reverting from any other sender), so a rescue path moves the money and nothing is locked: the notice''s
    impact is liveness, and the card should say the admin sweep exists instead  (the card was edited after this
    answer)'
- who: reader-30, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified deposit gateway (8,622 bytes at its own address, no proxy; deployed by the Axie
    Infinity deployer address, which is also its stored admin and is live) pays withdrawals only on signatures recovering
    to its one stored validator, quorum one, never changed; the setters (addValidator, removeValidator, modifyQuorum)
    are themselves validator-signed, so if that validator''s account takes real code the signed path dies for good
    and only the admin''s signature-free sweep remains. The refuter objected on impact alone and the correction
    is mine: funds are not locked, because withdrawEther and withdrawToken move the whole balance to the caller
    when msg.sender is the admin (simulations succeed from the admin and revert from anyone else), so the impact
    is liveness; the sweep is now stated in What happens and ruled out. The author''s live simulations anchor the
    bytecode reading: a well-formed withdrawal reverts with a fresh key and pays once that key is written into the
    validators slot. Idle since May 2021. whose stays unestablished (deposits versus the operator''s 5 ETH top-up;
    deposit logs would settle it). Migration notice, PQ-17, INFORMATIONAL down from the study''s LOW. Corrections:
    the impact and the sweep, which I re-ran on the node before editing.'
- who: "reader-30"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The live simulations (a fresh key reverts, a written key pays), the unchanged validator set and the admin-only sweep re-ran at the block; the sweep keeps impact at liveness."
  claims: "8cc2bc85b5cbad757637515e6ef85eab43e763b33b9fa819fad2022b20273653"
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Single validator (quorum 1) controls withdraw and set update; admin sweep pays only itself; validator not paused so it can rotate its own key; CRITICAL."
  claims: "ffeb287cd2542703c8e71e093094d120040b6f1b47b622e0662e71d1ccae3046"
related: []
---

## What happens

Users withdraw only with a signature of the one stored validator, and only that validator's signature can add another. If its account takes real code, both fail for good. The admin can sweep the balance, but only to itself. No withdrawal since May 2021; an EIP-7702 delegation keeps working.

## Evidence

- A withdrawal call signed by a fresh key is refused; with that key written into the validator set, the same call pays out. [code](https://etherscan.io/address/0x784e6df1490ee2b49a293405e443e2f72279cb25#code)
- The [deployment](https://etherscan.io/tx/0x0428c804703bf2a9f0483ac195b2419d90dc146a37610e66c230e61c0ed5d338) set one validator and a quorum of one; a [real withdrawal](https://etherscan.io/tx/0x07c015c518031a2c75e52b80b91a1fbdd829db4d1f63420a2c6efa615ea402d7) recovered that validator and paid out in July 2019.

## Reviewer notes

### Mechanism

The runtime stores an admin (slot 0, with a paused flag), an address map (slot 1), a validators mapping (slot 2), used withdrawal ids (slot 3), a quorum (slot 4) and a rotation nonce (slot 5). withdrawEth, withdrawERC20 and withdrawERC721 require the id unused, hash a message named after the function with its recipient or token, id and amount, recover each signature with ecrecover (all remaining gas forwarded), require every recovered address in the validators mapping and at least quorum signatures, then pay the recipient and mark the id used. addValidator, removeValidator and modifyQuorum verify signatures through the same helper over messages named after themselves that include the slot-5 nonce, require the named signers to be validators, then write the set or quorum and increment the nonce; no other function writes slots 2 or 4. The deployment transaction set one validator, 0x968d0cd7343f711216817e617d3f92a23dc91c07, with quorum 1. The admin can pause, change or remove itself, map addresses and sweep the whole ETH or token balance to itself, but cannot touch the validator set. Under the change, a recovery of an account with real code returns nothing, so validators[0x0] decides, and that is false. Users brought the signature themselves: 21 accounts sent 6,004 withdrawals on record. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). No update path: the code is not a proxy, and only the validator's signature writes the set. The admin's sweep pays the admin itself. An owner's or guardian's own choice to pay is no way out for users (the census on #6055). CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a validator whose account has code: the shared verification helper's only external call is a staticcall to the ecrecover precompile, so there is none.
- Ruled out: A fixed 3,000-gas recovery: the helper forwards all remaining gas to the precompile, and the study's scan recorded no fixed gas constant for this code.
- Ruled out: The admin restoring payouts after the key fails: pause, unpause, changeAdmin, removeAdmin, updateMapping, withdrawEther and withdrawToken write no validator or quorum slot, so a live admin cannot replace the key or pay a recipient of its choosing except itself.
- The live admin (the deployer) can sweep any balance to itself with withdrawEther and withdrawToken, no signature: both simulations succeed from the admin and revert from anyone else. Users can't make it pay them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: INFORMATIONAL to CRITICAL: the admin sweeps only to itself, and nothing else replaces the validator (#6055).
