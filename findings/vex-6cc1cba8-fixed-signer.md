---
id: vex-6cc1cba8-fixed-signer
format: 2
title: VEX presale mints stop once its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; no function replaces the key, so only a
  new deployment helps.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  name: VEX
  code: verified
  code_url: https://etherscan.io/address/0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ae104a55e26a564522663ed26e55e6f69d14556'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new VEXPASS contract with another signer before this signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  file: VEX.sol
  lines:
  - 1593
  - 1596
  has: signerRole == ecrecover(keccak256
  says: isValidAccessMessage compares the recovered address with signerRole
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  file: VEX.sol
  lines:
  - 1518
  - 1524
  has: signerRole = _signerRole;
  says: the constructor sets signerRole; no other function in the verified source writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer
  source: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  file: VEX.sol
  lines:
  - 1541
  - 1546
  has: function mintPreSale(uint8 _v, bytes32 _r, bytes32 _s) external mintConditions onlyValidAccess(_v, _r, _s)
  says: the buyer sends mintPreSale with the voucher's signature
  for:
  - evidence-3
  - what
- id: onlyaccess
  source: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  file: VEX.sol
  line: 1528
  has: require(isValidAccessMessage(msg.sender, _v, _r, _s)
  says: the signature is checked against msg.sender, the buyer who sends the call
  for:
  - evidence-3
  - what
- id: conditions
  source: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  file: VEX.sol
  line: 1534
  has: require(tx.origin == msg.sender
  says: the call must come from the buyer's own account
  for:
  - what
- id: signer
  call: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  fn: signerRole()(address)
  is: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  says: signerRole at the block
  for:
  - action
  - evidence-3
  - what
- id: signercode
  code: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
- id: signernonce
  nonce: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  min: 1
  says: the signer has sent transactions from its account
  for:
  - notes
- id: supply
  call: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  fn: totalSupply()(uint256)
  is: '224'
  says: all 224 tokens are minted
  for:
  - evidence-2
  - what
- id: max
  call: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  fn: maxSupply()(uint256)
  is: '224'
  says: the cap of 224 is reached
  for:
  - evidence-2
  - what
- id: paused
  call: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: mintfn
  source: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  file: VEX.sol
  lines:
  - 1548
  - 1553
  has: function mint() external mintConditions
  says: the public mint needs no signature
  for:
  - what
- id: window
  call: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  fn: windowOpens()(uint256)
  is: '1721923200'
  says: the public mint's window opened on 25 July 2024
  for:
  - what
- id: popen
  call: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  fn: presaleWindowOpens()(uint256)
  is: '1658764800'
  says: the presale window opens on 25 July 2022
  for:
  - notes
- id: pclose
  call: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  fn: presaleWindowCloses()(uint256)
  is: '1658851200'
  says: the presale window closes on 26 July 2022
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's time is 18 November 2026, after the presale window closed
  for:
  - what
- id: setmax
  source: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  file: VEX.sol
  lines:
  - 1574
  - 1576
  has: function setMaxSupply( uint256 _maxSupply) external onlyOwner
  says: the owner can raise the supply cap
  for:
  - evidence-2
  - what
- id: setwindows
  source: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  file: VEX.sol
  lines:
  - 1582
  - 1586
  has: function setWindows(uint256 _windowOpens, uint256 _presaleWindowOpens, uint256 _presaleWindowCloses) external
    onlyOwner
  says: the owner can reopen the presale window
  for:
  - evidence-2
  - what
- id: owner
  call: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  fn: owner()(address)
  is: '0x1ae104a55e26a564522663ed26e55e6f69d14556'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: ownerlive
  nonce: '0x1ae104a55e26a564522663ed26e55e6f69d14556'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - what
- id: no1271
  selector: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 check for a signer with real code
  for:
  - notes
- id: eip1967
  storage: '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns nothing when the recovered account has real code; an EIP-7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cc1cba8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: VEX (verified, not a proxy): isValidAccessMessage compares the recovered address with signerRole,
    set only in the constructor (no setter, no upgrade path); buyers send mintPreSale and cannot make the signer
    vouch: PQ-17 INFORMATIONAL migration notice, impact liveness, unfixed no-vouch under the lead''s interim on
    #209. The signer 0xA65aAE78eDEF916D4102BA7b5672068C0d35fBFf has no code at the block (nonce 430); the signed
    path is dormant (totalSupply 224 of maxSupply 224, presale window closed in 2022) but the live owner (nonce
    63) can raise the cap with setMaxSupply and reopen the window with setWindows; a public mint() needs no signature,
    its window is open but the cap blocks it too. No ERC-1271 check. Fix: deploy a new VEXPASS contract with another
    signer before the signer''s account takes real code. Refuter r-6cc1cba8 agreed; no correction.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 card holds: mintPreSale's onlyValidAccess compares ecrecover over msg.sender with constructor-set signerRole; buyer sends call so no-vouch holds; cap 224 reached, live owner can raise it."
  claims: "26eb54bcdd7df598e68dc46863a9ffb765d41b4b8d8ba820213a40a28a2b6684"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers submit the presale signature and lose the mint; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "e481efd7efede4ddc9b50ac56dc6b7deba910e509315c05eb428d9933d490c37"
related: []
---

## What happens

Presale mints need a fixed signer's signature. All 224 tokens are minted, the presale window is closed, and the owner can raise the cap and reopen it. A public mint needs no signature but the cap blocks it. If the signer takes real code, presale mints fail: buyers lose the mint, the signer does not.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96#code) compares the recovered address with signerRole, which only the constructor sets.
- [totalSupply and maxSupply](https://etherscan.io/address/0x6cc1cba884f31af9fc9f44d1531c1bee324a2b96#readContract) both read 224; the owner can raise the cap and reopen the presale window.
- [The signer](https://etherscan.io/address/0xa65aae78edef916d4102ba7b5672068c0d35fbff) has no code at the block; the buyer sends mintPreSale, and an EIP-7702 delegation at the signer keeps working.

## Reviewer notes

### Mechanism

mintPreSale (lines 1541-1546) carries mintConditions (lines 1532-1538) and onlyValidAccess (lines 1527-1530). onlyValidAccess requires isValidAccessMessage(msg.sender, _v, _r, _s) (lines 1593-1596): ecrecover of keccak256(abi.encodePacked(this, _add)) with the personal-sign prefix must equal signerRole. signerRole is written only in the constructor (line 1522); no other function writes it and the contract is not a proxy. At the block, totalSupply and maxSupply are 224, paused is false, the presale window (1658764800-1658851200, July 2022) is closed at block time 1794969479 (2026-11-18); the owner 0x1ae1...4556 is an EOA with nonce 63 that can call setMaxSupply (lines 1574-1576) and setWindows (lines 1582-1586). signerRole is 0xA65a...fbff, an EOA with no code and nonce 430. The public mint() (lines 1548-1553) takes no signature; windowOpens is 1721923200 (25 July 2024) and the cap blocks it at the block. mintPreSale is sent by the buyer, the signature is over msg.sender, and tx.origin must equal msg.sender (line 1534); the buyer's call never calls the signer, so the signer's code cannot run first to vouch. The contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidAccessMessage calls ecrecover only (lines 1593-1596); no isValidSignature selector.
- Ruled out: a way to replace signerRole: only the constructor writes it (line 1522), and the EIP-1967 implementation slot is zero.
- Ruled out: a path closed for good: sold out (224 of 224) and the presale window closed in 2022, but the owner (EOA, nonce 63) can call setMaxSupply (1574-1576) and setWindows (1582-1586).
- Ruled out: the signer already having real code: 0xA65a...fbff has no code at the block and nonce 430.
- Ruled out: the same act by a direct call: mint() (1548-1553) needs no signature and its window is open, but the cap blocks it; it never involves the signer.
- Ruled out: a break with nobody migrating: isValidAccessMessage calls ecrecover directly with all remaining gas; the dossier lists no replay.
- Ruled out: a signature another party already acted on: the voucher is checked in the same call that mints.
- Ruled out: the interim no-vouch reading: the buyer loses the mint and the signer does not lose; third-party holds (#3442, #3437; #4368).
- Ruled out: a vouch by the signer: the mint takes the signature and never calls the signer, and the hash binds msg.sender (line 1594), so the signer's code cannot run first in a buyer's call; the signer can call it only for its own address.
- Ruled out: value: the contract holds no ETH at the block, and the header facts read $0 of priced tokens.
- Ruled out: copies: none in the dossier; this address alone runs the code.
- Ruled out: a sender gas limit: no replay in the dossier; the recovery forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
