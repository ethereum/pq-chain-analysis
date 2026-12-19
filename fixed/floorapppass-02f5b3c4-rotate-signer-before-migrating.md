---
id: floorapppass-02f5b3c4-rotate-signer-before-migrating
format: 2
title: FloorAppPass whitelist mints would refuse a signing key with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signing key's account takes real code; none is set now, and the owner picks the
  next key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  name: FloorAppPass
  code: verified
  code_url: https://etherscan.io/address/0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b#code
  copies: 2
  family: e677945b8c3f1a92d614bf168375f0e9
  upgradeable: 'no'
  admin: '0x391fd74d878489981015635959c7c970e13ad057'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a signing key whose account has no real code with setSigningAddress before opening whitelist mints.
evidence_level: source
checks:
- id: recover
  source: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  file: contracts/mason/utils/EIP712Common.sol
  lines:
  - 132
  - 133
  has: address recoveredAddress = digest.recover(signature);
  says: the whitelist modifier recovers the signature with ECDSA and reverts unless it equals the stored signing
    key
  for:
  - evidence-1
  - justification
  - what
- id: keyguard
  source: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  file: contracts/mason/utils/EIP712Common.sol
  line: 122
  has: if(signingKey == address(0)) revert NoSigningKey();
  says: the whitelist modifier reverts NoSigningKey while no key is set
  for:
  - evidence-2
  - what
- id: setter
  source: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  file: contracts/mason/utils/EIP712Common.sol
  lines:
  - 79
  - 80
  has: function setSigningAddress(address newSigningKey) public onlyOwner {
  says: only the owner replaces the signing key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wlmint
  source: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  file: contracts/floor_app_pass.sol
  line: 73
  has: function whitelistMint(uint256 _count, bytes calldata _signature) external payable requiresWhitelist(_signature)
  says: whitelistMint is a paid mint to the caller behind the signature check
  for:
  - evidence-1
  - what
  - whose
- id: mint
  source: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  file: contracts/floor_app_pass.sol
  line: 66
  has: function mint(uint256 _count) external payable noContracts requireActiveSale requireActiveContract {
  says: the public mint needs no signature, only the sale switch
  for:
  - evidence-3
- id: airdrop
  source: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  file: contracts/floor_app_pass.sol
  line: 82
  has: function airdrop(uint256 _count, address _recipient) external requireActiveContract onlyOperatorsAndOwner
    {
  says: the owner and operators mint to anyone without a signature
  for:
  - evidence-3
- id: flip
  source: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  file: contracts/mason/utils/Toggleable.sol
  lines:
  - 15
  - 21
  has: function flipWhitelistState() external onlyOwner {
  says: the owner turns the whitelist and public sales on and off
  for:
  - evidence-2
  - what
- id: nokey
  call: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  fn: whitelistMint(uint256,bytes)()
  args:
  - 1
  - 0x
  from: '0x391fd74d878489981015635959c7c970e13ad057'
  reverts_with: '0xeac1e662'
  says: 'a whitelist mint reverts NoSigningKey: no signing key is set'
  for:
  - evidence-2
  - justification
  - what
- id: wl
  call: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  fn: whitelistIsActive()(bool)
  is: false
  says: the whitelist sale is off
  for:
  - evidence-2
  - what
- id: sale
  call: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  fn: saleIsActive()(bool)
  is: false
  says: the public sale is off
  for:
  - evidence-2
  - what
- id: owner
  call: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  fn: owner()(address)
  is: '0x391fd74d878489981015635959c7c970e13ad057'
  says: the owner who sets the key and the sale switches
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x391fd74d878489981015635959c7c970e13ad057'
  is: empty
  says: the owner account has no code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x391fd74d878489981015635959c7c970e13ad057'
  is: 400
  says: the owner has sent 400 transactions, a live key
  for:
  - evidence-2
  - what
- id: op
  call: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xd640c898b0902bd02f69de0fe8d0bd560956db76'
  is: true
  says: 0xd640…6db76 holds the operator role
  for:
  - evidence-3
- id: no1271
  selector: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  is: 0
  says: the address holds no ETH
  for:
  - whose
- id: release-r
  source: '0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b'
  file: contracts/floor_app_pass.sol
  lines:
  - 280
  - 283
  has: Address.sendValue(payable(treasuryAddress), balance);
  says: only the owner releases held ETH, to the treasury
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02f5b3c4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says users'' funds, but the address holds 0 ETH and any ETH here would be mint
    revenue that only the owner releases to the treasury; it should say operator (the card was edited after this
    answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FloorAppPass (''Mason Test Pass''): whitelist mints need an ECDSA signature from one owner-set key,
    with no ERC-1271 path. Confirmed INFORMATIONAL PQ-17, dormant: no key is set and both sales are off; the live
    owner can set a key and open them. Refuter objection resolved: whose is now operator (the address holds 0 ETH
    and only the owner''s release() sends mint revenue to the treasury), backed by a balance and a source check.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requiresWhitelist compares ECDSA recovery with owner-set signingKey (EIP712Common.sol:122-133, setter 79-80); dormant state read: no key, sales off, not locked"
  claims: "a684d57dc9584c21b02cc4f60ceff4de73ff7e85a2f68f1d72375cfb89750781"
related: []
---

## What happens

FloorAppPass sells whitelist mints only with an ECDSA signature from one key the owner sets. It is dormant: no key is set and both sales are off, but the owner can set a key and open them. A key whose account has real code would be refused; an EIP-7702 delegation still works.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b#code) reverts unless the ECDSA-recovered address equals the signing key, which only the owner replaces.
- No key is set (the mint reverts NoSigningKey) and both sales are off; the [owner](https://etherscan.io/address/0x391fd74d878489981015635959c7c970e13ad057) can turn them on.
- The [owner and an operator](https://etherscan.io/address/0x02f5b3c4b9c466ab02ffe4371c6defdb6070376b#code) can airdrop with no signature; the public mint needs none once opened.

## Reviewer notes

### Mechanism

whitelistMint (floor_app_pass.sol line 73) is payable and runs requiresWhitelist first (EIP712Common.sol lines 121-135): it reverts NoSigningKey while signingKey is zero (line 122), then recovers an EIP-712 digest of msg.sender with OpenZeppelin ECDSA and requires the result to equal signingKey (lines 132-133). There is no ERC-1271 branch. setSigningAddress (onlyOwner, lines 79-80) replaces the key. requireActiveWhitelist needs whitelistIsActive, which the owner flips (Toggleable.sol lines 15-17); requireActiveContract needs contractIsLocked false. At the block a call of whitelistMint reverts with NoSigningKey (0xeac1e662), whitelistIsActive and saleIsActive are false, contractIsLocked is false, and the owner is an account with no code and nonce 400. The public mint (line 66) and airdrop/airdropBatch by the owner or an OPERATOR_ROLE holder (lines 82-91) mint without a signature. The on-chain name is Mason Test Pass; 21 tokens exist.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: requiresWhitelist only compares the ECDSA result with signingKey, and the isValidSignature selector is absent from the runtime code.
- Ruled out: a path closed for good: the owner, an account with no code and nonce 400, can call setSigningAddress and flipWhitelistState, and the contract is not locked.
- Ruled out: a key with code today: no key is set; the whitelist mint reverts NoSigningKey at the block.
- Ruled out: requiresClaim and requiresDiscount use the same key but no function of this contract applies them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
