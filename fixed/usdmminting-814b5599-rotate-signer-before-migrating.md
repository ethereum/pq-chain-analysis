---
id: usdmminting-814b5599-rotate-signer-before-migrating
format: 2
title: 'USDm minting: replace a delegated order signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a delegated signer moves its account to real code; its benefactor can name another
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  name: USDmMinting
  code: verified
  code_url: https://etherscan.io/address/0x814b55996914911b2bb57a2069c918ae159d02f4#code
  copies: 3
  family: 7b0f60f17b73581456b0adaec1eef0fc
  upgradeable: 'no'
  admin: '0x954f9b8e90a951b28867a76e5d00ad745c04e5dc'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Ask benefactors to name a new delegate with setDelegatedSigner before a delegated signer's account takes
  real code.
evidence_level: source
checks:
- id: usdm-doc
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: '@notice This contract mints and redeems USDm'
  says: the contract mints and redeems USDm
  line: 21
  for:
  - what
- id: mint-role
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: onlyRole(MINTER_ROLE)
  says: only a minter may call mint
  line: 241
  for:
  - what
- id: mint-verify
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: verifyOrder(order, signature);
  says: mint checks the benefactor's order signature
  line: 248
  for:
  - evidence-1
  - what
- id: mint-pull
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: _transferCollateral(
  says: mint takes the collateral from the benefactor
  lines:
  - 254
  - 256
  for:
  - notes
- id: redeem-role
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: onlyRole(REDEEMER_ROLE)
  says: only a redeemer may call redeem
  line: 315
  for:
  - what
- id: redeem-verify
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: verifyOrder(order, signature);
  says: redeem checks the benefactor's order signature
  line: 322
  for:
  - evidence-1
  - what
- id: redeem-burn
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: usdm.burnFrom(order.benefactor, order.usdm_amount);
  says: redeem burns the benefactor's USDm
  line: 327
  for:
  - notes
- id: ecdsa
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: the EIP712 branch recovers the signer with ECDSA
  line: 512
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: '|| delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED)) {'
  says: the recovered address must be the benefactor or a delegate the benefactor has, else the order reverts
  lines:
  - 513
  - 516
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes)
  says: the EIP1271 branch asks the benefactor's own code, never a delegate
  lines:
  - 517
  - 523
  for:
  - evidence-1
  - justification
  - what
