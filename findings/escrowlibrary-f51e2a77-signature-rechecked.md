---
id: escrowlibrary-f51e2a77-signature-rechecked
format: 2
title: Escrow payees lose signed trades if an escrower's account takes real code
status: confirmed
severity: CRITICAL
justification: 'No update path: real code at the escrower''s account voids the payee''s voucher; only the escrower''s
  code could vouch.'
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  name: EscrowLibrary
  project: arwen
  code: verified
  code_url: https://etherscan.io/address/0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Deploy a new factory and escrow library that ask signers with real code through ERC-1271, and direct new
  escrows there.
evidence_level: source
checks:
- id: payment-channel
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 214
  - 226
  has: managing the state of Arwen unidirectional payment channels
  says: the verified source calls this the logic of Arwen unidirectional payment channels
  for:
  - what
- id: struct-keys
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 276
  - 298
  has: Escrower's pub keys address payable escrowerReserve; address escrowerTrade; address escrowerRefund; // Payee's
    pub keys address payable payeeReserve; address payeeTrade;
  says: each escrow stores the escrower's trade key and the payee's trade key
  for:
  - what
- id: new-escrow
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 342
  - 355
  has: function newEscrow( address escrow, uint escrowAmount, uint timelock, address payable escrowerReserve, address
    escrowerTrade, address escrowerRefund, address payable payeeReserve, address payeeTrade ) public onlyFactory
  says: newEscrow stores the keys and is callable only by the factory
  for:
  - notes
- id: recover
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  line: 188
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile, which returns zero when it gives no address
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 644
  - 646
  has: retAddr = ECDSA.recover(sighash, sig);
  says: verify calls ECDSA.recover only, with no ERC-1271 or code check
  for:
  - action
  - evidence-1
  - what
- id: cashout-sigs
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 442
  - 443
  has: require(verify(sighash, eSig) == escrowParams.escrowerTrade, "Invalid escrower cashout sig"); require(verify(sighash,
    pSig) == escrowParams.payeeTrade, "Invalid payee cashout sig");
  says: cashout requires signatures matching the stored escrower and payee trade keys
  for:
  - evidence-1
  - justification
  - what
- id: cashout-pay
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 445
  - 450
  has: escrowParams.payeeBalance = amountTraded; escrowParams.escrowerBalance = escrowParams.escrowAmount.sub(amountTraded);
    escrowParams.escrowState = EscrowState.Closed; if(escrowParams.escrowerBalance > 0) sendEscrower(escrowAddress,
    escrowParams); if(escrowParams.payeeBalance > 0) sendPayee(escrowAddress, escrowParams);
  says: cashout closes the escrow and pays the traded amount to the payee's reserve and the rest to the escrower's
  for:
  - evidence-2
  - what
- id: postpuzzle-sigs
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 552
  - 553
  has: require(verify(sighash, eSig) == escrowParams.escrowerTrade, "Invalid escrower sig"); require(verify(sighash,
    pSig) == escrowParams.payeeTrade, "Invalid payee sig");
  says: postPuzzle requires signatures matching the same stored trade keys
  for:
  - evidence-1
  - justification
  - what
- id: postpuzzle-flow
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 555
  - 564
  has: escrowParams.escrowState = EscrowState.PuzzlePosted;
  says: postPuzzle stores the puzzle and moves the escrow to PuzzlePosted
  for:
  - notes
- id: solve-puzzle
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 579
  - 580
  has: bytes32 h = sha256(abi.encodePacked(preimage)); require(h == puzzleParams.puzzle, "Invalid preimage");
  says: once the puzzle is posted, solvePuzzle needs only the preimage
  for:
  - notes
- id: refund-sig
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  line: 481
  has: require(verify(sighash, eSig) == escrowParams.escrowerRefund, "Invalid escrower sig");
  says: refund checks the escrower's refund key
  for:
  - notes
