---
id: escrowlibrary-301fc356-signature-rechecked
format: 2
title: Payees lose escrowed trade proceeds if the escrower's account takes real code
status: candidate
severity: CRITICAL
justification: 'No update path: a payee''s cashout fails once the escrower''s account has real code, and the escrower
  recovers the escrow.'
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  name: EscrowLibrary
  code: verified
  code_url: https://etherscan.io/address/0x301fc3566fc9e3eabef298648a251ae69dd2a846#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Deploy a replacement library that asks signers with real code through ERC-1271, and tell payees to cash
  out open escrows now.
evidence_level: source
checks:
- id: ecrecover
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  line: 234
  has: return ecrecover(hash, v, r, s);
  says: the ECDSA library recovers a signer with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 664
  - 665
  has: function verify(bytes32 sighash, bytes memory sig) internal pure returns(address retAddr) { retAddr = ECDSA.recover(sighash,
    sig);
  says: the library's verify calls ECDSA.recover
  for:
  - evidence-1
  - what
- id: cashout-check
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 462
  - 463
  has: require(verify(sighash, eSig) == escrowParams.escrowerTrade, "Invalid escrower cashout sig"); require(verify(sighash,
    pSig) == escrowParams.payeeTrade, "Invalid payee cashout sig");
  says: cashout requires the recovered escrower and payee signers to equal the escrow's stored trade keys
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cashout-digest
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 452
  - 459
  has: string memory messageLength = '53'; bytes32 sighash = keccak256(abi.encodePacked( SIGNATURE_PREFIX, messageLength,
    escrowAddress, uint8(MessageTypeId.Cashout), amountTraded ));
  says: cashout signs the escrow address and the amount traded
  for:
  - what
- id: cashout-pays
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 465
  - 470
  has: escrowParams.payeeBalance = amountTraded; escrowParams.escrowerBalance = escrowParams.escrowAmount.sub(amountTraded);
    escrowParams.escrowState = EscrowState.Closed; if(escrowParams.escrowerBalance > 0) sendEscrower(escrowAddress,
    escrowParams); if(escrowParams.payeeBalance > 0) sendPayee(escrowAddress, escrowParams);
  says: a valid cashout closes the escrow and pays the payee and the escrower
  for:
  - whose
- id: postpuzzle-check
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 572
  - 573
  has: require(verify(sighash, eSig) == escrowParams.escrowerTrade, "Invalid escrower sig"); require(verify(sighash,
    pSig) == escrowParams.payeeTrade, "Invalid payee sig");
  says: postPuzzle also requires the recovered signers to equal the escrow's stored trade keys
  for:
  - evidence-1
  - what
- id: keys-stored
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 405
  - 416
  has: escrows[escrowAddress] = EscrowParams( escrowAmount, timelock, escrowerReserve, escrowerTrade, escrowerRefund,
    payeeReserve, payeeTrade, EscrowState.Unfunded, escrowerStartingBalance, payeeStartingBalance );
  says: each escrow's trade and refund keys are the ones passed to newEscrow
  for:
  - evidence-1
  - what
- id: only-factory
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 376
  - 379
  has: modifier onlyFactory() { require(msg.sender == escrowFactory, "Can only be called by escrow factory"); _;
    }
  says: only the factory can register a new escrow
  for:
  - notes
- id: factory-fixed
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 372
  - 374
  has: constructor() public { escrowFactory = msg.sender; }
  says: the library's factory address is fixed at its deployment
  for:
  - notes
- id: force-refund
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 519
  - 527
  has: function forceRefund(address escrowAddress) public { EscrowParams storage escrowParams = escrows[escrowAddress];
    require(escrowParams.escrowState == EscrowState.Open, "Escrow must be in state Open"); require(now >= escrowParams.escrowTimelock
    + FORCE_REFUND_TIME, "Escrow force refund timelock not reached"); escrowParams.escrowerBalance = IEscrow(escrowAddress).balance();
    escrowParams.escrowState = EscrowState.Closed; if(escrowParams.escrowerBalance > 0) sendEscrower(escrowAddress,
    escrowParams);
  says: 'forceRefund is a permissionless timeout exit: it sends an Open escrow to the escrower after the timelock
    plus two days, without a signature'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: force-delay
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  line: 271
  has: uint constant FORCE_REFUND_TIME = 2 days;
  says: the extra force-refund wait is two days
  for:
  - evidence-3
  - what
- id: refund-timelock
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  line: 488
  has: require(now >= escrowParams.escrowTimelock, "Escrow timelock not reached");
  says: the escrower's signed refund opens only after the escrow timelock
  for:
  - notes
- id: send-escrower
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  line: 645
  has: require(escrow.send(escrowParams.escrowerReserve, amountToSend), "escrower send failure");
  says: the escrower's share goes to the escrower's reserve address
  for:
  - whose
- id: send-payee
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  line: 655
  has: require(escrow.send(escrowParams.payeeReserve, amountToSend), "payee send failure");
  says: the payee's share goes to the payee's reserve address
  for:
  - whose
- id: escrow-only-library
  source: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  file: EscrowLibrary.sol
  lines:
  - 140
  - 147
  has: modifier onlyLibrary() { require(msg.sender == escrowLibrary, "Only callable by library contract"); _; }
    constructor(address _escrowLibrary) internal { escrowLibrary = _escrowLibrary; }
  says: each escrow accepts send calls only from the library fixed at its deployment
  for:
  - notes
- id: create-eth-escrow
  source: '0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311'
  file: EscrowFactory.sol
  lines:
  - 775
  - 785
  has: function createEthEscrow( uint escrowAmount, uint timelock, address payable escrowerReserve, address escrowerTrade,
    address escrowerRefund, address payable payeeReserve, address payeeTrade ) public {
  says: the factory's createEthEscrow is public with no access control
  for:
  - action
  - evidence-3
- id: factory-constructor
  source: '0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311'
  file: EscrowFactory.sol
  lines:
  - 766
  - 768
  has: constructor () public { escrowLibrary = new EscrowLibrary(); }
  says: the factory's library address is fixed at its deployment
  for:
  - notes
- id: no-owner
  selector: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  fn: owner()
  absent: true
  says: the library has no owner function
  for:
  - evidence-2
  - justification
- id: no-owner-call
  call: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  fn: owner()(address)
  reverts: true
  says: owner() reverts on the library
  for:
  - evidence-2
- id: no-upgrade
  selector: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  fn: upgradeTo(address)
  absent: true
  says: the library has no upgradeTo function
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade2
  selector: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the library has no upgradeToAndCall function
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - notes
- id: no-1271-shift
  bytecode: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for:
  - notes
- id: library-factory
  call: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  fn: escrowFactory()(address)
  is: '0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311'
  says: the library's factory is 0x8e382cb7
  for:
  - evidence-3
- id: factory-library
  call: '0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311'
  fn: escrowLibrary()(address)
  is: '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  says: the factory points at this library
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x301fc3566fc9e3eabef298648a251ae69dd2a846'
  is: '0'
  says: the library holds no ETH at the block
  for:
  - evidence-2
- id: factory-code
  code: '0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311'
  is: contract
  bytes: 3776
  says: the factory is deployed code
  for:
  - evidence-3
- id: factory-create-selector
  selector: '0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311'
  fn: createEthEscrow(uint256,uint256,address,address,address,address,address)
  says: the factory has the createEthEscrow function
  for:
  - evidence-3
- id: factory-nonce
  nonce: '0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311'
  is: 73
  says: the factory's transaction count is 73 at the block
  for:
  - evidence-2
- id: factory-nonce-2020
  nonce: '0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311'
  at: 9738631
  is: 73
  says: the factory's transaction count was already 73 at block 9,738,631 (2020-03-25)
  for:
  - evidence-2
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-301fc356, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: EscrowLibrary 0x301fc356 (separate deployment) rechecks the escrower''s and payee''s ECDSA signatures
    in cashout/postPuzzle; an escrower with real code locks the payee''s signed proceeds while forceRefund pays
    the escrower after the timelock. No owner/upgrade; factory nonce unchanged since 2020 but createEthEscrow is
    public; CRITICAL funds-loss candidate pending the factory''s EscrowCreated logs. Refuter agreed. Reworded non-public
    check and reviewer notes per lead.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the escrow library rechecks the escrower's trade key in cashout and postPuzzle and forceRefund pays the escrower; no update path, CRITICAL funds-loss fits."
  claims: "5e14645dcb5b5a35b7a7b8a44591aa9047d58c3f8caea1c322c958bf62a93e17"
related: []
---

## What happens

This library settles ETH escrows: cashout and postPuzzle recover both parties' ECDSA signatures and match them to the escrow's stored keys. If the account of the escrower's trade key takes real code, a payee holding its signed amount cannot cash out, and the escrower can later recover the escrow.

## Evidence

- [cashout](https://etherscan.io/address/0x301fc3566fc9e3eabef298648a251ae69dd2a846#code) and postPuzzle recover both parties' signatures with ecrecover and require the escrow's stored trade keys.
- [The library](https://etherscan.io/address/0x301fc3566fc9e3eabef298648a251ae69dd2a846) holds no ETH at the block, has no owner or upgrade, and its factory's transaction count is 73 at the block and 73 at block 9,738,631 (2020-03-25), so no escrow has been created since.
- [The factory](https://etherscan.io/address/0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311#code) is live and createEthEscrow is public, so new escrows can still be created; forceRefund pays the escrower after the timelock plus two days without a signature.

## Reviewer notes

### Mechanism

EscrowLibrary is verified code at 0x301f..., no proxy, no owner, no upgrade. Its constructor fixes escrowFactory (lines 372-374); newEscrow is onlyFactory (lines 376-397) and stores each escrow's keys (lines 405-416). cashout (lines 440-473) hashes the escrow and amountTraded (lines 452-459), then requires verify(sighash, eSig) == escrowerTrade and verify(sighash, pSig) == payeeTrade (lines 462-463); postPuzzle checks the same trade keys (lines 572-573). verify calls ECDSA.recover (line 665), ending in ecrecover (line 234), with no ERC-1271 path. An escrowerTrade account with real code makes ecrecover return nothing, so the payee's held cashout fails; forceRefund (lines 519-531) sends the balance to escrowerReserve after escrowTimelock + 2 days (line 271), without a signature. The factory 0x8e382cb7... points here, its createEthEscrow is public (EscrowFactory.sol lines 775-813), and its nonce is 73 at the block and at block 9,738,631 (2020-03-25); the library holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the runtime code holds neither 0x1626ba7e nor 0x630b135d3f60e11b; ECDSA.recover only calls ecrecover (line 234).
- Ruled out: An owner or upgrade: owner() reverts; owner(), upgradeTo(address) and upgradeToAndCall(address,bytes) are absent; escrowFactory is set only in the constructor (lines 372-374), the factory's escrowLibrary only in its constructor (EscrowFactory.sol line 767).
- Ruled out: An unused implementation: the library's constructor set escrowFactory to 0x8e382cb7 and the factory's escrowLibrary() returns it.
- Ruled out: The path is closed: the factory is live and createEthEscrow is public (EscrowFactory.sol lines 775-813), so new escrows may be created.
- Ruled out: A signer that can already take back without migrating: after the timelock the escrower's signed refund opens (line 488) and forceRefund takes the balance two days later (line 522); the hazard is an Open escrow before its timelock.
- Ruled out: A fixed gas or sender gas limit: ECDSA.recover calls ecrecover with no gas operand; the study's tables hold no replay.
- Ruled out: A migration notice: the payee that traded against the escrower's signed cashout loses the amount; another party relies on the signature.
- Ruled out: A payee alternative: cashout and postPuzzle need the escrower's trade signature, refund its refund signature, forceRefund pays only the escrower.
- Ruled out: Another deployment 0xf51e2a77... runs the same code with its own factory.

### Questions

- Is any escrow still Open at block 26,438,999, and what is its escrowTimelock? The factory's EscrowCreated logs (0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311) list the escrow addresses.
- Does the library hold any unpriced token or NFT at the block? Only ETH and priced tokens were read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
