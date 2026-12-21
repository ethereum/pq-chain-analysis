---
id: residentgenesis-7733eb6d-rotate-signer-before-migrating
format: 2
title: Allow-list mint stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code, and the owner can move ownership to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  name: ResidentGenesis
  code: verified
  code_url: https://etherscan.io/address/0x7733eb6d6f57b53055d748072b94526c3bd1f6bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 61
impact: liveness
action: Transfer ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  line: 3739
  has: address headSigner = ECDSA.recover(headHash, mintTicket.headSignature);
  says: the head signer is recovered from the ticket's first signature with OpenZeppelin's ECDSA
  for:
  - evidence-1
  - what
- id: head-sig
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  line: 3678
  has: if (headSigner != owner()) revert MintInvalidHeadSigner();
  says: the recovered head signer must equal owner(), or the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: body-sig
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  line: 3679
  has: if (bodySigner != mintTicket.bodySigner) revert MintInvalidBodySigner();
  says: the second signature must recover to the body signer named in the ticket
  for:
  - evidence-1
- id: owner
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: owner()(address)
  is: '0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083'
  says: owner() returns 0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: owner-code
  code: '0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083'
  is: empty
  bytes: 0
  says: the owner account has no code at the block, so it can still sign with ECDSA
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083'
  is: 285
  says: 'the owner key has sent 285 transactions: it is a live account'
  for:
  - action
- id: transfer
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  lines:
  - 921
  - 923
  has: 'function transferOwnership(address newOwner) public virtual onlyOwner { require(newOwner != address(0),
    "Ownable: new owner is the zero address"); _transferOwnership(newOwner);'
  says: transferOwnership, onlyOwner, moves the stored owner to another key
  for:
  - action
  - evidence-2
- id: transfer-ok
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083'
  is: 0x
  says: the owner can hand ownership to another key
  for:
  - action
  - evidence-2
  - justification
- id: transfer-no
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot hand ownership to another key
  for:
  - evidence-2
