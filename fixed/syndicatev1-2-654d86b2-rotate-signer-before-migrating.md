---
id: syndicatev1-2-654d86b2-rotate-signer-before-migrating
format: 2
title: 'SyndicateV1_2: replace the signer before the signer''s account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the stored signer's account takes real code; an admin can replace the key with
  setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  name: SyndicateV1_2
  code: verified
  code_url: https://etherscan.io/address/0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94#code
  proxy_of: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  copies: 2
  family: d03ea1ccaa785ffd693e141e1918ab64
  upgradeable: 'yes'
  admin: '0x0e9e2635add15956d63af206343a0f8fdbe265c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: sig-check
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/Syndicate.sol
  line: 135
  has: return signerAddress == MessageHashUtils.toEthSignedMessageHash(messageHash).recover(signature);
  says: the recovered ECDSA address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer-sig
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/Syndicate.sol
  line: 112
  has: if(!_verifySig(msg.sender, minTransfer, maxTransfer, timestamp, signature)) revert InvalidSignature();
  says: transfer checks the signature against the stored signer before moving USDC
  for:
  - evidence-1
  - what
- id: transfer-to-sig
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/SyndicateV1_1.sol
  line: 18
  has: if(!_verifySig(msg.sender, minTransfer, maxTransfer, timestamp, signature)) revert InvalidSignature();
  says: transferTo also requires a signature that verifies against the stored signer
  for:
  - evidence-1
  - what
- id: transfer-send
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/Syndicate.sol
  line: 128
  has: usdc.transferFrom(msg.sender, destinationWallet, amountToSend);
  says: transfer pulls the caller's USDC to the destination wallet
  for:
  - evidence-1
  - what
- id: transfer-to-send
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/SyndicateV1_1.sol
  line: 34
  has: usdc.transferFrom(msg.sender, to, amountToSend);
  says: transferTo pulls the caller's USDC to the address given in the call
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero-invalid
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 145
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - what
- id: recover-reverts
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts when recovery yields no address
  for:
  - what
- id: no-1271
  bytecode: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: set-signer
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/Syndicate.sol
  line: 96
  has: function setSigner(address wallet) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: only the default admin role can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer-write
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/Syndicate.sol
  line: 97
  has: signerAddress = wallet;
  says: setSigner writes the stored signer address
  for:
  - action
  - evidence-2
  - what
- id: window-modifier
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/Syndicate.sol
  lines:
  - 50
  - 53
  has: if( block.timestamp < transferStart || block.timestamp > transferEnd ) revert TransferDisabled();
  says: both transfer functions revert outside the transfer window
  for:
  - what
- id: window-closed
  call: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  fn: isTransferEnabled()(bool)
  is: false
  says: the transfer window is closed at the block
  for:
  - what
- id: transfer-start
  call: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  fn: transferStart()(uint256)
  is: 1707169500
  says: the transfer window opened on 5 February 2024
  for:
  - notes
- id: transfer-end
  call: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  fn: transferEnd()(uint256)
  is: 1707255000
  says: the transfer window ended on 6 February 2024
  for:
  - what
- id: set-timeframe
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/Syndicate.sol
  line: 102
  has: function setTransferTimeframe(uint256 _transferStart, uint256 _transferEnd) external onlyRole(SYNDICATE_ADMIN_ROLE)
  says: a syndicate admin role holder can set a new transfer window
  for:
  - evidence-2
  - what
- id: syndicate-role
  call: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7b98d014f5ac2a2148a7fdc9c4aa576bd0e99c7f45308957f8460ba49503c995'
  - '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  is: true
  says: 0x9189…f593 holds the syndicate admin role
  for:
  - evidence-2
  - what
- id: admin-role
  call: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  is: true
  says: 0x9189…f593 holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-holder-code
  code: '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  is: empty
  says: the role holder's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  slot: '5'
  is: '0x0000000000000000000000006b2341bf6d8e7f914a1afee9fbdc7449f875f61f'
  says: the stored signer at the block is 0x6b2341bf6d8e7f914a1afee9fbdc7449f875f61f
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x6b2341bf6d8e7f914a1afee9fbdc7449f875f61f'
  is: empty
  says: the stored signer's account has no code at the block
  for:
  - evidence-3
  - justification
- id: usdc
  call: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  fn: usdc()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the token the contract moves is USDC
  for:
  - evidence-1
  - what
- id: destination
  call: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  fn: destinationWallet()(address)
  is: '0xcFBF3b51B403765bd5cAE9090e3c2bC531e82158'
  says: transfer sends the USDC to the destination wallet
  for:
  - evidence-1
  - what
- id: direct-enabled
  call: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  fn: allowDirectTransfers()(bool)
  is: true
  says: direct transfers without a signature are enabled at the block
  for:
  - notes
- id: direct-fn
  source: '0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  file: contracts/SyndicateV1_2.sol
  line: 24
  has: function directTransferTo(uint256 amount, address to, uint256 timestamp) external nonReentrant transferEnabled
  says: directTransferTo moves USDC without a signature when enabled
  for:
  - notes
- id: impl-slot
  storage: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e00eb9853f41b85c9d353ebd9ca0ec74163cce94'
  says: the proxy's EIP-1967 implementation is the verified SyndicateV1_2 code
  for:
  - evidence-1
  - what
- id: init
  storage: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy has been initialized, version 1
  for:
  - notes
