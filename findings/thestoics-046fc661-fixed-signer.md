---
id: thestoics-046fc661-fixed-signer
format: 2
title: The Stoics mint vouchers fail if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function replaces the key, and minters cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  name: TheStoics
  code: verified
  code_url: https://etherscan.io/address/0x046fc661145d68fc61a5be6176241455b55fb2f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x029e4c95c75eb16ef63ca4aace870d0bf444d909'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the voucher signer's account free of real code, or open the public sale, which needs no voucher.
evidence_level: source
checks:
- id: mint
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  line: 227
  has: function become_stoic(bytes calldata signature, MintKey calldata key) external payable {
  says: 'become_stoic is external and payable with no caller gate: the minter sends it with the voucher'
  for:
  - justification
  - what
- id: gate
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  lines:
  - 236
  - 237
  has: if (!search_after_truth(signature, key)) revert InvalidMintKey();
  says: while day is below 2, a mint reverts unless the voucher's signature is accepted
  for:
  - evidence-1
  - evidence-2
  - what
- id: compare
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  line: 401
  has: return ECDSA.recover(digest, signature) == _signer;
  says: the voucher's signer is recovered with ECDSA and compared with _signer; no other check exists
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: ECDSA.sol
  lines:
  - 157
  - 160
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover and treats an empty answer as an invalid signature
  for:
  - justification
  - what
- id: private
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  line: 87
  has: address private _signer;
  says: the key is a private variable
  for:
  - justification
  - what
- id: ctor
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  lines:
  - 99
  - 112
  has: _signer = signer;
  says: the constructor sets the key, the only write to it in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  slot: 10
  is: '0x5c863ba28f926d235550426f0b3e2b27786b66a5'
  says: the key the contract trusts at the block
  for:
  - evidence-3
- id: signercode
  code: '0x5c863ba28f926d235550426f0b3e2b27786b66a5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
- id: signernonce
  nonce: '0x5c863ba28f926d235550426f0b3e2b27786b66a5'
  is: 3
  says: the signer has sent 3 transactions
  for:
  - evidence-3
- id: day
  call: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  fn: day()(uint8)
  is: 0
  says: day is 0, so mints take the voucher branch
  for:
  - evidence-2
  - what
- id: supply
  call: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  fn: totalSupply()(uint256)
  is: 5000
  says: 5,000 tokens exist
  for:
  - evidence-2
  - what
- id: cap
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  line: 97
  has: uint private constant _maxSupply = 5000;
  says: the cap is a constant 5,000
  for:
  - evidence-2
  - what
- id: capcheck
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  line: 252
  has: if (totalSupply() + key.paid > _maxSupply) revert ExceedsMaxSupply();
  says: a mint above the cap reverts; the cap is compared with totalSupply
  for:
  - what
- id: burnfn
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  lines:
  - 330
  - 332
  has: _burn(tokenId, true);
  says: a token's holder or approved account can burn it
  for:
  - what
- id: burncount
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: ERC721A.sol
  line: 977
  has: _burnCounter++;
  says: each burn raises the burn counter
  for:
  - what
- id: supplyfn
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: ERC721A.sol
  line: 174
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply subtracts burned tokens, so a burn frees a place under the cap
  for:
  - what
- id: burncall
  call: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  data: '0xfb1a3a900000000000000000000000000000000000000000000000000000000000001387'
  from: '0x9de28c46152600d294d2ba54eed006a26d1967a1'
  is: 0x
  says: 'the holder of token 4999 can burn it at the block: the call succeeds'
  for:
  - what
- id: nextday
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  lines:
  - 171
  - 173
  has: function start_a_separate_life() onlyOwner external {
  says: the owner raises day by one per call
  for:
  - action
  - admin
  - what
- id: onlyowner
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  line: 115
  has: if(msg.sender != _owner) revert
  says: owner functions accept only _owner
  for:
  - what
- id: nextdaycall
  call: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  data: '0x7363361d'
  from: '0x029e4c95c75eb16ef63ca4aace870d0bf444d909'
  is: 0x
  says: the owner's call to raise day succeeds at the block
  for:
  - what
- id: public
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  lines:
  - 262
  - 276
  has: if (day < 3) revert PublicSaleNotStarted();
  says: from day 3, become_public_stoic mints without a voucher, under the same cap
  for:
  - action
  - what
- id: owner
  storage: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  slot: 11
  is: '0x029e4c95c75eb16ef63ca4aace870d0bf444d909'
  says: the owner at the block, packed with day (0)
  for:
  - admin
  - what
- id: withdraw
  source: '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  file: TheStoics.sol
  lines:
  - 450
  - 453
  has: require(payable(_ARTIST).send(address(this).balance));
  says: mint proceeds go to the team's and the artist's constant addresses
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x046fc661145d68fc61a5be6176241455b55fb2f6'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-046fc661, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: TheStoics mints on vouchers of a signer only the constructor sets; minters send them, so unfixed
    third-party (the owner''s ruling of 2026-12-19). PQ-17 INFORMATIONAL, liveness. Dormant, not closed: all 5,000
    are minted, but the cap reads totalSupply and any holder can burn a token. The refuter agrees and simulated
    the mint after a burn; no corrections.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: TheStoics mints on vouchers of a signer only the constructor sets; minters send them, so unfixed third-party (the owner's ruling of 2026-12-19)."
  claims: "fa223c161cfd1461e6a0f61394373d8fb34edddaa1edb0fe381dce089a0df249"
related: []
---

## What happens

This NFT contract mints on vouchers signed by one key fixed at deployment. If its account takes real code, they fail, and the minters who send them cannot make it vouch. All 5,000 are minted, so minting is dormant until a holder burns one. The owner can open a sale without vouchers.

## Evidence

- [become_stoic](https://etherscan.io/address/0x046fc661145d68fc61a5be6176241455b55fb2f6#code) rejects a voucher whose recovered signer differs from the key set in the constructor.
- [The contract](https://etherscan.io/address/0x046fc661145d68fc61a5be6176241455b55fb2f6#readContract) is still in its voucher phase (day 0), with 5,000 of 5,000 minted.
- [The signer](https://etherscan.io/address/0x5c863ba28f926d235550426f0b3e2b27786b66a5) is an account without code that has sent 3 transactions.

## Reviewer notes

### Mechanism

become_stoic (TheStoics.sol 227-261) is external and payable with no caller gate. While day < 2 it requires search_after_truth (387-402), which recovers the EIP-712 MintKey hash with OpenZeppelin ECDSA.recover and compares it with _signer. An empty ecrecover answer reverts in recover (ECDSA.sol 157-160). _signer (slot 10) is written only in the constructor (108); there is no setter and the contract is not a proxy. The minter sends the call, so a signer with real code does not run in it and does not vouch unless the minter calls it.

State: day is 0, so the voucher branch is the one that runs. totalSupply is 5,000, the constant cap, so a mint reverts with ExceedsMaxSupply (245, 252). The path is dormant, not closed: totalSupply subtracts burned tokens (ERC721A.sol 174) and any holder can burn with let_go_without_attachment (330-332), which frees a place under the cap. None has been burned.

The owner, a live account, can call start_a_separate_life (171-173) three times to reach day 3, when become_public_stoic (262-276) mints at 0.111 ETH each without a voucher, under the same cap. That bypasses the key but does not replace it, and a voucher's own price and free tokens are lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: search_after_truth uses ECDSA.recover only (line 401).
- Ruled out: a setter or upgrade for the key: the owner functions are start_a_separate_life and show_true_colors (171, 508); neither writes _signer; the address is not a proxy.
- Ruled out: a path closed for good: the cap is a constant and is reached, but a burn lowers totalSupply; a burn call by the holder of token 4999 succeeds at the block. day only goes up, but it is still 0.
- Ruled out: a direct mint today: become_public_stoic reverts while day < 3.
- Ruled out: a rated voucher issue: the voucher is checked in the same call that pays and mints, so nothing is paid on it beforehand.
- Ruled out: a fixed gas amount: ecrecover is called with all remaining gas (ECDSA.sol 157).
- Ruled out: locked ETH: withdraw (450-453) needs no signature and pays two constant addresses; the balance is 0. Tokens sent to the contract were not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
