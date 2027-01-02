---
id: bridgemintertimelock-fde0ba8e-fixed-signer
format: 2
title: "GROW sent to Ethereum is lost if either bridge key takes real code"
status: confirmed
severity: HIGH
justification: "If either key takes real code, tokens bridged here are never minted, unless this contract's owner sets a new minter."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  name: BridgeMinterTimeLock
  code: verified
  code_url: https://etherscan.io/address/0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314#code
  copies: 6
  family: '4e1d6ba204b08c3a231d07c224161c29'
  upgradeable: 'no'
  admin: '0xe933a6555cd5a1ba4cc0902691396e91893737f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 114
impact: funds-locked
unfixed: third-party
action: "Hand the token to a new minter with new keys before the approver's or the notary's account takes real code."
evidence_level: source
checks:
- id: gate
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  lines:
  - 118
  - 119
  has: require(checkEncoding(approvedMessage, messageHash, hashToVerify, approver), "Invalid signature from approver");
  says: bridge() checks one signature against the approver and one against the notary
  for:
  - evidence-1
  - what
- id: compare
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  line: 135
  has: return signer == recoverSigner(messageHash, signedMessage);
  says: the recovered address is compared with the key the caller passed in
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  line: 176
  has: address signer = ecrecover(hash, v, r, s);
  says: the address comes from the precompile, given all the gas the call has
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  line: 122
  has: ERC20(tokenAddress).mint(sender, bridgedAmount);
  says: when both signatures match it mints the bridged amount to the sender
  for:
  - evidence-1
  - what
- id: keys
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  lines:
  - 14
  - 15
  has: address public immutable approver; address public immutable notary;
  says: the approver and the notary are immutables of this contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  lines:
  - 49
  - 50
  has: approver = _approver; notary = _notary;
  says: both keys are written once, in the constructor
  for:
  - evidence-2
  - justification
  - what