- id: admin-slot
  storage: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000e9e2635add15956d63af206343a0f8fdbe265c1'
  says: the proxy admin is 0x0e9e2635add15956d63af206343a0f8fdbe265c1
  for:
  - notes
- id: admin-owner
  call: '0x0e9e2635add15956d63af206343a0f8fdbe265c1'
  fn: owner()(address)
  is: '0x9189CD0Baa36Db375588b55f3A5c772d1620f593'
  says: the proxy admin is owned by the same role holder 0x9189…f593
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  is: 0
  says: the contract holds 0 USDC at the block
  for:
  - notes
- id: proxy-code
  code: '0x654d86b22fe06f4e3b2ae48ff0b62f22ca244f28'
  is: contract
  bytes: 1159
  says: the proxy address holds 1159 bytes of code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-654d86b2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SyndicateV1_2 0x654d86b2 (proxy, implementation 0xe00eb985): transfer and transferTo check an ECDSA
    signature against stored signer 0x6b2341bf6d8e7f914a1afee9fbdc7449f875f61f (no code); setSigner is held by default
    admin 0x9189CD0Baa36Db375588b55f3A5c772d1620f593 (EOA), and the transfer window ended February 2024 but the
    admin can reopen it. INFORMATIONAL PQ-17 migration notice. Correction: ruled-out wording on the signer key only;
    refuter agreed with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 notice holds: _verifySig compares signerAddress with ECDSA.recover (Syndicate.sol:135); setSigner (DEFAULT_ADMIN_ROLE, held by 0x9189\u2026f593) replaces it; window closed but reopenable."
  claims: "bd2b4a94789dfb18738c9f241fe4c46b4c8979124b13147a74bd0722228ddc2c"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 notice holds: _verifySig compares signerAddress with ECDSA.recover (Syndicate.sol:135); setSigner (DEFAULT_ADMIN_ROLE, held by 0x9189\u2026f593) replaces it; window closed but reopenable."
  claims: "bd2b4a94789dfb18738c9f241fe4c46b4c8979124b13147a74bd0722228ddc2c"
related: []
---

## What happens

transfer sends USDC to the destination wallet, transferTo to any address, on a stored signer's ECDSA signature. If that signer's account takes real code its signatures are refused until setSigner runs; an EIP-7702 delegation works. The transfer window ended in February 2024; an admin can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94#code) pulls the caller's USDC, recovers each signature with ECDSA and compares it with the stored signer.
- setSigner (default admin role) replaces the signer and setTransferTimeframe (syndicate admin role) sets the window; both roles are held by [0x9189…f593](https://etherscan.io/address/0x9189CD0Baa36Db375588b55f3A5c772d1620f593), an account without code.
- The stored signer at the block is [0x6b23…f61f](https://etherscan.io/address/0x6b2341bf6d8e7f914a1afee9fbdc7449f875f61f), an account with no code.

## Reviewer notes

### Mechanism

Syndicate.sol _verifySig (lines 133-136) hashes sender, minTransfer, maxTransfer and timestamp, wraps it with toEthSignedMessageHash and compares signerAddress with ECDSA.recover(signature). transfer (line 112) and transferTo (SyndicateV1_1.sol line 18) call it before moving USDC with usdc.transferFrom. signerAddress is storage slot 5, set in initialize (line 46) and written only by setSigner (lines 96-99, DEFAULT_ADMIN_ROLE). Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.tryRecover sees address(0) and recover reverts (ECDSA.sol lines 142-145, 167) until a new signer is set; an EIP-7702 delegation still recovers. At the block the window is closed (isTransferEnabled false; transferEnd 6 February 2024), but 0x9189CD0Baa36Db375588b55f3A5c772d1620f593 holds DEFAULT_ADMIN_ROLE and SYNDICATE_ADMIN_ROLE and can call setSigner and setTransferTimeframe (lines 102-106); it also owns the ProxyAdmin 0x0e9e2635add15956d63af206343a0f8fdbe265c1. The proxy is initialized (Initializable 1) and runs the verified SyndicateV1_2 implementation 0xe00eb9853f41b85c9d353ebd9ca0ec74163cce94.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or another path for a signer with real code: _verifySig only recovers with ECDSA and compares with signerAddress; neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the bytecode.
- Ruled out: a fixed gas amount below 6,100: the implementation's one STATICCALL is preceded by GAS (all gas forwarded), so no fixed-gas path.
- Ruled out: the signer is a plain account: slot 5 holds 0x6b2341bf6d8e7f914a1afee9fbdc7449f875f61f at the block and that account has no code; nonce 0, so presumed live.
- Ruled out: the path closed for good: the window ended 6 February 2024 and isTransferEnabled is false, but 0x9189CD0Baa36Db375588b55f3A5c772d1620f593 holds SYNDICATE_ADMIN_ROLE, DEFAULT_ADMIN_ROLE and owns the ProxyAdmin; the contract is dormant, not closed.
- Ruled out: a direct path without a signature: directTransferTo (SyndicateV1_2.sol line 24) moves USDC when allowDirectTransfers is true (it is), but transfer and transferTo still check the stored signer.
- Ruled out: a later on-chain re-check by another party (PQ-15): the signature is checked in the same call that transfers USDC.
- Ruled out: an unused implementation or retired copy: this is the TransparentUpgradeableProxy, initialized (slot 1) with roles, signer and window set.
- Ruled out: other copies: the row records one more address running this code; this card covers this proxy alone.
- Ruled out: ETH and USDC balances are 0 at the block (the tool's value read is $0); no claim about unpriced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
