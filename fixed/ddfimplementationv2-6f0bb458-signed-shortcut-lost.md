---
id: ddfimplementationv2-6f0bb458-signed-shortcut-lost
format: 2
title: DDF holders whose accounts take real code lose signed delegated transfers
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves to real code; the direct transfer path needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  name: DDFImplementationV2
  code: verified
  code_url: https://etherscan.io/address/0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that signed transfers stop once their account takes real code; have them call transfer directly
  (it is paused at the block).
evidence_level: source
checks:
- id: ecdsa
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  line: 564
  has: address _from = ecrecover(hash, v, r, s);
  says: the signed transfer takes its payer from an ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  line: 566
  has: require(_from != address(0), "error determining from address from signature");
  says: an empty recovery reverts the signed transfer
  for:
  - evidence-1
  - justification
  - what
- id: debit
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  line: 573
  has: balances[_from] = balances[_from].sub(value.add(fee));
  says: the signed transfer debits the recovered holder's balance
  for:
  - evidence-1
  - what
- id: whitelist
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  line: 552
  has: require(betaDelegateWhitelist[msg.sender], "Beta feature only accepts whitelisted delegates");
  says: only a whitelisted delegate may submit a signed transfer
  for:
  - evidence-1
  - what
- id: whennotpaused
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  lines:
  - 549
  - 552
  has: internal whenNotPaused
  says: the signed transfer is whenNotPaused
  for:
  - what
- id: paused
  call: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - evidence-2
  - what
- id: signed-now
  call: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  fn: betaDelegatedTransfer(bytes,address,uint256,uint256,uint256,uint256)(bool)
  args:
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '0'
  - '0'
  - '99999999'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: whenNotPaused
  says: a signed transfer reverts on the pause at the block
  for:
  - what
- id: transfer
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  lines:
  - 223
  - 231
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  fn: owner()(address)
  is: '0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1'
  is: 6
  says: the owner is a live account with nonce 6
  for:
  - action
  - evidence-3
  - what
