---
id: defiblaunchpad-e1edc5d3-rotate-signer-before-migrating
format: 2
title: Launchpad approver must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Launches stop only if the approver account takes real code; the owner can name a new approver with
  setConfig.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  name: DefibLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x876a1531aadaeea80708bde1bd9049b36044cd48'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Set a new approver with setConfig before moving the approver account to real code; its EIP-7702 delegation
  needs no change.
evidence_level: source
checks:
- id: gate-call
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 97
  has: uint16 cap = _checkApproval(ap, sig);
  says: launch calls the approval gate before it deploys anything
  for:
  - what
- id: gate-off
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 200
  has: 'if (!approvalRequired) return ap.maxTax == 0 ? 500 : (ap.maxTax <= 3000 ? ap.maxTax : 3000);'
  says: while approvalRequired is false no signature is checked and the caller picks the cap
  for:
  - what
- id: creator
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 201
  has: require(ap.creator == msg.sender && block.timestamp <= ap.deadline && ap.maxTax <= 3000, "approval");
  says: the approval names the caller as creator and carries a deadline
  for:
  - notes
- id: once
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 203
  has: require(!usedApproval[h], "used"); usedApproval[h] = true;
  says: each approval hash is used once
  for:
  - notes
- id: match
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 204
  has: require(approver != address(0) && _recover(h, sig) == approver, "sig");
  says: the recovered address must equal the stored approver, which must be set
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 212
  has: return ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), v, r, s);
  says: the signer is recovered with the ecrecover precompile; the signer account is not called
  for:
  - evidence-1
  - justification
  - what
- id: ctor-set
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 84
  has: poolManager = _pm; hook = _hook; treasury = _treasury; approver = _approver; launchFee = _launchFee; platformBps
    = _platformBps;
  says: the constructor stores the first approver
  for:
  - notes
