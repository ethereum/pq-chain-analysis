---
id: ponycore-31cf2697-fixed-signer
format: 2
title: PonyCore users lose incubator vouchers if its fixed system key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the system key takes real code; users submit its vouchers, so they cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  name: PonyCore
  code: verified
  code_url: https://etherscan.io/address/0x31cf2697d3117efab5f5493796c94aef362c56ad#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the system key on an EOA or an EIP-7702 delegation; it cannot be replaced here, so deploy a new PonyCore
  before it takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  line: 236
  has: return ecrecover(prefixedHash, v, r, s);
  says: recover returns the ecrecover precompile's answer for the signed hash
  for:
  - evidence-1
  - justification
  - what
- id: signedby
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 318
  - 322
  has: address signer = recover(_message, _sig); require(signer != msg.sender); return ( signer == systemAddress
    );
  says: signedBySystem recovers the signer and returns whether it equals systemAddress
  for:
  - evidence-1
  - justification
  - what
- id: sysdecl
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  line: 254
  has: address public systemAddress;
  says: systemAddress is one stored address with a public getter
  for:
  - what
- id: ctor
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  line: 2992
  has: systemAddress = _systemAddress;
  says: the constructor writes systemAddress from its argument
  for:
  - action
  - evidence-1
  - what
- id: syssel
  selector: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  fn: setSystemAddress(address)
  absent: true
  says: no setSystemAddress(address) selector in the runtime code
  for:
  - action
  - evidence-1
  - what
- id: syskey
  call: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  fn: systemAddress()(address)
  is: '0x315fb673a6fa8720cf0341795faad602061d1267'
  says: systemAddress() returns 0x315fb673a6fa8720cf0341795faad602061d1267
  for:
  - evidence-3
- id: keycode
  code: '0x315fb673a6fa8720cf0341795faad602061d1267'
  is: empty
  says: the system key's account has no code and no delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: keynonce
  nonce: '0x315fb673a6fa8720cf0341795faad602061d1267'
  is: 998
  says: the system key's account has sent 998 transactions
  for:
  - evidence-3
- id: live
  call: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  fn: totalSupply()(uint256)
  is: '78'
  says: the contract holds 78 ponies in its state
  for:
  - notes
- id: newaddr
  call: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  fn: newContractAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no new contract address is recorded
  for:
  - notes
