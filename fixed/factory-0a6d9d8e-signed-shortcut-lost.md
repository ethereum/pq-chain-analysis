---
id: factory-0a6d9d8e-signed-shortcut-lost
format: 2
title: Relayed wallet creation stops for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the relay's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  name: Factory
  code: verified
  code_url: https://etherscan.io/address/0x0a6d9d8e98146d5c36ef97c752df215854573536#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask owners to create their wallet before their account takes real code, or to call deployWallet() from it
  themselves.
evidence_level: source
checks:
- id: signed
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: address signer = recover(keccak256(abi.encodePacked(address(this), msg.sender, token, tx.gasprice, fee)),
    v, r, s);
  says: the signed deployWallet takes the wallet's owner from the recovered signature, over a message that names
    the relay
  line: 221
  for:
  - evidence-1
  - justification
  - what
- id: salt
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: address addr = deployCreate2(signer);
  says: the recovered address decides which wallet is created
  line: 222
  for:
  - evidence-1
  - what
- id: owner-set
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: require(wallet.initiate(signer, msg.sender, fee, token));
  says: the recovered address becomes the new wallet's owner, and the relay is paid in tokens from that wallet
  line: 224
  for:
  - what
  - justification

- id: signed-pay
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: function deployWallet(uint fee, address token, address to, uint value, uint8 v, bytes32 r, bytes32 s) onlyRelay
    public returns (address addr) {
  says: the second signed deployWallet, which also makes a first payment, is open to relays only
  line: 229
  for:
  - what
- id: signed-pay-rec
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: address signer = recover(keccak256(abi.encodePacked(address(this), msg.sender, token, to, tx.gasprice, fee,
    value)), v, r, s);
  says: the second signed deployWallet recovers the owner the same way
  line: 230
  for:
  - what
- id: ecrecover
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: return ecrecover(prefixedMessageHash, v, r, s);
  says: the owner is recovered with ecrecover, with no question to the owner's account
  line: 277
  for:
  - evidence-1
  - justification
  - what
- id: relay-fn
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: function deployWallet(uint fee, address token, uint8 v, bytes32 r, bytes32 s) onlyRelay public returns (address)
    {
  says: the first signed deployWallet is open to relays only
  line: 220
  for:
  - evidence-1
  - what
  - justification

- id: relay-gate
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: require(registry.relays(msg.sender));
  says: the relay check refuses a sender the registry does not list
  line: 202
  for:
  - evidence-1
  - what
- id: direct
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: address addr = deployCreate2(msg.sender);
  says: deployWallet() creates the caller's own wallet, with no signature
  lines:
  - 239
  - 240
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-owner
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: require(wallet.initiate(msg.sender));
  says: deployWallet() makes the caller the wallet's owner
  line: 242
  for:
  - action
  - evidence-2
- id: wallet-pay
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: function pay(address to, uint value, address tokenContract) onlyOwner public returns (bool) {
  says: the wallet's owner can also pay by a direct call
  line: 117
  for:
  - notes
- id: trigger
  source: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  file: .sol
  has: function triggerRelay(address relay, bool value) onlyOwner public returns (bool) {
  says: the registry's owner adds and removes relays
  line: 53
  for:
  - notes
- id: registry-owner
  call: '0xd23e2f482005a90fc2b8dcdd58affc05d5776cb7'
  fn: owner()(address)
  is: '0x1990c36324c5fad69d9b189a4d371a2853bdd69a'
  says: the relay registry has a live owner address
  for:
  - notes
- id: relay-live
  call: '0xd23e2f482005a90fc2b8dcdd58affc05d5776cb7'
  fn: relays(address)(bool)
  args:
  - '0x1990c36324c5fad69d9b189a4d371a2853bdd69a'
  is: true
  says: the relay that sent the last creation is still registered
  for:
  - evidence-3
  - what
- id: signer-no-relay
  call: '0xd23e2f482005a90fc2b8dcdd58affc05d5776cb7'
  fn: relays(address)(bool)
  args:
  - '0x0e0a6cd12e6c6cd2fe1f4885311b8b3864e287e0'
  is: false
  says: the test signer is not a relay
  for:
  - notes
- id: sim-relay
  call: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  fn: deployWallet(uint256,address,uint8,bytes32,bytes32)(address)
  args:
  - 0
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - 27
  - '0x40cd6a071d803e8e859d1587caf4a6320810a33ad24a75863574759e2b9280bd'
  - '0x66d18259014ba0302b2b32fa188afe3742282deed49c094647895362656ce533'
  from: '0x1990c36324c5fad69d9b189a4d371a2853bdd69a'
  is: '0xCDf2b9F6A3F516dDb394D182e28Ff3626607e9EB'
  says: 'a request signed by a test key and sent by the registered relay creates that key''s wallet at the block:
    the signed path is open'
  for:
  - evidence-2
  - what
- id: sim-signer
  call: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  fn: deployWallet(uint256,address,uint8,bytes32,bytes32)(address)
  args:
  - 0
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - 27
  - '0x40cd6a071d803e8e859d1587caf4a6320810a33ad24a75863574759e2b9280bd'
  - '0x66d18259014ba0302b2b32fa188afe3742282deed49c094647895362656ce533'
  from: '0x0e0a6cd12e6c6cd2fe1f4885311b8b3864e287e0'
  reverts: true
  says: the signer itself, which is no relay, cannot send a signed creation
  for:
  - evidence-1
  - what
- id: sim-direct
  call: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  fn: deployWallet()(address)
  from: '0x0e0a6cd12e6c6cd2fe1f4885311b8b3864e287e0'
  is: '0xCDf2b9F6A3F516dDb394D182e28Ff3626607e9EB'
  says: the same key's direct call creates the same wallet
  for:
  - action
  - evidence-2
- id: sim-code
  call: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  fn: deployWallet()(address)
  from: '0xd23e2f482005a90fc2b8dcdd58affc05d5776cb7'
  is: '0x67445bAd68503908991aC118DfA31c2CDFe496B9'
  says: a direct call from an address that has real code succeeds
  for:
  - action
  - justification
  - what
- id: code-caller
  code: '0xd23e2f482005a90fc2b8dcdd58affc05d5776cb7'
  is: contract
  says: the caller used in that direct call has real code
  for:
  - notes
- id: last-tx
  tx: '0xa2571445c64aaa67f7521621a2009f9bd7e9286c4c7807965d3f97c96567baf6'
  to: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  ok: true
  says: a relay's signed creation succeeded in January 2020
  for:
  - evidence-3
  - what
- id: last-nonce
  nonce: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  is: 69
  at: 9223906
  says: the factory's creation counter right after that transaction
  for:
  - evidence-3
  - what
- id: now-nonce
  nonce: '0x0a6d9d8e98146d5c36ef97c752df215854573536'
  is: 69
  says: 'the counter is the same at the block: no wallet was created since'
  for:
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a6d9d8e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A wallet factory with relayed creation: the future owner signs, and only a registered relay can send
    the call that recovers the signature. An owner whose account takes real code loses the relayed creation and
    can still call deployWallet for the same wallet. PQ-19, INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim);
    the census said third-party. Open, unused since January 2020. The refuter agreed; no correction by the reader.
    The last relayed creation used its whole gas limit (PQ-18 not settled).'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A wallet factory with relayed creation: the future owner signs, and only a registered relay can send the call that recovers the signature. An owner who"
  claims: "79d8ee277265b0bccf4a28438ae8e96ce2176829e224a4a130ca60d16b762bcc"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relay sends the signed creation and is paid the token fee, so it can call the owner's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the relay's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "a327a5b3c95cbcb55b384897e8ed619e26197398b765674402c72aa2907ce597"

related: []
---

## What happens

This factory creates a token wallet for whoever signed a relayed request. The relay earns the fee and can call the signer's wallet first. A direct call still works. The signed path is open; the last wallet dates from January 2020.

## Evidence

- [deployWallet](https://etherscan.io/address/0x0a6d9d8e98146d5c36ef97c752df215854573536#code) recovers the signer with ecrecover and creates that address's wallet; it refuses senders that are not registered relays.
- [deployWallet()](https://etherscan.io/address/0x0a6d9d8e98146d5c36ef97c752df215854573536#code), without a signature, creates the caller's own wallet at the same address.
- [The last wallet creation](https://etherscan.io/tx/0xa2571445c64aaa67f7521621a2009f9bd7e9286c4c7807965d3f97c96567baf6) was a signed request sent by a relay that is still registered.

## Reviewer notes

### Mechanism

Both signed deployWallet functions (lines 220-236) are onlyRelay: the sender must be listed in the relay registry. They recover an address with ecrecover, use it as the CREATE2 salt and store it as the new wallet's owner; the wallet pays the relay a token fee. The signed message names the relay, so another sender cannot use it. Under the change the recovery of an owner with real code comes back empty, so the call does not create that owner's wallet. An EIP-7702 delegation keeps recovering. The relay sends the call and its side earns the token fee the new wallet pays it (the new wallet pays the relay a token fee (check owner-set)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. deployWallet() (lines 239-246) creates the same wallet for the caller at the same address, without the token fee and with the caller paying the gas. The wallets are separate addresses: their signed pay and upgrade are also relay-only and compare the recovered address with the stored owner, and the owner has direct pay and upgrade beside them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the signed path is closed: the relay of the last creation is still registered and a request signed by a test key succeeds in a read-only call from it; the registry's owner can add relays (line 53).
- Ruled out: the signer sends the checking call: the same call from the signer reverts, because the signer is not a relay.
- Ruled out: the owner loses the wallet: the direct call returns the same wallet address, and a direct call from an address with real code succeeds.
- Ruled out: a failure with nobody migrating: not settled here. The last creation used all of its gas limit (428,816 of 428,816), so a dearer recovery could exhaust such a limit; the dossier has no replay, and the relay chooses the limit. That would be a separate gas-limit finding.
- Ruled out: an ERC-1271 path for owners with real code: recover (lines 274-278) has none.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