- id: whitelist
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: if (!_whitelistedBenefactors.contains(order.benefactor)) {
  says: only whitelisted benefactors' orders pass
  line: 527
  for:
  - notes
- id: delegate-doc
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: /// @notice For smart contracts to delegate signing to EOA address
  says: delegation lets a benefactor name another signing address
  line: 100
  for:
  - notes
- id: set-delegate
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a delegate by a direct call
  lines:
  - 357
  - 360
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm-delegate
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed delegate confirms by a direct call
  lines:
  - 363
  - 369
  for:
  - action
  - evidence-2
- id: remove-delegate
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: src/USDmMinting.sol
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor removes a delegate by a direct call
  lines:
  - 372
  - 375
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oz-zero
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  lines:
  - 190
  - 193
  for:
  - what
- id: oz-revert
  source: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: revert ECDSAInvalidSignature();
  says: recover then reverts, so the order reverts
  line: 277
  for:
  - what
- id: set-delegate-call
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  data: '0x53863613000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: 0x
  says: a whitelisted benefactor can propose a new delegate at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-delegate-call
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  data: '0x40e49216000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: 0x
  says: a whitelisted benefactor can remove a delegate at the block
  for:
  - action
  - evidence-2
  - justification
- id: confirm-plain
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  data: '0x157a40280000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b00'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x7b5afc0c'
  says: an address the benefactor did not propose cannot confirm itself (DelegationNotInitiated)
  for:
  - action
  - evidence-2
- id: mint-plain
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  data: '0x96eea750000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b000000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b00000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f'
  says: mint from an address without the minter role is refused
  for:
  - what
- id: custody-plain
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  data: '0x2da09621000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f'
  says: moving collateral out needs the collateral manager role
  for:
  - notes
- id: minter
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x53503785bab491d7078995df8a4de1cf5918e999'
  is: true
  says: the sender of the recent mint holds the minter role at the block
  for:
  - notes
- id: global
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  fn: globalConfig()(uint128,uint128)
  is:
  - '10000000000000000000000000'
  - '10000000000000000000000000'
  says: minting and redeeming are not disabled at the block
  for:
  - notes
- id: bf-count
  storage: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: four benefactors are whitelisted
  for:
  - evidence-3
- id: bf0
  storage: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x00000000000000000000000066bafa19075cdb54a8e574f9c6c9048b413a067c'
  says: the first whitelisted benefactor
  for:
  - evidence-3
- id: bf1
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: true
  says: 0x3aa3...0b00 is a whitelisted benefactor
  for:
  - evidence-3
- id: bf2
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x8e53838e498c74120279ab8b636da1cab23772a0'
  is: true
  says: 0x8e53...72a0 is a whitelisted benefactor
  for:
  - evidence-3
- id: bf3
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x761a5777031cf6cea24f6e51f620636e28b3d6b2'
  is: true
  says: 0x761a...b6d2 is a whitelisted benefactor
  for:
  - evidence-3
- id: bf0-code
  code: '0x66bafa19075cdb54a8e574f9c6c9048b413a067c'
  is: empty
  says: that benefactor has no code
  for:
  - evidence-3
- id: bf1-code
  code: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: empty
  says: 0x3aa3...0b00 has no code
  for:
  - evidence-3
- id: bf2-code
  code: '0x8e53838e498c74120279ab8b636da1cab23772a0'
  is: empty
  says: 0x8e53...72a0 has no code
  for:
  - evidence-3
- id: bf3-code
  code: '0x761a5777031cf6cea24f6e51f620636e28b3d6b2'
  is: delegation
  says: 0x761a...b6d2 holds an EIP-7702 delegation, which still recovers
  for:
  - evidence-3
- id: mint-tx
  tx: '0x9f83499d48d81a9f6e3a893781c8dc4901f59ebff4fbed98e19d8992dc95edb2'
  to: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  ok: true
  says: a minter filled a 10 USDC mint order here
  for:
  - evidence-3
- id: mint-hash
  call: '0x814b55996914911b2bb57a2069c918ae159d02f4'
  fn: hashOrder((string,uint8,uint120,uint128,address,address,address,uint128,uint128))(bytes32)
  args:
  - - RFQ-MNAW049VRH57M
    - '0'
    - '1794391086'
    - '1794391086'
    - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
    - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
    - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - '10000000'
    - '9115314210000000000'
  is: '0x775193d0efe6786d8bfd4f6adbc4a37f32d2c6723d50fa3c7527c1fdff202c73'
  says: the hash of that order, with benefactor and beneficiary 0x3aa3...0b00
  for:
  - evidence-3
- id: mint-recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x775193d0efe6786d8bfd4f6adbc4a37f32d2c6723d50fa3c7527c1fdff202c73000000000000000000000000000000000000000000000000000000000000001c2ce217403090ab356739d387cddcc18d7db771f96c2324453d41a3d0ffb60b8d72d117381986c52f0f36de91282348af18e31841839bdf052015715a2716afd4'
  is: '0x0000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b00'
  says: that order's EIP712 signature recovers the benefactor itself
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x814b55996914911b2bb57a2069c918ae159d02f4'
  is: '2968185'
  says: the contract holds 2.97 USDC
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x814b55996914911b2bb57a2069c918ae159d02f4'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-814b5599, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action (minor, not false): naming a delegate leaves it PENDING; it counts only after the delegate
    calls confirmDelegatedSigner, which only evidence-2 says; note: no delegate is in use among the four whitelisted
    benefactors (each signs for itself); the card is a notice about an open feature and does not claim otherwise'
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDmMinting (Ethena-style minting; 2.97 USDC held, whose not established). mint, mintWETH and
    redeem check MINTER_ROLE/REDEEMER_ROLE first, then verifyOrder: the EIP712 branch accepts an ECDSA recovery
    of the benefactor or a delegate it accepted; the ERC-1271 branch asks only the benefactor''s own code. Re-rated
    LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness: a benefactor with code keeps ERC-1271, but a delegated
    signer with real code is refused until the benefactor names a new one (setDelegatedSigner, the delegate confirms;
    no role needed, both succeed at the block). PQ-17, not PQ-19: no benefactor holds the minter/redeemer role,
    so the signature gates someone else''s act. Four benefactors whitelisted (three EOAs, one EIP-7702 delegation);
    none is currently a delegate of another. Refuter agreed; its minor notes (action omits the delegate''s confirm
    step, covered by evidence-2; no delegate in use today, which the card does not claim) change no sentence. It
    also noted the pre-review cards ethenaminting-980c680a (PQ-19) and -e13a984d (LOW) differ; they are queue rows
    still to be reviewed. Copy 0xe040...f6f2 (~$1.59M) is left to review.rows copies.'
related: []
---

## What happens

Minters fill a benefactor's USDm order only if ECDSA recovers the benefactor or a signer it delegated; a benefactor with real code signs through ERC-1271. A delegated signer with real code is refused until its benefactor names another; an EIP-7702 delegation keeps working.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x814b55996914911b2bb57a2069c918ae159d02f4#code) takes an ECDSA signature of the benefactor or its accepted delegate, or the benefactor's ERC-1271 answer.
- [setDelegatedSigner](https://etherscan.io/address/0x814b55996914911b2bb57a2069c918ae159d02f4#code) and removeDelegatedSigner let a benefactor change its delegate by direct call; the new one confirms.
- A [mint](https://etherscan.io/tx/0x9f83499d48d81a9f6e3a893781c8dc4901f59ebff4fbed98e19d8992dc95edb2) here was signed by its benefactor, one of four whitelisted; none has real code.

## Reviewer notes

### Mechanism

mint and mintWETH (lines 237-304) are minter-only and redeem (311-338) redeemer-only; each calls verifyOrder (504-546). For type EIP712 it recovers the order hash with OpenZeppelin ECDSA.recover (512) and requires the benefactor or a delegate with delegatedSigner[signer][benefactor] == ACCEPTED (513-516). For type EIP1271 it asks the benefactor's own isValidSignature (517-523); a delegate is never asked that way. ECDSA.recover reverts when ecrecover gives no address. Under EIP-8151 a benefactor with real code keeps the ERC-1271 branch; a delegate with real code is refused until its benefactor names a new delegate (357-360, confirmed 363-369) or removes it (372-375), by direct calls with no admin step. Four benefactors are whitelisted (slot 3): three without code, one with an EIP-7702 delegation. The recent minter keeps its role and the global limits are not zero. Mint routes collateral to custodians (this address is one); redeem burns the benefactor's USDm and pays collateral from here.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: the benefactor's own signature: a benefactor with real code is asked through ERC-1271 (lines 517-523). The observed signers are benefactors signing for themselves (0x3aa3...0b00 in the window; 0x8e53...72a0 and 0x761a...b6d2 in the public table).
- Ruled out: delegates in use: not listable without DelegatedSignerAdded logs; the notice holds either way, since any whitelisted benefactor can name one at any time.
- Ruled out: a direct path: mint and redeem need the minter or redeemer role (lines 241, 315) and a plain address is refused, so this is not a signed-shortcut notice.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls ecrecover with all remaining gas.
- Ruled out: the family replay 0x57463503...2d88 runs on the copy 0xe0406bee...f6f2, not here; not cited.
- Ruled out: whose: the 2.97 USDC held is collateral routed here by mints; whether it is the team's or backs holders is not shown, so whose is empty.
- Ruled out: copies: three addresses run this code; 0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2 holds about $1.59 million with its own state.
- Ruled out: the older card rated LOW; a key holder that must move its own account to code first is a migration notice, INFORMATIONAL. Consistent with the filed EthenaMinting cards on the same order check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
