---
id: boredgrapesbottles-0f7cce02-fixed-signer
format: 2
title: 'Bored Grapes Bottles: its two mint signers cannot be replaced before real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the winelist or presale mint and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  name: BoredGrapesBottles
  code: verified
  code_url: https://etherscan.io/address/0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbce824e921259749fbb77a10dc5ef64f546124c9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 79
impact: liveness
unfixed: third-party
action: If a signer's account takes real code, open minting through setStep's public phase or a new contract.
evidence_level: source
checks:
- id: rec-p
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  lines:
  - 2501
  - 2506
  has: if(signerAddressPresale != keccak256(
  says: PresaleMint recovers the signature with ECDSA and reverts unless it equals the stored presale signer
  for:
  - evidence-1
  - justification
  - what
- id: rec-w
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  lines:
  - 2520
  - 2525
  has: if(signerAddressWinelist != keccak256(
  says: WinelistMint recovers the signature with ECDSA and reverts unless it equals the stored winelist signer
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  lines:
  - 2470
  - 2471
  has: signerAddressWinelist = _signerAddressWinelist;
  says: the constructor writes both signers; no other function writes them
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: sig-p
  storage: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  slot: '0x9'
  is: '0x0000000000000000000000004205d5ae579e9708b49347580e9e780f78001285'
  says: the presale signer is 0x4205d5ae579e9708b49347580e9e780f78001285
  for:
  - evidence-3
- id: sig-w
  storage: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  slot: '0xa'
  is: '0x0000000000000000000000005cf769f252d4bcd973e025b9e074f5e45a7ba123'
  says: the winelist signer is 0x5cf769f252d4bcd973e025b9e074f5e45a7ba123
  for:
  - evidence-3
- id: sig-p-code
  code: '0x4205d5ae579e9708b49347580e9e780f78001285'
  is: empty
  says: the presale signer's account has no code
  for:
  - evidence-3
- id: sig-w-code
  code: '0x5cf769f252d4bcd973e025b9e074f5e45a7ba123'
  is: empty
  says: the winelist signer's account has no code
  for:
  - evidence-3
- id: state
  call: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  fn: currentState()(uint8,uint256,uint256)
  is:
  - 2
  - 1
  - 1
  says: the sale is in step 2 (WinelistSale) with per-wallet caps of 1 and 1
  for:
  - evidence-2
  - what
- id: supply
  call: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  fn: totalSupply()(uint256)
  is: 5555
  says: 5,555 tokens exist
  for:
  - evidence-2
  - what
- id: cap
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  line: 2456
  has: uint private constant MAX_SUPPLY = 5555;
  says: the supply cap is 5,555
  for:
  - evidence-2
  - what
- id: cap-w
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  line: 2519
  has: if(totalSupply() + _quantity > MAX_SUPPLY) revert Unauthorized();
  says: WinelistMint reverts when the mint would pass the cap
  for:
  - evidence-2
  - what
- id: ts
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  line: 1323
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply subtracts burned tokens, so a burn frees room under the cap
  for:
  - evidence-2
  - what
- id: burn
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  lines:
  - 2427
  - 2428
  has: _burn(tokenId, true);
  says: a holder or approved operator can burn a token
  for:
  - evidence-2
  - what
- id: setstep
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  lines:
  - 2548
  - 2549
  has: function setStep(uint _step) external onlyOwner {
  says: the owner sets the sale phase
  for:
  - action
  - what
- id: public
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  lines:
  - 2534
  - 2541
  has: if(sellingStep != Step.PublicSale) revert Unauthorized();
  says: publicSaleMint mints without a signature in the PublicSale phase
  for:
  - action
  - what
- id: owner
  call: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  fn: owner()(address)
  is: '0xbce824e921259749fbb77a10dc5ef64f546124c9'
  says: the owner is 0xbce824e921259749fbb77a10dc5ef64f546124c9
  for:
  - action
  - what
- id: owner-code
  code: '0xbce824e921259749fbb77a10dc5ef64f546124c9'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xbce824e921259749fbb77a10dc5ef64f546124c9'
  min: 227
  says: 'the owner has sent 227 transactions: a live key'
  for:
  - action
  - what
- id: mint-to
  source: '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  file: BoredGrapesBottles.sol
  line: 2531
  has: _mint(_account, _quantity);
  says: a signed mint gives the tokens to the buyer's chosen account
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: "who-sends"
  source: "0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1"
  file: "BoredGrapesBottles.sol"
  line: 2504
  has: "bytes32(uint256(uint160(msg.sender)))"
  says: "PresaleMint acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-0f7cce02, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bored Grapes Bottles: presale and winelist mints check ECDSA only against two signers that only the
    constructor writes, so no function can replace them; filed under fixed-signer. Confirmed INFORMATIONAL PQ-17,
    dormant: sold out at 5,555 in the winelist phase; a burn frees room and the live owner can change the phase
    with setStep. whose users: free mints go to the buyer''s chosen account; the contract holds 0 ETH. Corrected
    the old note, which took the owner for the signer. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers set only in the constructor (lines 2470-2471), compared via ECDSA at 2501/2520 with no 1271; path dormant: step 2, supply 5555 = cap, reopened by burn or setStep, as stated"
  claims: "86e3da580dd3eec63b3626ac73c46d7f436090f11be1379124498a9d1160ce60"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Allowlisted buyers bring the key's signature and lose the winelist or presale mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "fd9cf6ac9ac4b132afd8617667b027fc08cc668db4bb805fde1684d8d7510549"
related: []
---

## What happens

Winelist and presale mints need an ECDSA signature from one of two keys fixed at deployment. Sold out, in the winelist phase; any burn frees room, and the owner can switch phase or open a public mint. A signer whose account takes real code is refused. Allowlisted buyers cannot make it vouch.

## Evidence

- [WinelistMint and PresaleMint](https://etherscan.io/address/0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1#code) recover the signature with ECDSA and compare it with two keys written only in the constructor.
- [currentState](https://etherscan.io/address/0x0f7cce027e0afe16fbf0dcc8e76932845b4e21d1#readContract) is the winelist phase and totalSupply is 5,555, the cap; burning a token lowers totalSupply.
- The signers [0x4205…1285](https://etherscan.io/address/0x4205d5ae579e9708b49347580e9e780f78001285) and [0x5cf7…a123](https://etherscan.io/address/0x5cf769f252d4bcd973e025b9e074f5e45a7ba123) have no code.

## Reviewer notes

### Mechanism

PresaleMint (lines 2496-2513) and WinelistMint (2515-2532) recover an ECDSA signature over msg.sender (lines 2501-2506, 2520-2525) and revert unless it equals signerAddressPresale or signerAddressWinelist (storage slots 9 and 10). The constructor writes both (lines 2470-2471); no other function writes them and the contract is not a proxy. Guards at the block: sellingStep is 2 (WinelistSale); totalSupply is 5,555, equal to MAX_SUPPLY, so totalSupply()+quantity > 5555 reverts; per-wallet caps are 1 and 1. Reopening: totalSupply is _currentIndex - _burnCounter (line 1323), so any holder who burns a token (burn, line 2427) frees room under the cap; the owner (an EOA, nonce 227) can call setStep to choose PreSale, WinelistSale or PublicSale, and setMaxMintPerPresale/Winelist. publicSaleMint (2534-2542) mints without a signature once the owner sets PublicSale. Mints are free (no payable function) and go to _account (line 2531). Amended text: allowlisted buyers need the key's signature and lose the winelist or presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and both mints compare the ECDSA result directly.
- Ruled out: a setter for either signer: the only writes are the constructor's (lines 2470-2471); the old note took the owner for the signer, but the owner (0xbce8…24c9) is not compared in either mint. The root issue is therefore a fixed signer, not a rotatable one.
- Ruled out: a closed path: the cap is reached, but burns reopen room and the live owner can switch phase.
- Ruled out: holdings: the contract's ETH balance is 0 and Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfer to it up to the block (a lead only; no claim of holdings is made on the card).
- Ruled out: a break with nobody migrating: the recovery is through OpenZeppelin ECDSA with all gas forwarded; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
