---
id: ethsilver-fa2df34f-signed-shortcut-lost
format: 2
title: ETHSilver delegated transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Migration notice: the signed order stops for a holder whose account takes real code; a direct transfer
  remains.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  name: ETHSilver
  code: verified
  code_url: https://etherscan.io/address/0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1414c8712ead84cdaba3c8d3d367c43909afca6e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer directly if you put real code on your account; the delegated transfer accepts only a plain ECDSA
  key.
evidence_level: source
checks:
- id: recovery
  source: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  file: ETHSilver.sol
  line: 615
  has: address _from = ecrecover(hash, v, r, s);
  says: the signed order recovers its payer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: must-recover
  source: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  file: ETHSilver.sol
  line: 617
  has: require(_from != address(0), "error determining from address from signature");
  says: the order reverts when the recovery returns nothing
  for:
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  has: '0x6001838b8e8e604051600081526020016040526040518085600019166000191681526020018460ff1660ff168152602001836000191660001916815260200182600019166000191681526020019450505050506020604051602081039080840390855afa'
  says: the deployed recovery call pushes the precompile address and passes its remaining gas, not a fixed amount
  for:
  - evidence-3
- id: delegate-gate
  source: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  file: ETHSilver.sol
  line: 604
  has: require(betaDelegateWhitelist[msg.sender], "Beta feature only accepts whitelisted delegates");
  says: only a whitelisted delegate may submit the signed order
  for:
  - what
- id: signed-move
  source: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  file: ETHSilver.sol
  lines:
  - 620
  - 625
  has: value.add(serviceFee) <= balances[_from]
  says: the order is paid from the recovered signer's own balance
  for:
  - what
  - whose
- id: fee-to-delegate
  source: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  file: ETHSilver.sol
  lines:
  - 627
  - 631
  has: balances[msg.sender] = balances[msg.sender].add(serviceFee);
  says: the signer's chosen fee is credited to the delegate that submits
  for:
  - what