- id: setter
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 257
  has: function setConfig(uint256 fee, uint16 pbps, address payable t, address ap_, bool req, uint24 _lpFee, int24
    _spacing) external onlyOwner {
  says: setConfig takes a new approver and the gate flag, and only the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-body
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 259
  has: launchFee = fee; platformBps = pbps; treasury = t; approver = ap_; approvalRequired = req; lpFee = _lpFee;
    tickSpacing = _spacing;
  says: setConfig writes approver and approvalRequired
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 80
  has: modifier onlyOwner() { require(msg.sender == owner, "owner"); _; }
  says: onlyOwner admits the stored owner alone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: price-call
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 99
  has: int24 startTick = startTickFor(p.quote, p.supply);
  says: launch needs a start tick for the pair
  for:
  - notes
- id: price-guard
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 225
  has: require(mcRaw > 0, "start price not set for this pair");
  says: a pair without a start price reverts
  for:
  - what
- id: fee-guard
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 95
  has: require(msg.value >= launchFee, "fee");
  says: the caller pays at least the launch fee
  for:
  - whose
- id: fee-pay
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 123
  has: 'if (launchFee > 0) { (bool ok, ) = treasury.call{ value: launchFee }(""); require(ok, "fee"); }'
  says: the fee goes to the treasury only when it is above zero
  for:
  - what
- id: register
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 109
  has: hook.registerCoin(token, msg.sender, nft, p.buyTax, p.sellTax, cap, platformBps, streams, key);
  says: launch registers the coin with the hook
  for:
  - notes
- id: pay
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 120
  has: 'uint256 devBuy = p.quote == address(0) ? msg.value - launchFee : p.devBuy;'
  says: the first buy is the caller's own ETH or pair tokens
  for:
  - whose
- id: fees-open
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 131
  has: function collectFees(address token) external returns (uint256 quoteAmt, uint256 burned) {
  says: collectFees takes no signature
  for:
  - notes
- id: platform-key
  source: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  file: src/DefibLaunchpad.sol
  line: 34
  has: 'Deploys are gated: a launch needs an approval signed by the platform (the "agent" review, up to 24h) that'
  says: the source says the approval is signed by the platform
  for:
  - action
- id: hook-guard
  source: '0x30cccc2255cf0e73e17ca3cbf91d7561d8d960cc'
  file: src/DefibHook.sol
  line: 111
  has: require(msg.sender == launchpad, "launchpad");
  says: the hook registers a coin only for its launchpad
  for:
  - evidence-3
  - what
- id: hook-init
  source: '0x30cccc2255cf0e73e17ca3cbf91d7561d8d960cc'
  file: src/DefibHook.sol
  line: 147
  has: require(sender == launchpad, "only Defib launchpad");
  says: the hook lets only its launchpad create a pool
  for:
  - what
- id: hook-once
  source: '0x30cccc2255cf0e73e17ca3cbf91d7561d8d960cc'
  file: src/DefibHook.sol
  line: 369
  has: function setLaunchpad(address lp) external onlyOwner { require(launchpad == address(0) && lp != address(0),
    "once"); launchpad = lp; }
  says: the hook's launchpad is set once, by the hook's owner
  for:
  - notes
- id: hook-eth
  source: '0x30cccc2255cf0e73e17ca3cbf91d7561d8d960cc'
  file: src/DefibHook.sol
  line: 98
  has: quotes[address(0)] = Quote(true, 0.02 ether, 0.001 ether, IEthSwapper(address(0)));
  says: the hook's constructor allows the ETH pair
  for:
  - notes
- id: hook-eth-kept
  source: '0x30cccc2255cf0e73e17ca3cbf91d7561d8d960cc'
  file: src/DefibHook.sol
  line: 396
  has: quotes[token] = Quote(allowed || token == address(0), flushMin, minBuyForNft, swapper);
  says: setQuote cannot disallow the ETH pair
  for:
  - notes
- id: tf-open
  source: '0x8e8d40937c18fe42792313f7fc52105cfcc3dbda'
  file: src/Factories.sol
  lines:
  - 13
  - 15
  has: return address(new DefibToken(name, symbol, supply, launchpad, hook, poolManager, creator, nft, rewardToken));
  says: the token factory deploys for any caller, with no state check
  for:
  - what
- id: nf-open
  source: '0x64b9536999294ad4abe68d0aa6e59a6e47e5ab20'
  file: src/Factories.sol
  lines:
  - 19
  - 21
  has: return address(new DefibNFT(name, symbol, max, minter, owner, base, curi, royR, royB));
  says: the NFT factory deploys for any caller, with no state check
  for:
  - what
- id: required
  call: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  fn: approvalRequired()(bool)
  is: true
  says: 'approvals are required at the block: launch checks the signature'
  for:
  - evidence-3
  - what
- id: approver
  call: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  fn: approver()(address)
  is: '0x876a1531aadaeea80708bde1bd9049b36044cd48'
  says: the approver key stored at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  fn: owner()(address)
  is: '0x876a1531aadaeea80708bde1bd9049b36044cd48'
  says: the owner at the block, the same account as the approver
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key-code
  code: '0x876a1531aadaeea80708bde1bd9049b36044cd48'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the approver and owner account holds an EIP-7702 delegation at the block, not real code, so its key signs
  for:
  - action
  - evidence-2
  - what
- id: hook-lp
  call: '0x30cccc2255cf0e73e17ca3cbf91d7561d8d960cc'
  fn: launchpad()(address)
  is: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  says: the hook's launchpad is this contract at the block
  for:
  - evidence-3
  - what
- id: price
  call: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  fn: startMarketCap(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 2050361303979955133
  says: the ETH pair has a start price at the block (about 2.05 ETH), so the price guard passes
  for:
  - what
- id: fee
  call: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  fn: launchFee()(uint256)
  is: 0
  says: the launch fee is zero at the block, so no payment to the treasury can fail
  for:
  - what
- id: count
  call: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  fn: count()(uint256)
  is: 1
  says: one coin was launched through this contract up to the block
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  has: '0x0b135d3f'
  absent: true
  says: nor is its shifted form, as newer SignatureChecker code compiles it
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  has: '0x20c13b0b'
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: imm-hook
  bytecode: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  has: '0x00000000000000000000000030cccc2255cf0e73e17ca3cbf91d7561d8d960cc'
  says: the hook this code calls is the address whose launchpad slot is read
  for:
  - evidence-3
  - what
- id: imm-tf
  bytecode: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  has: '0x0000000000000000000000008e8d40937c18fe42792313f7fc52105cfcc3dbda'
  says: the token factory this code calls is the one whose source is cited
  for:
  - what
- id: imm-nf
  bytecode: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  has: '0x00000000000000000000000064b9536999294ad4abe68d0aa6e59a6e47e5ab20'
  says: the NFT factory this code calls is the one whose source is cited
  for:
  - what
- id: imm-pm
  bytecode: '0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6'
  has: '0x000000000000000000000000000000000004444c5dc75cb358380d2e3de08a90'
  says: the pool manager this code calls is Uniswap v4's
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e1edc5d3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DefibLaunchpad deploys a coin only with an approval signed by its stored approver key, recovered
    with bare ecrecover (no ERC-1271 path). PQ-17, INFORMATIONAL (was LOW): launches stop only if the approver''s
    account takes real code, and the owner names a new approver, or lifts the gate, with setConfig. Live at the
    block: approvals are required, the hook accepts this launchpad, one coin was launched. The approver is the owner''s
    own account, which holds an EIP-7702 delegation (still recovered). No direct twin: the refuter showed the owner''s
    own launch without the signature reverts, and lifting the gate opens a public launch on other terms, so not
    PQ-19. The old note''s setKeeper is wrong: setConfig replaces the key. No team is named: the source names the
    product only in a comment. No correction by the reader.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkApproval (line 204) needs ecrecover == stored approver; approvalRequired true, hook launchpad, start price and fee read: live; setConfig (257-261, onlyOwner) rotates the key."
  claims: "cb18b9a096b094d870dee68727a2d2ce576fc6c1f09bbc9e60b27155696fc37a"
related: []
---

## What happens

This launchpad deploys a coin only with an approval signed by its stored approver key, checked with ECDSA. At the block the gate is on and the path is live. If the approver account takes real code, launches stop until the owner names a new key or lifts the gate; its EIP-7702 delegation still works.

## Evidence

- [_checkApproval](https://etherscan.io/address/0xe1edc5d3fa8c56b43db47ce3d51b1671b4fca9b6#code) recovers the signer with ecrecover and requires the stored approver; it asks no contract signer.
- The [owner](https://etherscan.io/address/0x876a1531aadaeea80708bde1bd9049b36044cd48) can name another approver or switch the gate off with setConfig; the approver is the owner's own account, which holds an EIP-7702 delegation, not real code.
- Approvals are required and the [hook](https://etherscan.io/address/0x30cccc2255cf0e73e17ca3cbf91d7561d8d960cc) accepts this launchpad, which has launched one coin.

## Reviewer notes

### Mechanism

launch (DefibLaunchpad.sol, lines 91-128) calls _checkApproval (lines 199-206) first. With approvalRequired true it requires the approval to name the caller, an unexpired deadline and maxTax of at most 3000, hashes it with this address and the chain id, marks the hash used, and requires approver to be set and equal to _recover(h, sig), a bare ecrecover over the eth-signed hash (lines 207-213); nothing calls the signer. With approvalRequired false no signature is checked. approver is written by the constructor (line 84) and by setConfig (lines 257-261, onlyOwner), which also writes approvalRequired. After the gate: a start price for the pair (line 225); two factories that deploy for any caller; the hook's registerCoin and beforeInitialize, which accept only the hook's launchpad, set once (DefibHook.sol, lines 111, 147, 369); a launch fee above zero must reach the treasury (line 123). No pause, cap or per-sender counter. At the block approvalRequired is true, approver and owner are one account that holds an EIP-7702 delegation, the hook's launchpad is this address, the ETH pair has a start price and the fee is zero: the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _recover is a bare ecrecover (line 212); 1626ba7e, its shifted form 0b135d3f and 20c13b0b are absent from the runtime code.
- Ruled out: a direct twin, though the approver is the owner's own account: no function approves one creator's launch at one tax cap by a plain call. The owner's substitute is setConfig with the gate off (line 200), which lets every caller launch unreviewed at a cap the caller picks, up to 30%: other terms for other parties, not the same act. setConfig with a new approver is the rotation the card asks for.
- Ruled out: the hook naming another launchpad, which would close this one for good (setLaunchpad works once; the launchpad's hook is immutable): launchpad() is this address.
- Ruled out: an implementation or retired copy: no proxy or copy is listed, its settings come from its own constructor, and count() is 1.
- Ruled out: a recovery in a real transaction or a replay: the dossier has none (its traced calls are collectFees, which takes no signature), so the card rests on source.
- Ruled out: what the contract holds: no token balance was read, so the card says nothing about holdings or exits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