- id: gate
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  lines:
  - 3534
  - 3538
  has: modifier whenOpenPreSaleOrOwner() { bool isOpenedPreSale = _saleState == 1 || _saleState == 3; if (!isOpenedPreSale
    && owner() != _msgSender()) revert NotOpenPreSaleOrNotOwner();
  says: the allow-list mint runs only while the pre-sale is open, or for the owner
  for:
  - notes
- id: mint-cap
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  lines:
  - 3622
  - 3625
  has: function _mint(address to, uint256 quantity) internal override { if (totalSupply() + quantity > supplyLimit)
    revert MintSupplyExceedsLimit();
  says: every mint reverts once the minted count reaches the supply limit
  for:
  - notes
- id: total
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: totalSupply()(uint256)
  is: 4000
  says: 4,000 tokens are minted at the block
  for:
  - what
- id: limit
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: supplyLimit()(uint256)
  is: 4000
  says: the supply limit is 4,000
  for:
  - what
- id: state
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: getState()((uint256,uint256,uint256,uint256,uint256,uint256,address,address,bool,bool,string,string))
  is:
  - 4000
  - 1022
  - 1489
  - 125000000000000000
  - 4000
  - 10
  - '0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083'
  - '0xe8b9110ca629e2222d9503718eb9e7b954827a2d'
  - false
  - false
  - KAMITSUBAKIRG
  - KRG
  says: 'the sale is closed: neither the pre-sale nor the public sale is open at the block'
  for:
  - evidence-3
  - what
- id: cap-blocks
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: doAirDrop(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083'
  reverts_with: '0x77c517b6'
  says: 'even the owner cannot mint a token at the block: the cap is reached'
  for:
  - notes
- id: set-limit
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  lines:
  - 3551
  - 3553
  has: function setSupplyLimit(uint256 supplyLimit_) external onlyOwner { supplyLimit = supplyLimit_;
  says: the owner can change the supply limit
  for:
  - notes
- id: set-limit-ok
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: setSupplyLimit(uint256)()
  args:
  - 5000
  from: '0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083'
  is: 0x
  says: the owner can raise the cap
  for:
  - what
- id: set-state
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  lines:
  - 3584
  - 3595
  has: function setSaleState(uint8 saleState_) external onlyOwner {
  says: the owner can change the sale state, including opening the pre-sale
  for:
  - notes
- id: set-state-ok
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: setSaleState(uint8)()
  args:
  - 1
  from: '0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083'
  is: 0x
  says: the owner can open the pre-sale
  for:
  - what
- id: ticket-now
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  data: '0x0ff6bceb00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000fec49c8750aed237bac5b6ab92f5d6b9651497e1000000000000000000000000454f7f0789171ddea96ad5f3295fa01bc7ef7d4d00000000000000000000000000000000000000000000000000000000000000103dfd97549eff4975af49a9692b5e98f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a1a0a342ab85adf91a41de9b7a09b2ffd8e1a4bf3f5bd4a767687d2aa382277532121cb8d5e5629092ba98cb4bb3d930902b3a340d4644038c42b4cb5b95f6241b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041626557e2d0c90306163e022274dc33037f861108969e56c6448e9e6301a0e48c66062915270d812d45c2609c6567f6b3a4d8d2b6f229752ad61282b95bf78a931c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x454f7f0789171ddea96ad5f3295fa01bc7ef7d4d'
  reverts_with: '0x726d9d69'
  says: 'the ticket that worked before is refused at the block: the pre-sale is closed'
  for:
  - evidence-3
- id: ticket-open
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  data: '0x0ff6bceb00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000fec49c8750aed237bac5b6ab92f5d6b9651497e1000000000000000000000000454f7f0789171ddea96ad5f3295fa01bc7ef7d4d00000000000000000000000000000000000000000000000000000000000000103dfd97549eff4975af49a9692b5e98f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a1a0a342ab85adf91a41de9b7a09b2ffd8e1a4bf3f5bd4a767687d2aa382277532121cb8d5e5629092ba98cb4bb3d930902b3a340d4644038c42b4cb5b95f6241b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041626557e2d0c90306163e022274dc33037f861108969e56c6448e9e6301a0e48c66062915270d812d45c2609c6567f6b3a4d8d2b6f229752ad61282b95bf78a931c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x454f7f0789171ddea96ad5f3295fa01bc7ef7d4d'
  is: 0x
  override:
    '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000000001388'
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x000000000000000000000001e8b9110ca629e2222d9503718eb9e7b954827a2d'
        '0x2066f506f7eacaeb667e55f6fd4e13d06d593810b9809f0c7fb45a7e1dec82c3': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with the sale opened, the cap raised, the price stubbed to zero and the receiver's count cleared, that ticket
    mints five
  for:
  - notes
- id: ticket-other-owner
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  data: '0x0ff6bceb00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000fec49c8750aed237bac5b6ab92f5d6b9651497e1000000000000000000000000454f7f0789171ddea96ad5f3295fa01bc7ef7d4d00000000000000000000000000000000000000000000000000000000000000103dfd97549eff4975af49a9692b5e98f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a1a0a342ab85adf91a41de9b7a09b2ffd8e1a4bf3f5bd4a767687d2aa382277532121cb8d5e5629092ba98cb4bb3d930902b3a340d4644038c42b4cb5b95f6241b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041626557e2d0c90306163e022274dc33037f861108969e56c6448e9e6301a0e48c66062915270d812d45c2609c6567f6b3a4d8d2b6f229752ad61282b95bf78a931c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x454f7f0789171ddea96ad5f3295fa01bc7ef7d4d'
  reverts_with: '0xf896abaf'
  override:
    '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000000001388'
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x000000000000000000000001e8b9110ca629e2222d9503718eb9e7b954827a2d'
        '0x2066f506f7eacaeb667e55f6fd4e13d06d593810b9809f0c7fb45a7e1dec82c3': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'with the owner slot set to another key, the same ticket reverts MintInvalidHeadSigner: the head signature
    is checked against the owner'
  for:
  - notes
- id: tx
  tx: '0x59a0e5e125ff4e18e083ae25b1eb2e66d46c8a53a082eda435a593353be7add2'
  to: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  ok: true
  says: that transaction called this contract and succeeded
  for:
  - evidence-3
- id: selector
  selector: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: mintForAllowListSale((uint256,bytes,bytes,bytes,address,address),uint256)
  says: the runtime code carries the allow-list mint selector 0x0ff6bceb
  for:
  - notes
- id: one-site
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  line: 3677
  has: (address headSigner, address bodySigner) = _recoverSigners(mintTicket);
  says: the only call to the recovery is in the allow-list mint
  for:
  - notes
- id: no-1271
  selector: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is absent from the code
  for:
  - notes
- id: no-1271-old
  selector: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b is absent from the code
  for:
  - notes
- id: not-proxy
  storage: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address runs its own code'
  for:
  - notes
- id: recent-tx
  tx: '0x87d9644eb5f506747dbeab33e7ec986661390e3e3655c9b6f26358cd1edc6b6d'
  to: '0xfefdebce0dc6adaf34bbc4f9968e6d290a97cba4'
  ok: true
  says: the first transaction the dossier's activity leads name goes to its own sender, not to this contract
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing when the recovered account has real code; a 7702 delegation still recovers
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  is: 0
  says: the contract holds no ether at the block
  for:
  - notes
- id: payout
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  line: 3687
  has: '(bool success, ) = payoutAddress.call{value: msg.value}("");'
  says: the allow-list mint sends the caller's payment to the payout address
  for:
  - notes
- id: ecdsa-call
  source: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  file: ResidentGenesis.sol
  line: 1089
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with no gas limit
  for:
  - notes
- id: mintcount
  call: '0x7733eb6d6f57b53055d748072b94526c3bd1f6bb'
  fn: mintCountForAllowListSale(address)(uint256)
  args:
  - '0x454f7f0789171ddea96ad5f3295fa01bc7ef7d4d'
  is: 5
  says: the ticket's receiver has used its five allow-list mints
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7733eb6d-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified source: the allow-list mint compares the head signature''s recovery with the stored owner
    key, and transferOwnership replaces it, so the owner must rotate that key before its account takes real code.
    The path is dormant at the block (sale closed, 4,000 of 4,000 minted) and only the owner''s setSaleState and
    setSupplyLimit reopen it; the cited ticket''s receiver has used its five allow-list mints, so the replay needed
    the sale stubbed open. The first refuter objected that the card named only the cap and did not say the ticket
    was spent; the text now names the pre-sale and its setter, and a fresh refuter agreed with no objection. Card
    checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source compares the head recovery with the stored owner and transferOwnership replaces it; the card says the pre-sale is closed with 4,000 minted and names the owner setters that reopen it."
  claims: "0383cb92c8b3e9fd6924f367af2f67b61139731514f5f69fb4123eb55e8b840e"
related: []
---

## What happens

Allow-list mints need a ticket whose first signature recovers to the contract's owner. If that account takes real code, every ticket fails; an EIP-7702 delegation still works. At the block the pre-sale is closed and all 4,000 tokens are minted; only the owner's setters reopen it.

## Evidence

- [The allow-list mint](https://etherscan.io/address/0x7733eb6d6f57b53055d748072b94526c3bd1f6bb#code) recovers two ECDSA signatures and mints only if the first recovers to the owner.
- [The owner](https://etherscan.io/address/0xf552e3f2d8d2fb7ab97a7d62fb89e35013189083) has no code at the block and can hand ownership to a new key; any other caller is refused.
- [This transaction](https://etherscan.io/tx/0x59a0e5e125ff4e18e083ae25b1eb2e66d46c8a53a082eda435a593353be7add2) used the ticket's five allow-list mints; the call is refused at the block, the pre-sale closed.

## Reviewer notes

### Mechanism

MintTicket carries a quantity limit, a uuid, two 65-byte signatures, a body signer and a receiver. `_recoverSigners` (lines 3733-3753) hashes the body signer under the EIP-191 prefix for the head signature, and receiver, uuid and quantity limit for the body signature, then recovers both with OpenZeppelin's ECDSA. `mintForAllowListSale` (lines 3668-3689) requires the head signer to equal `owner()` (line 3678) and the body signer to equal the ticket's own body signer (line 3679), then mints to the receiver and forwards the payment. `_owner` is set at deployment and written only by `transferOwnership` and `renounceOwnership` (lines 913-935), both onlyOwner; `owner()` returns it (line 895). Guards: `whenOpenPreSaleOrOwner` (line 3534) admits the owner alone while the sale is closed, and `_mint` (line 3622) refuses any mint past `supplyLimit`. At block 26,438,999 the sale state is 0, `totalSupply` equals `supplyLimit` at 4,000 and `doAirDrop` from the owner reverts `MintSupplyExceedsLimit`, so no ticket mints; `setSupplyLimit` (line 3551) and `setSaleState` (line 3584), both onlyOwner, can reopen it, and the owner (0xf552…, no code, 285 transactions) is live. The ticket from the cited transaction still recovers to that owner: with the sale opened and the cap raised it mints, and with the owner slot replaced by another key it reverts `MintInvalidHeadSigner`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the final selector 0x1626ba7e and the legacy 0x20c13b0b are both absent, so a signer whose account takes real code has no other signature route.
- Ruled out: Fixed gas: ECDSA.recover calls ecrecover with no gas limit (line 1089) and the code fixes no amount; the study's record holds no replay of this code.
- Ruled out: A second mint path: only the allow-list mint calls `_recoverSigners` (line 3677); `mintForPublicSale`, `mint` and `doAirDrop` need no signature, so the owner can still mint directly.
- Ruled out: Path closed for good: it is not. The sale is closed and the cap reached, but the owner is a live key (285 transactions, no code) and both setters are onlyOwner, so the ticket path can be reopened.
- Ruled out: Proxy: the tool read none and the EIP-1967 implementation slot is empty, so this address's own storage holds the owner.
- Ruled out: Value: the address holds no ether at the block, and the ticket path pays the caller's own ether to the payout address (line 3687), so what stops is the mint service, not a balance.
- Ruled out: The transactions the dossier's activity leads name do not call this contract (the first sends a 7702 execute to its own sender), so recent activity is token transfers, not ticket mints; the ticket call read here is the one cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