- id: unpause
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  line: 380
  has: function unpause() public onlyOwner {
  says: the owner can unpause the token
  for:
  - action
  - evidence-3
  - what
- id: unpause-call
  call: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  data: '0x3f4ba83a'
  from: '0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1'
  is: ''
  says: unpause() called by the owner succeeds at the block
  for:
  - evidence-3
  - what
- id: setwl
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  lines:
  - 627
  - 629
  has: require(msg.sender == betaDelegateWhitelister || msg.sender == owner, "only Whitelister or Owner");
  says: the owner can set a delegate whitelister
  for:
  - action
  - evidence-3
  - what
- id: setwl-call
  call: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  data: '0x97d60d5600000000000000000000000027e47d3e991e8705b5d76fe5d26dda1fd7aa92b1'
  from: '0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1'
  is: ''
  says: setBetaDelegateWhitelister called by the owner succeeds at the block
  for:
  - evidence-3
  - what
- id: wlfn
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  line: 642
  has: function whitelistBetaDelegate(address _addr) public onlyBetaDelegateWhitelister {
  says: the whitelister can whitelist delegates
  for:
  - notes
- id: symbol
  call: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  fn: symbol()(string)
  is: DDF
  says: the token symbol is DDF
  for:
  - evidence-2
  - what
- id: supply
  call: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply at the block
  for:
  - notes
- id: bal-owner
  call: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply at the block
  for:
  - notes
- id: bal-self
  call: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  is: '0'
  says: the contract holds no DDF of its own at the block
  for:
  - notes
- id: no1271
  selector: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - notes
- id: no-proxy
  storage: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the address is not an EIP-1967 proxy
  for:
  - notes
- id: no-proxy-zos
  storage: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: 0
  says: the address is not a ZeppelinOS proxy
  for:
  - notes
- id: mint-tx
  tx: '0x70ded3b26cbf15418146213517324d5ef806d565b5532b11c2b5741dadc62174'
  to: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  ok: true
  says: the increaseSupply transaction at this address succeeded
  for:
  - notes
- id: pause-log
  logs: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  topic: '0x6985a02210a168e66602d3235cb6db0e70f92b3ba4d376a33c0f3d9434bff625'
  from: 10722044
  to: 10722044
  count: 1
  says: the Pause event is emitted in the creation block
  for:
  - notes
- id: ctor
  source: '0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6'
  file: DDFImplementationV2.sol
  lines:
  - 188
  - 193
  has: pause();
  says: the constructor pauses the token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6f0bb458, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the token is paused at the block and transfer is whenNotPaused (lines 223-231), so a
    holder cannot use transfer before the owner unpauses; the card should say to tell holders before unpausing (or
    before their accounts take real code) that signed transfers stop and to use transfer directly. (the card was
    edited after this answer)'
- who: reader-153, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DDFImplementationV2 at 0x6f0bb458: betaDelegatedTransfer recovers _from with ecrecover (reverts on
    empty), requires a whitelisted delegate, and debits balances; transfer is the direct unsigned path; no ERC-1271
    selector. The signed path is dormant at the block (paused true) and the owner is a live EOA (nonce 6) that can
    unpause and set the whitelister. Not a proxy; holds 0 ETH. Migration notice PQ-19 INFORMATIONAL, liveness. Refuter
    objection resolved: the action said to use transfer before unpausing, but transfer is whenNotPaused; the action
    now says signed transfers stop once the account takes real code and to call transfer directly (it is paused
    at the block).'
- who: "reader-153"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: betaDelegatedTransfer recovers with ecrecover and reverts on empty, whitelisted delegate, no ERC-1271, beside direct transfer; paused at the block, owner can unpause."
  claims: "acd8d871cf29333b0a79a0603ae6e7c41b11cc686a5dd4e84a7c20ab27ff12c6"
related: []
---

## What happens

DDF lets a whitelisted delegate move a holder's tokens on an ECDSA signature. A holder whose account takes real code loses it but can still call transfer; an EIP-7702 delegation works. The signed path is not active at the block: the token is paused, and its owner can unpause and set a whitelister.

## Evidence

- [betaDelegatedTransfer](https://etherscan.io/address/0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6#code) recovers the payer with ecrecover and reverts when it comes back empty; only whitelisted delegates may submit it.
- [transfer](https://etherscan.io/address/0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6#code) moves the caller's own tokens with no signature; the token reads paused at the block.
- The [owner](https://etherscan.io/address/0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1) is a live account that can call unpause and setBetaDelegateWhitelister.

## Reviewer notes

### Mechanism

betaDelegatedTransfer and betaDelegatedTransferBatch call _betaDelegatedTransfer (lines 549-577), which is whenNotPaused (line 551), requires the caller to be a whitelisted delegate (line 552), checks the deadline and low-s, recovers _from with ecrecover over the EIP-712 hash (line 564) and requires it non-zero (line 566) before moving value plus fee out of _from's balance (line 573). transfer (lines 223-232) moves the caller's own balance with no signature; approve and transferFrom do the same for allowances. There is no ERC-1271 path. At the block: paused() is true (the constructor calls pause(), line 190, and a Pause log sits in the creation block 10,722,044); a betaDelegatedTransfer call reverts whenNotPaused; totalSupply() and balanceOf(owner) are 1e27 and balanceOf(this) is 0; the EIP-1967 and ZeppelinOS implementation slots are empty, so the address is not a proxy. The owner 0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1 has no code and nonce 6; unpause() and setBetaDelegateWhitelister(owner) called from that owner succeed at the block; setBetaDelegateWhitelister (lines 627-631) lets the owner set a whitelister, who can whitelist delegates (lines 642-647).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: _betaDelegatedTransfer has none; it calls ecrecover directly (line 564) and reverts when the recovery is empty (line 566).
- Ruled out: a break with nobody migrating: ecrecover is a plain Solidity call that forwards all gas, so the gas cost change breaks nothing by itself.
- Ruled out: a closed path: the pause is not final; unpause() and setBetaDelegateWhitelister called from the owner succeed at the block.
- Ruled out: an unused implementation: the address is not a proxy (EIP-1967 and ZeppelinOS slots are empty), the study's tables list no copy or proxy for it, and the owner administered it directly, minting the whole supply with increaseSupply (tx 0x70ded3b26cbf15418146213517324d5ef806d565b5532b11c2b5741dadc62174).
- Ruled out: a live signed path: paused() is true at the block and a betaDelegatedTransfer call reverts whenNotPaused; the owner can unpause, so the path is dormant, not closed.
- Ruled out: a rated issue: ecrecover is a plain call that forwards all gas, with no fixed gas amount in the source.
- Ruled out: another root issue: the signature is checked in the same call that uses it, and the same act is open by a direct transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
