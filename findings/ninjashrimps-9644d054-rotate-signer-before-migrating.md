---
id: ninjashrimps-9644d054-rotate-signer-before-migrating
format: 2
title: NinjaShrimps presale refuses its whitelist key once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the whitelist key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  name: NinjaShrimps
  code: verified
  code_url: https://etherscan.io/address/0x9644d05410bb17359a5ba22f83bb54153e8cd69b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist key with setWhitelistSigningAddress before its account takes real code.
evidence_level: source
checks:
- id: wlmint
  source: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  file: contracts/ninjaShrimps.sol
  line: 76
  has: function whitelistMint(bytes calldata signature, uint256 _quantity) external payable callerIsUser requiresWhitelist(signature)
    {
  says: the presale mint runs the whitelist signature check
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  file: contracts/Whitelistable.sol
  lines:
  - 49
  - 50
  has: address recoveredAddress = digest.recover(signature);
  says: the signature is recovered with ECDSA and must equal the stored whitelist key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  file: contracts/Whitelistable.sol
  lines:
  - 34
  - 36
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner's setWhitelistSigningAddress writes a new whitelist key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presalereq
  source: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  file: contracts/ninjaShrimps.sol
  line: 78
  has: require(hasPreSaleStarted, "Presale has not started");
  says: the presale mint needs the presale flag on
  for:
  - what
- id: flip
  source: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  file: contracts/ninjaShrimps.sol
  lines:
  - 146
  - 148
  has: function flipPreSaleState() public onlyOwner {
  says: the owner's flipPreSaleState switches the presale flag
  for:
  - evidence-2
  - what
- id: keyslot
  storage: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  slot: 13
  is: '0x00000000000000000000000024e8ce2800a67fcec46cefaf159e628fe29d7b02'
  says: slot 13 holds the whitelist key at the block
  for:
  - what
- id: keycode
  code: '0x24e8ce2800a67fcec46cefaf159e628fe29d7b02'
  is: empty
  says: the whitelist key's account has no code at the block
  for:
  - what
- id: junk
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  data: '0x08e3f86800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004123e45a0ececb91656a1bbe52edf27d170c7e738d6a05f0df09f17adad71963aa248741805ff2c612b5c58897c94e4a735b2e5b48602548575f9ec04ca4b4e03c1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid Signature
  says: a signature from another key is refused
  for:
  - what
- id: gate
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  data: '0x08e3f8680000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ab0aa224bf99b35a3add200179265a7f8d9223c24a8c7eefb9bd8fd9e84a5a25c3d7cf40e2c3bd73bde27116dbc1ceaa1226826d3f8eda783cafaf21eaea1381c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x9644d05410bb17359a5ba22f83bb54153e8cd69b':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x000000000000000000000000e239cdc5fbe977a8a141b72194d3cf8c41bc5bc6'
  reverts_with: Presale has not started
  says: with a stand-in key in slot 13, its signature passes and the presale flag stops the mint
  for:
  - what
- id: reopen
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  data: '0x08e3f8680000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ab0aa224bf99b35a3add200179265a7f8d9223c24a8c7eefb9bd8fd9e84a5a25c3d7cf40e2c3bd73bde27116dbc1ceaa1226826d3f8eda783cafaf21eaea1381c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x9644d05410bb17359a5ba22f83bb54153e8cd69b':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x000000000000000000000000e239cdc5fbe977a8a141b72194d3cf8c41bc5bc6'
        '0x0000000000000000000000000000000000000000000000000000000000000018': '0x0000000000000000000000000000000000000000000000000000000000000101'
  reverts_with: '0xb562e8dd'
  says: with the presale flag also on, the call passes both gates and reaches the zero-quantity mint
  for:
  - what
- id: presale
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  fn: hasPreSaleStarted()(bool)
  is: false
  says: the presale is off at the block
  for:
  - evidence-2
  - what
- id: sale
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  fn: hasSaleStarted()(bool)
  is: true
  says: the public sale is on at the block
  for:
  - evidence-2
  - what
- id: publicmint
  source: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  file: contracts/ninjaShrimps.sol
  line: 86
  has: function publicSaleMint(uint256 _quantity) external payable callerIsUser {
  says: the public sale mint takes no signature
  for:
  - what
- id: owner
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  fn: owner()(address)
  is: '0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4'
  says: the owner at the block
  for:
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: setok
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  data: '0xcd7708330000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4'
  is: 0x
  says: the owner can call setWhitelistSigningAddress at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setno
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  data: '0xcd7708330000000000000000000000000000000000000000000000000000000000000001'
  from: '0x24e8ce2800a67fcec46cefaf159e628fe29d7b02'
  reverts_with: 'Ownable: caller is not the owner'
  says: the whitelist key's own account cannot replace the key
  for:
  - what
- id: flipok
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  data: '0xf0325549'
  from: '0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4'
  is: 0x
  says: the owner can call flipPreSaleState at the block
  for:
  - evidence-2
  - what
- id: flipno
  call: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  data: '0xf0325549'
  from: '0x24e8ce2800a67fcec46cefaf159e628fe29d7b02'
  reverts_with: 'Ownable: caller is not the owner'
  says: the whitelist key's own account cannot switch the presale
  for:
  - what
- id: no1271
  selector: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no1271old
  selector: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
- id: withdraw
  source: '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  file: contracts/Withdrawable.sol
  lines:
  - 32
  - 35
  has: '(bool paymentOwnersSuccess, ) = _msgSender().call{value: address(this).balance}("");'
  says: withdraw sends ETH with a plain call, not a 2,300-gas transfer
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9644d05410bb17359a5ba22f83bb54153e8cd69b'
  is: 0
  says: the contract holds 0 ETH at the block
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
- who: r-9644d054, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: the public sale keeps its own per-wallet limit, so it is not the same act (PQ-17,
    not PQ-19); the presale is dormant, and the owner can switch it on and replace the whitelist key. INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint recovers to slot-13 key (Whitelistable.sol:49-50); presale off but owner's setter and flip succeed in simulated calls; public sale on; no ERC-1271"
  claims: "5c7f54c8b7fe8a24b55e261570a8bf2e6ed433e7c2701190e3d80512f018f0b0"
related: []
---

## What happens

NinjaShrimps' presale mint accepts a wallet when its ECDSA signature recovers to one stored whitelist key. The presale is off at the block; the owner can switch it on and replace the key. The public sale is open. If the key's account takes real code, presale signatures stop counting.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x9644d05410bb17359a5ba22f83bb54153e8cd69b#code) needs a signature recovering to the stored whitelist key; the owner's setWhitelistSigningAddress replaces it.
- [flipPreSaleState](https://etherscan.io/address/0x9644d05410bb17359a5ba22f83bb54153e8cd69b#code) is the owner's switch for the presale, which is off at the block; the public sale is on.

## Reviewer notes

### Mechanism

whitelistMint (ninjaShrimps.sol line 76) runs requiresWhitelist (Whitelistable.sol lines 38-52): it needs a non-zero key, recovers the EIP-712 Minter signature with ECDSA and compares it with whitelistSigningKey (storage slot 13, an account without code at the block). The body then needs hasPreSaleStarted (line 78), false at the block. A simulated call with a stand-in key in slot 13 passes the signature and stops at the presale flag; with the flag also set it reaches the mint. The owner, an account without code, can call setWhitelistSigningAddress and flipPreSaleState; the key's own account cannot. publicSaleMint (lines 86-94) needs no signature, and hasSaleStarted is true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code has neither 0x1626ba7e nor 0x20c13b0b, and requiresWhitelist only recovers with ECDSA (lines 49-50).
- Ruled out: a closed path: the key is set and the owner can switch the presale on, as the simulated calls show.
- Ruled out: a 2,300-gas exit: withdraw sends ETH with call (Withdrawable.sol lines 32-35), and the contract holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