- id: refund-timelock
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  line: 468
  has: require(now >= escrowParams.escrowTimelock, "Escrow timelock not reached");
  says: refund cannot run before the escrow timelock
  for:
  - what
- id: force-refund
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 501
  - 507
  has: require(now >= escrowParams.escrowTimelock + FORCE_REFUND_TIME, "Escrow force refund timelock not reached");
    escrowParams.escrowerBalance = IEscrow(escrowAddress).balance(); escrowParams.escrowState = EscrowState.Closed;
    if(escrowParams.escrowerBalance > 0) sendEscrower(escrowAddress, escrowParams);
  says: 'forceRefund is a permissionless timeout exit: after the timelock plus two days it sends an open escrow
    to the escrower''s reserve'
  for:
  - evidence-2
  - justification
  - what
- id: send-escrower
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 620
  - 628
  has: require(escrow.send(escrowParams.escrowerReserve, amountToSend), "escrower send failure");
  says: sendEscrower pays the escrower's reserve
  for:
  - evidence-2
  - what
- id: send-payee
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 630
  - 638
  has: require(escrow.send(escrowParams.payeeReserve, amountToSend), "payee send failure");
  says: sendPayee pays the payee's reserve
  for:
  - evidence-2
- id: no-setter
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 318
  - 330
  has: constructor() public { escrowFactory = msg.sender; }
  says: escrowFactory is set once in the constructor
  for:
  - action
  - justification
- id: factory-ctor
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  line: 805
  has: escrowLibrary = new EscrowLibrary();
  says: the factory creates the library in its constructor
  for:
  - action
  - evidence-3