- id: direct-transfer
  source: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  file: ETHSilver.sol
  lines:
  - 259
  - 266
  has: _transfer(msg.sender, _to, _value);
  says: transfer moves the caller's own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whitelist-setter
  source: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  file: ETHSilver.sol
  lines:
  - 694
  - 698
  has: function whitelistBetaDelegate(address _addr) public onlyBetaDelegateWhitelister {
  says: the whitelister can grant the delegate role
  for:
  - notes
- id: whitelister-owner
  source: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  file: ETHSilver.sol
  lines:
  - 679
  - 683
  has: require(msg.sender == betaDelegateWhitelister || msg.sender == owner, "only Whitelister or Owner");
  says: the current whitelister or the owner can set who grants the delegate role
  for:
  - notes
- id: whitelister-inactive
  call: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  fn: betaDelegateWhitelister()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no whitelister is active at the block; the owner can appoint one with setBetaDelegateWhitelister and grant
    the delegate role
  for:
  - notes
- id: owner-read
  call: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  fn: owner()(address)
  is: '0x1414c8712ead84cdaba3c8d3d367c43909afca6e'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x1414c8712ead84cdaba3c8d3d367c43909afca6e'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x1414c8712ead84cdaba3c8d3d367c43909afca6e'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: paused
  call: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  fn: totalSupply()(uint256)
  is: '12000000000000000000000000'
  says: the supply equals the amount minted at initialization, so no mint, burn or wipe happened
  for:
  - what
- id: owner-balance
  call: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1414c8712ead84cdaba3c8d3d367c43909afca6e'
  is: '1960047502970141014000000'
  says: the owner's balance is under a fifth of the supply, so the rest sits on other addresses
  for:
  - what
- id: domain
  call: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  fn: EIP712_DOMAIN_HASH()(bytes32)
  is: '0x8a0ba85ed495b934a3367a6d8386b35f3453db794246f5404a8f06ed5260819a'
  says: the signed-order domain separator is set, so initialization ran
  for:
  - notes
- id: erc1271-absent
  selector: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no ERC-1271 entry for signers with code
  for:
  - notes
- id: token-code
  code: '0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee'
  is: contract
  bytes: 13623
  says: the row's address is the token contract itself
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
- who: r-0xfa2df34f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETHSilver: a whitelisted delegate moves a holder''s tokens on a signed order whose single ecrecover
    reverts on the empty recovery (the compiled call passes its remaining gas to the precompile, not a fixed 3,000,
    so nothing fails with nobody migrating), while a direct transfer needs no signature and the fee is paid from
    the signer''s own balance. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice.
    Live: not paused, 12M supply with the owner holding under a fifth so most sits on other addresses. No whitelister
    is active at the block; the owner, a live account, can appoint one with setBetaDelegateWhitelister and grant
    the delegate role, so the path is reopenable. As the reader''s correction at settle I removed the draft''s open
    question from the card (which addresses hold the delegate role is event-log history backing no card sentence;
    noted on the task), and renamed the whitelister check per the lead''s review. Author and refuter agree.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every cited line (ETHSilver.sol 259, 604, 615-631, 679-698) and the bytecode gas-forwarding recovery match the claims; the direct transfer survives and no ERC-1271 path, pause or duplicate voids it."
  claims: "e483336ba7e88da1bcc467fbd75271347bf38f2dcbb9b59b98f7f5267246ddfc"
related: []
---

## What happens

A whitelisted delegate moves a holder's tokens on a signed order for the fee the signer chose. A holder whose account takes real code loses this path; an EIP-7702 delegation still recovers. The holder can still transfer directly; the token is not paused and most supply has left the owner.

## Evidence

- [The signed order](https://eth.blockscout.com/address/0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee) recovers its payer with ecrecover and reverts when the recovery returns nothing.
- [A direct transfer](https://eth.blockscout.com/address/0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee) moves the caller's own balance with no signature.
- [The deployed code](https://eth.blockscout.com/address/0xfa2df34ffa1407154d8244018c0ca9a0e8df9dee) sends its remaining gas to the ecrecover precompile, not a fixed amount.

## Reviewer notes

### Mechanism

betaDelegatedTransfer (lines 569-582) splits the signature and calls _betaDelegatedTransfer (lines 601-635). The order is accepted only from a whitelisted delegate (line 604); whitelistBetaDelegate (lines 694-698) grants the role, and setBetaDelegateWhitelister (lines 679-683) lets the whitelister or the owner set who grants it. _betaDelegatedTransfer builds the EIP-712 digest (lines 612-614), recovers the payer with ecrecover (line 615) and requires the recovery to return an address (line 617): under EIP-8151 an account with real code returns nothing, so a holder whose account takes real code loses this path, while an EIP-7702 delegation still recovers. The deployed recovery call passes its remaining gas to the precompile, so bare-key orders do not fail on gas. It then checks the deadline, the s bound, frozen flags, balance and per-signer seq (lines 618-623), debits the payer and pays the signer's chosen fee to the delegate (lines 625-631). The direct path, transfer (lines 259-266), moves the caller's own balance with no signature. State at block 26,438,999: not paused; no whitelister is active at the block; the owner, a live account, can appoint one with setBetaDelegateWhitelister and grant the delegate role; the owner is an account without code that has sent transactions; the supply is unchanged from the amount minted at initialization and the owner's address holds under a fifth of it, the rest on other addresses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed-gas recovery: the recovery call forwards its remaining gas to the precompile (check allgas), so nothing fails with nobody migrating.
- Ruled out: An ERC-1271 fallback for signers with code: the final isValidSignature selector is absent from the runtime code (check erc1271-absent).
- Ruled out: A closed path: the whitelist gate can be reopened; no whitelister is active at the block; the owner, a live account, can appoint one with setBetaDelegateWhitelister and grant the delegate role (checks whitelister-inactive, owner-read, owner-code, owner-nonce, whitelister-owner, whitelist-setter).
- Ruled out: A dormant or uninitialized token: not paused, the domain separator is set (checks paused, domain) and the supply has moved between addresses (checks supply, owner-balance).
- Ruled out: A proxy or an implementation behind one: no delegation slot, no delegatecall or upgrade selector (scaffold facts, token-code); the constructor initialized this address itself.
- Ruled out: A rechecked-signature finding: the signed order is checked and settled in the same call that submits it, not checked later against a party that already acted on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