- id: handover
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  lines:
  - 94
  - 96
  has: function completeTransferTokenOwnership() public onlyOwner { require(block.timestamp >= erc20OwnershipTransferInitiatedAt
    + TRANSFER_DELAY, "Must wait 48 hours to confirm transfer."); tokenAddress.transferOwnership(erc20PendingOwner);
  says: the owner can move the token's ownership after 48 hours
  for:
  - action
  - evidence-3
  - what
- id: approver-key
  call: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: approver()(address)
  is: '0x5cfd89fb65639896839490ec4238ed6f3ffb446a'
  says: the approver the code compares against is 0x5cfd at the block
  for:
  - what
- id: notary-key
  call: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: notary()(address)
  is: '0x2c46ac56207177239b2f4d52ac7126abc1763944'
  says: the notary the code compares against is 0x2c46 at the block
  for:
  - what
- id: approver-code
  code: '0x5cfd89fb65639896839490ec4238ed6f3ffb446a'
  is: empty
  says: the approver's account holds no code at the block
  for:
  - what
- id: notary-code
  code: '0x2c46ac56207177239b2f4d52ac7126abc1763944'
  is: empty
  says: the notary's account holds no code at the block
  for:
  - what
- id: approver-nonce
  nonce: '0x5cfd89fb65639896839490ec4238ed6f3ffb446a'
  is: 0
  says: the approver's account has never sent a transaction
  for:
  - notes
- id: notary-nonce
  nonce: '0x2c46ac56207177239b2f4d52ac7126abc1763944'
  is: 0
  says: the notary's account has never sent a transaction
  for:
  - notes
- id: no-set-approver
  selector: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: setApprover(address)
  absent: true
  says: no function named setApprover is in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set-notary
  selector: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: setNotary(address)
  absent: true
  says: no function named setNotary is in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-update-signers
  selector: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: updateSigners(address,address)
  absent: true
  says: no function named updateSigners is in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: owner()(address)
  is: '0xe933a6555cd5a1ba4cc0902691396e91893737f4'
  says: the contract's owner is 0xe933 at the block
  for:
  - action
  - what
- id: owner-code
  code: '0xe933a6555cd5a1ba4cc0902691396e91893737f4'
  is: contract
  says: the owner is a contract, not a spent address
  for:
  - action
  - what
- id: owner-safe
  call: '0xe933a6555cd5a1ba4cc0902691396e91893737f4'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner answers with the Safe singleton's version 1.3.0
  for:
  - notes
- id: token-addr
  call: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: tokenAddress()(address)
  is: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  says: the token it mints is 0x1223 at the block
  for:
  - what
- id: symbol
  call: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  fn: symbol()(string)
  is: GROW
  says: the token's symbol is GROW
  for:
  - what
- id: token-owner
  storage: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  slot: 0
  is: '0x000000000000000000000000fde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  says: the token's owner is this contract at the block
  for:
  - evidence-3
  - what
- id: token-issuer
  storage: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  slot: 2
  is: '0x000000000000000000000012fde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  says: the token's issuer is this contract, with decimals 18 packed beside it
  for:
  - evidence-3
- id: token-mint
  source: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  file: Token.sol
  lines:
  - 106
  - 108
  has: function mint(address to, uint256 value) external only(issuer) {
  says: the token mints only for the address it records as its issuer
  for:
  - evidence-3
- id: token-set-issuer
  source: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  file: Token.sol
  lines:
  - 92
  - 94
  has: function setIssuer(address newIssuer) external only(owner) {
  says: the token's owner names the issuer, so a new owner can name a new minter
  for:
  - action
  - evidence-3
  - what
- id: token-transfer-ownership
  source: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  file: Token.sol
  lines:
  - 67
  - 69
  has: function transferOwnership(address newOwner) external only(owner) {
  says: the token's owner can start a transfer of the token's ownership
  for:
  - evidence-3
- id: mint-allowed
  call: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  is: 0x
  says: a mint called from this contract succeeds at the block
  for:
  - notes
- id: supply
  storage: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  slot: 3
  is: '0x00000000000000000000000000000000000000001cdd7eac7eb377f6bef471d5'
  says: the token's total supply at the block is 8.93e27
  for:
  - notes
- id: cap
  storage: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  slot: 4
  is: '0x0000000000000000000000000000000000000000a18f07d736b90be550000000'
  says: the token's maximum supply is 5e28, so the mint is not capped out
  for:
  - notes
- id: bridging-clear
  storage: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  slot: 0
  is: '0x000000000000000000000000e933a6555cd5a1ba4cc0902691396e91893737f4'
  says: slot 0 holds the owner in its low 20 bytes and a zero re-entrancy flag above it, so bridge() is not stuck
    there
  for:
  - notes
- id: used
  tx: '0x941486a3ef00ca5525d0a4b75beff01949e8b83b31b2bcaf79e7c30b06f774f0'
  to: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  ok: true
  says: a real call to this contract succeeded and minted at block 26,432,076
  for:
  - notes
- id: change
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from a recovery once the recovered account has real code
  for:
  - justification
  - what
- id: setter
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  lines:
  - 49
  - 50
  has: approver = _approver; notary = _notary;
  says: the immutable approver and notary are written only in the constructor
  for:
  - notes
- id: open-submit
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  lines:
  - 109
  - 110
  has: external checkNonce(nonce) {
  says: bridge has no caller check
  for:
  - what
  - notes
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
related: []
reviews:
- who: r-fde0ba8e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: a rated finding is missing - the replay of real mint 0x941486...f4f0 succeeds
    today and reverts under EIP-8151 alone with no code at either signer (102,458 of 107,563 gas used today, less
    than the 6,200 two cold recoveries add), so a PQ-18 sender-gas-limits row (LOW, action for the sender 0xCFC4...C6B0
    that sets the limit) belongs beside this notice; the notice itself can stay.; the bridging-clear check reads
    slot 1 and calls it the re-entrancy flag: slot 1 is pendingOwner (0x0 (the card was edited after this answer)'
- who: reader-62, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeMinterTimeLock, verified. bridge() mints only when two signatures recover to the immutable
    approver 0x5cfd... and notary 0x2c46..., both written in the constructor with no setter and no upgrade, both
    code-free with nonce 0 at the block; the token''s owner and issuer are this contract, and a real mint 0x941486a3
    succeeded. PQ-17, INFORMATIONAL: a key whose account takes real code stops minting until the token''s owner
    (a Safe 1.3.0 that can hand the token over after 48 hours) makes a new minter the issuer. The refuter''s two
    objections are resolved: (1) its finding that the family''s mint also fails under EIP-8151 with nobody migrating
    is a separate PQ-18 issue on this address, so I added a sender-gas-limits row for 0xfde0ba8e rather than folding
    it into this notice; (2) its correction of my check label: the re-entrancy flag packs with the owner in slot
    0, not slot 1, so the check now reads slot 0 (owner in the low 20 bytes, flag byte zero) and the ruled-out sentence
    says so. PQ-15 was ruled out: both signatures are checked in the same call that mints.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified timelock: two immutable signing keys with no setter, both code-free, mint only when both recover; a key taking real code stops minting until the token's owner (Safe 1.3.0, 48-hour delay) hands the token over. INFORMATIONAL PQ-17; the family's failing gas replay on this address got its own row; the re-entrancy flag was corrected to slot 0."
  claims: "276c7224ddf98c8c090d95436b4530927cd879064f6baff1489c1af5ff11f330"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable keys set only in the constructor (lines 49-50), bridge open (109-110), GROW mints from here at the block, and the owner Safe can hand the token over after 48 hours"
  claims: "f08ee44ca2ec9da4bd4255482de2ba28ec3c55dc92f8bfa69aea1bd89e6ecefe"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge() needs both immutable keys, both code-less; GROW's owner and issuer are this contract and its Safe owner can transfer ownership after 48 hours."
  claims: "00885f360ce201704c4f831a71f4bafb2a3ad0231e1eaa329ad271b35743930f"
---

## What happens

This bridge mints GROW to users who gave theirs up on another chain, when its two fixed keys both sign. If either key's account takes real code, those users get nothing and can't make it vouch. No function here replaces a key; its owner, a Safe, can move the token to a new minter, after 48 hours.

## Evidence

- bridge() checks one signature against the approver and one against the notary before it mints ([BridgeMinterTimeLock.sol](https://etherscan.io/address/0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314#code)).
- Both keys are written once in the constructor and no function writes them again ([BridgeMinterTimeLock.sol](https://etherscan.io/address/0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314#code)).
- GROW's owner and issuer are both this contract, and this contract's owner can hand the token over after 48 hours ([GROW](https://etherscan.io/address/0x1223334444a7466fbf985b14e1f4edaf3883bca6#code)).

## Reviewer notes

### Mechanism

bridge() (BridgeMinterTimeLock.sol lines 109-126) rebuilds the signed hash from the nonce, sender and amount, then calls checkEncoding twice, once with the immutable approver and once with the immutable notary (lines 118-119). checkEncoding (lines 129-136) rebuilds the EIP-712 digest and returns signer == recoverSigner(...); recoverSigner -> tryRecover (lines 165-182) calls ecrecover (line 176) and answers address(0) for a bad s, a bad v or an empty recovery. Under the change a recovery answers nothing once the recovered account has real code, so a key whose account takes real code can never match and bridge() reverts for every sender. When both match, nonces[nonce] is set and ERC20(tokenAddress).mint(sender, bridgedAmount) runs (line 122). Both keys are immutables written in the constructor (lines 49-50); no function writes them. The token is GROW at 0x1223, whose owner (slot 0) and issuer (slot 2) are both this contract: mint is only(issuer) and succeeds from here at the block, and setIssuer is only(owner). Replacing the keys therefore needs a new deployment: this contract's owner, a Safe (VERSION 1.3.0) at 0xe933, can initiate and, after 48 hours, complete a transfer of the token's ownership (lines 87-98), after which the token's new owner names a new issuer. Amended text: bridge takes any caller (open-submit); the key's code never runs there to vouch, and only the constructor (setter) writes the keys.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): the mint pays for tokens users already gave up on the other chain, and nothing gives those back. This contract's owner can install another minter: an update path, not a way out users can take.

### Checks

- Ruled out: a function that replaces either key: setApprover, setNotary and updateSigners are absent from the code, and the two keys are immutables, which only the constructor writes.
- Ruled out: the keys being lost already: both accounts hold no code and have never sent a transaction at the block, so both can sign today.
- Ruled out: the re-entrancy guard: the flag packs with the owner in slot 0 and is zero at the block (the owner occupies the low 20 bytes), so bridge() is not stuck there.
- Ruled out: the token's cap: 8.93e27 of a 5e28 maximum is minted, and a mint from this contract succeeds in a call at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