- id: factory-public
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 813
  - 823
  has: function createEthEscrow( uint escrowAmount, uint timelock, address payable escrowerReserve, address escrowerTrade,
    address escrowerRefund, address payable payeeReserve, address payeeTrade ) public {
  says: createEthEscrow is public and has no owner check
  for:
  - notes
- id: factory-new
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 837
  - 850
  has: EthEscrow escrow = new EthEscrow( address(escrowLibrary) ); escrowLibrary.newEscrow(
  says: createEthEscrow deploys an escrow and registers it in the library
  for:
  - evidence-3
- id: open-escrow
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 394
  - 405
  has: function openEscrow(address escrowAddress) public {
  says: openEscrow is public and opens an escrow once it is funded
  for:
  - notes
- id: trading
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 414
  - 418
  has: Cashout the escrow with the final balances after trading
  says: cashout settles the final balances of a trade
  for:
  - what
- id: puzzle-trade
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 513
  - 524
  has: Post a hash puzzle unlocks lastest trade in the escrow
  says: postPuzzle unlocks the latest trade for the payee
  for:
  - what
- id: refund-puzzle
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 593
  - 604
  has: function refundPuzzle(address escrowAddress) public {
  says: refundPuzzle returns the last trade to the escrower after the puzzle timelock
  for:
  - notes
- id: withdraw
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 606
  - 618
  has: require(escrowParams.escrowState == EscrowState.Closed, "Withdraw attempted before escrow is closed");
  says: withdraw pays only a closed escrow's recorded balances
  for:
  - notes
- id: force-time
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  line: 225
  has: uint constant FORCE_REFUND_TIME = 2 days;
  says: FORCE_REFUND_TIME is two days
  for:
  - evidence-2
  - what
- id: factory-create
  call: '0xdaae1896e74e9a46f952292fef8bfc9d53b98251'
  fn: createEthEscrow(uint256,uint256,address,address,address,address,address)()
  args:
  - 1
  - 2000000000
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000004'
  - '0x0000000000000000000000000000000000000005'
  from: '0x0000000000000000000000000000000000000009'
  is: []
  says: a new escrow creation call succeeds at the block, so the factory can create new escrows
  for:
  - evidence-3
- id: zero-return
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  lines:
  - 140
  - 142
  has: the zero address is returned
  says: the ECDSA comment says a failed or empty recovery returns the zero address
  for:
  - evidence-1
  - justification
  - what
- id: team
  source: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  file: EscrowLibrary.sol
  line: 216
  has: Arwen unidirectional payment channels
  says: the verified source names Arwen's payment channels
  for:
  - project
- id: no-proxy
  storage: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - justification
- id: no-upgrade
  selector: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: upgradeTo(address)
  absent: true
  says: the library has no upgrade function
  for:
  - action
  - justification
- id: no-owner
  selector: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: owner()
  absent: true
  says: the library has no owner function
  for:
  - justification
- id: no-1271
  bytecode: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - action
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, keeps recovering an EIP-7702 delegation, and
    lowers a warm signer's price
  for:
  - evidence-1
  - justification
  - what
- id: escrow-factory-call
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrowFactory()(address)
  is: '0xdaae1896e74e9a46f952292fef8bfc9d53b98251'
  says: the library's factory is 0xdaae...8251
  for:
  - notes
- id: factory-library-call
  call: '0xdaae1896e74e9a46f952292fef8bfc9d53b98251'
  fn: escrowLibrary()(address)
  is: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  says: the factory's library is this address
  for:
  - evidence-3
- id: factory-code
  code: '0xdaae1896e74e9a46f952292fef8bfc9d53b98251'
  is: contract
  bytes: 4098
  says: the factory has 4,098 bytes of code at the block
  for:
  - evidence-3
- id: factory-selector
  selector: '0xdaae1896e74e9a46f952292fef8bfc9d53b98251'
  fn: createEthEscrow(uint256,uint256,address,address,address,address,address)
  says: the deployed factory has the createEthEscrow function
  for:
  - evidence-3
- id: factory-nonce
  nonce: '0xdaae1896e74e9a46f952292fef8bfc9d53b98251'
  is: 18
  says: the factory has made 17 contract creations (nonces 1 to 17)
  for:
  - evidence-3
- id: escrow-state-01
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x1033308a143860c33456bb966c4bdb3b76c980c6'
  is:
  - '100139446000000000'
  - '1572999345'
  - '0x407dc42d739cf510cbfa34c0b24b2ab3069ccc72'
  - '0xf33f60ca39ac181ada65b02ba0a9a9c41ddcd8fd'
  - '0xed54209eaf293c4f99ed8b4ad764ba29550493f2'
  - '0x07d608b4602d98eef18409bdf538a8918119b894'
  - '0xb7e0bf18a25c3e5281736eff4904923a4efea627'
  - '4'
  - '0'
  - '0'
  says: escrow 0x1033…80c6 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-01
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1033308a143860c33456bb966c4bdb3b76c980c6'
  is: 0
  says: escrow 0x1033…80c6 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-02
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0xd30117c4e3a21c29309679c8441364cacd118e8d'
  is:
  - '101115564000000000'
  - '1573501234'
  - '0x407dc42d739cf510cbfa34c0b24b2ab3069ccc72'
  - '0xbf1b51233d367cd70c54b9c7a21190b87a1f90f7'
  - '0xd4256f47d6f3d6366e117633b9e5b67973b6cc8e'
  - '0x07d608b4602d98eef18409bdf538a8918119b894'
  - '0xf735eef310c091696593fd7d177897a9931dc2ae'
  - '4'
  - '0'
  - '0'
  says: escrow 0xd301…8e8d is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-02
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd30117c4e3a21c29309679c8441364cacd118e8d'
  is: 0
  says: escrow 0xd301…8e8d holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-03
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x30e4b269a719dc1dde91547d578b0e76fd2fe59f'
  is:
  - '102697437000000000'
  - '1573029489'
  - '0x07d608b4602d98eef18409bdf538a8918119b894'
  - '0xd5235bb05de9d0b96382a40fde1c1e8fce3f7368'
  - '0xcce4b9310707dfb3556aeb5c3de0e8006b951d28'
  - '0x407dc42d739cf510cbfa34c0b24b2ab3069ccc72'
  - '0xd45a1f55230c8df75d8db90a70dcd4478f3f82f6'
  - '1'
  - '0'
  - '0'
  says: escrow 0x30e4…e59f is Unfunded with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-03
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x30e4b269a719dc1dde91547d578b0e76fd2fe59f'
  is: 0
  says: escrow 0x30e4…e59f holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-04
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0xc70959547db96694911445a3c0070eae2b2c38d7'
  is:
  - '105577820000000000'
  - '1573506936'
  - '0x407dc42d739cf510cbfa34c0b24b2ab3069ccc72'
  - '0x0a6ccdf729a6ecf616378ff9eea2de862f1821d2'
  - '0x007e8847f09c440e148d7bafaa76930a4f2983c3'
  - '0x07d608b4602d98eef18409bdf538a8918119b894'
  - '0x0099492f43058f6b06bc816095f9d4d4c1b7395a'
  - '4'
  - '0'
  - '0'
  says: escrow 0xc709…38d7 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-04
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc70959547db96694911445a3c0070eae2b2c38d7'
  is: 0
  says: escrow 0xc709…38d7 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-05
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0xa1e2e47ff8bc67e60ee9f016404360ba41a677c5'
  is:
  - '202339675000000000'
  - '1573507217'
  - '0x07d608b4602d98eef18409bdf538a8918119b894'
  - '0x038f4078a07a8c546cea45f9f5c3505a7602999b'
  - '0x40063d5f40be20c47140a41cae26d9aadec9abfb'
  - '0x407dc42d739cf510cbfa34c0b24b2ab3069ccc72'
  - '0xa177baa46c4a161fe844f7b777a790c99c37853a'
  - '1'
  - '0'
  - '0'
  says: escrow 0xa1e2…77c5 is Unfunded with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-05
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa1e2e47ff8bc67e60ee9f016404360ba41a677c5'
  is: 0
  says: escrow 0xa1e2…77c5 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-06
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x8f893f582052f579b4d314a1b6594a6a531776d6'
  is:
  - '1002634891000000000'
  - '1573507364'
  - '0x07d608b4602d98eef18409bdf538a8918119b894'
  - '0xfcb20751781a5ff3599a25d2a1ccd41456818534'
  - '0xe1cd902018dc3d9738152ad212bb3c931b568c59'
  - '0x407dc42d739cf510cbfa34c0b24b2ab3069ccc72'
  - '0xb350c2dc6f99d366333d30c0b66239e55388ab2e'
  - '1'
  - '0'
  - '0'
  says: escrow 0x8f89…76d6 is Unfunded with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-06
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8f893f582052f579b4d314a1b6594a6a531776d6'
  is: 0
  says: escrow 0x8f89…76d6 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-07
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0xeb6e7529312dc1ed78424484b45efb71b8efb749'
  is:
  - '104016031000000000'
  - '1573074254'
  - '0xa8c39838ff3a191c4edffaff06d7c15622f30680'
  - '0x93725eec220733ddc2010866fdbfc0702a093e3a'
  - '0xcc5a202286a5b81e55ae017861a44dee5d61d5cb'
  - '0x07d608b4602d98eef18409bdf538a8918119b894'
  - '0xb0f28542d9123c3469ccc40a2676c1f1e9aea0ff'
  - '4'
  - '0'
  - '0'
  says: escrow 0xeb6e…b749 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-07
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeb6e7529312dc1ed78424484b45efb71b8efb749'
  is: 0
  says: escrow 0xeb6e…b749 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-08
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x3dba270613a7ba0fdc7075a795c85dd05ba97301'
  is:
  - '101404805000000000'
  - '1573518948'
  - '0xc59421961c1f06730a61ecf44794dcc968b652ee'
  - '0x8058cabf2db338617b6af32ee0e3f1013fabe43e'
  - '0x6d72b1334a9766d91a1e9ccdcb2d8cb7e5787447'
  - '0x407dc42d739cf510cbfa34c0b24b2ab3069ccc72'
  - '0xe1561d0b12367e3639a1483ea23ac8d01be5fbff'
  - '4'
  - '0'
  - '0'
  says: escrow 0x3dba…7301 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-08
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3dba270613a7ba0fdc7075a795c85dd05ba97301'
  is: 0
  says: escrow 0x3dba…7301 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-09
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x3f82b40dd47ced284dc37aaa9a89e2510916bfd4'
  is:
  - '101409809000000000'
  - '1573563775'
  - '0xc59421961c1f06730a61ecf44794dcc968b652ee'
  - '0x53105f477602582afcc9fe3108100c395f97517e'
  - '0x53e55c568fba9c0875427b0f5c9a8e286c8e50f8'
  - '0x407dc42d739cf510cbfa34c0b24b2ab3069ccc72'
  - '0x8d8d72ff79f1f1b67c380236f746340bf8d480e1'
  - '4'
  - '0'
  - '0'
  says: escrow 0x3f82…bfd4 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-09
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f82b40dd47ced284dc37aaa9a89e2510916bfd4'
  is: 0
  says: escrow 0x3f82…bfd4 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-10
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x95d4968a2a395faf8c8d92e026eaae73e759ce3a'
  is:
  - '101115564000000000'
  - '1573090924'
  - '0xa8c39838ff3a191c4edffaff06d7c15622f30680'
  - '0x060738d35a3a221086fd8b97bfb92566ea53f48f'
  - '0x8b0b1e87dba689fcc0659328df494b4d983217a8'
  - '0xc59421961c1f06730a61ecf44794dcc968b652ee'
  - '0x896edfdc793f85d3d8470108b2ef9c34ff021739'
  - '4'
  - '0'
  - '0'
  says: escrow 0x95d4…ce3a is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-10
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95d4968a2a395faf8c8d92e026eaae73e759ce3a'
  is: 0
  says: escrow 0x95d4…ce3a holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-11
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0xad480126004af8cda3c7be6067f916b362936a44'
  is:
  - '101643316000000000'
  - '1573264530'
  - '0xc59421961c1f06730a61ecf44794dcc968b652ee'
  - '0xd84ac2ba21d30be3d3e2e3598f280b3bc6cda8cd'
  - '0x60f4c831961a1f35f16ddd74e9c71ca0cff08cc3'
  - '0x407dc42d739cf510cbfa34c0b24b2ab3069ccc72'
  - '0x4f01c2c6419821b67e784efa8d289c4cd3f0b245'
  - '4'
  - '0'
  - '0'
  says: escrow 0xad48…6a44 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-11
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xad480126004af8cda3c7be6067f916b362936a44'
  is: 0
  says: escrow 0xad48…6a44 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-12
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x6e4c954cc7a34adb876c9a4dd7b0387015e857a3'
  is:
  - '100683429000000000'
  - '1573092121'
  - '0xc59421961c1f06730a61ecf44794dcc968b652ee'
  - '0x093e09a87241a159c39bb8008a58ac94cb58bede'
  - '0x21303855db85add75c517a24c5d8a43d5a44550c'
  - '0xa8c39838ff3a191c4edffaff06d7c15622f30680'
  - '0xc49522d3f3f6d72b528bdc4596b84a45c9a87180'
  - '4'
  - '0'
  - '0'
  says: escrow 0x6e4c…57a3 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-12
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6e4c954cc7a34adb876c9a4dd7b0387015e857a3'
  is: 0
  says: escrow 0x6e4c…57a3 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-13
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x61bef424aec83c609343bae309ed10409d1640d0'
  is:
  - '201366858000000000'
  - '1573131430'
  - '0xc59421961c1f06730a61ecf44794dcc968b652ee'
  - '0x37882896f2e66127762c42f56e4ba3cb3bf558cc'
  - '0x14f236982075bfb76da567f95ce7e8dd7d948448'
  - '0x6c4153fc408a0c965dbbab83a3cbb7f91a9c5c09'
  - '0x19bf2bad67c34c659bf28dbba120bcd9f7a44b18'
  - '4'
  - '0'
  - '0'
  says: escrow 0x61be…40d0 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-13
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x61bef424aec83c609343bae309ed10409d1640d0'
  is: 0
  says: escrow 0x61be…40d0 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-14
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x4620dd910125f4caa9ea9bc4b77abc8f0c766eb6'
  is:
  - '101421899000000000'
  - '1573131494'
  - '0xc59421961c1f06730a61ecf44794dcc968b652ee'
  - '0xfe7fa151359da92d1b8fee8b6a2764bbef0b2f56'
  - '0x103562c7a982dee9e17c2c4784f8daa8a25e35f1'
  - '0x6c4153fc408a0c965dbbab83a3cbb7f91a9c5c09'
  - '0x23ca40ebf0a185a9a33195ca0aa0c3b82d810113'
  - '4'
  - '0'
  - '0'
  says: escrow 0x4620…6eb6 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-14
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4620dd910125f4caa9ea9bc4b77abc8f0c766eb6'
  is: 0
  says: escrow 0x4620…6eb6 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-15
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x07dce5d0d136617094fbfe0e5dfe157bd21a0433'
  is:
  - '101421899000000000'
  - '1573131527'
  - '0xc59421961c1f06730a61ecf44794dcc968b652ee'
  - '0xe97584a2d173dca28be8d069355340764f0f8266'
  - '0x155243df07884fbfae80be8d053b972b75bf47d5'
  - '0x6c4153fc408a0c965dbbab83a3cbb7f91a9c5c09'
  - '0xc7ea69dde4c1919f50e2a696c70edb035e2377ea'
  - '4'
  - '0'
  - '0'
  says: escrow 0x07dc…0433 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-15
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x07dce5d0d136617094fbfe0e5dfe157bd21a0433'
  is: 0
  says: escrow 0x07dc…0433 holds no ETH at the block
  for:
  - evidence-3
- id: escrow-state-16
  call: '0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53'
  fn: escrows(address)(uint256,uint256,address,address,address,address,address,uint8,uint256,uint256)
  args:
  - '0x984feab0d0537cebea32382fc34ddf2ad6739180'
  is:
  - '135577820000000000'
  - '1573134902'
  - '0x6c4153fc408a0c965dbbab83a3cbb7f91a9c5c09'
  - '0x28593ce0ab6121a3194af5ce06b9990a55f29c44'
  - '0x9a5c83266fbae87980dda4362106b642a3c05e51'
  - '0xc59421961c1f06730a61ecf44794dcc968b652ee'
  - '0x4ce5d89e6c178d14e180f5da1690a88b69c8308e'
  - '4'
  - '0'
  - '0'
  says: escrow 0x984f…9180 is Closed with zero internal balances
  for:
  - evidence-3
- id: escrow-eth-16
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x984feab0d0537cebea32382fc34ddf2ad6739180'
  is: 0
  says: escrow 0x984f…9180 holds no ETH at the block
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f51e2a77, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: EscrowLibrary 0xf51e2a77 backs ETH payment-channel escrows; cashout/refund/postPuzzle recover the
    escrower/payee trade keys with ecrecover; an escrower with real code voids the payee''s signed cashout, and
    the escrower can forceRefund after the timelock. No update path; CRITICAL funds-loss; all 16 escrows dormant
    at the block, public createEthEscrow can reopen. Refuter agreed. Reworded non-public check and reviewer notes
    per lead.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show escrow cashout and postPuzzle recover the escrower's stored trade key and fail for real code while forceRefund pays the escrower; CRITICAL funds-loss fits."
  claims: "eaea52d8fcdb1bf00067f270ff20f3337c2e9ede5b2fd03842e26a2f0e33f169"
related: []
---

## What happens

This library backs ETH payment-channel escrows; a payee redeems a trade with the escrower's signed state, recovered with ecrecover against the stored key. If the escrower's account takes real code, the check fails and the payee cannot redeem; the escrower can take the escrow after the timelock.

## Evidence

- [cashout](https://etherscan.io/address/0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53#code) and [postPuzzle](https://etherscan.io/address/0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53#code) recover the escrower's and payee's trade keys with ecrecover and require them to equal the stored keys; an EIP-7702 delegation still recovers.
- [cashout](https://etherscan.io/address/0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53#code) pays the traded amount to the payee's reserve and the rest to the escrower's; [forceRefund](https://etherscan.io/address/0xf51e2a7768ed403d9c8bfb2479706ced1aa94d53#code) sends the whole escrow to the escrower's reserve after the timelock plus two days.
- None of its 16 escrows is open at the block: 13 are closed and 3 are unfunded, and all hold no ETH; the [factory](https://etherscan.io/address/0xDAae1896e74e9A46F952292FeF8BFC9D53B98251) can create new escrows.

## Reviewer notes

### Mechanism

EscrowLibrary is Arwen's ETH payment-channel logic, created by EscrowFactory's constructor (line 805); escrowFactory is msg.sender (line 329). EscrowFactory.createEthEscrow (lines 813-855) is public: it deploys an EthEscrow and calls newEscrow (onlyFactory, 342-355) with the escrower's and payee's keys. cashout (420-453) hashes the escrow address, Cashout and amountTraded, then requires verify(sighash, eSig) == escrowerTrade and verify(sighash, pSig) == payeeTrade; verify (644-646) is ECDSA.recover (150-189), ending in ecrecover (188). postPuzzle (525-567) checks both trade keys on a puzzle message; once it is on chain, solvePuzzle (574-587) needs only the preimage. cashout then sets payeeBalance = amountTraded and escrowerBalance = escrowAmount - amountTraded, closes the escrow and pays both reserves (445-450). A payee holding the escrower's signed message submits it; under EIP-8151 ecrecover returns zero once the escrower's account has real code, so the require fails and the payee cannot redeem. Before escrowTimelock the escrower cannot take it back alone: refund needs escrowerRefund and now >= escrowTimelock (467-468), forceRefund needs + 2 days (501-502); after that a permissionless timeout exit sends all of it to escrowerReserve (504-507). At the block none of the 16 escrows the factory created (nonces 2-17) is Open: 13 are Closed, 3 Unfunded, all with zero balances and no ETH; the factory can create new escrows.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: verify calls ECDSA.recover only (lines 644-646, 188), and the bytecode has no ERC-1271 selector.
- Ruled out: No owner or upgrade: no owner function, no upgrade function, empty EIP-1967 slot, and escrowFactory is set only in the constructor (line 329), with no setter.
- Ruled out: Not taken back without migrating before the timelock: refund needs escrowerRefund and now >= escrowTimelock (468); forceRefund needs + 2 days (502); cashout also needs the payee's signature. After the timelock the escrower can take the escrow without migrating, so the window is an open escrow before its timelock; createEthEscrow sets a new timelock (815).
- Ruled out: Not unused: the factory's escrowLibrary() is this address and its 16 escrows were created here; none is Open at the block, 3 are Unfunded and openEscrow is permissionless, so an outside party may fund and open one (openEscrow is public, 394-412); createEthEscrow is public, so the path is dormant, not closed.
- Ruled out: Not a failure with nobody migrating: ECDSA.recover forwards all gas to the precompile, and the dossier lists no replay.
- Ruled out: Not a direct path: withdraw pays only balances set by cashout, refund, forceRefund, solvePuzzle or refundPuzzle; the payee cannot be paid without the signed state or a posted puzzle.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