- id: mate
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 1256
  - 1267
  has: if (_incubator == 0 && hasIncubator[msg.sender]) { _mateWith(_matronId, _sireId, _incubator); } else { bytes32
    hashedTx = getIncubatorHashing(msg.sender, _incubator, nonces[msg.sender]); require(signedBySystem(hashedTx,
    _sig));
  says: mateWithAuto requires the system signature unless the caller already has an incubator and passes 0
  for:
  - evidence-2
  - justification
  - what
- id: bideth
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 2233
  - 2237
  has: if (_incubator == 0 && hasIncubator[msg.sender]) { _mateWith(_matronId, _sireId, _incubator); } else { bytes32
    hashedTx = getIncubatorHashing(msg.sender, _incubator, nonces[msg.sender]); require(signedBySystem(hashedTx,
    _sig));
  says: bidOnEthSiringAuction requires the system signature unless the caller already has an incubator and passes
    0
  for:
  - evidence-2
  - what
- id: biddkl
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 2279
  - 2283
  has: if (_incubator == 0 && hasIncubator[msg.sender]) { _mateWith(_matronId, _sireId, _incubator); } else { bytes32
    hashedTx = getIncubatorHashing(msg.sender, _incubator, nonces[msg.sender]); require(signedBySystem(hashedTx,
    _incubatorSig));
  says: bidOnDklSiringAuction requires the system signature unless the caller already has an incubator and passes
    0
  for:
  - evidence-2
  - what
- id: upgrade
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 2892
  - 2893
  has: bytes32 hashedTx = upgradePonyHashing(_upgradeId, upPony.txCount); require(signedBySystem(hashedTx, _sig));
  says: upgradePony requires the system signature over the pony's upgrade id and txCount
  for:
  - evidence-2
  - what
- id: setnew
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 3023
  - 3027
  has: function setNewAddress(address _v2Address) external onlyCEO whenPaused { // See README.md for updgrade plan
    newContractAddress = _v2Address; emit ContractUpgrade(_v2Address); }
  says: setNewAddress records a new contract address and requires the CEO while paused
  for:
  - action
- id: pausefn
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 444
  - 446
  has: function pause() external onlyCLevel whenNotPaused { paused = true; }
  says: a C-level key can pause the contract
  for:
  - action
- id: no1271
  bytecode: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector 0x1626ba7e in the runtime code
  for:
  - notes
- id: noold1
  selector: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  fn: auctionEthEnd(address,uint256,uint256,bytes)
  absent: true
  says: auctionEthEnd is absent from this address's runtime code
  for:
  - notes
- id: noold2
  selector: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  fn: auctionDeklaEnd(address,uint256,uint256,bytes)
  absent: true
  says: auctionDeklaEnd is absent from this address's runtime code
  for:
  - notes
- id: noold3
  selector: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  fn: withdrawEth(address,bytes)
  absent: true
  says: withdrawEth(address,bytes) is absent from this address's runtime code
  for:
  - notes
- id: clevel
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 3088
  - 3090
  has: function withdrawEthBalance(address _withdrawWallet, bytes _sig) external onlyCLevel { bytes32 hashedTx =
    withdrawBalanceHashing(_withdrawWallet, nonces[msg.sender]); require(signedByCLevel(hashedTx, _sig));
  says: withdrawEthBalance is approved by a C-level key, not the system key
  for:
  - notes
- id: setceo
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 347
  - 351
  has: bytes32 hashedTx = getCEOHashing(_newCEO, nonces[msg.sender]); require(signedByCLevel(hashedTx, _sig)); nonces[msg.sender]++;
    ceoAddress = _newCEO;
  says: setCEO replaces the CEO when another C-level key signs
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: tokbal
  call: '0xa98e0024db4a1720a301f464c4dabf685e34d078'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  is: '0'
  says: the contract holds 0 DKL at the block
  for:
  - notes
- id: syssrc
  source: '0x31cf2697d3117efab5f5493796c94aef362c56ad'
  file: PonyCore.sol
  lines:
  - 2560
  - 2561
  has: function setSystemAddress(address _systemAddress, address _tokenAddress) internal { systemAddress = _systemAddress;
  says: the other setSystemAddress is internal to BiddingClockAuction, a separate contract in the file
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31cf2697, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PonyCore 0x31cf2697: signedBySystem recovers the signer with ecrecover and compares it with systemAddress,
    set only in the constructor; mateWithAuto, both siring-auction bids and upgradePony require that signature.
    systemAddress() is 0x315fb673a6fa8720cf0341795faad602061d1267 (no code, nonce 998), the contract is not paused,
    there is no ERC-1271 path or setSystemAddress selector, and the contract holds 0 ETH and 0 DKL. INFORMATIONAL
    PQ-17 migration notice, unfixed third-party: users submit the system key''s vouchers and cannot make it vouch
    if its account takes real code; an EIP-7702 delegation keeps working. The team keeps the system key free of
    real code or deploys a new PonyCore before it migrates. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedBySystem compares an ecrecover result with systemAddress, set only in the constructor; users submit its vouchers for mateWithAuto, bids and upgradePony, so they lose those calls if the key takes real code (third-party)."
  claims: "f3ffac9e2c3882f4016a6ef5f909d4b68c4254eddd8abec76264b29bd9201792"
related: []
---

## What happens

PonyCore trusts a system key, set once in its constructor, to sign incubator vouchers for mateWithAuto, siring-auction bids and upgradePony. If its account takes real code, ecrecover returns nothing and the calls revert; the submitting user cannot make it vouch, and warming it only saves gas.

## Evidence

- The [verified source](https://etherscan.io/address/0x31cf2697d3117efab5f5493796c94aef362c56ad#code) recovers the signer with ecrecover and compares it with systemAddress, set in the constructor.
- The [same source](https://etherscan.io/address/0x31cf2697d3117efab5f5493796c94aef362c56ad#code) makes mateWithAuto, both siring-auction bids and upgradePony require that signature.
- [systemAddress()](https://etherscan.io/address/0x31cf2697d3117efab5f5493796c94aef362c56ad#code) returns 0x315fb673a6fa8720cf0341795faad602061d1267, an EOA that has sent 998 transactions, and the contract is not paused.

## Reviewer notes

### Mechanism

signedBySystem (lines 310-323) recovers the signer with recover (line 236: ecrecover over the signed-message hash) and returns signer == systemAddress after requiring signer != msg.sender. systemAddress is declared at line 254 and written only in PonyCore's constructor (line 2992); no PonyCore function writes it (the other setSystemAddress, line 2560, is internal to BiddingClockAuction, a separate contract), and selector 0x06210197 is absent from the runtime code. mateWithAuto (1256-1267) requires signedBySystem(getIncubatorHashing(msg.sender, _incubator, nonces[msg.sender]), _sig) unless _incubator == 0 and hasIncubator[msg.sender]; bidOnEthSiringAuction (2233-2237) and bidOnDklSiringAuction (2279-2283) share that branch; upgradePony (2892-2893) always requires it. All are whenNotPaused; paused() is false, newContractAddress is zero, systemAddress is an EOA with nonce 998, totalSupply is 78. Under EIP-8151 ecrecover returns nothing for an account with real code, so the call reverts; the user submits the voucher, so only the signer's own code could vouch. Withdrawals use signedByCLevel; setNewAddress (CEO, whenPaused) only records a new contract address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the runtime code; signedBySystem compares the recovered address directly.
- Ruled out: a setter for systemAddress: the constructor (line 2992) is PonyCore's only write; setSystemAddress(address) selector 0x06210197 is absent from the runtime code; the internal setSystemAddress in the file is BiddingClockAuction's.
- Ruled out: the first reading's issue: auctionEthEnd, auctionDeklaEnd and withdrawEth selectors are absent from this address's runtime code; those functions are in BiddingClockAuction.
- Ruled out: an upgrade that could replace the key: not a proxy, no upgrade selector; setNewAddress (onlyCEO, whenPaused) only records a new contract address and leaves systemAddress unchanged; newContractAddress is zero.
- Ruled out: a fixed gas amount: recover calls ecrecover with all remaining gas (line 236).
- Ruled out: a direct path for the same act: mateWithAuto and the two siring-auction bids skip the signature only when _incubator == 0 and hasIncubator[msg.sender]; upgradePony always requires it; transfers, sale auctions and giveBirth do not use the system key.
- Ruled out: funds locked: withdrawEthBalance and withdrawDeklaBalance require signedByCLevel (CEO/CFO/COO, replaced through setCEO/setCFO/setCOO); the contract holds 0 ETH and 0 DKL.
- Ruled out: key state: systemAddress() returns 0x315fb673a6fa8720cf0341795faad602061d1267, an EOA with no code and nonce 998, so the signed path is live, not dormant.
- Ruled out: this address in use: not a proxy, verified PonyCore with 78 ponies in state.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
